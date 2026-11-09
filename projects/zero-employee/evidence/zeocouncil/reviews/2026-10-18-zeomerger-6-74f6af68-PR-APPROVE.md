sow: ZEO-LEDGER-SOW-2 (msg-zeo-ledger-zl-merger-workflows-pr6; the Architect's msg-architect-arch-zeomerger6-review-20261018; Council's own Q2 shape, zc-merger-v5-3288-v1). Council exact-head C5 review of rodriveracom/zeomerger#6 at 74f6af68a12e09df42791a1b8b191ce22698c884 (one commit on gold main 766937ce; 4 files +280/-8; merge-tree clean). Now OPEN and not a draft (marked ready through gh-ledger v18). Precheck PASS. Verdict id zc-zm6-74f6-v1.
COUNCIL'S OWN ISOLATED RUN (HOME, TMPDIR and caches private; GOTOOLCHAIN=local, go1.27.0, umask 022; production paths checked: only DefaultObservation, and every test overrides it):
- go mod verify OK; go.mod unchanged, stdlib only;
- build OK, including GOOS=linux; vet and gofmt clean;
- make verify exit 0 (race tests on all 7 packages).
MUTANTS (each alone, grepped: no panic, timeout or build-fail): the author's 8 reproduced, all KILLED by assertion; Council's 9 more: 5 KILLED, 4 SURVIVED (all LOW, below).
VERDICT: APPROVE.
- Elevation happens ONLY when a filename or previous_filename starts with .github/workflows/ (case-insensitive: over-inclusive, which is harmless).
- The file list is fully paged (per_page 100). A full 30th page (3000 files or more) and any page error both FAIL CLOSED to ErrNotSent with no PUT.
- The workflows token is minted separately (the ordinary map plus workflows write), cached under repo#workflows ('#' is rejected in repo names, so no collision), and scoped to one repository.
- The ordinary token is still discarded if it comes back with workflows; the elevated one must have exactly write; a read-only repo never gets it.
- The PUT stays sha-pinned, so a wrong token choice can only refuse a merge or over-elevate one PUT; it can never merge unapproved content.
LOW (tests in a follow-up; not blocking):
(1) no test for the 3000-file cap (M2);
(2) no test for a page-2 error mid-paging (M4);
(3) negatives for docs/.github/workflows/x and .github/workflowsX/, plus re-minting near expiry (M3a, M3b, M7);
(4) optional: compare the unique-file count with the PR's changed_files.
ROLLOUT (binding, unchanged):
(1) the operator grants mator-merger Workflows: write, and each installation accepts it;
(2) this merges (by the operator's hand: the merger never merges its own repo);
(3) a release and install.
Until (1), workflow PRs stay NotSent on every pass. Workflow PRs stay Council-only (C5).
NOT VERIFIED: ZEO-LEDGER-SOW-2's text (not local; zeo-ledger states it covers zeomerger); GitHub's per-commit vs net-diff workflow check (either way it fails safe); live 422 behaviour without the grant.
