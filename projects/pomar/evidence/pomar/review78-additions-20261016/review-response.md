# Additive SOW78 review corrections

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: recorded; no frozen bytes changed.

Council zc-pomar78-424b-v1 approves exact424b filing only. Its P2 is accepted:
old verify-terminal.py writes permanent PID66458/unchanged and outer_wrapper_exit0
as fixed values, not observations it independently computes. Read all such
historical claims as OWNER_ASSERTED. Actual native final status is separately
DONE/normal_release/result exit:0 and wrapper prints RELEASED, but the old
verifier does not establish this itself. Fresh timestamped ps here is a NEW
observation of UID410/PID66458/starttime, not fabricated prior before/after data.

Its P3 counts clarification is also accepted. Original byte/hash/exit/source/
clean checks executed, but the names/counts/empty failures were hand-entered
in the old verifier. They matched the hash-bound log, yet the filename
terminal-independent-check overstated the scope. New additive parser derives
92passed3skipped/3files and1914passed3skipped/253files from actual anchored
stage summaries in original63673B log15085eb9. The skipped individual names
remain frozen source labels, not verbose per-test native observations.

The SOW branch/last_head fields identify the real LOCAL authoring branch and
its PREVIOUS local head, as the location/durability metadata, not a claim that
the remote GitData input commit has that same SHA/branch. Publication receipts
explicitly bind local05593190 to remote424b input with identical new file blobs.
Remote input ancestry is7a952c2d, not a push/reset of the local historical branch.
No old commits were force-pushed or transplanted as though they were identical.

venue-after.json was empty because the first query used a relative root, which
the product refused as nonabsolute; no venue state was inferred from it.
A corrected absolute read is filed as venue-after.stdout/stderr. cache-after.json
is empty because its manager-required query was refused after our manager reap,
not because the cache is empty; no manager was restarted for that query.

Canonical lint was pending at the original filing. Actual Ledger receipt now
reports exact424b D2v27PASS/alladditions, schema25PASS0FAIL0cannotgrade1skipped,
corpus0 and brief/doctrinePASS. Council approved that exact filing and sent its
verdict directly to Ledger; actual78carry remains unclaimed until Ledger returns
it. SOW79 already files this instrument receipt additively. No source, installed
coverage, pilot, signer, release or deploy approval follows.

ProfRod subsequently accepts the2195 terminal-byte retention disposition, retains
old intent/archived0df separately, and will bind a NEW fresh inventory only after
actual correction review/merge. Cause of actual0df removal remains unverified.
SOW80 records that answer without restarting/changing policy. DeliverySOW79
still awaits its separate owner design review and concrete adapter/coverage
ports. No source implementation has begun.
