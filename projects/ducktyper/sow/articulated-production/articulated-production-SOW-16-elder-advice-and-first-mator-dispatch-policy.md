---
sow: articulated-production
n: 16
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-08 to consume elders feedback and continue
  merged sprite commissioning
branch: master/dtp3-rigging-20260907
incarnation: principal-ducktyper-dtp3-20260907-codex
issue_first: true
next_three_acts:
- Dispatch one hash-pinned Mator image attempt with raw-first inspection and no automatic
  retry
- Measure grid occupancy, palette keying and scale evidence and correct the observed
  image defect
- Publish original and diagnostic media with a single flat Markdown evidence record
  and continue cast rig admission
---

# Elder advice disposition and first Mator dispatch policy

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

Continues SOW15 after PR628 merged at eb41d2a8cde625095ba4e81c06c46c561bab3260.
The handoff verifier at issue612 comment5578405981 verifies the 96142-byte packet and
seven records, asks for no new review and explicitly does not qualify generated art.
Steward comment5578410471, message msg_2da8f887-0179-4da3-ac17-0d4a207d15fc, supplies
four advisory notes and says none blocks the first Mator call. Both were read in full.

N4 measured first: XML traversal of the exact three canonical SVGs finds no semantic limb
groups. ProfRod has 203 paths and no groups/ids; Mator has 612 paths, no groups and only
43 gradient ids; Quackster has 1726 paths inside one unnamed mask group, plus gradients
and a mask id. No deterministic named-limb export shortcut exists in these sources.
This does not prove path segmentation is impossible; it rules out the specific cheap
named-group extraction. Generation proceeds as chartered. Raw XML census is retained at
code .llm/rigging/canonical-svg-groups-v1.json.

N1 adopted as diagnostics, with limits: generated cell scale is unknown even when the
prompt requests common scale. Register visible reference regions with recorded scale and
translation, report the search range/boundary hits/residual, and abstain for occluded,
ambiguous or redesigned parts. The suggestion's 0.4–1.2 scale range is not universal:
the requested 0.625 reference-to-sheet scale implies a sheet-to-reference factor 1.6.
Do not accept a transform or identity based on IoU alone, or fit full hidden silhouettes
to a whole-body reference where those pixels were never visible. Joint/rest placement
needs explicit landmarks and seam/extreme-pose evidence.

N2 adopted as a separately inspectable candidate matte, not a blanket closure of L2.
Zero canonical pixels near green is useful prior evidence; generated art may introduce
green, cavities or palette drift. Retain original, border-only mask and all-component
candidate. Record interior component count/areas/bounds per cell before any choice.
The all-component candidate keys near-green components at distance24 with area >=4;
smaller components remain reported. Large or semantic-ambiguous removals require masks
or source corrections. No automatic canonical admission follows from the palette fact.

N3 policy fixed before dispatch: inspect the original output first, unkeyed and unmodified.
Then generate separate diagnostic previews: border-key only; interior-key candidate;
interior-key plus an optional two-pixel edge-band clamp G<=max(R,B)+24. Record changed
pixel counts and parameters. Mator's turquoise can legitimately exceed that clamp, so
it is never automatically selected as corrected color. Preserve all original bytes.
No product cel-preparer behavior or production alpha policy changes in this experiment.

One first Mator request uses the SOW15 prompt, model gemini-3.1-flash-image and 2K square
PNG response request, pinned against source and transport hashes. Preflight and the
request/inspection policy are persisted before the single POST; a dispatch marker is
written and synced before network. Timeout or lost response after send is ambiguous,
never blindly retried. Consume only final model_output image content from a completed
interaction, ignoring thoughts and user_input. Preserve requested versus observed MIME,
size, model and usage. Missing/wrong output is a recorded failed artifact admission,
not permission for an invisible replacement request.

Correction to the earlier usage limitation: the old pilot manifest's response.usage is
null because its writer looked only for usage_metadata/usageMetadata. Reading the raw
Mator provider-response.json today finds a real top-level usage object: 1698 total tokens,
294 input and 1404 output. The old record is not rewritten. The new pilot records raw
usage directly; no dollar cost is inferred without pricing/account evidence.

This is an operator-authorized direct API pilot under standing delegation, not a Runtime
effect. The credential remains process-local. No elders review, Master permission or
production cast promotion is inferred. The image-generation skill's reference and edit
iteration guidance applies; the user's explicit Nano Banana route governs the provider.
All broader SOW03 scope remains open, including real parts, facial channels, cast variant
compatibility, Runtime-owned transport and operator/canonical painter qualification.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
