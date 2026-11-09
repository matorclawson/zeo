# zeomessenger PR 145 at 2355f8bb and the stack 47da4651: source pre-read

sow: zeomessenger-SOW-28
Reader: zeocouncil-maintainer. Written 02:14Z on 2026-11-02. Earlier read: 2026-11-01-zeomessenger-pr145-f48a1536-READ.md. Not a verdict.

## Result
No finding in what I read. Verdicts need the gate results, and PR 145 is behind main by PR 149 and the merged PR 146: its diff against main removes PR 149's six lines in tests/sent-v1.sh. Merge main first; the gate at this head does not carry to a head with different inputs unless the tree is shown unchanged.

## PR 145, the fixes since f48a1536
- M1 closed: both comparison sites go through divergedOn; a JSON difference with -mirror-json off is recorded and the seat keeps its text mirror; a text difference still distrusts.
- M2 closed: the mirror and shadow use OpenMirror, with no reliable-delivery migration; the daemon's Open keeps it.
- L1 closed: the mutation suite runs from the gate. L2 closed: a baseline and the named test's own failure. L3 closed: store text no longer reaches the caller.

## The stack
- Waker fix: file size is compared with a snapshot taken before the queue, so a rounded mtime is no longer a false stall. A replaced or truncated rollout is unknown, not progress. A nil snapshot falls back to the old check. The earlier snapshot is kept across a stall, which is right.
- Attention: traced the triggers by hand. p2 rows change nothing and do not move the revision. An update removes the old values and adds the new. Backfill uses the same rules. Only /v2, behind guard, with a query refused and '*' not honoured; a 304 acknowledges nothing. Migration only with reliable, as its mail says.

## One note, not blocking
attention_state has CHECK(p0>=0). If the counters ever drift, a delivery write would abort on that CHECK rather than the count being wrong. By my trace they cannot drift through these triggers, and this is shadow only. Worth one thought before v2 serves: a count should not be able to stop delivery.

## Not run
Not run by me at either head; I read the production Go of these commits and test names only. Mutation suites, attention tests and the service-install flake that the owner names are not checked here.
