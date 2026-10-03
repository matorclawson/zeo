#!/bin/bash
# Assemble review text only from the committed, private SOW-09 evidence.
# No operative script is executed and no key or authentication store is read.
set -eu
umask 077
HERE=$(cd "$(dirname "$0")" && pwd)
RECORDS=/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
E=$RECORDS/projects/pomar/evidence/pomar/POMAR-SOW-09
D=$HERE/council-submission-v1
mkdir -m 700 "$D"
head=$(git -C "$RECORDS" rev-parse HEAD)
artifact() {
    local path=$1 lang=${2:-text} sum bytes
    sum=$(shasum -a 256 "$path"); sum=${sum%% *}
    bytes=$(wc -c < "$path" | tr -d ' ')
    printf '\n### File: %s (%s bytes; SHA-256 %s)\n\n````%s\n' "${path##*/}" "$bytes" "$sum" "$lang"
    cat "$path"
    printf '\n````\n'
}
intro() {
    printf '# Pomar council correction packet — part %s/7\n\n' "$1"
    printf 'Response to #764 comment 5969669866. New draft bytes from local records commit `%s`. No host execution or clearance. Target remains `72f4b4fe`; order remains review → corrected upgrade → CI-1 v5 → corrected CI-4 → publication.\n' "$head"
}
{
    intro 1
    printf '\nFull corrected upgrade draft. Focused predecessor diff is part 4; synthetic failures and whole-path checks are parts 5–7.\n'
    artifact "$E/opP-v12.sh" bash
} > "$D/01-upgrade.md"
{
    intro 2
    printf '\nCI-4 must keep these three files together. The adapter uses the exact cleared CI-1 v5 baseline without executing creation code. CI-1 is unchanged and remains ZEO-RT-owned; its successful-upgrade and actual host-probe prerequisites remain.\n'
    artifact "$E/opCI4-v5.sh" bash
    artifact "$E/ci1-v5-readonly.sh" bash
    artifact "$E/zci1-account-v5.sh" bash
} > "$D/02-ci4-baseline.md"
{
    intro 3
    printf '\nGateway public-file correction and durable, serialized inbox client. No key generation, pin, session or wake-up is activated by this submission.\n'
    artifact "$E/opGK-v3.sh" bash
    artifact "$E/pomar-inbox-v2" bash
} > "$D/03-gateway.md"
{
    intro 4
    cat "$E/REVIEW-20261003.md"
    artifact "$E/operative-SHA256SUMS"
    for name in opP-v11-to-v12.diff opCI4-v4-to-v5.diff opGK-v2-to-v3.diff pomar-inbox-v1-to-v2.diff; do artifact "$E/$name" diff; done
} > "$D/04-focused-diffs.md"
{
    intro 5
    printf '\nFull focused test sources. Actual draft functions/clients are exercised with synthetic data and stubbed host/account/SSH/process tools. Corrected: 84 passes. The same cases detect 51 failures across the reviewed predecessor drafts.\n'
    for name in upgrade-failure-tests.sh ci4-baseline-tests.sh inbox-failure-tests.sh gateway-public-tests.sh; do artifact "$E/$name" bash; done
} > "$D/05-failure-tests.md"
{
    intro 6
    printf '\nFull broader upgrade regression harness and completed receipt: 81 passes, zero failures. This manages only its own synthetic listener/sleep children and private fixture files. No real service or account is changed.\n'
    artifact "$E/upgrade-integration-tests-v12.sh" bash
    artifact "$E/upgrade-integration-tests-v2.out"
} > "$D/06-upgrade-regression.md"
{
    intro 7
    printf '\nCompleted receipts and the additions-only SOW-09. All 165 corrected cases pass; predecessor failures are expected controls. Initial harness failures remain preserved locally and explained below. SOW self-lint passed inside the owned development guest.\n'
    artifact "$E/TEST-RESULTS-20261003.txt"
    artifact "$RECORDS/projects/pomar/sow/pomar/POMAR-SOW-09-council-review-corrections.md" markdown
    for name in upgrade-failure-tests-v2.out ci4-baseline-tests-v1.out inbox-failure-tests-v2.out gateway-public-tests-v2.out upgrade-failure-tests-against-v11.out ci4-baseline-tests-against-v4.out inbox-failure-tests-against-v1.out gateway-public-tests-against-v2-run2.out syntax-v1.out sow09-lint-output.log sow09-lint-result.json sow09-lint-pins.json ownership-after.txt development-capacity-after.json development-orphans-after.json permanent-capacity-readonly.json; do artifact "$E/$name"; done
    printf '\nPlease review the exact corrected bytes and failure evidence. CI-1 v5 source is already cleared; the other revised drafts remain held pending your substantive review. No product/forecast change is requested.\n'
} > "$D/07-results-and-sow.md"
for file in "$D/"*.md; do
    [ "$(wc -c < "$file")" -le 65000 ] || { echo "review text too large: $file"; exit 1; }
    printf '%s %s bytes\n' "${file##*/}" "$(wc -c < "$file" | tr -d ' ')"
done
