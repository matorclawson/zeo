---
ruling: "207"
title: "Two ProfRod poses (ready-to-work, building-midcentury-tools) are registered under short aliases (working, building) while every sibling pose uses the act-* name pattern — two course files correctly followed that pattern and silently fell back to the wrong pose at render time; the registry gains act-* aliases pointing at the SAME already-vendored assets, nothing is copied from ducktyper"
authority: master
scope: stream:local-dev-resilience
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: pasted a make dev log showing two profrodVariant fallback warnings, asked to find those poses in zeroemployeeorg/ducktyper and copy them in without touching or removing anything there"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [local-dev-resilience, master]
genre: ruling
conformance: "src/assets-local/characters/ProfRodTypes.ts's PROFROD_POSES gains \"act-ready-to-work\" and \"act-building-midcentury-tools\" as additional keys; ProfRodRegistry.ts's PROFROD_ASSETS maps both to the SAME already-vendored webp files the existing \"working\"/\"building\" keys already use (no new import, no new file); tsc's mapped-type check stays green; the two affected courses (agentic-coding-with-cursor, langgraph-agent-orchestration) render their correct intended pose, confirmed by render-check and by the make dev log itself no longer printing the fallback warning for either course"
---

# RULING-207 — same pixels, two names; give both names a home

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (small, scoped fix).

Cites: `src/assets-local/characters/ProfRodTypes.ts` and `ProfRodRegistry.ts` (both read in full
this session — the mapped-type contract, "poses, assets and alt-texts must agree EXACTLY or tsc
fails," is the mechanism this ruling extends rather than works around) · `src/data/courses.ts:242`
(the fallback-and-warn behavior that surfaced this, confirmed intentional and correct — a course
data bug should be loud, not silently swallowed, and this ruling does not change that behavior for
any GENUINELY unknown variant, only closes the gap for these two specific known-but-misnamed ones).

## 0 — WHAT WAS ACTUALLY WRONG (confirmed by direct trace this session, not assumed)

The operator's `make dev` log showed two warnings: `Course profrodVariant "act-ready-to-work" is
not a known Prof Rod pose; using "seedling"` and `...  "act-building-midcentury-tools" is not a
known Prof Rod pose; using "rocket"`. The operator's own first instinct — that these poses might be
missing from this repo and need copying from `zeroemployeeorg/ducktyper` — was reasonable given the
warning's own wording ("not a known pose"), but confirmed WRONG by direct trace:

- `src/assets/profrod/profrod-act-ready-to-work.webp` and `profrod-act-building-midcentury-tools.
  webp` **already exist on disk in this repo**, already vendored from ducktyper (per both registry
  files' own header comment: "Assets vendored at ducktyper@be004a6d").
- `ProfRodRegistry.ts` already imports and maps both files — but under the pose keys `"working"`
  and `"building"`, not `"act-ready-to-work"`/`"act-building-midcentury-tools"`.
- Every OTHER course in `content/courses/*/_course.md` that sets `profrodVariant` uses the full
  `act-*` name (`act-explaining-desk-edge`, `act-gold-star`, `act-pointing-at-data-insights-
  chalkboard`, `act-searching-magnifier`, `act-reading-aloud` — all confirmed present as registry
  keys, all working correctly) — so the two courses that hit this warning
  (`agentic-coding-with-cursor` and `langgraph-agent-orchestration`) followed the site's own
  established convention correctly. **The registry is the inconsistent one**, not the course
  authors: two poses out of twenty-five got a short alias instead of the `act-*` pattern every
  other pose uses, for no reason findable in either file's own history or comments.

**Nothing needs copying from `zeroemployeeorg/ducktyper`.** The operator's own instruction to leave
that repo completely untouched (no removal, no modification, copy-only) is honored trivially,
because this ruling does not touch that repo at all — the fix is entirely inside `profrod-site`,
reusing assets already vendored here.

## 1 — THE FIX

In `src/assets-local/characters/ProfRodTypes.ts`'s `PROFROD_POSES` array: add
`"act-ready-to-work"` and `"act-building-midcentury-tools"` as two new entries. The existing
`"working"` and `"building"` entries are LEFT IN PLACE, not removed or renamed — grep confirms
whether anything else in the codebase already references those two short keys directly before
touching them; if something does, this ruling explicitly does not touch it (aliases coexist,
removing a live reference is out of scope for this fix).

In `src/assets-local/characters/ProfRodRegistry.ts`'s `PROFROD_ASSETS` mapped-type object: add
`"act-ready-to-work": profrodWorking` and `"act-building-midcentury-tools": profrodBuilding` —
reusing the SAME already-imported variables the existing `working`/`building` keys already point
at. No new `import`, no new file, no new asset. Two entries added to an object that already
constructs from these exact variables.

`tsc`'s own mapped-type enforcement (`{ [K in ProfRodVariant]: string }`, both files' own header
comment: "must agree EXACTLY or tsc fails") is the correctness proof here — if `ProfRodTypes.ts`
and `ProfRodRegistry.ts` fall out of sync after this edit, the build fails loudly, not silently.
This is the same mechanism, extended by two entries, not bypassed.

## 2 — WHY ALIASES, NOT A RENAME

Renaming `"working"`/`"building"` to their `act-*` equivalents outright was considered and
rejected: it risks a silent breakage anywhere else in the codebase that already references those
short keys directly (`src/views/Lab.tsx:90` and `src/views/OpenSource.tsx:143` were confirmed this
session to use `profrodVariant="working"`/`"building"` literally — a rename would break those call
sites' own type-check unless also updated, which is a wider, riskier blast radius than this fix
needs). Adding two new keys pointing at the same asset is strictly additive: existing callers keep
working unchanged, the two courses that used the site's own `act-*` convention correctly now
resolve to their intended pose, and nothing is removed.

## 3 — WHAT THIS DOES NOT AUTHORIZE

Does not touch `zeroemployeeorg/ducktyper` in any way — confirmed unnecessary, per s0. Does not
remove or rename the existing `"working"`/`"building"` short keys, or touch their two known call
sites (`Lab.tsx`, `OpenSource.tsx`). Does not change `data/courses.ts`'s own fallback-and-warn
behavior for genuinely unknown variants — a course author who typo's a pose name that truly doesn't
exist should still see a loud warning and a safe fallback, unchanged. Does not audit or fix any
other potential naming mismatch beyond these two specific, confirmed cases — if a stream finds
another pose with the same short-alias-vs-act-* gap while making this fix, name it as a separate
finding rather than silently expanding this ruling's own scope.

## 4 — VERIFICATION OWED

`npx tsc --noEmit` (or the repo's own typecheck target) green, confirming the mapped type still
holds. `make render-check` against both affected courses' pages
(`/courses/agentic-coding-with-cursor`, `/courses/langgraph-agent-orchestration`) confirming a real
render. A fresh `make dev` run loading both course pages, confirming the two specific fallback
warning lines no longer appear in the server log — the exact symptom the operator pasted, gone.

*The warning was doing its job — it caught a real mismatch. The mismatch just wasn't where the
first read of it suggested.*

— PROFROD Master, 2026-08-20, at the operator's direct instruction.
