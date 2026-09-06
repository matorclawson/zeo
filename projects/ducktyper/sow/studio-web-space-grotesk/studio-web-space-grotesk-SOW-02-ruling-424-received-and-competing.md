---
sow: studio-web-space-grotesk
n: 2
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-06
resolved_by: 'ruling: RULING-424'
supersedes: a
---

# SOW-02: RULING-424 received and competing vendored-font lane closed

## Outcome

This stream is `CLOSEOUT`, not `SHIPPED`. Its experimental branch proved useful findings but its vendored-binary mechanism was explicitly voided by RULING-424 §3e and never entered protected DuckTyper trunk. The ruling credited the behavioral evidence and selected the manifest-verified delivery lane implemented by PR #119 and the later release pipeline.

## Hard-byte ground

- RULING-424 is `AMENDED` and says this stream is stood down, its branch must not merge, and its findings are folded into the selected mechanism.
- DuckTyper PR #119 merged as `c3da054f18db8335d7c95bd5f67d5bc1300885af`; current trunk retains digest agreement between registry, `fonts.manifest`, and served bytes.
- PR #122 merged as `cf39c293be08aa8bcd1a080ea9d613295b54ff6d`; `FontRegistry.tsx` sets `done` before `cancelRender` and fails closed without the prior spurious continuation.
- The release workflow now materializes the immutable private font package, verifies all 80 files against `fonts.manifest`, and feeds the same runtime path.
- Annotated `engine/v0.1.8` passed release run `33990500367` and has a published GitHub Release.

## Disposition

The stream's code branch remains historical evidence only. Do not revive, merge, cherry-pick, or reinterpret it as the selected delivery mechanism. Any surviving font-release work belongs to the later release-hardening and font-package chains.

## Channel audit

All decisions and ruling requests for this closeout are filed in the SOW chain or RULING-424: yes.

## Resume pointer

No successor implementation act exists. A future reader verifies RULING-424, current trunk, PR #119, PR #122, and the latest published engine release; a contradiction reopens a new incident, not this voided branch.
