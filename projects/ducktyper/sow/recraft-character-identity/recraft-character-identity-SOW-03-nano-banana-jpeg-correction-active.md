---
sow: recraft-character-identity
project: ducktyper
n: 3
rev: 3
schema_rev: 17
incarnation: 009ad471
created: 2026-08-24
updated: 2026-08-24
supersedes: 2
requested_by: "operator correction 2026-08-24: Nano Banana PNG transport, JPEG output, then credit-gated Recraft vector proof"
status: DRAFT
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-nano-banana-profrod-blink-pilot-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-nano-banana-profrod-blink-pilot-20260824
branch: stream/nano-banana-profrod-blink-pilot-20260824
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: ducktyper@b0428136da4c29b123754cbc6bcc649549869758
done_when: "One corrected Nano Banana JPEG-output attempt is proven with canonical-SVG/transport/result/difference evidence; vectorization runs only after an affirmative live credit check and otherwise stops with the raster quarantined."
resume_cost: 1
standdown_cause: GATE-CLOSED
standdown_ground: "No mutation has occurred under this successor yet. Provider response from SOW-02 proves image/png is invalid only for response_format.mime_type; it does not invalidate the documented PNG image input."
next_three_acts:
  - "Render canonical ProfRod SVG to a measured PNG carrier and record command, dimensions, and hashes under SA_Media/tmp."
  - "Make one same-model Nano Banana request with the literal prompt and image/jpeg response MIME; create raster review evidence."
  - "Read Recraft credit availability before any vectorize call; vectorize once only on affirmative availability, else file a resting finding naming replenishment as the sole prerequisite."
restaufwand: 2
ledger:
  - claim: correction-preserves-canonical-svg-while-changing-only-provider-rejected-output-field
    state: DRAFT
    commit: org@pending
    gate: "pre-call source and request manifest"
    check: "Pending: canonical SVG hash plus measured PNG carrier hash/dimensions, literal prompt, same model gemini-3.1-flash-image, and response_format.mime_type image/jpeg."
---

# SOW-03 — Nano Banana JPEG output correction with credit-gated SVG proof

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** DRAFT

## Corrected contract

SOW-02’s only provider error was the output MIME: Gemini rejected
`response_format.mime_type: image/png` and explicitly required `image/jpeg`.
The Nano Banana input remains a deterministic, measured PNG rendered from the
canonical genuine ProfRod SVG; no historical PNG becomes authoritative.

The sole Nano Banana call keeps the same model and exact text:

> Create an image of Rod with his eyes blinking, keep the same style and pose, don't change anything. The only difference must be that the eyes are blinking.

If it returns an image, it remains a quarantined JPEG review artifact. A single
Recraft vectorization is conditional on an affirmative, live credit-availability
check immediately before the call. A low/empty balance stops conversion without
a blind spend attempt. Any SVG must then pass structural genuine-vector and
no-embedded-raster checks plus source/result/difference evidence. Operator eyes
are required before every promotion or wiring action.
