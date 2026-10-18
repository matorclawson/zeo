#!/usr/bin/env bash
# eval-qual-v1.sh - re-grade the stored outputs of qualify-v24.sh run qual2 with a substring match: the checker prefixes each
# refusal with 'row N: ', which the first harness did not allow for. Same outputs, corrected assertion; nothing re-run.
set -uo pipefail
D=$1; ok=0; bad=0
while IFS='|' read -r case want; do
  rep="$D/out-$case/checks-zeo-rt.txt"
  if [ "$want" = PASS ]; then
    if grep -q '^## result: PASS' "$rep"; then echo "ok   $case: PASS"; ok=$((ok+1)); else echo "FAIL $case"; bad=$((bad+1)); fi
  else
    if grep -q '^## result: REFUSE' "$rep" && grep 'successor refused' "$rep" | grep -qF "$want"; then echo "ok   $case: REFUSE with '$want'"; ok=$((ok+1)); else echo "FAIL $case: $(grep 'successor refused' "$rep" | head -2 | tr '\n' ' ')"; bad=$((bad+1)); fi
  fi
done <<'CASES'
control|PASS
no-marker|no successor marker
header-wrong|header is not
row-line-not-failing|is not a failing line
row-duplicated|listed twice
row-sha-flipped|is not the original line
path-dotdot|unsafe repo path
path-absolute|unsafe repo path
path-directory|is not a regular tracked object
path-missing|is not a regular tracked object
path-other-file|does not hash to the row sha256
tracked-extra-field|tracked needs exactly 4 fields
unknown-kind|unknown row kind
blank-line|line number not numeric
incomplete-no-rows|incomplete
omitted-note-sha-wrong|note missing or does not hash
omitted-claim-wrong|claimed path is not the original
omitted-wrong-note|note does not name the original manifest
omitted-ruling-not-architect|lacks a 'from: architect'
omitted-ruling-sha-wrong|ruling missing or does not hash
omitted-as-tracked|tracked needs exactly 4 fields
omitted-missing-fields|omitted needs exactly 8 fields
CASES
echo "regraded: $ok ok, $bad FAIL"; [ $bad = 0 ]
