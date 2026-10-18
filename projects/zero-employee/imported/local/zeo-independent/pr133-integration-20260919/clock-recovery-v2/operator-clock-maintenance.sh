#!/bin/bash
# Running this script is the Operator's bounded zeoci clock-maintenance act.
# Keep other shared CI submissions paused for this operation. This script checks
# observed workloads; it cannot fence unrelated direct infrastructure clients.
set -Eeuo pipefail
umask 077
P=/Users/rodbot/.local/share/zeo-independent/pr133-integration-20260919/clock-recovery-v2
C=/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima
stage=preflight
trap 'rc=$?; echo "STOPPED at $stage, exit=$rc. Retain $RUN; do not rerun or retry the gate before reconciliation." >&2' ERR
RUN=$(mktemp -d "$P/maintenance.XXXXXX")
exec > >(tee "$RUN/transcript.log") 2>&1
printf '55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf  %s\n' "$C" | shasum -a 256 -c -
shasum -a 256 -c "$P/prepared.sha256"
echo "Evidence: $RUN"
unset GH_TOKEN GITHUB_TOKEN GH_HOST
export GH_CONFIG_DIR=/Users/rodbot/.config/gh-matorclawson
/opt/homebrew/bin/gh api user --jq '{login:.login,id:.id}' > "$RUN/identity.json"
jq -e '.login=="matorclawson" and .id==261499607' "$RUN/identity.json" >/dev/null
/opt/homebrew/bin/gh api repos/rodriveracom/zero-employee/git/ref/heads/main > "$RUN/main.json"
/opt/homebrew/bin/gh pr view 133 --repo rodriveracom/zero-employee --json state,isDraft,headRefOid,headRefName > "$RUN/pr133.json"
/opt/homebrew/bin/gh api repos/rodriveracom/zero-employee/rules/branches/main > "$RUN/effective-rules.json"
# Persist a one-shot dispatch claim. A failure after this point needs readback,
# not deletion of the claim followed by replay.
mkdir "$P/change-dispatch-claim"
printf '%s\n' "$RUN" > "$P/change-dispatch-claim/records"
stage=guest-clock-permission-change
echo 'Removing CAP_SYS_TIME from lima-guestagent only; restarting that service.'
/usr/bin/perl -e 'alarm 60; exec @ARGV' "$C" ssh --profile zeoci -- sudo -n sh -s < "$P/guest-change.sh" | tee "$RUN/change.log"
stage=clock-stability-observation
echo 'Sampling realtime and monotonic clocks for 15 minutes; progress every 30 seconds.'
/usr/bin/perl -e 'alarm 990; exec @ARGV' "$C" ssh --profile zeoci -- python3 - < "$P/trace.py" | tee "$RUN/trace.jsonl"
stage=readback
/usr/bin/perl -e 'alarm 30; exec @ARGV' "$C" ssh --profile zeoci -- sh -c 'set -eu; systemctl is-active lima-guestagent systemd-timesyncd docker; timedatectl timesync-status; docker ps --format "{{.ID}} {{.Names}} {{.Status}}"; sudo journalctl -u lima-guestagent -n 8 --no-pager' | tee "$RUN/readback.txt"
python3 - "$RUN" <<'VALIDATE_TRACE'
import json,pathlib,sys
p=pathlib.Path(sys.argv[1]); records=[json.loads(x) for x in (p/'trace.jsonl').read_text().splitlines()]
done=[x for x in records if x.get('kind')=='complete']
assert len(done)==1 and done[0]['elapsed_seconds']>=900, 'Incomplete trace'
assert done[0]['realtime_regressions']==0, 'Realtime regressions remain'
assert done[0]['monotonic_regressions']==0, 'Monotonic regressions observed'
(p/'stability-summary.json').write_text(json.dumps(done[0],indent=2)+'\n')
print('STABILITY_WINDOW_PASSED; no gate or publication dispatched. Records:',p)
VALIDATE_TRACE
