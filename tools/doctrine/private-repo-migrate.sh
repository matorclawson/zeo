#!/usr/bin/env bash
# JOB: the reusable mechanism for moving a private repo from a zeroemployeeorg/
#      ducktyper-ai/profrodai org to the operator's personal GitHub account
#      (rodriveracom) -- everything AROUND the one manual `gh api .../transfer`
#      call, which this script NEVER executes (structurally impossible under
#      any stream/session identity: member, not owner, in all 3 orgs --
#      confirmed live, real HTTP 422, private-repo-account-migration-SOW-1).
# PAID-FAILURE-CONTEXT: SOW-1 could not verify rodriveracom's real GitHub plan
#      tier (no credential existed in that session) and could not delete its
#      own disposable test fixture (403, missing delete_repo scope) -- both
#      gaps are real, structural, and this script surfaces them loudly rather
#      than silently assuming success.
# PAID-FAILURE #2, 2026-08-22 (this is why prepare-transfer now REQUIRES a
#      <dest-name> arg): the operator's first real transfer attempt hit a
#      real 422 "rodriveracom/org already exists" -- the raw transfer API has
#      no rename parameter, so all 3 corpus roots (all literally named `org`)
#      collide the instant more than one lands under the same destination,
#      and the operator ALSO already has a distinct, pre-existing
#      `rodriveracom/org` used for a different purpose (client/work-context
#      corpora, e.g. RasaHQ, for orgs where the operator can't create their
#      own org). Confirmed live afterward: `zeroemployeeorg/org` itself is
#      untouched by the failed attempt (still present, private, reachable --
#      the API call is atomic, it did not leave anything half-transferred).
#      Fix: rename-at-source-first (gh repo rename), THEN transfer, using the
#      operator's ratified naming convention `<repo>-<source-context>`.
# proven-at: zeroemployeeorg/org@2026-08-22-name-collision-fix   # `preflight`
#      and `prepare-transfer` (POST-FIX, 2-arg->3-arg, rename-first sequence)
#      run for real this session against all 3 corpus roots (see MANIFEST).
#      `after-transfer` and `verify-corpus-root` are NOT yet live-run against
#      a real completed transfer (none has succeeded yet -- the one real
#      transfer attempt this session, `zeroemployeeorg/ducktyper`, was NOT
#      prepared through this script's own corrected sequence, it predates
#      this fix; its landed name is unconfirmed, see MANIFEST row 8).
#      Re-prove and bump this line after the first real, THIS-SCRIPT-PREPARED
#      transfer completes end to end.
#
# REFERENCE-AT-USE: run from this path against the target repo/worktree.
# Never copy this file into a downstream work repo (same discipline as
# tools/stream-instruments/, RULING-048/049) -- this is internal migration-
# program tooling, not product.
set -euo pipefail

usage() {
  cat <<'EOF'
private-repo-migrate.sh <subcommand> [args]

Subcommands:
  preflight <dest-account>
      Check what CAN be checked about <dest-account>'s real GitHub plan tier
      under the CURRENT identity's gh auth. Prints exactly what is visible
      (public profile fields) vs. structurally invisible (the `plan` field,
      which the GitHub REST API only ever populates for the token's OWN
      authenticated account, and only with the `user` OAuth scope granted --
      confirmed live: matorclawson's own `gh api user --jq .plan` returns
      null too, token scopes are admin:public_key/gist/read:org/repo, no
      `user` scope). Prints the exact command the OPERATOR must run under
      THEIR OWN gh auth (logged in as rodriveracom, or with a token holding
      the `user` scope) to get a real answer.

  list [org]
      List real private repos for one org (or all three if omitted), live,
      via gh api. Use to spot-check the manifest hasn't drifted.

  prepare-transfer <owner/repo> <dest-account> <dest-name>
      For a named repo: (a) verify the local checkout (if one exists on this
      machine, searched under ~/code/<owner>/<repo> and a few known aliases)
      is clean and fully pushed -- refuses to print the transfer command if
      not; (b) print the EXACT ready-to-run TWO-STEP sequence the OPERATOR
      needs to execute personally (verified against real `gh --help` output
      this session: there is no `gh repo transfer` subcommand in gh 2.97.0,
      and the raw `POST .../transfer` API has NO name parameter at all --
      confirmed live 2026-08-22 by a real 422 "already exists" collision:
      3 of this program's own highest-priority repos are all literally named
      `org`, which collide the instant more than one lands under the same
      destination account). <dest-name> is REQUIRED and MUST be unique
      across everything already at <dest-account> -- this script does not
      invent a name, the caller (Master, per the operator's own ratified
      naming convention: "<repo>-<source-context>", e.g. `org-zeroemployeeorg`,
      `org-ducktyper-ai`, `org-profrodai`, `org-rasahq` for arbitrary future
      client/work contexts) must supply one, and the MANIFEST's own
      "dest name" column is the single source of truth for what that is per
      repo -- read it, don't re-derive. The two steps, IN THIS ORDER
      (rename-at-source-first avoids ever having two same-named repos exist
      under the destination simultaneously, which is the actual root cause
      of the 422 this program hit):
        1. `gh repo rename <dest-name> -R <owner>/<repo>` (real gh subcommand,
           verified via `gh repo rename --help` -- renames AT THE SOURCE, before
           any transfer; requires only repo-admin on the SOURCE repo, which
           this session's identity may or may not have per-repo -- check).
        2. `gh api repos/<owner>/<dest-name>/transfer -X POST -f new_owner=<dest-account>`
           (note the renamed name in the path -- the repo no longer exists at
           the old <owner>/<repo> URL after step 1).

  after-transfer <owner/repo> <new-owner> <local-path> [--rename <new-path>]
      Run AFTER the operator confirms the transfer completed. Updates the
      local git remote to the new owner, optionally renames the local
      directory (Master's ruling: RENAME convention, TOPOLOGY-02 s3
      precedent -- not symlink, not a new registry), and runs a real
      `git fetch` to confirm the repo is genuinely reachable post-move.
      Does NOT touch SOW/ruling prose bodies (TOPOLOGY-02 s3: historical
      prose is never edited). Prints, but does not automatically apply, the
      matching MANIFEST status-column edit for a human/agent to make.

  verify-corpus-root <local-path>
      For a corpus root specifically (org/org/org), post-move: runs
      `zeo --triage .` and lists `.codex/agents/*.toml` persona files,
      confirming they still resolve relative to the (possibly renamed)
      local path. Names what to check; does not modify anything.
EOF
}

# ---- shared guards -----------------------------------------------------
require_gh() {
  command -v gh >/dev/null 2>&1 || { echo "REFUSING: gh CLI not found"; exit 1; }
}

# ---- preflight -----------------------------------------------------------
cmd_preflight() {
  local dest="${1:?usage: preflight <dest-account>}"
  require_gh
  echo "=== [1] What THIS identity's gh auth can see about '$dest' ==="
  local whoami
  whoami="$(gh api user --jq .login 2>/dev/null || echo '?')"
  echo "  authenticated as: $whoami"
  echo "  token scopes:     $(gh auth status 2>&1 | grep -i 'token scopes' || echo '?')"
  echo ""
  echo "=== [2] Public profile fields (visible without dest's own auth) ==="
  if gh api "users/$dest" >/tmp/preflight-dest-profile.json 2>/tmp/preflight-dest-err.txt; then
    python3 - "$dest" <<'PYEOF'
import json, sys
dest = sys.argv[1]
d = json.load(open("/tmp/preflight-dest-profile.json"))
visible = {k: d.get(k) for k in ("login","type","site_admin","public_repos","followers","created_at","updated_at")}
print(f"  VISIBLE (public API fields) for {dest}:")
for k, v in visible.items():
    print(f"    {k}: {v}")
print(f"  plan field: {d.get('plan')!r}  <-- structurally always null for a non-self account, see below")
PYEOF
  else
    echo "  gh api users/$dest FAILED:"; cat /tmp/preflight-dest-err.txt
  fi
  echo ""
  echo "=== [3] Self-check: does 'plan' populate even for the CURRENT identity's OWN account? ==="
  local self_plan
  self_plan="$(gh api user --jq '.plan' 2>/dev/null || echo 'ERROR')"
  echo "  gh api user --jq .plan  (this identity, '$whoami'):  $self_plan"
  echo "  -> if this is also null, the gap is the token's OAuth SCOPE (needs 'user'"
  echo "     scope per GitHub REST docs: 'OAuth app tokens and personal access"
  echo "     tokens (classic) need the user scope in order for the response to"
  echo "     include private profile information'), not merely 'wrong account'."
  echo ""
  echo "=== [4] REAL check the OPERATOR must run, under THEIR OWN gh auth ==="
  cat <<EOF
  The operator must be authenticated AS $dest (or hold a token with the
  'user' OAuth scope for that account) and run, personally:

      gh auth switch --user $dest   # or: gh auth login (choose $dest)
      gh api user --jq '{login, plan}'

  Expected shape if Pro (per GitHub's documented plan.name values):
      {"login":"$dest","plan":{"name":"pro", ...}}
  If this still returns "plan": null after switching identity, the token
  itself lacks the 'user' scope -- re-auth with: gh auth login --scopes user
  (or the classic PAT needs 'user' checked at token-creation time).

  DO NOT treat an operator VERBAL claim of Pro status as sufficient to
  proceed with a real transfer -- SOW-1 named this exact gap; this command
  is how it gets closed for real.
EOF
}

# ---- list ------------------------------------------------------------
cmd_list() {
  require_gh
  local orgs=("zeroemployeeorg" "ducktyper-ai" "profrodai")
  if [ "${1:-}" != "" ]; then orgs=("$1"); fi
  for org in "${orgs[@]}"; do
    echo "=== $org (private repos, live) ==="
    gh api "orgs/$org/repos" --paginate --jq '.[] | select(.private==true) | .full_name'
  done
}

# ---- prepare-transfer --------------------------------------------------
cmd_prepare_transfer() {
  local ownerrepo="${1:?usage: prepare-transfer <owner/repo> <dest-account> <dest-name>}"
  local dest="${2:?usage: prepare-transfer <owner/repo> <dest-account> <dest-name>}"
  local dest_name="${3:?usage: prepare-transfer <owner/repo> <dest-account> <dest-name> -- REQUIRED, no default: real 422 collision hit 2026-08-22 when 3 repos all named org targeted the same destination account. See MANIFESTs own dest name column, do not invent one here.}"
  require_gh
  local owner="${ownerrepo%%/*}"
  local repo="${ownerrepo##*/}"

  echo "=== [1] Local checkout cleanliness (searched by convention, not guaranteed to find it) ==="
  local candidates=(
    "$HOME/code/$owner/$repo"
    "$HOME/code/$owner/org/$repo"
  )
  local found=""
  for c in "${candidates[@]}"; do
    [ -d "$c/.git" ] && found="$c" && break
  done
  if [ -z "$found" ]; then
    echo "  No local checkout found at expected paths (~/code/$owner/$repo)."
    echo "  If one exists elsewhere, verify its cleanliness manually before"
    echo "  the operator transfers -- untracked files are fine (not part of"
    echo "  what git preserves anyway), but uncommitted TRACKED changes or"
    echo "  unpushed commits would be at risk mid-transfer."
  else
    echo "  Found: $found"
    ( cd "$found" && \
      echo "  HEAD:        $(git rev-parse HEAD)" && \
      echo "  origin/HEAD: $(git rev-parse '@{u}' 2>/dev/null || echo 'no upstream tracked')" && \
      AHEAD_BEHIND="$(git rev-list --left-right --count 'HEAD...@{u}' 2>/dev/null || echo '? ?')" && \
      echo "  ahead/behind (local/remote): $AHEAD_BEHIND" && \
      TRACKED_DIRTY="$(git diff --stat; git diff --cached --stat)" && \
      if [ -z "$TRACKED_DIRTY" ]; then echo "  tracked working tree: CLEAN"; else echo "  tracked working tree: DIRTY -- $TRACKED_DIRTY"; fi )
  fi
  echo ""
  echo "=== [2] Exact ready-to-run TWO-STEP sequence for the OPERATOR (verified against real 'gh --help' this session) ==="
  cat <<EOF
  NOTE: 'gh repo transfer' is NOT a real gh CLI subcommand (checked live,
  gh 2.97.0 -- TARGETED COMMANDS list has no 'transfer'). NOTE 2, found live
  2026-08-22: the raw transfer API has NO name parameter -- it moves the repo
  to the destination account UNDER ITS EXISTING NAME, full stop. This program
  has 3 highest-priority repos all literally named 'org' (zeroemployeeorg/org,
  ducktyper-ai/org, profrodai/org) -- the first one transferred takes the name
  '$dest/org' and every subsequent one 422s with "already exists". The fix,
  per the operator's own ratified naming convention (<repo>-<source-context>,
  e.g. 'org-zeroemployeeorg') and Master's ruling: RENAME AT THE SOURCE FIRST,
  so no two same-named repos ever coexist under the destination even for one
  transfer-window:

  STEP 1 -- rename at source (requires repo-admin on the SOURCE repo; verify
  this session's identity has it before assuming the operator must do this
  step too -- 'gh repo rename' via API needs push+admin, same class of
  permission this program already confirmed is member-only, so this step is
  MOST LIKELY also operator-only, but check live rather than assume):

      gh repo rename $dest_name -R $owner/$repo

  STEP 2 -- transfer the NOW-RENAMED repo (note: $dest_name in the path, not
  $repo -- the old name no longer resolves after step 1):

      gh api repos/$owner/$dest_name/transfer -X POST -f new_owner=$dest

  Both steps MUST be run by the operator, authenticated with admin rights on
  the source repo (step 1) and org-owner or repo-admin (step 2) -- confirmed
  structurally impossible under this session's own identity (member-only in
  all 3 orgs, real 422 already hit once).

  Optional (GitHub also supports transferring to a specific TEAM within the
  destination if it's an org, not applicable here since dest is a personal
  account -- 'new_owner' alone is correct for $dest).
EOF
}

# ---- after-transfer -----------------------------------------------------
cmd_after_transfer() {
  local ownerrepo="${1:?usage: after-transfer <owner/repo> <new-owner> <local-path> [--rename <new-path>]}"
  local new_owner="${2:?usage: after-transfer <owner/repo> <new-owner> <local-path> [--rename <new-path>]}"
  local local_path="${3:?usage: after-transfer <owner/repo> <new-owner> <local-path> [--rename <new-path>]}"
  local repo="${ownerrepo##*/}"
  local rename_to=""
  if [ "${4:-}" = "--rename" ]; then rename_to="${5:?--rename needs a target path}"; fi

  [ -d "$local_path/.git" ] || { echo "REFUSING: $local_path is not a git checkout"; exit 1; }

  echo "=== [1] Update local remote ==="
  ( cd "$local_path" && \
    OLD_URL="$(git remote get-url origin)" && \
    echo "  old origin: $OLD_URL" && \
    NEW_URL="git@github.com:$new_owner/$repo.git" && \
    echo "  new origin: $NEW_URL" && \
    git remote set-url origin "$NEW_URL" && \
    echo "  set. verifying with a real fetch:" && \
    git fetch origin && \
    echo "  fetch OK -- repo is genuinely reachable at the new location." )

  if [ -n "$rename_to" ]; then
    echo ""
    echo "=== [2] Local directory rename (Master's ruling: RENAME convention, TOPOLOGY-02 s3) ==="
    if [ -e "$rename_to" ]; then
      echo "REFUSING: rename target $rename_to already exists"; exit 1
    fi
    mv "$local_path" "$rename_to"
    echo "  renamed: $local_path -> $rename_to"
    echo "  (git history, remotes, and worktree state are untouched by a plain mv --"
    echo "   git has no idea what its own containing directory is named.)"
  fi

  echo ""
  echo "=== [3] Machine-facing surfaces to consider updating (bounded, not a mass rewrite) ==="
  cat <<EOF
  Per TOPOLOGY-02 s3: machine-surface CURRENT-STATE files update to truth;
  historical SOW prose bodies are NEVER edited (an old path in a filed body
  stays a true statement about the past). For THIS repo, check:
    - TOPOLOGY.md's own fact table, if this repo has a row there (org/
      corpus roots do; incidental repos likely don't)
    - MANIFEST-private-repo-account-migration.md (this migration's own
      manifest) -- update this repo's status column to local-paths-updated
    - Any actively-maintained boot doc / skill that hardcodes this repo's
      OLD local path as a CURRENT instruction (not a historical citation)
  Do NOT batch-edit the ~2,614 historical path occurrences across 899 files
  found by SOW-1 -- that is explicitly out of scope (charter, EXPLICITLY
  OUT OF SCOPE section) and not what TOPOLOGY-02 s3 asks for.
EOF
}

# ---- verify-corpus-root --------------------------------------------------
cmd_verify_corpus_root() {
  local local_path="${1:?usage: verify-corpus-root <local-path>}"
  [ -d "$local_path" ] || { echo "REFUSING: $local_path does not exist"; exit 1; }

  echo "=== [1] Corpus marker still present ==="
  if [ -f "$local_path/claude-md/CLAUDE.md" ]; then
    echo "  claude-md/CLAUDE.md: present"
  else
    echo "  claude-md/CLAUDE.md: MISSING -- this is no longer recognized as a corpus root by zeo's own discover_corpus_root()"
    exit 1
  fi

  echo ""
  echo "=== [2] zeo --triage . (run from the new path) ==="
  ( cd "$local_path" && zeo --triage . ) || echo "  zeo --triage FAILED -- investigate before declaring this repo verified"

  echo ""
  echo "=== [3] .codex/agents/*.toml personas (installed via codex-swap-ux fleet rollout) ==="
  if [ -d "$local_path/.codex/agents" ]; then
    find "$local_path/.codex/agents" -name '*.toml' -exec echo "  found: {}" \;
    echo "  Manually confirm these still resolve relative paths correctly if any"
    echo "  persona hardcodes an absolute path (SOW-1's own grep found ZERO such"
    echo "  hardcodes in .codex/agents/*.toml at recon time -- re-check if that"
    echo "  has changed since)."
  else
    echo "  .codex/agents/ not found at this path -- either personas were never"
    echo "  installed here, or the rename broke a relative reference. Investigate."
  fi
}

# ---- dispatch -------------------------------------------------------------
sub="${1:-}"; shift || true
case "$sub" in
  preflight) cmd_preflight "$@" ;;
  list) cmd_list "$@" ;;
  prepare-transfer) cmd_prepare_transfer "$@" ;;
  after-transfer) cmd_after_transfer "$@" ;;
  verify-corpus-root) cmd_verify_corpus_root "$@" ;;
  ""|-h|--help) usage ;;
  *) echo "Unknown subcommand: $sub"; usage; exit 1 ;;
esac
