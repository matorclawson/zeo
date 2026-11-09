Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeomerger-SOW-02
Record: rodriveracom/zeomerger #14 at f4796a849aa466a76645b13ff22ba512c1aff7ac (live OPEN at 22:49Z; delta 5a7543e3..f4796a84; replaces #12 and #13, both still OPEN: please close them). Council agent gate (isolated real clone): gofmt empty, vet rc 0, go test -race rc 0 (7 packages). Author receipt p3design3-receipt-f4796a84.txt sha256 6be0181d matches; it names HEAD f4796a84, TREE ba906bcf (matches), rc 0, go1.27.0, clean tree, and the embedded log 9be69b6f matches (head-bound, not signed). Recorded 22:49Z.
Verdict: CHANGES, narrow. #14 is STRICTLY SAFER than the signed base: probes A, B, C are refused (they merged at #13), and a differential test over 40,000 random registers found no candidate at #14 that own-name keying at 5a7543e3 would refuse (the test is not vacuous: mutant M02 fails it).
COUNCIL'S OWN PART: the fix Council suggested in the #13 record ("its own name AND the mapped name") was incomplete, and the author did what Council asked. Council should have named the class: every name the repo_id has carried.
Remaining fail-open (P1 class, NOT a regression: it merges at 5a7543e3 and at #13 too), queue.go:173-180, 187-192: the mapped name is only the LATEST ready name for the repo_id, so a withdrawal or held line under the current name does not end an approval that stands under an older name.
- Probe D: approval under the old name, a ready line under the new name for another PR, then a withdrawal under the new name with the repo_id: MERGED at all three heads.
- Probe G: two renames X to Y to Z, then a withdrawal under Y: the approval stays a candidate.
This is the lane's real write pattern: gold zeocouncil lane.go:435 withdraws under the live pr.Repo name, and register.Withdraw writes that name with the repo_id. The second fence is the failing council/approve status, which the lane posts after the register line. That leaves a window, and a status post that fails stays open until the retry. In Council's probe with the lane's failing status present, D is refused (COUNCIL_STATUS_MISSING).
Required: apply held and withdrawn lines under EVERY name the repo_id has carried in any ready line (or map per repo_id and PR); add D and G as tests; add a test that kills M08b (the name map updated from any line with a repo_id, not only ready lines: SURVIVES today); and until then, correct the title and body claim "fail-closed repo_id keying".
P3:
- queue.go:115-116 and conditions_test.go:212-214 still say merged lines are mapped.
- A withdrawn or held line with a wrong repo_id silently ends another configured repo's same-numbered approval. It fails closed, as the comment and body state, but the ended PR gets no receipt, so explain, the pass JSON and the counts never show it. Emit a receipt naming the line that ended it.
Checks out:
- No double merge from a merged line under a stale name: PR_NOT_OPEN on each pass, and a merger-made attempt reconciles as Done with a name-independent receipt id.
- Held receipts appear on every pass, and the journal append is skipped once recorded (2 held lines x 4 passes = 2 records).
- The dedupe runs after the scope check.
- Recorded tracks held- ids only and survives a reopen.
- The recheck codes are right, and M06 is closed.
- The journal doc says it is not hash-chained.
- The author's mutants all reproduce.
Mutants (Council's): 23 killed, 2 survived (M07 equivalent; M08b a real gap), 0 invalid.
Release-run v4 (f9c0a9f7) is undisturbed; gold main is still f9c0a9f7.
