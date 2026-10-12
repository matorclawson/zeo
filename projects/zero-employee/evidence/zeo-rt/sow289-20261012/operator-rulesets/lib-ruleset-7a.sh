#!/bin/bash
# Reviewed operator preparation. Never sources credentials or edits auth stores.
set -euo pipefail
umask 077
MANIFEST_SHA=9c6322ca51690e9ede9a791319c724e8c726c989c7946a64228a5ed4ab21fba4
API_VERSION=2022-11-28
PAYLOADS_SHA=dfc0e926b2c2601d5784d8ea0d0668ddf077a0395b84ac4cf690a1b80cc23f18
SNAPSHOT= OPERATOR= SNAPSHOT_SHA= APPROVER_ID= PROOF_REPO= PROOF_PR= PROOF_SHA=
PHASE=preflight REPO=none API_STATUS=000 STATE= WORK= FIXTURE_OVERRIDES=0
die() { printf 'ruleset-7a: %s; phase=%s repo=%s; keep snapshot and request receipts, reconcile before retry\n' "$1" "$PHASE" "$REPO" >&2; exit "${2:-2}"; }
sha() { /usr/bin/shasum -a 256 "$1" | /usr/bin/awk '{print $1}'; }
jqf() { "$JQ" -L "$PACKET" "$@"; }
norm_rule() { jqf -S 'include "payloads"; ruleset' "$1"; }
same() { [ "$(jqf -cS 'include "payloads"; comparable' "$1")" = "$(jqf -cS 'include "payloads"; comparable' "$2")" ]; }
say() { printf '%s %s: %s\n' "$PHASE" "$REPO" "$*"; }
regular() { [ -f "$1" ] && [ ! -L "$1" ] || die "not a regular non-symlink input: $1"; }
atomic() { local dst="$1"; cat > "$dst.tmp"; /bin/chmod 0600 "$dst.tmp"; /bin/mv "$dst.tmp" "$dst"; }
parse() {
  while [ "$#" -gt 0 ]; do
    case "$1" in
      --snapshot) SNAPSHOT="${2:?missing snapshot}"; shift 2;;
      --snapshot-sha256) SNAPSHOT_SHA="${2:?missing digest}"; shift 2;;
      --operator-login) OPERATOR="${2:?missing login}"; shift 2;;
      --approver-app-id) APPROVER_ID="${2:?missing App id}"; shift 2;;
      --proof-repo) PROOF_REPO="${2:?missing repository}"; shift 2;;
      --proof-pr) PROOF_PR="${2:?missing PR}"; shift 2;;
      --proof-merge-sha) PROOF_SHA="${2:?missing merge SHA}"; shift 2;;
      --fixture-tool-overrides) FIXTURE_OVERRIDES=1; shift;;
      --help|-h) printf '%s\n' "${MODE}-7a --snapshot /ABS/FILE --operator-login LOGIN [--snapshot-sha256 SHA256] [apply: --approver-app-id ID --proof-repo OWNER/REPO --proof-pr N --proof-merge-sha SHA40]"; exit 0;;
      *) die "unknown flag $1; run --help";;
    esac
  done
  [[ "$SNAPSHOT" = /* && "$SNAPSHOT" != *$'\n'* && "$OPERATOR" =~ ^[A-Za-z0-9-]+$ ]] || die 'name an absolute snapshot and expected operator login'
  [ "$OPERATOR" != matorclawson ] || die 'matorclawson is the downgraded actor, not the administrative operator'
  if [ -n "${ZEO_RULES_GH_BIN-}${ZEO_RULES_JQ_BIN-}${ZEO_RULES_TIMEOUT_BIN-}" ]; then
    [ "$FIXTURE_OVERRIDES" = 1 ] || die 'tool overrides require explicit --fixture-tool-overrides; unset them for production'
    [ -n "${ZEO_RULES_GH_BIN-}" ] && [ -n "${ZEO_RULES_JQ_BIN-}" ] && [ -n "${ZEO_RULES_TIMEOUT_BIN-}" ] || die 'fixture mode requires all three explicit transport/jq/deadline paths'
  elif [ "$FIXTURE_OVERRIDES" = 1 ]; then die 'fixture mode has no explicit tools'; fi
  GH="${ZEO_RULES_GH_BIN:-$(command -v gh || true)}"
  JQ="${ZEO_RULES_JQ_BIN:-$(command -v jq || true)}"
  DEADLINE="${ZEO_RULES_TIMEOUT_BIN:-$(command -v gtimeout || command -v timeout || true)}"
  for tool in "$GH" "$JQ" "$DEADLINE"; do [[ "$tool" = /* && -x "$tool" ]] || die 'install gh, jq and GNU timeout in the operator account before running'; done
  if [ "$FIXTURE_OVERRIDES" = 1 ]; then
    printf 'QUALIFICATION TOOL OVERRIDES; not production timeout/API proof\n' >&2
    for tool in "$GH" "$JQ" "$DEADLINE"; do printf 'tool=%s SHA256=%s\n' "$tool" "$(sha "$tool")" >&2; done
  fi
  unset GH_DEBUG
  export GH_PROMPT_DISABLED=1
  regular "$PACKET/payloads.jq"
  [ "$(sha "$PACKET/payloads.jq")" = "$PAYLOADS_SHA" ] || die 'payload projection hash mismatch'
  regular "$PACKET/manifest.7a.json"
  [ "$(sha "$PACKET/manifest.7a.json")" = "$MANIFEST_SHA" ] || die '7a manifest digest mismatch'
  jqf -e '.repositories|length==19' "$PACKET/manifest.7a.json" >/dev/null || die 'inventory must contain19 repositories'
  jqf -e '[.repositories[].repo]|index("rodriveracom/zeo-operator")==null' "$PACKET/manifest.7a.json" >/dev/null || die 'operator-only repository must have no rulesets'
  WORK=$(/usr/bin/mktemp -d "${TMPDIR:-/tmp}/zeo-ruleset-7a.XXXXXXXX")
  /bin/chmod 0700 "$WORK"
  trap 'rc=$?; if [ "$rc" != 0 ]; then printf "STOPPED phase=%s repo=%s receipts=%s snapshot=%s\n" "$PHASE" "$REPO" "$WORK" "$SNAPSHOT" >&2; fi' EXIT
}
# API result is captured before interpretation. 404 is allowed only at named GET sites.
request() {
  local method="$1" path="$2" input="$3" out="$4" absent="${5:-no}" rc=0 req
  req=$(/usr/bin/mktemp -d "$WORK/request.XXXXXXXX")
  printf '%s %s\n' "$method" "$path" > "$req/request.txt"
  local args=(api --hostname github.com --method "$method" "$path" --include -H 'Accept: application/vnd.github+json' -H "X-GitHub-Api-Version: $API_VERSION")
  if [ -n "$input" ]; then regular "$input"; /bin/cp "$input" "$req/input.json"; args+=(--input "$req/input.json"); fi
  "$DEADLINE" --kill-after=5s 45s "$GH" "${args[@]}" > "$req/response.http" 2> "$req/error.txt" || rc=$?
  API_STATUS=$(/usr/bin/awk '/^HTTP\// {print $2; exit}' "$req/response.http")
  API_STATUS="${API_STATUS:-000}"
  /usr/bin/awk 'body {sub(/\r$/, ""); print; next} /^\r?$/ {body=1}' "$req/response.http" > "$out"
  printf '%s\n' "$API_STATUS" > "$req/status"
  if [ "$method" = GET ] && [ "$absent" = yes ] && [ "$API_STATUS" = 404 ]; then printf 'null\n' > "$out"; return 0; fi
  if [ "$rc" != 0 ] || [[ ! "$API_STATUS" =~ ^20[014]$ ]]; then
    die "API $method $path failed (HTTP $API_STATUS, CLI $rc); inspect $req" 4
  fi
  if [ "$API_STATUS" != 204 ]; then jqf -e . "$out" >/dev/null || die "API $path returned unreadable JSON" 4; fi
}
authenticate() {
  request GET user '' "$WORK/user.json"
  [ "$(jqf -r .login "$WORK/user.json")" = "$OPERATOR" ] || die 'authenticated caller differs from expected operator; use the operator account'
}
pages() {
  local path="$1" out="$2" page=1 count
  printf '[]\n' > "$out"
  while :; do
    [ "$page" -le 100 ] || die 'pagination exceeded100 pages; keep an explicit bounded snapshot'
    request GET "$path&per_page=100&page=$page" '' "$WORK/page.json"
    jqf -e 'type=="array"' "$WORK/page.json" >/dev/null || die 'paginated response is not an array'
    jqf -s '.[0]+.[1]' "$out" "$WORK/page.json" > "$out.tmp"; /bin/mv "$out.tmp" "$out"
    count=$(jqf length "$WORK/page.json"); [ "$count" = 100 ] || break; page=$((page+1))
  done
}
metadata() {
  local row="$1" out="$2"
  REPO=$(jqf -r .repo "$row")
  [[ "$REPO" =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ && "$REPO" != rodriveracom/zeo-operator ]] || die 'invalid or forbidden repository'
  request GET "repos/$REPO" '' "$out"
  jqf -e --slurpfile row "$row" '.id==$row[0].repo_id and .default_branch==$row[0].default_branch and .permissions.admin==true and .archived==false and .disabled==false' "$out" >/dev/null || die 'repository id/branch/admin readback mismatch; operator must resolve it'
}
rules() {
  local out="$1" id
  pages "repos/$REPO/rulesets?includes_parents=true" "$WORK/list.json"
  printf '[]\n' > "$out"
  for id in $(jqf -r '.[].id' "$WORK/list.json"); do
    [[ "$id" =~ ^[0-9]+$ ]] || die 'invalid ruleset id'
    request GET "repos/$REPO/rulesets/$id" '' "$WORK/rule.json"
    jqf -e '.id>0 and (.source_type=="Repository" or .source_type=="Organization" or .source_type=="Enterprise") and (.rules|type=="array") and (.bypass_actors|type=="array")' "$WORK/rule.json" >/dev/null || die 'incomplete ruleset/bypass readback; missing is unknown, not an empty bypass'
    jqf -s '.[0]+[.[1]]' "$out" "$WORK/rule.json" > "$out.tmp"; /bin/mv "$out.tmp" "$out"
  done
}
classic() {
  local branch="$1" out="$2" encoded
  encoded=$(jqf -nr --arg b "$branch" '$b|@uri')
  request GET "repos/$REPO/branches/$encoded/protection" '' "$WORK/protection.json" yes
  if [ "$API_STATUS" = 404 ]; then printf '{"present":false}\n' > "$out"; return; fi
  jqf -e '.required_status_checks==null or (.required_status_checks.checks|type=="array")' "$WORK/protection.json" >/dev/null || die 'legacy check issuer bindings unavailable; cannot snapshot exactly'
  request GET "repos/$REPO/branches/$encoded/protection/required_signatures" '' "$WORK/signatures.json"
  jqf -n --slurpfile p "$WORK/protection.json" --slurpfile s "$WORK/signatures.json" 'include "payloads"; {present:true,raw:$p[0],body:($p[0]|protection),signatures:$s[0].enabled}' > "$out"
}
load_snapshot() {
  regular "$SNAPSHOT"; [[ "$SNAPSHOT_SHA" =~ ^[0-9a-f]{64}$ ]] || die 'supply the separately retained snapshot SHA256'
  [ "$(sha "$SNAPSHOT")" = "$SNAPSHOT_SHA" ] || die 'snapshot digest mismatch; do not replace the original'
  jqf -e --arg sha "$MANIFEST_SHA" '.schema=="zeo.ruleset-snapshot/v1" and .manifest_sha256==$sha and (.repositories|length==19)' "$SNAPSHOT" >/dev/null || die 'invalid snapshot schema/inventory'
  jqf -e --slurpfile m "$PACKET/manifest.7a.json" '([.repositories[]|[.repo,.repo_id,.default_branch]]|sort)==([$m[0].repositories[]|[.repo,.repo_id,.default_branch]]|sort)' "$SNAPSHOT" >/dev/null || die 'snapshot inventory does not match exact7a ids'
  STATE="$SNAPSHOT.transaction"
  if [ -e "$STATE" ]; then [ -d "$STATE" ] && [ ! -L "$STATE" ] || die 'transaction state is not a private directory'; fi
}
state_init() {
  if [ ! -d "$STATE" ]; then /bin/mkdir -m0700 "$STATE"; fi
  if [ -e "$STATE/snapshot.sha256" ]; then [ "$(cat "$STATE/snapshot.sha256")" = "$SNAPSHOT_SHA" ] || die 'transaction belongs to another snapshot';
  else printf '%s\n' "$SNAPSHOT_SHA" | atomic "$STATE/snapshot.sha256"; fi
}
# Known-id PUT/DELETE are idempotent. A POST is never repeated after an uncertain result.
change() {
  local method="$1" path="$2" payload="$3" key dir out
  key=$(printf '%s' "$method $path ${payload:+$(sha "$payload")}" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')
  dir="$STATE/$key"; out="$dir/response.json"
  if [ ! -d "$dir" ]; then /bin/mkdir -m0700 "$dir"; fi
  if [ "$method" = POST ] && [[ "$path" = */rulesets ]] && [ -e "$dir/started" ]; then
    if [ -f "$out" ] && jqf -e '.id>0' "$out" >/dev/null 2>&1; then return; fi
    die "uncertain create at $path; inspect $dir and reconcile its original response before any new POST" 6
  fi
  if [ -n "$payload" ]; then /bin/cp "$payload" "$dir/payload.json"; fi
  printf '%s %s\n' "$method" "$path" | atomic "$dir/started"
  say "$method $path"
  request "$method" "$path" "$payload" "$out"
  printf '%s\n' "$API_STATUS" | atomic "$dir/status"
}
snapshot_main() {
  PHASE=snapshot
  if [ -e "$SNAPSHOT" ]; then
    regular "$SNAPSHOT"
    jqf -e --arg sha "$MANIFEST_SHA" --arg op "$OPERATOR" '.schema=="zeo.ruleset-snapshot/v1" and .manifest_sha256==$sha and .operator==$op and (.repositories|length==19)' "$SNAPSHOT" >/dev/null || die 'existing output is not the complete original snapshot; choose another path'
    say "retained existing snapshot; SHA256 $(sha "$SNAPSHOT")"; return
  fi
  authenticate
  printf '[]\n' > "$WORK/repos.json"
  local n=0 row="$WORK/row.json" branch encoded role='null' direct='null'
  while [ "$n" -lt 19 ]; do
    jqf --argjson n "$n" '.repositories[$n]' "$PACKET/manifest.7a.json" > "$row"
    metadata "$row" "$WORK/meta.json"
    say 'GET complete rules/settings; no GitHub writes'
    rules "$WORK/rules.json"
    branch=$(jqf -r .default_branch "$row")
    pages "repos/$REPO/branches?protected=true" "$WORK/branches.json"
    jqf --arg main "$branch" '[.[].name]+[$main]|unique' "$WORK/branches.json" > "$WORK/names.json"
    printf '{}\n' > "$WORK/protections.json"
    local b
    while IFS= read -r b; do
      classic "$b" "$WORK/classic.json"
      jqf --arg b "$b" --slurpfile c "$WORK/classic.json" '.+{($b):$c[0]}' "$WORK/protections.json" > "$WORK/protections.tmp"
      /bin/mv "$WORK/protections.tmp" "$WORK/protections.json"
    done < <(jqf -r '.[]' "$WORK/names.json")
    printf 'null\n' > "$WORK/permission.json"; printf 'false\n' > "$WORK/direct.json"
    if [ "$REPO" = zeroemployeeorg/zeocore ]; then
      request GET "repos/$REPO/collaborators/matorclawson/permission" '' "$WORK/permission.json"
      pages "repos/$REPO/collaborators?affiliation=direct" "$WORK/collaborators.json"
      jqf '[.[]|select(.login=="matorclawson")]|length==1' "$WORK/collaborators.json" > "$WORK/direct.json"
      jqf -e '.==true' "$WORK/direct.json" >/dev/null || die 'zeocore admin grant is not a direct collaborator grant; operator must resolve inheritance'
      permission_payload "$(jqf -r '.role_name // .permission' "$WORK/permission.json")" "$WORK/baseline-permission.json"
    fi
    jqf -n --slurpfile row "$row" --slurpfile meta "$WORK/meta.json" --slurpfile rules "$WORK/rules.json" --slurpfile p "$WORK/protections.json" --slurpfile perm "$WORK/permission.json" --slurpfile direct "$WORK/direct.json" 'include "payloads"; {repo:$row[0].repo,repo_id:$row[0].repo_id,default_branch:$row[0].default_branch,metadata:$meta[0],settings:($meta[0]|settings),rulesets:$rules[0],protections:$p[0],matorclawson:{permission:$perm[0],direct:$direct[0]}}' > "$WORK/entry.json"
    jqf -s '.[0]+[.[1]]' "$WORK/repos.json" "$WORK/entry.json" > "$WORK/repos.tmp"; /bin/mv "$WORK/repos.tmp" "$WORK/repos.json"
    n=$((n+1))
  done
  jqf -n --arg sha "$MANIFEST_SHA" --arg at "$(/bin/date -u '+%Y-%m-%dT%H:%M:%SZ')" --arg op "$OPERATOR" --arg api "$API_VERSION" --slurpfile r "$WORK/repos.json" '{schema:"zeo.ruleset-snapshot/v1",manifest_sha256:$sha,created_at:$at,operator:$op,api_version:$api,repositories:$r[0],operator_only_no_rulesets:"rodriveracom/zeo-operator"}' > "$WORK/snapshot.json"
  # Hard-link publishes without replacing a file created by another snapshot.
  /bin/cp "$WORK/snapshot.json" "$SNAPSHOT.tmp.$$"; /bin/chmod 0600 "$SNAPSHOT.tmp.$$"
  /bin/ln "$SNAPSHOT.tmp.$$" "$SNAPSHOT" || die 'snapshot already exists; never overwrite it'
  /bin/rm "$SNAPSHOT.tmp.$$"
  say "saved immutable snapshot $SNAPSHOT; SHA256 $(sha "$SNAPSHOT")"
}
baseline_row() { jqf --arg repo "$REPO" '.repositories[]|select(.repo==$repo)' "$SNAPSHOT" > "$1"; }
rule_body_file() { jqf 'include "payloads"; ruleset' "$1" > "$2"; }
verify_rule() {
  local id="$1" want="$2"
  request GET "repos/$REPO/rulesets/$id" '' "$WORK/readback-rule.json"
  rule_body_file "$WORK/readback-rule.json" "$WORK/readback-body.json"
  same "$want" "$WORK/readback-body.json" || die "ruleset $id readback differs; inspect retained payload before retry" 5
}
known_created() {
  local rowstate="$1" id="$2"
  [ -f "$rowstate/created.json" ] && jqf -e --argjson id "$id" 'index($id)!=null' "$rowstate/created.json" >/dev/null
}
ensure_rule() {
  local want="$1" rowstate="$2" name ids count id key dir
  name=$(jqf -r .name "$want")
  rules "$WORK/current-rules.json"
  jqf --arg name "$name" '[.[]|select(.source_type=="Repository" and .name==$name)]' "$WORK/current-rules.json" > "$WORK/named.json"
  count=$(jqf length "$WORK/named.json"); [ "$count" -le 1 ] || die "duplicate managed ruleset name $name" 5
  if [ "$count" = 1 ]; then
    id=$(jqf -r '.[0].id' "$WORK/named.json")
    local baseline_id
    baseline_id=$(jqf -r --arg name "$name" '[.rulesets[]|select(.source_type=="Repository" and .name==$name)]|if length==1 then .[0].id else 0 end' "$WORK/baseline.json")
    if [ "$id" != "$baseline_id" ] && ! known_created "$rowstate" "$id"; then
      # Only an original successful POST response can establish this operation's ID.
      key=$(printf '%s' "POST repos/$REPO/rulesets $(sha "$want")" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')
      dir="$STATE/$key"
      [ -f "$dir/response.json" ] && [ "$(jqf -r '.id // 0' "$dir/response.json")" = "$id" ] || die "unproven created ruleset $id; reconcile original POST receipt, never infer ownership by name" 6
      jqf --argjson id "$id" '.+[$id]|unique' "$rowstate/created.json" | atomic "$rowstate/created.json"
    fi
    jqf 'include "payloads"; .[0]|ruleset' "$WORK/named.json" > "$WORK/have-body.json"
    if same "$want" "$WORK/have-body.json"; then say "ruleset $id already matches $name";
    else
      jqf --argjson id "$id" 'include "payloads"; .rulesets[]|select(.id==$id)|ruleset' "$WORK/baseline.json" > "$WORK/named-baseline.json"
      [ -s "$WORK/named-baseline.json" ] && same "$WORK/have-body.json" "$WORK/named-baseline.json" || die "managed ruleset $id has unrelated edits; refuse overwrite" 5
      change PUT "repos/$REPO/rulesets/$id" "$want"
    fi
  else
    change POST "repos/$REPO/rulesets" "$want"
    key=$(printf '%s' "POST repos/$REPO/rulesets $(sha "$want")" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')
    id=$(jqf -r '.id // 0' "$STATE/$key/response.json"); [[ "$id" =~ ^[1-9][0-9]*$ ]] || die 'create has no confirmed ID' 6
    jqf --argjson id "$id" '.+[$id]|unique' "$rowstate/created.json" | atomic "$rowstate/created.json"
  fi
  verify_rule "$id" "$want"
  MANAGED_ID="$id"
}
exclude_main() {
  local base="$1" branch="$2" out="$3"
  jqf --arg ref "refs/heads/$branch" 'include "payloads"; ruleset | if .target=="branch" then .conditions.ref_name.exclude=((.conditions.ref_name.exclude // [])+[$ref]|unique) else . end' "$base" > "$out"
}
proof_gate() {
  [[ "$APPROVER_ID" =~ ^[1-9][0-9]*$ && "$PROOF_PR" =~ ^[1-9][0-9]*$ && "$PROOF_SHA" =~ ^[0-9a-f]{40}$ ]] || die 'apply needs actual approver App id and exact proof PR/merge SHA'
  [ "$APPROVER_ID" != 5279341 ] && [ "$APPROVER_ID" != 15368 ] || die 'approver id cannot be Merger or fixture issuer'
  request GET apps/mator-approver '' "$WORK/approver-app.json"
  jqf -e --argjson id "$APPROVER_ID" '.id==$id and .slug=="mator-approver"' "$WORK/approver-app.json" >/dev/null || die 'actual App id is not apps/mator-approver; no writes admitted'
  jqf -e --arg repo "$PROOF_REPO" '[.repositories[].repo]|index($repo)!=null' "$SNAPSHOT" >/dev/null || die 'proof repository must be in19-repo inventory'
  [ "$PROOF_REPO" != rodriveracom/zeomerger ] || die 'Merger repository is the operator-hand-merge exception, not the bypass proof target'
  request GET "repos/$PROOF_REPO/pulls/$PROOF_PR" '' "$WORK/proof.json"
  jqf -e --arg sha "$PROOF_SHA" --slurpfile s "$SNAPSHOT" '.merged==true and .merge_commit_sha==$sha and .merged_by.login=="mator-merger[bot]" and .merged_at>=$s[0].created_at' "$WORK/proof.json" >/dev/null || die 'first proof merge is not confirmed after snapshot by mator-merger; operator must finish proof before rulesets'
  if [ -f "$STATE/approver.id" ]; then [ "$(cat "$STATE/approver.id")" = "$APPROVER_ID" ] || die 'transaction approver binding changed';
  else printf '%s\n' "$APPROVER_ID" | atomic "$STATE/approver.id"; fi
  /bin/cp "$WORK/proof.json" "$STATE/proof-merge.json"
}
downgrade() {
  PHASE=downgrade REPO=zeroemployeeorg/zeocore
  request GET "repos/$REPO/collaborators/matorclawson/permission" '' "$WORK/permission.json"
  local role
  role=$(jqf -r '.role_name // .permission' "$WORK/permission.json")
  case "$role" in write|push) say 'matorclawson already write';;
    admin) permission_payload write "$WORK/permission-payload.json"; change PUT "repos/$REPO/collaborators/matorclawson" "$WORK/permission-payload.json";;
    *) die 'matorclawson baseline is neither direct admin nor write; operator must resolve inherited/custom role';;
  esac
  request GET "repos/$REPO/collaborators/matorclawson/permission" '' "$WORK/permission.json"
  jqf -e '(.role_name=="write" or .permission=="write" or .permission=="push") and .user.permissions.admin==false' "$WORK/permission.json" >/dev/null || die 'zeocore write/no-admin readback failed; no repository rules will change' 5
}
apply_main() {
  load_snapshot; state_init
  local restored
  for restored in "$STATE"/repo-*/restored; do if [ -e "$restored" ]; then die 'this transaction was restored; take a new snapshot for a new application'; fi; done
  authenticate; PHASE=proof; proof_gate; downgrade
  local n=0 row="$WORK/row.json" rowstate branch id old_id
  while [ "$n" -lt 19 ]; do
    PHASE=apply
    jqf --argjson n "$n" '.repositories[$n]' "$PACKET/manifest.7a.json" > "$row"
    metadata "$row" "$WORK/meta.json"; baseline_row "$WORK/baseline.json"
    rowstate="$STATE/repo-$n"; [ -d "$rowstate" ] || /bin/mkdir -m0700 "$rowstate"
    [ -f "$rowstate/created.json" ] || printf '[]\n' | atomic "$rowstate/created.json"
    branch=$(jqf -r .default_branch "$row")
    jqf -e '.allow_merge_commit==true' "$WORK/meta.json" >/dev/null || die 'merge commits are disabled; operator must resolve repository settings before7a'
    local main_encoded
    main_encoded=$(jqf -nr --arg b "$branch" '$b|@uri')
    request GET "repos/$REPO/rules/branches/$main_encoded" '' "$WORK/effective-before.json"
    jqf -e 'type=="array" and all(.[]; .ruleset_source_type=="Repository")' "$WORK/effective-before.json" >/dev/null || die 'inherited/unknown default-main rule requires a separate operator decision; no organisation policy is edited' 5
    classic "$branch" "$WORK/ci-classic.json"
    desired "$row" desired_quality_template "$WORK/ci-quality.json"
    jqf -ne --slurpfile e "$WORK/effective-before.json" --slurpfile c "$WORK/ci-classic.json" --slurpfile q "$WORK/ci-quality.json" '
      def checks: [.[]|{context,app:(.integration_id // .app_id // -1)}]|unique;
      (($e[0]|[.[]|select(.type=="required_status_checks")|.parameters.required_status_checks[]?]) + ($c[0].body.required_status_checks.checks // []) | checks) as $old |
      ($q[0]|[.rules[]|select(.type=="required_status_checks")|.parameters.required_status_checks[]?]|checks) as $new |
      ($old-$new|length)==0' >/dev/null || die 'live CI requirements differ from approved7a; operator must reconcile before any ruleset changes' 5
    rules "$WORK/current-rules.json"
    # The approved replacement deliberately changes more than CI. Show the
    # complete previous effective non-CI and classic policy before any rule
    # write, rather than silently dropping signatures/history/admin/reviews.
    say 'PRIOR MAIN POLICY BEING REPLACED: compare signatures, history, restrictions, admins and review requirements with approved7a'
    jqf -c '{non_ci_effective_main_rules:[.[]|select(.type!="required_status_checks")]}' "$WORK/effective-before.json"
    jqf -c 'del(.raw)' "$WORK/ci-classic.json"
    # Ancestor policies are never modified by this repository-scoped operation.
    jqf -S '[.rulesets[]|select(.source_type!="Repository")]|sort_by(.id)' "$WORK/baseline.json" > "$WORK/old-parent.json"
    jqf -S '[.[]|select(.source_type!="Repository")]|sort_by(.id)' "$WORK/current-rules.json" > "$WORK/new-parent.json"
    same "$WORK/old-parent.json" "$WORK/new-parent.json" || die 'inherited policy drift; operator must resolve organisation policy separately' 5
    # Recover attribution only from a retained confirmed POST receipt, never a name.
    local which receipt_key receipt_id
    for which in desired_quality_template desired_update_only; do
      desired "$row" "$which" "$WORK/attribution.json"
      if jqf -e '.==null' "$WORK/attribution.json" >/dev/null; then continue; fi
      receipt_key=$(printf '%s' "POST repos/$REPO/rulesets $(sha "$WORK/attribution.json")" | /usr/bin/shasum -a256 | /usr/bin/awk '{print $1}')
      if [ -f "$STATE/$receipt_key/status" ] && [ "$(cat "$STATE/$receipt_key/status")" = 201 ]; then
        receipt_id=$(jqf -r '.id // 0' "$STATE/$receipt_key/response.json")
        [[ "$receipt_id" =~ ^[1-9][0-9]*$ ]] || die 'confirmed create receipt lacks id' 6
        jqf --argjson id "$receipt_id" '.+[$id]|unique' "$rowstate/created.json" | atomic "$rowstate/created.json"
      fi
    done
    # New unknown rules cannot be silently disabled or deleted.
    jqf -e --slurpfile b "$WORK/baseline.json" --slurpfile c "$rowstate/created.json" '[.[]|select(.source_type=="Repository")|.id] - ([$b[0].rulesets[]|select(.source_type=="Repository")|.id]+$c[0]) | length==0' "$WORK/current-rules.json" >/dev/null || die 'unproven new ruleset; inspect original request receipts before applying' 6
    desired "$row" desired_quality_template "$WORK/quality.json"
    ensure_rule "$WORK/quality.json" "$rowstate"; local quality_id="$MANAGED_ID"
    desired "$row" desired_update_only "$WORK/updater.json"
    local updater_id=0
    if jqf -e '.!=null' "$WORK/updater.json" >/dev/null; then
      ensure_rule "$WORK/updater.json" "$rowstate"; updater_id="$MANAGED_ID"
    else say 'Merger repository: quality only; operator-hand-merge exception retained'; fi
    for old_id in $(jqf -r '.rulesets[]|select(.source_type=="Repository" and .target=="branch")|.id' "$WORK/baseline.json"); do
      [ "$old_id" != "$quality_id" ] && [ "$old_id" != "$updater_id" ] || continue
      jqf --argjson id "$old_id" '.rulesets[]|select(.id==$id)' "$WORK/baseline.json" > "$WORK/old-rule.json"
      exclude_main "$WORK/old-rule.json" "$branch" "$WORK/excluded.json"
      request GET "repos/$REPO/rulesets/$old_id" '' "$WORK/current-rule.json"
      rule_body_file "$WORK/current-rule.json" "$WORK/current-body.json"
      norm_rule "$WORK/old-rule.json" > "$WORK/original-body.json"
      if ! same "$WORK/current-body.json" "$WORK/excluded.json"; then
        same "$WORK/current-body.json" "$WORK/original-body.json" || die "legacy ruleset $old_id changed outside this transaction" 5
        change PUT "repos/$REPO/rulesets/$old_id" "$WORK/excluded.json"
      fi
      verify_rule "$old_id" "$WORK/excluded.json"
    done
    local encoded
    encoded=$(jqf -nr --arg b "$branch" '$b|@uri')
    classic "$branch" "$WORK/current-classic.json"
    if jqf -e '.present' "$WORK/current-classic.json" >/dev/null; then
      jqf --arg b "$branch" '.protections[$b]' "$WORK/baseline.json" > "$WORK/old-classic.json"
      same "$WORK/current-classic.json" "$WORK/old-classic.json" || die 'classic main protection drift; do not delete unrelated edits' 5
      change DELETE "repos/$REPO/branches/$encoded/protection" ''
    fi
    classic "$branch" "$WORK/current-classic.json"
    jqf -e '.present==false' "$WORK/current-classic.json" >/dev/null || die 'classic main protection still present after replacement' 5
    verify_rule "$quality_id" "$WORK/quality.json"
    if [ "$updater_id" != 0 ]; then verify_rule "$updater_id" "$WORK/updater.json"; fi
    say '7a default-main rules readback matched; hand-merge exception and other branch scopes retained'
    printf 'applied\n' | atomic "$rowstate/applied"
    n=$((n+1))
  done
  PHASE=complete; say 'all19 repositories verified; operator-only zeo-operator untouched'
}
restore_main() {
  load_snapshot
  [ -d "$STATE" ] || die 'no transaction receipts; cannot attribute new rulesets for exact restore' 6
  state_init
  regular "$STATE/approver.id"
  APPROVER_ID=$(cat "$STATE/approver.id")
  [[ "$APPROVER_ID" =~ ^[1-9][0-9]*$ ]] || die 'missing/malformed transaction approver binding; restore is not admitted'
  authenticate
  local n=0 row="$WORK/row.json" rowstate branch encoded id
  while [ "$n" -lt 19 ]; do
    PHASE=restore
    jqf --argjson n "$n" '.repositories[$n]' "$PACKET/manifest.7a.json" > "$row"
    metadata "$row" "$WORK/meta.json"; baseline_row "$WORK/baseline.json"
    rowstate="$STATE/repo-$n"
    if [ ! -d "$rowstate" ]; then
      rules "$WORK/untouched-rules.json"
      jqf -S '.rulesets|sort_by(.id)' "$WORK/baseline.json" > "$WORK/untouched-old.json"
      jqf -S 'sort_by(.id)' "$WORK/untouched-rules.json" > "$WORK/untouched-now.json"
      same "$WORK/untouched-old.json" "$WORK/untouched-now.json" || die 'untouched repository has unrelated ruleset drift' 5
      say 'repository was never changed; rule snapshot verified'; n=$((n+1)); continue
    fi
    rules "$WORK/pre-restore-rules.json"
    jqf -e --slurpfile b "$WORK/baseline.json" --slurpfile c "$rowstate/created.json" '[.[]|select(.source_type=="Repository")|.id] - ([$b[0].rulesets[]|select(.source_type=="Repository")|.id]+$c[0]) | length==0' "$WORK/pre-restore-rules.json" >/dev/null || die 'unproven new ruleset exists; reconcile original create receipt before restore' 6
    branch=$(jqf -r .default_branch "$row"); encoded=$(jqf -nr --arg b "$branch" '$b|@uri')
    jqf --arg b "$branch" '.protections[$b]' "$WORK/baseline.json" > "$WORK/old-classic.json"
    classic "$branch" "$WORK/current-classic.json"
    if jqf -e '.present' "$WORK/old-classic.json" >/dev/null; then
      jqf '.body' "$WORK/old-classic.json" > "$WORK/protection-body.json"
      if jqf -e '.present==false' "$WORK/current-classic.json" >/dev/null; then
        change PUT "repos/$REPO/branches/$encoded/protection" "$WORK/protection-body.json"
      else
        jqf '.body' "$WORK/current-classic.json" > "$WORK/current-protection-body.json"
        same "$WORK/protection-body.json" "$WORK/current-protection-body.json" || die 'unrelated classic protection appeared; refuse overwrite' 5
      fi
      classic "$branch" "$WORK/current-classic.json"
      if jqf -e '.signatures' "$WORK/old-classic.json" >/dev/null && ! jqf -e '.signatures' "$WORK/current-classic.json" >/dev/null; then change POST "repos/$REPO/branches/$encoded/protection/required_signatures" ''; fi
    else jqf -e '.present==false' "$WORK/current-classic.json" >/dev/null || die 'unrelated classic protection appeared after snapshot' 5; fi
    for id in $(jqf -r '.rulesets[]|select(.source_type=="Repository")|.id' "$WORK/baseline.json"); do
      jqf --argjson id "$id" '.rulesets[]|select(.id==$id)' "$WORK/baseline.json" > "$WORK/old-rule.json"
      norm_rule "$WORK/old-rule.json" > "$WORK/original-body.json"
      request GET "repos/$REPO/rulesets/$id" '' "$WORK/current-rule.json"
      rule_body_file "$WORK/current-rule.json" "$WORK/current-body.json"
      if ! same "$WORK/current-body.json" "$WORK/original-body.json"; then
        exclude_main "$WORK/old-rule.json" "$branch" "$WORK/excluded.json"
        desired "$row" desired_quality_template "$WORK/quality.json"; desired "$row" desired_update_only "$WORK/updater.json"
        same "$WORK/current-body.json" "$WORK/excluded.json" || same "$WORK/current-body.json" "$WORK/quality.json" || same "$WORK/current-body.json" "$WORK/updater.json" || die "ruleset $id drift is not this operation's change" 5
        change PUT "repos/$REPO/rulesets/$id" "$WORK/original-body.json"
      fi
      verify_rule "$id" "$WORK/original-body.json"
    done
    for id in $(jqf -r '.[]' "$rowstate/created.json"); do
      request GET "repos/$REPO/rulesets/$id" '' "$WORK/delete-rule.json" yes
      [ "$API_STATUS" != 404 ] || continue
      norm_rule "$WORK/delete-rule.json" > "$WORK/delete-body.json"
      desired "$row" desired_quality_template "$WORK/quality.json"; desired "$row" desired_update_only "$WORK/updater.json"
      same "$WORK/delete-body.json" "$WORK/quality.json" || same "$WORK/delete-body.json" "$WORK/updater.json" || die "created ruleset $id has unrelated edits; refuse delete" 5
      change DELETE "repos/$REPO/rulesets/$id" ''
      request GET "repos/$REPO/rulesets/$id" '' "$WORK/deleted.json" yes
      [ "$API_STATUS" = 404 ] || die 'created ruleset deletion unconfirmed' 5
    done
    classic "$branch" "$WORK/restored-classic.json"
    # Compare policy bodies, not regenerated URLs/timestamps in the raw capture.
    jqf 'del(.raw)' "$WORK/old-classic.json" > "$WORK/old-policy.json"
    jqf 'del(.raw)' "$WORK/restored-classic.json" > "$WORK/new-policy.json"
    same "$WORK/old-policy.json" "$WORK/new-policy.json" || die 'restored classic policy/signature readback differs' 5
    request GET "repos/$REPO" '' "$WORK/restored-meta.json"
    jqf 'include "payloads"; settings' "$WORK/restored-meta.json" > "$WORK/restored-settings.json"
    jqf '.settings' "$WORK/baseline.json" > "$WORK/old-settings.json"
    same "$WORK/old-settings.json" "$WORK/restored-settings.json" || die 'repository settings drift; no unrelated setting is silently overwritten' 5
    rules "$WORK/post-restore-rules.json"
    jqf -S 'include "payloads"; [.rulesets[]|{id,source_type,body:ruleset}]|sort_by(.id)' "$WORK/baseline.json" > "$WORK/old-rules-policy.json"
    jqf -S 'include "payloads"; [.[]|{id,source_type,body:ruleset}]|sort_by(.id)' "$WORK/post-restore-rules.json" > "$WORK/restored-rules-policy.json"
    same "$WORK/old-rules-policy.json" "$WORK/restored-rules-policy.json" || die 'restored ruleset ids/policies differ from snapshot' 5
    say 'original rule IDs/scopes, classic protection and settings match'
    printf 'restored\n' | atomic "$rowstate/restored"; n=$((n+1))
  done
  PHASE=restore-permission REPO=zeroemployeeorg/zeocore
  baseline_row "$WORK/baseline.json"
  local role
  role=$(jqf -r '.matorclawson.permission.role_name // .matorclawson.permission.permission' "$WORK/baseline.json")
  permission_payload "$role" "$WORK/permission-body.json"
  request GET "repos/$REPO/collaborators/matorclawson/permission" '' "$WORK/permission.json"
  if [ "$(jqf -r '.role_name // .permission' "$WORK/permission.json")" != "$role" ]; then
    jqf -e '.role_name=="write" or .permission=="write" or .permission=="push"' "$WORK/permission.json" >/dev/null || die 'collaborator drift is unrelated; refuse restore' 5
    say "explicit operator restore returns matorclawson to snapshot role $role"
    change PUT "repos/$REPO/collaborators/matorclawson" "$WORK/permission-body.json"
  fi
  request GET "repos/$REPO/collaborators/matorclawson/permission" '' "$WORK/permission.json"
  [ "$(jqf -r '.role_name // .permission' "$WORK/permission.json")" = "$role" ] || die 'original collaborator permission readback failed' 5
  PHASE=complete; say 'restore verified; no original ruleset IDs recreated and no operator-only repository touched'
}
desired() {
  local row="$1" which="$2" out="$3"
  jqf --argjson app "$APPROVER_ID" --arg which "$which" '(.[$which])|walk(if .=="OPERATOR_APPROVER_APP_ID" then $app else . end)' "$row" > "$out"
  if jqf -e '.==null' "$out" >/dev/null; then
    [ "$which" = desired_update_only ] && [ "$(jqf -r .repo "$row")" = rodriveracom/zeomerger ] || die 'unexpected null policy input; do not invent a replacement'
    return
  fi
  jqf -e '.target=="branch" and .enforcement=="active" and (.rules|type=="array")' "$out" >/dev/null || die 'desired ruleset is invalid'
}
permission_payload() {
  local role="$1" out="$2" value
  case "$role" in admin|maintain|triage) value="$role";; write|push) value=push;; read|pull) value=pull;; *) die 'unsupported baseline collaborator role; operator must preserve custom/inherited grants' ;; esac
  jqf -n --arg v "$value" '{permission:$v}' > "$out"
}
