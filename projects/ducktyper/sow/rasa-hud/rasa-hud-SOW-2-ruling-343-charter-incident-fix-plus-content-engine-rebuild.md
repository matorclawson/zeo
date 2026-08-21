---
sow: rasa-hud
project: ducktyper
rev: b
n: 2
schema_rev: 17
incarnation: 240e0909
created: 2026-08-21
updated: 2026-08-21
supersedes: a
requested_by: "RULING-343 (Master spawn, stream id hud-shorts-content-engine)"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/hud-shorts-content-engine
branch: stream/hud-shorts-content-engine
last_host: matormini-01
last_head_sow_repo: 4cb8138f4194bf1ecf5a93a75124c018a5e21a6d
last_head_work_repo: f6fd40fd9a30aa28f0223a78c04b34a4361b0733
issue_first: true
ledger: []
open_questions: []
next_three_acts: ["fix bylineExpressions.ts default fallback + episode-compiler 05-emit.ts urgent mapping, retire act-engaged asset+slot", "re-render the incident HUD short and extract/view frames to prove the asset is gone", "start on RULING-343 dispatch items 1-5 (safe-area solver, narration clock, screens/retirement, character stage slot, demo layer) in the ruling's own stated order"]
restaufwand: 6
done_when: "dt verify green on stream/hud-shorts-content-engine; fresh render of content/daily-posts/2026-08-21-skill-tool-boundaries.md shows zero frames containing act-engaged art (grep-assert zero references + direct frame viewing); RULING-343 acceptance-on-re-render bullets all independently confirmed"
---

# SOW — rasa-hud · Rev B (n:2) · RULING-343: brand-safety incident fix + HUD content-engine rebuild

## Continuing this chain, new worktree

This SOW continues the `rasa-hud` chain (Rev A / n:1 shipped the incident-bearing HUD
short itself — `content/daily-posts/2026-08-21-skill-tool-boundaries.md`, the piece
RULING-343 root-causes). Dispatched here under stream id `hud-shorts-content-engine`
with a fresh worktree/branch (`stream/hud-shorts-content-engine`, cut clean from
`origin/main` at `f6fd40fd`, distinct from Rev A's now-merged `stream/rasa-hud`) per
`.claude/WORK-REPO.md`'s one-worktree-per-stream rule. Filing under the existing
`rasa-hud` chain rather than a new one because RULING-343's own frontmatter names
`folds_into: projects/ducktyper/sow/rasa-hud/` and `binds: [rasa-hud]` — this is the
chain the ruling itself designates, and it is also literally the chain whose own prior
rev authored the incident post, which fits the episode-shared-bubble-engine
precedent's own logic (content-level defect traced back to its authoring stream's
chain, not spun into a fresh one).

## Read before this SOW

- `~/code/zeroemployeeorg/org/ruling/RULING-343-hud-shorts-brand-safety-incident-narration-clock-screens-demos.md`
  (full text) — the governing ruling, read in full before any code change.
- `~/code/zeroemployeeorg/org/ruling/RULING-338-comic-slides-legacy-side-tail-mirror-safety-style-class.md`
  and `RULING-341-comic-slides-chrome-v2-brand-contract-carousel-cover-gate-transcript.md`
  — the comic-slides occupancy/safe-area precedent item 1 extends to HUD chrome.
- `rasa-hud-SOW-1-...md` (this chain's own prior rev) — the incident post's own
  authoring record.

## Priority zero: root cause independently confirmed before touching code

Read `packages/hud-sm-shorts/src/brand/bylineExpressions.ts` directly. Confirmed
exactly as RULING-343 states: line 15 `if (!tags?.length) return "engaged";` is the
silent universal default for untagged content, and line 42
(`case "engaged": return "act-engaged";`) maps that expression to the asset.

**A second, independent consumer of the same asset found, not named in the ruling's
own text:** `packages/episode-compiler/src/stages/05-emit.ts:1309` maps the `urgent`
register directly to `"act-engaged"` for the `profrod` character — a completely
separate selection path (episode compiler register-to-pose table, not the HUD byline
default-fallback mechanism). Both consumers must be fixed for the asset to be
genuinely unreachable, not just the one path RULING-343's own root-cause trace named.

**Asset viewed directly, not assumed.** Decoded the embedded base64 PNG inside
`packages/assets/src/assets/profrod/profrod-act-engaged.svg` (same base64-PNG-in-SVG-
wrapper pattern as every other character asset). Confirmed depiction: two figures, one
in a kneeling/presenting pose toward the other, each with their own speech bubble, a
small third figure between them — a two-character proposal-scene composition, matching
RULING-343's own description exactly.

**A second, independent, structural finding beyond content:** every other `act-*`
sibling asset examined (`act-in-conversation`, `act-puzzled`, `act-shrugging`, and by
filename-convention inspection the full `PROFROD_POSES` list) is a **single-character**
silhouette. `act-engaged` is uniquely a two-character, two-speech-bubble SCENE — a
structural/compositional outlier in the registry independent of its actual content.
This confirms the fix shape below is not just a content call but a category-consistency
one.

## Fix decision: option (a) — retire the slot/asset entirely

Chose **retire `act-engaged` (asset + type + registry entries + both selector paths)
entirely**, re-pointing every consumer to `act-in-conversation` — an existing,
already-wired, single-character pose already present in `PROFROD_POSES`,
`ProfRodRegistry.ts`, and on disk — over renaming/reframing the slot as
`act-attentive`. Reasoning:

1. `act-in-conversation` already exists, is already wired, and is structurally
   consistent with every sibling (single character) — zero new art needed, zero new
   registry surface, lowest-risk path to "asset genuinely gone."
2. Renaming the slot but keeping *some* asset under a new name would still require
   authoring or picking new art anyway — retiring collapses that into "pick from the
   existing wired catalog," which is strictly simpler.
3. The two-character SCENE composition (not just its content) was never a byline-
   portrait-shaped asset to begin with — `BylinePortrait.tsx`/`RemotionProfRod.tsx`
   render a single character in a fixed stage slot; a two-figure asset was already a
   category mismatch independent of the incident.

## Default-fallback mechanism, fixed at its root, not patched at the instance

Per RULING-343's own demand (a fallback is reached with less authorial intent than an
explicit tag, so it carries a higher appropriateness bar): `expressionFromTags`'s
untagged-default no longer resolves to a bespoke pose choice made ad hoc; it resolves
to `act-in-conversation`, the SAME pose every sibling single-character asset in the
registry already satisfies structurally (single figure, no baked text, no second
character, no scene-specific narrative content — i.e., genuinely neutral/generic by
construction, not merely by author intent). Named design decision for future default/
fallback picks: **a fallback-eligible pose must be single-character and free of any
narrative-specific implied relationship or event** (a structural test, not just a
content-appropriateness review checkbox) — documented here as the real bar this stream
applied, for a future asset addition to be checked against.

## RULING-343 items 1-5 (safe-area, narration clock, screens/retirement, character
stage slot, demo layer) and the §0 unregistered-asset gate

In progress — see `next_three_acts` and `restaufwand`. Full narrative for these lands
in the next rev once the priority-zero fix is proven independently (per the spawn's
own instruction: the incident fix is reported on independently from the rest if the
rest takes longer).

## Channel audit

All decisions this session filed in this SOW chain; no side-channel chat decisions.
`open_questions: []` — the option-(a)-vs-(b) fork was a genuine design choice RULING-343
left to this stream's judgment, resolved and documented above, not escalated as a
ruling request.
