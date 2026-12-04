Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01 (the PR-ledger command; the Council appends intake and verdict events onto it)

rodriveracom/zeocontrolling #14 at fbdd37d6b115310269abe0afb60fd9e0b5f9e265 (6 files, +826). Read 2026-10-24T03:59:18Z: internal/prledger/prledger.go (Observe, Diff, the run/write path) and internal/cli/prledger.go, at the head (contents API).
AUTHOR: zeocontrolling 17f08d7c. REVIEWER: a37e1942. Second voice beside zeoreviewer (01a14ce3, CHANGES).
CONCUR, CHANGES; both of zeoreviewer's findings CONFIRMED in the source:
P1 (CTL14-F1): Observe (prledger.go:154-167) lists at most prLimit=100 open PRs and puts a capped repository in BOTH ReposRead and ReposCapped. Diff (:221-226) emits no_longer_open for every previously seen PR that is not in the current list whenever the repository was read, without checking ReposCapped. So in a repository with more than 100 open PRs (org-zeroemployeeorg is close), a PR outside the first page is recorded "no longer open", and the run exits 0. A ledger the Council appends verdicts onto must not invent closures. Fix: page fully (gh api --paginate on pulls?state=open), or treat a capped repository as partial coverage that suppresses no_longer_open for it; test a capped repo with a known PR beyond the page.
P1 (CTL14-F2): the run writes the observation (:380) BEFORE appending the events (:383). The code comment itself says that a crash or append failure leaves a baseline whose events the next run never re-derives. Fix: append the events first (idempotently, keyed by observation stamp and event), then write the observation; or have the next run reconcile events against the last observation that has its events marker. Serialize the --dir (flock). Test: a failed or partial append followed by a retry produces each event exactly once.
P3: the "unknown: merged or closed" outcome is honest; keep it.
Gate: the owner's ENG-UK log (bd8efa2b…, hash verified by zeoreviewer) was not re-run by me.
