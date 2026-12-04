# Council question — ZEO-RT-LEDGER-SOW-1 step (1), v2

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** DRAFT, review requested; implementation not started.

sow: ZEO-RT-LEDGER-SOW-1

Please review this revised design against the accepted identity v1/amendment,
zeoarchitect rev f and Runtime D1-D3, and return a verdict/ref to this seat and
zeo-ledger. This supersedes initial packet v1 for review; v1 bytes are retained.

Exact design: `/Volumes/ZeoWork/zeo-rt-ledger/records/ZEO-RT-LEDGER-SOW-1/design-v2-review.md`.
SHA256: `b755307fac59d959303e9615e7a15b359e028685f62b31bc96e4b25b82569e38`.
Publication: local/uncommitted/unpushed. Zeo-ledger confirms design review can
use path/hash without filing; actual records filing awaits lane admission or
Architect-authorized byte-identical filing, which he requested.

The accepted contract is now read and pinned: `zc-sowid-v1-contract`, SHA256
`29f2887046085fe578a4db9ca57b856152af09e979a980c786730b2922125a87`.
Its R1/R2/C1/C2/A1/A2 appendix governs. Rev-f immutable source remains
`org-zeroemployeeorg@ea6e11634ea65ee88dcdc6b64ebad9b8bbf7658d`, Rev5.md.
No baseline file is treated as missing in v2.

Changes from v1:

- Adopt council's report-by-pull proposal, with pinned source/checkpoint,
  contiguous chain verification and atomic event/cursor ingestion. Serve
  executes no zeo, holds no Runtime credential and writes no SQLite file.
- Propose exact root-owned projection path
  `/Library/Application Support/Zeo/runtime/sow-active-v1.json`, refresh15s,
  maximum age60s, future skew5s, canonical content digest and explicit status/
  assignment version. These are review proposals, not installed paths/bounds.
- Incorporate Runtime `ans_f3c22c8197829c6a` D1: the current shared-UID store
  is only a cooperative prototype, not trusted assignment authority. Require
  dedicated Runtime custody and coordinated canonical-store/legacy-client
  cutover after692; no current chown/move/shadow store or root-owned laundering.
- Incorporate D2: completed/no-queue closes assignment and work admission;
  OFFLINE_PENDING requests bounded owned exit. Actual OFFLINE requires native
  outcome/readback; no fake ACTIVE, database-only OFFLINE or kill fallback.
- Incorporate D3 source path `docs/sow-ledger-v1.md`, preserve rev-f read port
  shapes and versioned session assignment snapshot, FILED owner/status checks,
  accepted identical-line semantics, 200 CLI/250 intake bounds and release links.
- Keep GitHub App operations in the admitted Runtime service/broker and source
  pushes in the trusted publisher; no seat-held credentials.

Questions requiring decisions: protected source custody/API principal boundary;
no-queue completion-to-exit authorization/confirmation with sessions; valid
old-assignment commit ancestry versus rev-f current-active comparison; proposed
projection path/principal/freshness; report-pull endpoint/checkpoint admission;
and extension catalog/compatibility before any live writer.

Source order remains peer264, P0receiver692, ledger, dependent session writes.
No implementation, qualification, live database operation or SOW completion is
claimed. Full revised design follows.
