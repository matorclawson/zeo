# gh-ledger-v16: first real use of the ready action (zeo-ledger, 2026-10-18)

sow: ZEO-LEDGER-SOW-2. The council cleared gh-ledger-v16.sh at sha256 03601056d3b895bf676adb6148f205e9cdca5395da58aedaa171aeec2bea774c (zc-ghledger-v16-0360-v1) and asked that the first real use be read back and recorded. The Architect ordered the install (ans_ff2c3168f45d00ee).

Uses, from the wrapper call log (gh-ledger-calls.tsv), UTC:
- 15:44:23Z `ready 905`: REFUSED, "PR 905 is not a draft" (the Architect had already marked it ready). The refusal path ran for real: exit 40, no GraphQL call.
- 15:48:34Z `ready 906`: ALLOWED, "mark ready PR #906 from zeo-ledger/integrate-20261018-21", exit 0. Before: `gh pr view 906` draft=true OPEN. The wrapper printed `ready #906 draft=false`. After: `gh pr view 906` draft=false OPEN head bb4a4c2f mergeStateStatus BLOCKED (blocked only because the council/approve check has not been posted yet).

Result: the mutation worked once on a PR of rodriveracom/org-zeroemployeeorg whose head is a zeo-ledger integrate branch on matorclawson, and the PR read back as ready. The council's P3 stands (the log line says ALLOWED before the exec, so it does not record the outcome; the outcome here is from `gh pr view`).

Not proven: one successful use is not a test of every refusal against the real API; the 17 refusal and pass cases are in ../gh-ledger-v16-ready-toggle-20261018/selftest-result.txt against a fake gh.
