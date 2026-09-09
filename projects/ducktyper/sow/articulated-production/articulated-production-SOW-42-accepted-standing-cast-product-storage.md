---
sow: articulated-production
n: 42
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Complete facial construction and the existing rigging program with reviewed
  evidence
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-09 accepts standing cast and requests DuckTyper
  PR and durable storage
---

# Accepted standing cast preserved in DuckTyper and remote media storage

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Continues SOW41. The operator accepted standing-review-v7: “this looks really good, the
chracters are feeling alive”, then requested the DuckTyper PR and durable storage.
The accepted faces, blinking and small standing tilts for all three characters are now
operator-approved within that viewed result. The earlier SOW41 perceptual wait is answered.
The broader rigging program remains open with restaufwand3; no walking/head/limb gestures,
canonical-host qualification or live Runtime authorization is inferred.

DuckTyper source commit501ca45b9f8bd408bcaae6b4b817e1d5333a4791 on branch
principal/accepted-standing-cast-20260909, based on main d6007da7. Product PR: https://github.com/rodriveracom/ducktyper/pull/150.
No renderer behavior change was needed: the accepted acting was authored through the
already merged shared IR/episode engine. This PR preserves the actual six complete
productions, lowered speech tracks, raster inventories, motion profiles, acceptance pins,
media ledger and recovery documentation as product source under content/rigging/standing-cast-v1
and docs/rigging/standing-cast-v1.md. Character personality remains content, not engine constants.
No prior authored episode is automatically changed. Private proof tools stay in org.

Seven new product tests cover six admitted productions and all747resolvedframes: separate
eye/mouth/body layers and matrices, exact blink schedules, unit determinant/scale, no shear,
bounded tilts, retained articulated pieces, inventories and idle endpoint paint states.
Rigging CI now includes content/rigging changes. Full dt verify passed with Node24 and
CHOKIDAR_USEPOLLING=true; log /tmp/dtp3-standing-product-verify-v2.log,2137lines, no nonzero
subprocess/test-summary lines. Initial strict lint caught untyped JSON in the new test;
Zod parsing fixed the test before commit. The first idle endpoint assertion compared eye
key provenance as well as paint; endpoint keys legitimately differ, so the corrected test
compares parts, matrices and selected state. No source artwork changed for these repairs.

The first push hook attempt omitted polling and hit the known native Mac watcher timeout
in packages/studio postiz-watcher.test.ts. RETRY used the same supported polling backend
as the green full gate, preserving every hook. Successful push log:
/tmp/dtp3-standing-product-push-v2.log. The earlier PR-create attempt ran before the first
push completed and created no PR; final PR was created only after successful branch push.

Remote media storage:
https://github.com/rodriveracom/ducktyper/releases/tag/cast-standing-2026-09-09-v1
Archive standing-cast-2026-09-09-v1.tar.gz,436079432bytes,2053regularfiles, SHA256
027dbb27c7db814328cea5e2bcb478180a8a63b3a61fe09b956d3f17a7902ce5.
It contains the four final artifact roots and the three original pre-standing source
moment/props pairs. The complete member manifest is a separate release asset. Render
binaries remain outside Git history. Every archive member was read back against its
source hash. A real download from GitHub exactly matched the archive size/hash, also
matching the GitHub server digest. A fresh extraction plus the product-owned IR rendered
all six pinned blink-frame PNGs byte-exactly. Recovery report:
projects/ducktyper/briefs/evidence/standing-cast-recovery-v1-2026-09-09.json.

Archive construction code is dtp3-standing-archive-v1.py. Its initial header predates
execution; the completed round trip and publication receipt are the final proof record.
Bible standing-acting-v4 records operator acceptance and product/media ownership while
retaining v3's construction and evidence. Product archive.json gives the release and
archive pin; manifest.json pins source inputs and the approved review, and media-files.json
retains all1672earlier reviewed-output entries. The full archive-member manifest also
covers auxiliary browser evidence and source recovery inputs outside that older ledger.

The large archive is recovery storage, never an elder attachment. Their single flat
Markdown remains662481bytes at org d978d1de. The issue update links product PR and storage;
it requests no redundant art review. No provider call, new dependency or production rollout.

NEXT: review/merge the product PR. Resume future creative work from this accepted snapshot,
new version names and explicit coupled angle/support changes. Preserve Mator's mechanical
shutter, ProfRod's accepted smile, Quackster's complete beak and independent eye layers.
Automated paint qualification remains UNKNOWN despite this scoped human acceptance.

Publication read-back receipt: standing-cast-storage-publication-v1-2026-09-09.json.
Issue update https://github.com/rodriveracom/org-zeroemployeeorg/issues/612#issuecomment-5595273385
The release tag and PR head both resolve to the exact product commit above.
