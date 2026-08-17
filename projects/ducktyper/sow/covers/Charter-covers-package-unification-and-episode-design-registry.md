---
sow: covers
project: ducktyper
rev: charter
n: 6
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: ACTIVE
lifecycle: WORKING
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "operator, live in-session (2026-08-17): direct instruction to elevate
  packages/image/src/covers into a dedicated cover-authoring package unifying episode-cover
  and the existing comicCover/videoCover systems, framed explicitly as durable
  infrastructure ('not lost by the little claudes', 'an authoring system we can continue
  developing'); COVERS-DESIGN-02-unify-into-a-dedicated-cover-authoring-package.md (DECIDED,
  approach C)"
landing_commit: self
done_when: "a new dedicated package (name TBD by the implementing stream, matching today's
  @sa/ convention pending the separate rename decision -- e.g. @sa/covers) exists, owns:
  (1) the pickDesign-shaped registry pattern already proven by comicCover/videoCover,
  extracted to be genuinely shared infrastructure, not duplicated; (2) a NEW, real,
  Remotion-native multi-layout design registry for numbered-episode covers (at least 2
  genuinely distinct layouts beyond today's single ComicCover.tsx shape, each handling the
  existing 1/2/3+-character cases, each compatible with the existing cross-fade/companion-PNG
  consumption modes); (3) the existing comicCover and videoCover systems continue working
  UNCHANGED in their own live pipelines (regression-free, verified by real re-renders of at
  least one comic-slide and one HUD post through the new package); (4) episode covers
  render through the new registry, selecting among the new layouts, verified by re-rendering
  a real sample of episodes and visually confirming genuine layout (not just background)
  variety; RULING-290's own hand-authored-collision-detection and 57-episode sweep
  requirements are met either by this charter or a clearly-named sibling SOW under the same
  package; all 4 standard gates green"
restaufwand: 0
genre: charter
---

# Charter — a dedicated, durable cover-authoring package (episode-cover + comicCover + videoCover)

## 0 — provenance

The operator, reviewing this session's cover work directly, raised the stakes past the original
bugfix scope: the three existing cover-rendering systems (numbered-episode, comic-slide, HUD
daily-post) should become one dedicated, durably-owned authoring package — not three separately-
built, easily-lost pieces of machinery, explicitly framed as infrastructure future streams
("little claudes") build on and extend, not a one-off fix. `COVERS-DESIGN-02` compared three
real unification approaches with real evidence (rendering-root, character-layout-model, and
prop-shape incompatibilities confirmed at bytes between `ComicCover.tsx` and the Playwright-
still `comicCover` designs) and decided into approach C: keep episode-cover's proven Remotion-
native approach (lowest regression risk to what currently works — the cross-fade transition, the
companion-PNG still-render path, the multi-character layout logic), build NEW Remotion-native
design variety for it following the same registry PATTERN `comicCover`/`videoCover` already
prove works, and unify all three at the package/API level.

## 1 — what this authorizes

**(a) Extract the registry pattern as genuinely shared infrastructure.** The `pickDesign.ts`/
`pickVideoDesign.ts` pattern (aspect-matching + explicit-override selection over a metadata
registry) is real, proven, near-identical code in two places today — make it one real shared
implementation the new package owns, with `comicCover` and `videoCover` becoming consumers of it
rather than each carrying their own copy.

**(b) Build genuinely new Remotion-native episode-cover design variety.** At minimum 2 new
layout components beyond today's single `ComicCover.tsx` shape, each: handling the existing
multi-character cases (1/2/3+ characters — `ComicCover.tsx`'s own branching logic is real prior
art to draw from, not necessarily reusable verbatim), compatible with `EpisodeCover.tsx`'s
existing cross-fade consumption (the video composition still needs a live Remotion component to
fade in/out over the first ~30 frames) and with the companion-PNG still-render path
(`still-cover.mjs`). Selection among these layouts goes through the same registry pattern from
(a), extended with an episode-shaped variant if the exact `ComicAspect`/`PickDesignInput` shapes
from `comicCover` don't cleanly fit episodes' own aspect/character conventions — implementer's
call, state the reasoning.

**(c) Package boundary and naming.** Land this as a new dedicated package under `packages/`
(working name `@sa/covers`, matching today's live convention — NOT a decision to rename or keep
the `@sa/` scope; that is a wholly separate, currently-blocked question pending real-world
account facts the operator must confirm, do not conflate the two). The package owns: the shared
registry infrastructure from (a), the new episode design layouts from (b), and becomes the new
home for `comicCover`'s and `videoCover`'s existing design components (moved, not duplicated,
with their own pipelines re-pointed to import from the new location) — or, if a full move proves
riskier than a thinner shared-core-plus-re-export shape, implementer's call on the exact
migration mechanics, but the end state must be ONE real package other pipelines/streams reach
for, not three scattered locations plus a fourth new one.

**(d) Zero regression to comicCover/videoCover's live pipelines.** Both must continue producing
correct output through whatever the new package structure is, verified by real re-renders
(at least one comic-slide protocol, at least one HUD post/format each) and direct visual
inspection of the output, not just gate-green.

**(e) RULING-290's collision-detection and sweep requirements.** May be satisfied by this same
charter's closing SOW or by a clearly-named sibling SOW under the same `covers/` filing
location — implementer's call on sequencing, but both must land as real, verified work
(detection gate shipped and demonstrated catching the known 958/981 `drift-field` collision;
a real first batch of the 57-episode sweep executed), not deferred indefinitely behind the
bigger package-unification build.

## 2 — what this does not authorize

- No decision on the `@sa/` → (whatever the new scope becomes) package-naming rename — that
  question is explicitly blocked pending real-world account/domain/handle facts only the
  operator can confirm (see the separate rename ruling/charter, filed alongside this one).
  Build under `@sa/covers` as today's live convention; a rename sweep, if and when authorized,
  will touch this package the same as every other `@sa/*` package, not specially.
- No change to `@sa/render-remotion`'s character components' own rendering logic — this charter
  consumes that substrate, does not modify it.
- No change to the profrodai brand-descriptor work (a separate, concurrently-scoped charter) —
  if the new cover-authoring package's design registry needs to be brand-aware (rendering
  correctly for whichever brand descriptor is active), that is a real, expected property (the
  existing systems already read brand descriptors), not new scope to build from scratch here.
- Not a license to touch the speech-bubble geometry or motion-residual tuning lanes — separate,
  already-scoped work this session.

## 3 — governance

File the closing SOW(s) under `projects/ducktyper/sow/covers/`, next sequence number(s) (check
the directory listing first — this charter is n:6, several other covers filings already exist).
Cite this charter and `COVERS-DESIGN-02` as authorization. `commit:` stays PLACEHOLDER_COMMIT /
not-yet-merged until a Master lands it via the standard merge ritual. Given the real scope here
(a new package, real new component builds, a migration of two live pipelines), Master may
reasonably split this into multiple concurrent streams (e.g. one for the registry
extraction + migration, one for the new episode design layouts) rather than one large stream —
implementer/dispatch-time call, not fixed here.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
