---
design: workspace-triple
project: zeocore
genre: design
created: 2026-08-31
status: DECIDED
decided_into: projects/zeocore/ruling/RULING-408-workspace-designs-decided.md
---

QUESTION: RULING-406 decision 2 ruled one request-builder per API and explicitly NOT shared. What is each builder's internal shape, given that Docs and Slides need opposite ordering policies?

APPROACHES:
- name: A — thin ordered list; caller owns correctness
  evidence: "Each builder is a list plus a `.execute()`. Cheapest to write. But the ordering hazard is real and asymmetric: Docs must REVERSE-SORT by index so earlier edits do not invalidate later ones, while Slides must PRESERVE caller order because request N+1 references an `objectId` created by request N. Opposite policies — which is exactly why RULING-406 ruled against a shared builder."
  tradeoff: "Pushes the one genuinely hard part onto the caller. A junior-facing library that hands a user a footgun and documents it has, by RULING-356 s6's standing correction, made the documented happy path the security surface."
- name: B — policy-per-builder, enforced internally, index-free public methods
  evidence: "RULING-406 decision 3 already ruled the Docs index hazard is neutralized BY DESIGN, not by testing: `replace_text` and `append_text` are the headline methods, both index-free by construction. This approach extends the same principle to the builder — `DocsRequestBuilder` reverse-sorts internally; `SlidesRequestBuilder` preserves order and generates `objectId`s so the caller never invents one."
  tradeoff: "Two builders with genuinely different internals, so more code and no shared test surface. Slides additionally needs placeholder mappings and EMU geometry, which have no Docs analogue."
- name: C — builders emit an intermediate op-list; a per-API compiler orders it
  evidence: "Separates 'what the caller wants' from 'what order Google needs'. Handles the Docs/Slides split cleanly and generalizes to Sheets' 69 kinds."
  tradeoff: "Invents a second vocabulary the user must learn on top of Google's own. Estimation risk is real: this is the approach most likely to grow past the curated surface RULING-406 decision 6 bounded."

NOT DECIDING HERE: whether the builders are public API or internal; the EMU-geometry helper surface for Slides; `fields`-mask derivation for Docs updates; and whether Sheets gets a builder at all, given that `spreadsheets.values.*` (10 of its 17 methods, verified from discovery) bypasses batchUpdate entirely.
