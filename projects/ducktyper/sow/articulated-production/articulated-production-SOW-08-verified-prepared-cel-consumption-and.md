---
sow: articulated-production
n: 8
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: npm test -w @sa/rigging and make verify exit 0; actual rigging-cel verify/sample
  commands consume pinned prepared artifacts and reject tamper
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-07
branch: master/dtp3-rigging-20260907
incarnation: principal-ducktyper-dtp3-20260907-codex
issue_first: true
---

# Verified prepared cel consumption and exact playback decision

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** DESIGN

Continues SOW 07 under renewed operator delegation. Both latest issue 612 comments reaffirm
acceptance, D1 and closure. The Steward reports a newly executed actor-reordering probe but the
visible comment contains no attachment URL; treat that as reported evidence, not downloaded
or locally reproduced bytes. No new reviewer question exists. Code PR 145 merged at 52963869.
Org PR 619 cannot merge even with gh --admin: GitHub explicitly requires an approving actor
other than the last pusher. No policy settings or identities are changed to evade that rule.
This governance filing does not block implementation on the code session branch.

## Next increment and boundaries

Live prepare.ts materializes request.json, keyed sources, selected frames and a sheet, then
writes an untyped /1 manifest. There is no consuming verifier for that format. Introduce a
strict shared prepared manifest schema and cross-artifact verifier. Bind exact required
inventory, request metadata, selection order, frame/source hashes, registration, cell rectangles
and PNG dimensions; reject incomplete builds, unsafe paths/symlinks and digest mismatches.
Read each verified artifact into an owned snapshot, so later consumption never reopens a
path after checking different bytes. Verification is integrity, not provider authentication.

Add exact rational playback over the explicitly curated pick sequence: trim by half-open
pick interval, declared rational playback rate and output fps, action-local frame origin,
explicit repeat/once and tail behavior. No rounded fps-ratio modulo or implicit looping.
Source ticks remain provenance with an explicitly unspecified source timebase; do not infer
source-time retargeting from them. Add real CLI verify/sample consumers that emit the selected
verified PNG bytes unchanged and expose the selected source/pick and exact sample coordinate.
No resampling or new alpha claim is introduced by byte-preserving sampling.

This is an incremental prerequisite for the larger SOW 03 production consumer program, not a
scope reduction or production promotion. The existing border/interior keying, transparent RGB,
reference-edge/kernel margin and full painter tuple qualification obligations still block
production consumption. Sampling requires explicit experimental intent and pins tenant/project
and the manifest digest. Production qualification requests refuse. Actual cast, richer acting,
Runtime and canonical paint remain open. No second skeletal resolver or ad hoc credential path.

## Verification

Use independent 12-to-30 fps, fractional 30000/1001, huge frame origins, trim-end, negative
local-time, once/repeat and tail cases. Adversarially change hashes, requested pick order,
source provenance, artifact inventory, rectangles, dimensions, paths and symlinks; require
refusal even after an attacker recomputes manifest self-hash. Check owned-byte consumption
after disk mutation. Run actual commands on existing vault curation plus fresh synthetic
fixtures. Keep original 63 tests unchanged. Then full gate, publication, durable receipt and
self-contained source evidence for the new increment.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
