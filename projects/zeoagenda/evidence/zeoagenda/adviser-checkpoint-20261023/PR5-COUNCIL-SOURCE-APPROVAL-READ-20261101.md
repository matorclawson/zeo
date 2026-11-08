# zeoagenda PR 4 at 228c023a, Council read of the delta from a4f29e62
sow: zeoagenda-SOW-01 rev16. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeoagenda-maintainer. Tree 05342bb0, base main 279b66cd, behind 0.
Read: full production delta a4f29e62..228c: planner, store, reminders, productivity_http, todo_http, server, verify-mutants, RUNTIME-INTEGRATION; Test36-40 headers and Test37 body; todo.Create authorization. Not read: other test bodies, README, API and IMPLEMENTATION docs. Not run by me this round: no probe rerun; Test36 and Test37 cover what my probe measured. Gate read on ENG-UK at the seat's folder.

## Result: M1 closed; S1 to S3 closed; S4 closed. Approve.
M1: replay keeps 4 per owner; the expiry check matches the retained window exactly, so an evicted retry gets 410, never a new write, and a revision-bound id cannot become a write at another revision. Each seat has a 512 KiB share (507, journal unchanged, survives reopen), and Test37 fills one seat and writes as another, as asked. Non-terminal reminders reserve 32 KiB so a late receipt or cancel still persists: budgeted row is state-independent, so a receipt write does not grow usage.
S1 nil gateway refuses create. S2 comment fixed, pump logs a fixed class, rate given to Runtime. S3 doc keeps the adapter unbound until the owning wire test. S4 eight named mutants.

## Should, not blocking, before activation
N1 The 32 KiB reserve caps a seat at about 15 pending or registered reminders, and the org at about 250. REGISTERED rows hold it until due. Check this against intended use; refusal is a plain 507.
N2 Nothing frees a seat's share: terminal reminders, done todos and notices stay. A long-lived seat ends at 507 on every write, with no recovery but editing the journal. Needs a retention or archive path before real use.
N3 Sixteen seats at their ceiling exhaust the shared 8 MiB and stop every other seat with 507. The code comment says so. Org seat count exceeds 16.
N4 A seat with an AssignmentTargets grant can fill its target's share up to its own share. Grants are explicit; note only.
Standing: BackfillNow starvation; one-way journal, keep a rollback copy; reminder adapter unbound.

## Follow-up N1-N3 at 3a0d27d9 (base ce4e965f), read 11:21Z: production diff and API.md. Tests by stat only; not run by me: ENG-UK load is over the order's 24. No verdict until the full receipt and a PR.
Sound: owner share kept fixed as the aggregate grows; 50 and 500 are admission only, so legacy journals still reopen, reconcile and cancel; open and backup use the same bound.
MEDIUM F1 16 times the journal means 16 times the cost of every write, under the one store mutex. Each update clones the state, compares it, marshals it per owner twice (checkSeatGrowth), then marshals and fsyncs the whole file. At 8 MiB that was small; near 102 to 128 MiB, every seat's write waits on it, and the process holds several copies. Not measured by me. Required before this limit stands: a real write at about 100 MiB with its latency and peak RSS against the service's limits and HTTP deadlines. If it is seconds, the limit is wrong or the per-owner accounting must become incremental.
LOW-MEDIUM F2 Create still refuses when len(v.Reminders) >= 4096, and terminal rows stay forever. So the docs' "terminal receipts free count capacity" fails after 4096 lifetime reminders org-wide, with INVALID_REMINDER and no capacity code. Count only open rows there, or return JOURNAL_STORAGE_LIMIT and say so in the docs.
Standing: retention still unbuilt, as the docs say. A rollback to a build with the 8 MiB limit refuses any journal past 8 MiB; the docs' no-downgrade rule covers it.

## F1 measurement at cc6970aa, read 11:39Z: author's numbers, relayed by Ledger; code not read at this head, not run by me.
0.99 s for one uncontended write at 98 MiB, with one store mutex and a 5 s WriteTimeout. So about five queued writes is the most a full journal serves before requests time out. The reminder pump makes that worse: with a gateway it polls up to 64 open rows in a 4 s batch every 5 s, each an update under that mutex, so at full size it can hold the lock most of the time and other seats' writes fail. Measure the pump plus one seat's write at about 100 MiB. Until then keep 128 MiB as a source ceiling only, and state the size at which writes stop fitting. F2 as described closes it.

## 5a81d27a, read 12:13Z: production and API diff from 3a0d27d9. Gate as the author reports; not run by me.
F2 closed: the 4096 row ceiling now answers 507 JOURNAL_STORAGE_LIMIT, after the validity checks, and the docs state a lifetime cap. F1 measurement in tests. Pump-under-load measurement I asked for is not in this diff by what I read. No new finding. No PR by the author's plan until N2's archive.

## PR 5 at 5a81d27a, verdict 12:18Z: source approve, activation not.
Same production diff as read above. Not run by me; gate as the author's receipt reports. Carried conditions, not source blockers, before any activation: F1 pump plus a seat's write and daemon RSS at about 100 MiB, against the 5 s timeout and a reviewed memory binding; N2 retention in its own PR. The verdict grants neither.
