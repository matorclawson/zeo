# Agenda18 exact dfdb static source review

sow: zeoreviewer-SOW-01 rev17 / zeoagenda-SOW-01 rev18 retaining17/16/15/6.

Disposition: SCOPED_SOURCE_AGREE with two nonblocking LOW precision notes. No blocking production defect found in the eight changed files. This is the requested source-only review, not formal PR approval or native qualification.

Reviewed exact dfdb3da2a2ce7b925891a5fcf29a5f71ceca1629, tree8cafd08ada08066e8fe88a88651256a88cd3e9f2, versus merged ce4e965f3c079202200d7323cb3b9f7f182bbaf1. All eight complete changed postimages and the base reminder preimage were read and pinned. Full issued SOW18 independently matched 8419 bytes / SHA256 6d98de64b6557addb5a33af14a6eddcf270a64dea6d8f32b6cec0e06336fbc73; its explicit Architect policy supersedes the interim 512 KiB/32 MiB policy.

Production review: owner2MiB and aggregate128MiB limits agree across storage, reopening and complete backup bounds. The creation-only 50 owner/500 organization nonterminal check runs inside serialized store.update, after immutable-ID full replay/conflict handling and before insertion. PENDING/UNKNOWN/REGISTERED/CANCEL_REQUESTED count; STORED/MISSED/CANCELLED/COMPLETED retain history without counting. Count errors occur before durable revision/persistence; creation does not call the gateway. The 32 KiB future receipt reserve and legacy reopen/reconciliation/cancellation paths remain. Existing4096 total semantic reminder limit still applies; count ceilings do not promise every maximal payload fits byte limits.

Test/mutation source: 44 unique declared mutations, including the existing42 and two new count controls. The global receipt-reserve mutation remains; its named test moved to the internal package so a valid legacy4050-row fixture can exercise aggregate byte reservation independently of the new500 creation ceiling. New source tests address owner/org boundaries, exact replay, unchanged refusal bytes/gateway0, uncertain states, concurrent last slot, restart, terminal preservation and51-seat large complete backup/reopen. These are source assertions, not observed passing tests or mutation kills.

LOW AGENDA18-BACKUP-OCCUPANCY-WORDING-01 — internal/agenda/backup_test.go:509: the assertion labelled “near a full independent share” still accepts usage at 80% of512KiB while the new share is2MiB. The51-seat and >old8MiB checks remain useful, but do not substantiate near-full occupancy of the new allocation. Align the intended occupancy assertion/fixture with the new target, or describe the bounded occupancy actually covered. No mandatory new full-capacity gate is invented here.

LOW AGENDA18-README-CAPACITY-01 — README.md:85 and114: the current unchanged root README still states8MiB state and512KiB owner/8MiB aggregate, contradicting the new constants and updated API. Align user-facing capacity documentation through the owning scope. README is outside this exact-eight allocation; reviewer made no product edits and does not widen the claim.

Native status: owner reports NOT_RUN / NO_START under its current admission conditions; reviewer ran no candidate code, tests, formatter, compiler, backup crypto or mutation harness. New formatted exact head and normal full make verify plus independent receiving remain owed. Prior228c PASS is not transferred. N2 archive remains unimplemented and required before sustained use; no purge/reset substitute or archive acceptance is implied. No ready PR exists for this source-only request, so no signer file is fabricated.

Verified source locator: https://github.com/matorclawson/zeoagenda/commit/dfdb3da2a2ce7b925891a5fcf29a5f71ceca1629
