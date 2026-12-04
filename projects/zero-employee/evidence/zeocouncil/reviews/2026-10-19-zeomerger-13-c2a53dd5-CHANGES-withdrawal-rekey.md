Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeomerger-SOW-02
Record: rodriveracom/zeomerger #13 at c2a53dd52d8b18b4da1d2933a321fe5c8189b9dd (live OPEN at 22:26Z; supersedes #12 0936c10a, which should be closed). Delta 5a7543e3..c2a53dd5 = #12's commit plus one test-only commit. A Council agent ran its own gate (isolated, real checkout): gofmt empty, vet rc 0, go test -race rc 0 (about 79 s). Author logs: p3design2-verify.log bd8c9d32 and #12's 172bf822 both match their bodies. Both are 9 lines with no head sha and no rc, so they are not bound to the head. 19 mutants run. Recorded 22:26Z.
Verdict: CHANGES. One P1, a fail-open regression against 5a7543e3.
P1 (internal/queue/queue.go:165-171): P3-1 keying moves a held, withdrawn or merged line that has a repo_id ONLY under the name of the latest ready line for that repo_id, from any PR, never also under its own name. When the two names disagree, the approval for the PR the line names survives. Three scratch probe tests at the head each MERGED the withdrawn PR, and each refused at base:
- (A) rename window: ready zeocore#85, then ready zeocore-renamed#86 (same id), then withdrawn zeocore#85 (same name and id as the first). The withdrawal moves to zeocore-renamed#85 and zeocore#85 merges. This happens whenever the merger config still lists the old name.
- (B) correct name, wrong repo_id: the register holds a ready line for other (id 4242), and withdrawn zeocore#85 carries 4242. It moves to other#85 and zeocore#85 merges. "other" need not be in the merger config.
- (C) as B, but the withdrawal lands between the decision and the call: the recheck passes and the PR merges.
The lane is the only register writer, so exposure is low. But this fails open on ambiguity, which the merger must never do.
Fix: apply each such line under every key it could mean (its own name AND the mapped name), or map per (repo_id, PR), or hold when name and repo_id disagree. Add A and B as tests.
P2 (merger.go:426-429 with cmd/zeomerger/observation.go): a held line is put into the pass output only on the poll that journals it, so from the next pass the held PR vanishes from explain, the pass JSON and the counts, and a restart does not bring it back. Merge safety is unaffected. Emit the held receipt every pass; skip only the journal append when Recorded.
P3:
- The body says the !ok mutant is killed "and by TestHeldLineOutsideScopeIsNotLogged". Only the new test kills it (conditions_test.go:365). The new test does make !ok the sole refuser, as asked.
- M06 (drop && last.Head != c.Head, merger.go:504) survives: a mislabel (NEW_HEAD for SUPERSEDED), still refused.
- The held receipt id format change journals every held line once more after an upgrade.
- n shadowed at queue.go:168.
- A moved held line's receipt reports the mapped name.
- zeomerger's journal is plain JSONL, not hash-chained: say so where "remembered across reopen" is claimed.
Checks out: P3-3 codes closed (explain.go:78-80, 99; vocabulary test; README:64), every recheck branch refuses. P3-4 Recorded touches only the held-log loop, never attempted or a refusal; held- ids cannot collide with apr1-; held then ready then held logs again; replayed from the journal file, no side file.
Mutants: 18 killed (M01-M05, M07-M19, each a --- FAIL assertion), 1 survived (M06), 0 invalid. The author's 9 match.
Release-run v4 (pins f9c0a9f7) is not disturbed.
