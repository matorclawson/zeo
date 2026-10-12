#!/bin/bash
# Execute only in the isolated worker. No live gh, network or credentials.
set -euo pipefail
umask 077
PACKET=$(cd -- "$(dirname -- "$0")" && pwd -P)
: "${FIXTURE_GH:?the pinned worker-built offline transport}"
: "${ZEO_RULES_JQ_BIN:?the pinned installed jq}"
export ZEO_RULES_GH_BIN="$FIXTURE_GH"
export ZEO_RULES_TIMEOUT_BIN="$PACKET/fixture-deadline.sh"
root=$(mktemp -d "${TMPDIR:-/tmp}/ruleset-fixtures.XXXXXXXX")
export FAKE_RULES_STATE="$root/server.json"
sha() { /usr/bin/shasum -a256 "$1" | /usr/bin/awk '{print $1}'; }
jqv() { "$ZEO_RULES_JQ_BIN" "$@"; }
writes() { jqv '[.Calls[]|select(.Method!="GET")]|length' "$FAKE_RULES_STATE"; }
run() { /bin/bash "$PACKET/$1-7a.sh" --fixture-tool-overrides --snapshot "$root/snapshot.json" --operator-login operator-fixture "${@:2}"; }
expect_failure() { local rc=0; "$@" > "$root/refused.log" 2>&1 || rc=$?; [ "$rc" != 0 ] || { echo 'expected refusal did not occur' >&2; exit 1; }; }
seed() { "$FIXTURE_GH" seed "$FAKE_RULES_STATE" "$PACKET/manifest.7a.json"; }
apply() { run apply --snapshot-sha256 "$snapsha" --approver-app-id 777777 --proof-repo rodriveracom/zeoconnect --proof-pr 1 --proof-merge-sha aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa; }
restore() { run restore --snapshot-sha256 "$snapsha"; }
seed
run snapshot > "$root/snapshot.log"
snapsha=$(sha "$root/snapshot.json")
initial_calls=$(jqv '.Calls|length' "$FAKE_RULES_STATE")
run snapshot >> "$root/snapshot.log"
[ "$(sha "$root/snapshot.json")" = "$snapsha" ]
[ "$(jqv '.Calls|length' "$FAKE_RULES_STATE")" = "$initial_calls" ]
[ "$(writes)" = 0 ]
echo 'PASS snapshot twice preserves original, captures19 and performs0writes'
expect_failure /bin/bash "$PACKET/snapshot-7a.sh" --snapshot "$root/other.json" --operator-login operator-fixture
/usr/bin/grep -q 'tool overrides require explicit' "$root/refused.log"
[ "$(writes)" = 0 ]
echo 'PASS silent tool overrides refuse before API effects'
expect_failure /bin/bash "$PACKET/snapshot-7a.sh" --fixture-tool-overrides --snapshot "$root/other.json" --operator-login matorclawson
/usr/bin/grep -q 'not the administrative operator' "$root/refused.log"
[ "$(writes)" = 0 ]
echo 'PASS downgraded actor cannot impersonate administrative operator'
jqv '.ApproverID=888888' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
expect_failure apply
/usr/bin/grep -q 'not apps/mator-approver' "$root/refused.log"
[ "$(writes)" = 0 ]
expect_failure restore
/usr/bin/grep -q 'approver.id' "$root/refused.log"
[ "$(writes)" = 0 ]
jqv '.ApproverID=777777' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
echo 'PASS wrong App and missing restore binding give named refusal with0writes'
expect_failure run apply --snapshot-sha256 "$snapsha" --approver-app-id 777777 --proof-repo rodriveracom/zeo-operator --proof-pr 1 --proof-merge-sha aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
[ "$(writes)" = 0 ]
echo 'PASS operator-only repository/proof rejection performs0writes'
apply > "$root/apply.log"
/usr/bin/grep -q 'PRIOR MAIN POLICY BEING REPLACED' "$root/apply.log"
/usr/bin/grep -q '"signatures":true' "$root/apply.log"
/usr/bin/grep -q '"enforce_admins":true' "$root/apply.log"
echo 'PASS previous non-CI/classic policy and signature changes are surfaced'
jqv -e '[.Calls[]|select(.Method!="GET")][0] | .Method=="PUT" and .Path=="repos/zeroemployeeorg/zeocore/collaborators/matorclawson" and .Payload.permission=="push"' "$FAKE_RULES_STATE" >/dev/null
jqv -e '.Role=="write" and ([.Repos|to_entries[]|select(.key!="rodriveracom/zeomerger")|.value.Rules|length]|all(.==3)) and (.Repos["rodriveracom/zeomerger"].Rules|length)==2 and ([.Repos[].Protection]|all(.==null))' "$FAKE_RULES_STATE" >/dev/null
jqv -e '[.Calls[].Path|select(contains("zeo-operator"))]|length==0' "$FAKE_RULES_STATE" >/dev/null
first_writes=$(writes)
apply > "$root/apply-twice.log"
[ "$(writes)" = "$first_writes" ]
echo 'PASS apply twice, downgrade first,19 readbacks, no duplicate creates or operator-repo calls'
jqv '(.Repos["rodriveracom/zeoconnect"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters.require_extra_approval_for_unattributed_changes)=false' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
expect_failure apply
[ "$(writes)" = "$first_writes" ]
jqv '(.Repos["rodriveracom/zeoconnect"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters.require_extra_approval_for_unattributed_changes)=true' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
echo 'PASS only omitted observed defaults normalize; actual changed approval parameter is drift'
jqv -e '.Repos["zeroemployeeorg/pomar"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters.dismissal_restriction|.enabled==false and .allowed_actors==[]' "$FAKE_RULES_STATE" >/dev/null
jqv -e '.Repos["rodriveracom/zeoconnect"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters|has("dismissal_restriction")|not' "$FAKE_RULES_STATE" >/dev/null
echo 'PASS org server supplies its observed empty restriction; user server omits it'
jqv '(.Repos["zeroemployeeorg/pomar"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters.dismissal_restriction.enabled)=true' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
expect_failure apply
[ "$(writes)" = "$first_writes" ]
jqv '(.Repos["zeroemployeeorg/pomar"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters.dismissal_restriction.enabled)=false' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
echo 'PASS explicit enabled org dismissal restriction refuses with0newwrites'
jqv '(.Repos["zeroemployeeorg/pomar"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters.dismissal_restriction.allowed_actors)=[{actor_id:999,actor_type:"Team"}]' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
expect_failure apply
[ "$(writes)" = "$first_writes" ]
jqv '(.Repos["zeroemployeeorg/pomar"].Rules[]|select(.name=="Zeo gold main quality").rules[]|select(.type=="pull_request").parameters.dismissal_restriction.allowed_actors)=[]' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
echo 'PASS explicit nonempty org allowed-actors restriction refuses with0newwrites'
restore > "$root/restore.log"
restored_writes=$(writes)
restore > "$root/restore-twice.log"
[ "$(writes)" = "$restored_writes" ]
jqv -e '.Role=="admin" and ([.Repos[].Rules|length]|all(.==1)) and ([.Repos[].Protection]|all(.!=null)) and ([.Repos[].Signatures]|all(.==true))' "$FAKE_RULES_STATE" >/dev/null
jqv -e '[.Repos[].Rules[]|.conditions.ref_name.exclude]|all(.==[])' "$FAKE_RULES_STATE" >/dev/null
echo 'PASS restore twice preserves original IDs/scopes/CI/signatures and snapshot collaborator role'
expect_failure apply
[ "$(writes)" = "$restored_writes" ]
echo 'PASS a restored transaction cannot be silently reapplied'
failure_root=$(mktemp -d "${TMPDIR:-/tmp}/ruleset-failure.XXXXXXXX")
root="$failure_root"; export FAKE_RULES_STATE="$root/server.json"
seed; run snapshot > "$root/snapshot.log"; snapsha=$(sha "$root/snapshot.json")
jqv '.Fail="POST repos/rodriveracom/zeoconnect/rulesets"' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
expect_failure apply
failed_writes=$(writes)
[ "$failed_writes" = 2 ]
expect_failure apply
[ "$(writes)" = "$failed_writes" ]
jqv -e '[.Calls[]|select(.Method!="GET" and (.Path|contains("rodriveracom/zeonewsroom")))]|length==0' "$FAKE_RULES_STATE" >/dev/null
echo 'PASS first failure stops later repos; uncertain POST is not repeated'
restore > "$root/restore-partial.log"
jqv -e '.Role=="admin" and ([.Repos[].Rules|length]|all(.==1))' "$FAKE_RULES_STATE" >/dev/null
echo 'PASS known partial transaction restores its snapshot'
missing_root=$(mktemp -d "${TMPDIR:-/tmp}/ruleset-unknown.XXXXXXXX")
root="$missing_root"; export FAKE_RULES_STATE="$root/server.json"
seed
jqv 'del(.Repos["rodriveracom/zeoconnect"].Rules["1000"].bypass_actors)' "$FAKE_RULES_STATE" > "$root/next.json"; mv "$root/next.json" "$FAKE_RULES_STATE"
expect_failure run snapshot
[ "$(writes)" = 0 ] && [ ! -e "$root/snapshot.json" ]
echo 'PASS missing bypass metadata refuses an incomplete snapshot with0writes'
printf 'fixture_root=%s\n' "$root"
