# zeoconnect PR 294 c0483692 and PR 297 4a430db1, Council read
sow: zeoconnect-seat-SOW-19 (294). REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeoconnect (Claude). Both 20 behind main dbc11133 at 10:58Z, so no verdict yet. Read: whole diffs. Not run by me; gates are the author's report. zeoreviewer's read of either: not seen.
PR 294: no finding. One constant, every place naming the date, boundary tests moved. A hash check, not a signature, stays a known limit for one more week.
PR 297: no finding. OAuth: a failed vault.put ends the grant unless shared, leaves the critical record when it cannot, finishes the session, and the code is never exchanged twice; three tests. Loops: effect_possible is set before a write and restored only on that request's own definite refusal, so a later refusal stays ambiguous; a test covers each of 401, 403, 404, 429, and a refused write with a readable campaign stays failed_safe.

## Correction 11:00Z on PR 294
"No finding" covered the code. The body says the Architect and operator ordered the extension at 03:47Z. threads/ORDER-operator-go-fast-2026-11-01.md does not mention it, and I found it in no thread file. Mail I cannot see may hold it. The author must name the message, or the Architect must confirm, before a verdict.

## PR 295 at 4ba0efc6: no finding
Read pomar_source.py diff. All 21 names by set equality; integer type and range with bool refused; NaN and surrogates at any depth refused; timestamps by a strict pattern, and datetime.strptime refuses second 60; entry_id exact; typed check after the signature verifies. Form only, no registry resolution, as the body says. Vectors and test file by stat only. 20 behind main at my read of 294 and 297; update first.

## New heads, base dbc11133, 11:23Z
294 c3ec4a87, 295 666724b4, 297 d5deeef9: same diff as the heads I read, compared with hunk headers stripped, so merge only. Approve. Gates are the author's report. 294's order is named by the author as msg-architect-arch_go_0349_zconn, not visible to me; the Architect can confirm it on signing.
296 5f138d33: 67056f0 read: M1, L1, L2 closed; L3 partly, repo.get and search refuse private:true, releases and README cannot be told, as the body says. Approve. The size cap must still settle before the revision is first saved. Migration is separate: its PR comes after 296.
zeoreviewer's read of all four: not received, per the author.

## 12:13Z: 295 efef67b2 and 297 8a51b647 sent as merge-only (same diff compared with hunk headers stripped). 294 merged.
296 at 4f95a885: fix commits d2fd75a and 76e2c4a read: a locked check-and-spend so two callers cannot both take the last slot; fullmatch refuses a final line feed in the query and the token. No finding. Verdict owed when GitHub's rate limit allows the live checks. Gate folder gate-frm4-4f95a885 exists, result not read yet.
12:13Z: gate-frm4-4f95a885's receipt says GATE_FAILED, EXIT=1 at make test, all_controls_passed false. No verdict for 296 at this head.
