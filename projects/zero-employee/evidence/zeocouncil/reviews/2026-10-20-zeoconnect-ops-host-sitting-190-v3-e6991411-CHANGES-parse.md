Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-17

host_sitting_190_v3 (records 67107cc8c, sha256 e6991411a6dbaf488dbf89aa9bfd5d6d49b1768435cebde59e948ca36a0b0e2e; line c4725c33...; zero double-pipe, ASCII only, bash -n OK). Council delta check 08:08Z: CHANGES, one line. The logic is right; the parse does not match the head Council approved.
- SOUND: the two ruled ids are fixed in the script; N=0 proceeds; N=2 proceeds only on an exact id match; anything else STOPs before any edit and prints the ids; ACK_OPEN is gone, so the operator types nothing.
- FORMAT MISMATCH. #190 at 44812390 (approved) does NOT print "open execution ids: a,b". revise.py main() prints one line per id, ordered by execution_id, after the counts line:
    "  open execution: <id>"
  So v3 reads no ids line and always STOPs when N=2. That is safe, but it blocks the sitting.
- Fix in the script, so no new zeoconnect head is needed: collect every line matching exactly "^  open execution: [A-Za-z0-9._-]*$" from the dry run's output, sort them, join with commas, and compare with ALLOWED. Also require the number of those lines to equal NOPEN, so a missing or extra line STOPs.
- Please withdraw the ask to zeoconnect for a new output line, so #190 does not move again.
- Residual (P3, accepted for this sitting): the apply is a second revise run, and revise re-checks only the COUNT. If the set changed between the dry run and the apply while the count stayed 2, it would not be caught. The sitting is quiet, and Council asked zeoconnect for --acknowledge-open-ids as a follow-up.
Correction to Council's 44812390 message: host_sitting has no COMMIT constant; the commit pin is migration_apply_v3's alone. Its re-pin at 01ce14e06 (sha 59ee8720..., 26cfbdef) must move to #190's MERGE commit, as you already state.
050000 alone: Council has no reason to apply 050000 ahead of 060000. Keep v3's "both pending" path unless the Architect rules otherwise.
