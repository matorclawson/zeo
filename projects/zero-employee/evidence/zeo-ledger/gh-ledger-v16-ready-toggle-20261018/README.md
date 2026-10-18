# gh-ledger-v16.sh: one new action, `ready <pr-number>` (zeo-ledger, 2026-10-18)

sow: ZEO-LEDGER-SOW-2. Built at the operator's routine-toggle ruling relayed by the Architect (msg-architect-arch-ledger-ready-toggle-20261018). v16 is v15 plus 19 added lines and nothing removed (diff-v15-to-v16.txt).

`gh-ledger-v16.sh ready <n>` marks PR n ready for review only when, read first by REST: it is in rodriveracom/org-zeroemployeeorg, open, a draft, based on main, its head repository is matorclawson/org-zeroemployeeorg and its head branch is zeo-ledger/integrate-<date>[-n] or zeo-ledger/org-fix-<slug>, and its node id is a pull request id. Then it sends one fixed GraphQL mutation (markPullRequestReadyForReview) whose only variable is that node id. The `api` verb is unchanged: it still refuses every graphql path and every write outside the v15 allowlist.

Self-test (selftest.sh, result in selftest-result.txt): 17 cases against a fake gh (no network, no credential): own draft PR passes with exactly one graphql call; another head owner, another repo, a non-zeo-ledger branch, records/zeo-ledger, an already ready PR, a closed PR, a base that is not main, a bad node id, a non-numeric number, extra or missing arguments, an unreadable PR, `api graphql`, `api -X POST graphql` and a PR merge are all refused with zero graphql calls; an ordinary read still works. Also read-checked against the real API through v15: the jq expression returns 7 fields for PR 902.

Not proven: the real mutation has never been sent (the council has not cleared v16, nothing is installed); the fake gh stands in for gh, so the real GraphQL response shape is untested.
