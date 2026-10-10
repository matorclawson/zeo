#!/bin/bash
set -u
umask 077
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-coordination-20261009T042209Z
/opt/homebrew/bin/python3 -I /Users/Shared/zeo-rt-cold-owner-3158a52b-20261009-v5/owner-cold-start-v3.py run /Users/rodbot/zeo/rt-operational-messaging-20261007/candidates/readonly-3158a52b-20261009-v1/current-owner-release.json > "$base/rt-owner-run.log" 2>&1
result=$?
/usr/bin/python3 - "$result" "$base/rt-owner-completion.json" <<'PY'
import datetime,json,sys
with open(sys.argv[2],'x') as f:json.dump({'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'exit':int(sys.argv[1]),'automatic_retry':False},f);f.write('\n')
PY
exit "$result"
