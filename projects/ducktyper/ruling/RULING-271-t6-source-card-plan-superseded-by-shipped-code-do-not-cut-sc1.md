---
ruling: "271"
title: "T-6's SC-1..SC-5 source-card build plan is SUPERSEDED, not owed: the SC-* chain it describes (plus an SC-8 avatar/theme extension never named in any T-6 document) already shipped on ducktyper main between 2026-06-03 and 2026-07-04, entirely outside this stream's own SOW/ruling governance, confirmed independently by Master against current bytes (a10d0b0a) after T-6-SOW-3's recon found it. Do not cut SC-1. paper-anchor (live Playwright capture) and its E251 gate remain live, uncollapsed, coexisting with source-card -- this is left as a deliberate, undecided state, not silently fixed, because retiring paper-anchor was only ever a soft \"confirm during SC-1\" intention, never a ruled requirement, and no live content currently authors it (grepped 0 hits in content/episodes/)."
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [T-6]
genre: ruling
conformance: "T-6's next filing (if any) scopes fresh work against packages/image/src/sourceCards/ as the real baseline, not against SC-1..SC-5"
cosign: "project-scope, Master-final. Touches no org field, no other project's counter."
---

# RULING-271 — T-6: stop planning SC-1, the plan already shipped by another name

## 0 — verified independently before ruling, not accepted on the stream's word alone

Per this org's TEXTUAL-vs-BEHAVIOURAL discipline, Master independently re-checked T-6-SOW-3's
central claims against live source before ruling on them:

- `git log -1 --format='%h %ad %s' -- content-collections.ts` and `git blame -L 230,240
  content-collections.ts` — unrelated to T-6 directly, cross-checked while verifying a sibling
  stream's claim the same session; confirms the general discipline of not trusting a recon's
  citation without re-deriving at least the load-bearing ones.
- `ls packages/image/src/sourceCards/` and `git log --oneline --follow -- packages/image/src/
  sourceCards/renderSourceCard.ts` — confirms the file exists and its commit `a46784f1` ("feat
  (episode-visuals): render deterministic source cards (T6 pivot)") is real and titled exactly as
  the recon states.
- `grep -rl "paper-anchor\|PaperAnchor" packages/` — confirms `PaperAnchor.tsx`, `SourceCard.tsx`,
  and `StickerImage.tsx` all currently coexist under `packages/episode-visuals/src/anchors/`.
- `grep -rln "paper-anchor\|source-card" content/episodes/` then reading the actual frontmatter/
  body of `content/episodes/903-fixture-e2-paper-anchor.md` — confirms the recon's most load-
  bearing claim exactly: the fixture is *named* `fixture-e2-paper-anchor` but its own frontmatter
  tags read `[fixture, overlay, source-card, arxiv, x, smoke-test]` and its body describes a
  `source-card` pipeline throughout. **Zero live content anywhere authors `kind: paper-anchor`.**

All independently confirmed. T-6-SOW-3's account is accurate, not merely plausible.

## 1 — what happened, and why it slipped every governance seam

`T6-source-card-SOW.md` (this chain's own most-superseding document, dated by an embedded
timestamp of `2026-06-03T15:05:51Z`) named two unknowns to pin before cutting `SC-1`: the
`@sa/image` SSR→PNG render contract, and the current `overlayCacheKey`/`04-resolve` signature. Both
were pinned this session by a `zeo-stream` recon (T-6-SOW-3). Neither answer matches the SOW's own
framing, and both are subsumed by a larger finding: **the SC-1..SC-5 work this recon was gating
already shipped**, commits `17f3f411`/`41723def` (2026-06-03, same calendar day the pivot SOW's own
embedded timestamp falls on) through `a46784f1` (2026-06-05) and `c3dfa3ea` (2026-07-04) — all
ancestors of current `main` (`a10d0b0a`), confirmed by `git merge-base --is-ancestor`.

This is not a ledger error or a double-build risk narrowly avoided — it is a real instance of this
org's own named failure class (18 ghosts tracked elsewhere in this corpus): a pre-schema stream
with zero board visibility, zero ruling engagement (`zeo --inbox T-6`: 0 open/answered/resolved
throughout), whose actual implementation work happened through some other channel entirely and was
never reconciled back into its own SOW chain. The build was real and largely good — it is the
paper trail that failed, not the code.

**An SC-8 extension** (avatar resolution, dark theme, verified badges on X cards —
`packages/image/src/sourceCards/resolveAvatar.ts`, `xCard.ts:28-30`'s `theme`/`verified` params,
exercised by the 903 fixture's own `# <- exercise SC-8` comment) shipped too, named nowhere in
`T6-source-card-SOW.md`'s SC-1..SC-5 chain or any later document this stream tracked. Same failure,
compounding: not just the planned work landing off-ledger, but *additional* unplanned work landing
the same way.

## 2 — the ruling: SC-1 is not chartered; the chain's own plan is superseded

**Do not cut `SC-1`.** Cutting it now would either duplicate the schema/IR/validate layer
`41723def` already shipped, or conflict with it. T-6-SOW-3's own verdict is accepted as correct:
"the SC-* chain this SOW describes is stale; go read the shipped code as the new baseline," not
"proceed to SC-1."

**If the operator or a future session wants further source-card work** (a new outlet preset, for
example), it is scoped as **fresh work against `packages/image/src/sourceCards/` as the real
baseline** — not as a continuation of `SC-1..SC-5`, which no longer describes anything that needs
building. The real entrypoint is `packages/image/src/sourceCards/index.ts`
(`renderArxivCard`/`renderXCard`/`resolveAvatarDataUri`); a new preset follows the
`buildXCardSvg`/`buildArxivCardSvg` pattern (hand-built SVG string → `rasteriseSVG`), not
`ssr/renderBrandPrimitive` — that module is unrelated `@sa/brand` compositing plumbing the SOW
mistakenly inferred the card path went through.

## 3 — `paper-anchor`/`source-card`/`E251` coexistence: named, left alone, not decided here

The as-built state goes further than the SOW's own tentative plan: `episode-ir/src/schema.ts:1093`
keeps all three (`paper-anchor`, `sticker-image`, `source-card`) as co-equal, first-class
`overlayKind` enum members, not an alias or a soft migration. `paper-anchor`'s live Playwright
capture (`resolve-overlays.ts`'s `capturePaperAnchor`, full-page screenshot of
`arxiv.org/abs/<id>`) and its `E251` gate (`overlay-firstpage-unavailable`) are both still
registered and reachable — none of the retirement `T6-source-card-SOW.md` planned ("the entire
deferred PDF-raster decision... are retired") actually happened.

**This ruling does not decide whether to retire `paper-anchor`.** The original plan called this a
soft "confirm during SC-1" question, never a hard requirement, and §0's content grep found zero
live episodes currently authoring `kind: paper-anchor` — meaning the dead code carries no live
authoring risk today, only maintenance-surface cost (two capture paths, one gate, one primitive
nothing currently exercises). That cost is real but not urgent, and a retirement decision deserves
its own scoped look at what `paper-anchor` was actually for (arXiv-recognition anchors specifically,
per the stream's original DoD) before deciding source-card fully subsumes that use case — not a
reflexive cleanup bundled into this ruling. Left exactly as T-6-SOW-3 found it: live, undecided,
named so a future reader does not assume either that it was cleaned up or that no one noticed.

## 4 — what this ruling does not do

- Does not charter any new source-card work — names what a future round would need if the operator
  wants more, does not commission it.
- Does not decide `paper-anchor`'s retirement (§3) — flagged, not ruled.
- Does not touch T-6-SOW-2's four other carry-forward items (T14 IR-consolidation drop, the
  `projectService` lint migration, the `normalize-stickers` decision-not-made, the standing
  authenticity/impersonation risk) — unchanged, still open, out of this ruling's scope.
- Does not investigate how the SC-* work landed outside this stream's governance (which seat, which
  session, why no SOW was filed) — the archaeology is complete enough to rule on; a "why did the
  paper trail fail" investigation would be its own recon if ever wanted, not chartered here.
- Does not close the T-6 stream. It remains HELD, correctly — there is still real, undecided work
  (§3) and four older carry-forward items, just not the SC-1 build the stream's own chain most
  recently pointed at.

## 5 — reception, and the next act

T-6 stays HELD. Its next act, if picked up, is either: (a) the operator names a concrete new
source-card preset or feature to add, scoped against the real baseline per §2, or (b) a future
session takes up `paper-anchor`'s retirement question per §3 as its own small scoped decision. Cite
this ruling and T-6-SOW-3 in whichever SOW does either.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
