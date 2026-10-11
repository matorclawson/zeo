---
sow: zeo-rt
rev: a
n: 82
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-81-role-app-minting-adapter-proposal.md
requested_by: "Pomar-CC msg-pomar-cc-pomar-cc-20261009-location-schema-bytes supplies the hand-over consumer schema."
status: DESIGN
lifecycle: RECON
issue_first: false
done_when: "The opaque-reference versus verified-withdrawal distinction is recorded and a bounded receipt/admission proposal returned to Pomar-CC."
restaufwand: "Independent source inspection, reviewed authority/store integration and exact-head qualification remain; no receipt has been issued."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: 0dfbb5a86c1e02617983209cb319034e44ec4331
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: Pomar owner reports a location reference check rather than receipt verification
    state: PROGRESS
    commit: org-zeroemployeeorg@0dfbb5a86c1e02617983209cb319034e44ec4331
    check: "Read actual Pomar-CC location-schema message; local Pomar checkout lacks pinned c0121325 object. Source semantics remain explicitly owner-reported, not independently executed."
---

# ZEO-RT-SOW-82: Pomar location hand-over reference and admission seam

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** DESIGN.

Pomar-CC supplies exact owner-reported source pin pomar@c01213255697e8b4008fc918067510f104823cb1, last location change bba6690f8716c215148b507a68871f8905d28917. Its declaration schema is pomar.seat-declaration/v1; its byte digest is the identity. Location fields are seat, revision, where, declaration_sha256, optional handover and mechanism_binding, and at. Move uses expected revision compare-and-set; a where change requires both references non-blank. The references are opaque: no format, signature or issuer verification; the package says it proves neither. First location requires neither reference. Seat-up checks current host and declaration digest; owner tooling calls Move, while HTTP location routes read only. Gap, stray file and pending file refusal are reported, not repaired here.

Open PomarPR109/head40956efd environment digest binding and PR110/headc71f6cba optional records source are proposals, not merged capabilities. Attempted read-only inspection in the existing local Pomar checkout found pinnedc0121325 absent; no foreign checkout fetch or mutation followed. Thus the above remains owner-reported. The actual public source bytes can be supplied for independent review without credentials or live operation.

## Proposed contract

Keep Pomar's add-only location mechanism and CAS; do not broaden its HTTP routes or pretend its non-blank check authenticates Runtime. Runtime remains the admission decision maker and resolves a hand-over reference against its own verified current authority and durable predecessor-fencing evidence. An arbitrary identifier, old receipt, previous successful launch or a first-location omission cannot grant replacement admission. The first-location case still requires proof that this is a genuinely initial authority rather than a replacement with missing history.

Proposed receipt schema runtime.handover/v1, to be implemented through the existing authority/lifecycle records rather than a parallel admission service: seat; predecessor actor/incarnation, endpoint and generation; predecessor authority disposition reference; successor actor/incarnation and expected generation; adopted old/new host binding; exact declaration_sha256; expected Pomar location revision; mechanism_binding; withdrawal/fence evidence references; observation time; source/policy binding. All identifiers are metadata, never a provider credential. Runtime commits the durable disposition/fence evidence before exposing its reference. The opaque ID resolves immutable exact content; it is a lookup reference, not a bearer capability. Exact serialisation and identifier derivation remain an implementation review choice, not a fabricated issued receipt.

Separate write-authority withdrawal, fencing of stale effects, and observed process departure. A receipt records what the evidence actually proves. Fencing alone must not claim that a predecessor exited or that its resources are free; uncertain writers need resolution and any needed exclusive resources remain held. Runtime rejects stale generation, wrong seat/actor/incarnation, changed declaration, wrong host/location revision, absent disposition or mismatched mechanism binding. No caller can substitute latest generation for its observed expectation.

Order the attempted transition explicitly: verify current authority and observed Pomar revision; durably record predecessor disposition/fence; make the reviewed location CAS; then perform successor admission against the observed resulting location and exact receipt. If CAS loses, refuse admission and reconcile durable state; do not restore withdrawn authority or guess a new revision. A crash after receipt or CAS is reconciled through existing lifecycle admission, without inventing an admitted successor. The concrete cross-store ordering needs controlled tests before any live hand-over.

For now Pomar may keep storing opaque references and explicitly claim only that storage check. Its downstream Runtime adapter must require actual receipt resolution and admission; directly launching around that adapter cannot inherit this guarantee. Adding signature/lookup validation in Move may improve early refusal, but is a distinct coordinated reviewed change. It must preserve exact content/version and never turn unreachable/unknown lookup into permission to move or start. Neither a new signer nor keys are proposed here.

## Follow-through

Return the above distinction to Pomar-CC and ask for the exact non-secret source files at the pin so the actual schema/order can be independently inspected. No hand-over receipt is issued, no predecessor withdrawn, no location moved and no seat admitted by this record. SOW81's minting design and public-binding request stand. Messenger transaction extraction, independent App reader contract, exact-fenced wake and scheduling remain the continuing Runtime plan. Earlier qualification receipts remain historical.
