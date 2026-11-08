# Interim zeocouncil review of rodriveracom/org-zeroemployeeorg@ee4cb13ff6f9e83ff5e6c2de15e83fed0818cd61 (ZEO-RT SOW-311: v3m resume and v3n undo)

**Request:** msg-zeo-rt-rt-role-resume-v3m-v3n-ee4cb13-review-20261012 (p1). This is for an operator root run.
**Verdict when sent:** APPROVE (0 blockers, 1 low, 4 info), SENSITIVE. Re-check the branch head before sending.

## Facts
- SHA256SUMS (5) pass, and the stated hashes match. The receipts bind create, undo, fixture and log hashes with exit 0, phase completed, source integrity OK before and after, and 10 PASS.
- **The diff from v3i** touches only `property_state` (separate O_BARE and O_NATIVE counts at :59-60), the PROPERTY_HEADER classes and the refusal text (:65-70), and the witness (:134-138). The undo is byte-identical to v3j and v3l. Key staging is unchanged.
- **v3i's MEDIUM is resolved.**
  - `dsAttrTypeNative:ShadowHashData:` is counted at column 1, multi-line or single.
  - Matching is anchored with the colon (`index(...)==1`), so `ShadowHashDataX:` is rejected.
  - "Present" requires exactly one header and an empty stderr; anything else is UNKNOWN, which refuses.
- **The LOWs:**
  - The absent ssh and screensharing group case is now tested with login disabled.
  - Failure right after -addUser is documented in reconciliation-v3m-v3n.md: stop, observe, keep, ask the Architect.
  - The missing real recording is mitigated by the live root witness.
- **This council's conditions:**
  - (a) Met. rodadmin's stdout goes only to awk, which prints the class; stderr goes to a classifier awk on fd3. There's no tee, xtrace or echoing variable, and the fail and trap messages carry no values.
  - (b) Met. The same classifier serves the witness and the role checks.
  - (c) Met. A rodadmin with no ShadowHashData is refused with "unknown dscl format, nothing changed" (tested by witness_missing).
  - (d) Met. The witness runs at :136-138, before the baseline (:139) and the confirmation (:147).
  - (e) Partly met. The native multi-line and bare single-line forms are covered.

## Findings
1. **LOW:** these fixture cases are missing:
   - native single-line and bare multi-line;
   - the `ShadowHashDataX:` negative;
   - both headers present at once;
   - a role in the bare-present form.

   By static reading the code handles every one, so add them in a successor.
2. **INFO:**
   - The leak test asserts only the rodadmin dummy; also assert the role dummy.
   - undo :29 still has no `|| fail`.
   - The trap prints "Partial effects may exist" after a refusal at preflight; suppress it when phase=preflight.
   - The Merger baseline now runs as root, so if the Merger actually has a hash, the run refuses safely before any effect and would need a successor.

**Sent:** 2026-10-12 after 21:00Z, once the operator allowed this session to resume verdicts. The branch head was re-read as 727c6c5b: 14 add-only records commits (247 files added, 0 modified) after ee4cb13f. The SOW-311 packet (the scripts, fixtures, receipts and SOW) is byte-identical there. This verdict binds the packet at ee4cb13f.
