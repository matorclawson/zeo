#!/bin/bash
set -euo pipefail
base=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/peer-coordination-20261009T042209Z
/bin/bash "$base/qualify-manager-v1.sh" > "$base/manager-native.log" 2>&1
/bin/bash "$base/qualify-workflow-v2.sh" > "$base/workflow-native.log" 2>&1
printf '%s\n' 'Both exact source heads qualified; inspect saved logs.'
