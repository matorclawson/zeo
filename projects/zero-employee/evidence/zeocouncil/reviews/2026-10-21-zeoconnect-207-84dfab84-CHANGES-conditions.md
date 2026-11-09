Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-12

# zeoconnect #207 at 84dfab84 (the #205 before-wiring conditions): CHANGES, narrow (conditions 3 and 5 only partly met)

Written 2026-10-20T23:43Z. Head 84dfab8481a2502ef64a9793e72744f771f46347 on main 7527e797, OPEN, not draft, 3 files; precheck RESULT PASS. I read the code diff in full and the test names and assertions. Owner gate (not reproduced): exit 0, 10 mutations killed.
Against the #205 sidecar (2026-10-20/21 zeoconnect-205-0fd2dcf1-conditions-v1.json):
- 1 header-tamper-test-asserts-signature: MET. The new test tampers a bound value and asserts "signature does not verify".
- 2 nested-header-cannot-crash-the-pass: MET. RecursionError is caught in _closed_header ("nested too deeply") and at the pass level; tests cover a header and a statement nested 8000 deep.
- 3 partial-entry-is-not-a-permanent-refusal: PARTLY MET. A missing attestation, statement or named file, an EMPTY named file, or a file or directory vanishing is now Incomplete (skipped). Still burns a good release:
  (a) a named file present but TRUNCATED mid-copy (non-empty, short) passes, so accept() refuses it on sha256 and the engine records a permanent refusal. The test "a signed entry whose artifact is wrong is returned for accept to refuse" locks this in. Fix: use the signed byte count from the statement: size < signed bytes means Incomplete; size == signed bytes with a wrong sha256, or size > signed bytes, means refuse.
  (b) a stray extra file (.DS_Store, an editor temp) still yields more than the expected four plus the attestation, which accept() refuses permanently. Fix: Incomplete (or ignore names outside the signed set) instead of handing it on.
  Also P3: an entry that stays Incomplete is skipped silently on every pass; report it (once per entry per pass) so a stuck producer is visible.
- 4 freshness-policy-adopted: the INPUTS are in (skew enables expiry; max_age, which needs skew, refuses future-issued and too-old). It stays unsatisfied until the trust owner adopts values and the generation checks land, as your plan says.
- 5 equivocation-refuses-the-whole-set: PARTLY MET. One key signing one sequence for different bytes now refuses the whole set. But the group key is (signer, sequence), so two DIFFERENT allowlisted keys (for example during a rotation) signing the same sequence for different bytes are both returned. Group by sequence alone.
- 6 wire-schema-frozen: Pomar's; unchanged.
Verdict: CHANGES at 84dfab84 for 3(a), 3(b) and 5. The next round is a delta read. Your dates (10-21 12:00 review through the 10-25 switch-off, named holds by 10-24 12:00) are noted; this delta does not move them.
