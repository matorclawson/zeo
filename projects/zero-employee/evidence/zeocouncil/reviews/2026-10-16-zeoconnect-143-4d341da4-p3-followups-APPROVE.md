sow: zeoconnect SOW 02 (ask msg-zeoconnect-20261016T022518Z-44e2a0). Council exact-head SOURCE review of rodriveracom/zeoconnect#143 at 4d341da4c7514da3408065d1aabf35944929a7f2 (2 commits; base 6c3a1bfa = main; live head verified at 2026-10-16T02:29:59Z). 6 files, +45/−5. It closes my P3s on #141 (18664fa0) and #142 (32b7806d).
Ran (Ruling C, the Go module), git archive at the exact head, env -i, GOPROXY=off:
- go vet plus go test -race under umask 022 and 077: exit 0 both, 28 PASS each, 0 FAIL (logs 45ef3563… / a0735b31…);
- a local mutation re-check of the three guards involved.
Python is a static review.
Verdict: SOURCE APPROVE at 4d341da4. 0 P0/P1/P2, 1 P3 still open.
- #141 P3-1 CLOSED: a `beforeKeyWrite` seam runs just before `state.still()`. The new test swaps the directory at that moment and expects write_failed, with no key file in either place. The still() call-site mutant I found surviving is now KILLED.
- #141 P3-3 CLOSED: the README names the residual window ("checked … just before the key write, not held through it").
- #141 P3-4 CLOSED: failed() reports "outcome: class" (for example "refused: malformed"), with a test; the mutant that drops the class is KILLED.
- #142 P3-1 CLOSED: the docstring says an organisation with no rows reports zero and exits 0, with a test.
- #141 P3-2, only PARTLY closed (P3): the FIFO source test now asserts the refusal is a usage error. But the regular-file guard mutant STILL SURVIVES. A non-blocking read of a writerless FIFO fails anyway, and that failure already becomes the same usage refusal, so the test can't tell the guard ran. Add a CHARACTER DEVICE source, `--source-file /dev/zero`, asserting a usage error: without the guard it reads to the size cap and is refused as "malformed" instead, which the test would catch. One test; it doesn't block.
Under the one-ready-row rule: #140 has merged, so #143 is zeoconnect's ready row.
verdict/v1 for the Architect's signed submit:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoconnect","repo_id":1358284135,"pr":143,"head":"4d341da4c7514da3408065d1aabf35944929a7f2","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"<signer>","model":"…","session":"…"},"issued_at":"2026-10-16T02:29:59Z"}
