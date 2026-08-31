---
sow: render-taxonomy
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Operator directive 2026-08-31 (render taxonomy), transcribed and routed by Sparring msg_4bc1e916-2d71-4b20-a859-c93723ccdbf6 directive 2"
branch: master/ducktyper-render-taxonomy-20260831
last_head_sow_repo: 442e97dd6758585d22a152a0696c80678bf796e8
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: HUMAN-REVIEW
standdown_ground: "Charter only. The render-cli change is engine work held behind RULING-383 and is not authorized by this filing; it needs its own bounded execution charter."
next_three_acts: ["Principal sequences this against D5 and the S6 containment lane", "bounded execution charter for the render-cli change", "migrate nothing — new writes only"]
---

# SOW-01 — brand-first render root taxonomy

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

Charter for the Operator's render-taxonomy directive. **This filing changes no
code.** The engine change it describes is not authorized here.

## The directive

`SA_MEDIA/renders/` must become **brand-first**:

    renders/<brand>/<surface>/<slug>/<ts>/

with the same surface hierarchy under each brand, **so `zeroemployeeorg` and
`profrod` renders never mix.**

## Ground, measured

Today's layout is **surface-first and unbranded**. Five surface directories sit
directly under `renders/`: `comic-slides`, `comics-legacy`, `covers`,
`episodes`, `hud`. Across them are **137 timestamped roots**.

Today's Packet B run rendered **for `zero-employee`** and landed in the
unbranded path — the exact mixing the directive exists to stop.

## A correction to the routing note, and it matters for the fix

The routing said the *"manifest carries the brand it already knows."* Checked
against bytes, that is **half true**, and the half that is false is the half the
taxonomy would depend on:

- **`carousel.manifest.json` DOES carry it:** `requestedBrand: "zero-employee"`,
  `resolvedBrand: "zero-employee"`, `brandDescriptorHash:
  "3419c79fe76d2270be4c2d6a560206b32fbcace5d8b6a4a893cc71b524762d9f"`.
- **`manifest.json`, the RULING-354 run-provenance record, carries
  `"brand": null`** — the field exists and is empty, in the very run that
  resolved a brand successfully.

So the brand **is** known at render time and **is** recorded — in the surface
manifest, not the provenance manifest. The taxonomy can source it from
`resolvedBrand`. And the null in the provenance manifest is its own defect worth
folding into the same bounded change, because a provenance record that omits the
one field the new path depends on will silently reintroduce unbranded writes.

## What the bounded change must do

1. **New writes go brand-first**, sourcing the brand from the already-resolved
   value rather than a new input.
2. **Existing roots stay exactly where they landed.** Append-don't-revert applies
   to artifacts as much as to SOWs: 137 roots are cited by hash in filed
   evidence, and moving them would break every citation. **No migration. No
   backfill. No cleanup.**
3. **Populate `brand` in the RULING-354 provenance manifest** so the record
   matches the path.
4. **Fail closed on an unresolved brand.** If the brand cannot be resolved, the
   render refuses rather than falling back to an unbranded path — otherwise the
   old mixing returns silently at exactly the moment the brand is unknown.
5. Amend the RULING-354 taxonomy text so doctrine and behaviour agree.

## Verification the execution charter must require

A failing control on item 4: an unresolved brand **must** make the render go red,
demonstrated by injection, not asserted. A path change that cannot refuse is a
convention, not a guarantee — and this program has returned packets three times
for instruments that could not go red.

Plus: byte-identity of artifacts across the path change (same bytes, new
location), and proof that no existing root moved.

## Not authorized by this filing

This is a **charter**, not an execution. The render-cli change is engine work and
sits behind RULING-383 with all production mutation. No code, no path change, no
migration is performed here. Principal sequences it against D5 and the S6
containment lane; execution needs its own bounded charter.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
