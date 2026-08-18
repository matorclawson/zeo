---
ruling: "298"
title: "The sovereignagents rename (RULING-296) does NOT extend to the @sa/ npm workspace
  scope (691 files, ~20 packages), packages/brand/src/primitives/SovereignGrid.tsx, or
  services/character-agents/shared/src/sovereign_agent_runtime/ (which pins a real pip
  dependency sovereign-agent>=0.3,<0.4) -- all three correctly left untouched by
  rename-SOW-2's own escalation rather than guessed at; ruled explicitly out of scope for
  the brand-rename charter, not silently folded in"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "rename#2 -- rename-SOW-2-brand-descriptor-and-45-file-sweep-scope-question.md
  (status: RULING-REQUESTED), filed by rename-sovereignagents-zeroemployee-v1 after a
  fresh inventory found 3 real, load-bearing findings outside RULING-296/its charter's
  own scoped blast radius"
created: 2026-08-18
updated: 2026-08-18
landing_commit: self
binds: [rename]
binds-class: role
conformance: "RULING-296's rename SOW (rename-SOW-2, SHIPPED per its own ledger for
  everything in scope) closes clean at its current state -- do not fold these 3 items into
  its restaufwand as if they were simply deferred pieces of the same task; they are a
  different question. If the @sa/ npm-scope rename is ever wanted, it gets its own charter
  (a real, separate, ~691-file/~20-package infrastructure change, not a brand-string
  sweep) -- not chartered here, not implied as inevitable. SovereignGrid.tsx and
  sovereign_agent_runtime/ stay named as-is unless/until a future real reason to touch
  either surfaces on its own"
genre: ruling
---

# RULING-298 — three real findings, correctly not guessed at, ruled out of scope

## 0 — what happened

`rename-sovereignagents-zeroemployee-v1` shipped RULING-296's full chartered scope
cleanly (brand descriptor core, 40 further live-identifier files, real recompilation, real
behavioral proof of default-brand resolution, all 4 gates green, Speechmatics exclusion
confirmed untouched). During its own fresh inventory it found three real things NOT covered
by RULING-296's own scoping grep or its two resolved open questions, and — correctly, per
this whole session's standing discipline against guessing at real-world facts — left all
three genuinely untouched rather than act on a lean:

1. **`@sa/` — the npm workspace scope for ~20 packages, appearing in 691 files repo-wide**
   (`@sa/core`, `@sa/cli`, `@sa/llm`, `@sa/studio`, and others). Almost certainly short for
   "Sovereign Agents," but RULING-296's own grep pattern (`sovereignagents|sovereign
   agents|sovereign-agents`) does not match bare `@sa/`, so this was invisible to the
   original scoping entirely — not an oversight in RULING-296, a genuinely different string
   pattern.
2. **`packages/brand/src/primitives/SovereignGrid.tsx`** — a visual-design grid primitive
   using "Sovereign" as a design adjective in its own name. Read directly by the stream:
   nothing in the file or its 6 call sites ties it to the brand specifically; it reads as
   incidental word reuse inside a package that is itself brand-neutral/multi-brand
   (consistent with RULING-091's own brand-neutral-package framing).
3. **`services/character-agents/shared/src/sovereign_agent_runtime/`** — a Python package
   whose `pyproject.toml` pins a real hard dependency, `sovereign-agent>=0.3,<0.4`, with a
   comment reading "hard dependency per the SOW" and a pytest marker naming "Sovereign Agent
   v0.3" as a real integration service. **This is exactly the class of fact RULING-296 §0
   already named as requiring confirmation before touching** — "a separate `sovereign-agent`
   OSS package... this rename might collide with" — now found to genuinely exist, not
   hypothetical.

## 1 — the ruling

**All three are ruled OUT OF SCOPE for the `rename` charter (RULING-296).** Agreeing with
the stream's own correctly-reasoned lean, made official rather than left as a
recommendation:

- **`@sa/` npm-scope rename**: real, large (691 files, ~20 packages), genuinely
  infrastructure-scale work — this is a workspace-naming change with real build-tooling,
  import-path, and publish-surface consequences, categorically different from a
  customer-facing brand string (domain/handle/descriptor id). If ever wanted, it is its own
  charter, sequenced and gated on its own terms, not a rename-SOW restaufwand item. **Not
  chartered here.** No standing instruction currently requests it; do not treat this ruling
  as implying it will happen.
- **`SovereignGrid.tsx`**: stays named as-is. The stream's own reading (incidental word
  reuse in a brand-neutral primitive) is accepted without requiring further investigation —
  low stakes, easily revisited later if a real reason to rename it surfaces (e.g. active
  confusion in practice), not worth a dedicated pass now.
- **`sovereign_agent_runtime/`'s pip dependency**: stays named as-is. **Do not rename or
  touch this without first confirming, directly and specifically, whether `sovereign-agent`
  on PyPI (or wherever this dependency actually resolves from) is a real external package
  this repo depends on** — same discipline as the Speechmatics `appId` exclusion RULING-296
  §4 already established, applied here to a second, real instance of the same risk class.
  This is not resolved by this ruling; it is named as requiring its own future confirmation
  if anyone ever wants to touch it, exactly as the stream itself recommended.

## 2 — disposition

`rename-SOW-2` closes clean — its own `done_when` is fully met for everything actually
chartered; this ruling answers its one open `RULING-REQUESTED` item and the SOW may be
marked `SHIPPED` (not `BLOCKED`/`HELD`) on Master's next pass over it. RULING-296's rename
work is COMPLETE as chartered; this ruling does not reopen or extend it.

## CHANNEL AUDIT

The stream's own three findings are reproduced accurately from its filed SOW (`rename-SOW-2`
§1), not reinterpreted. The ruling accepts the stream's own reasoning rather than
re-deriving it independently — a deliberate choice given the stream already did real,
careful work (reading `SovereignGrid.tsx` and its call sites directly, reading the actual
`pyproject.toml` dependency pin) that this ruling has no reason to redo; Master's role here
is judgment on SCOPE (does this belong in the rename charter), not re-verification of facts
the stream already verified competently.
