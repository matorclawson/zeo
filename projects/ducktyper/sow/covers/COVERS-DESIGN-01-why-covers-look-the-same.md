---
design: covers
project: ducktyper
genre: design
created: 2026-08-17
status: DECIDED
decided_into: "projects/ducktyper/sow/covers/Charter-covers-derive-from-ir-and-export-companion-png.md
  -- approach A (derive from IR) chosen, per real reasoning in that charter's s0"
---

QUESTION: given that per-episode cover-generation logic genuinely exists and genuinely varies
output when given real inputs, how should ~90% of episodes that today silently fall through to
one hardcoded default actually get unique, meaningful cover inputs — derive them automatically
from data the compiler already has, require authors to supply them (and enforce it), or expand
the existing fallback's own randomization space?

## What was actually found (real evidence, not a guess — see full trace in
projects/ducktyper/sow/covers/ once this design closes; investigation done 2026-08-17)

**The composition machinery is not the bug.** `packages/comic-episodes/src/components/
EpisodeCover.tsx` genuinely composes a distinct cover — backdrop variant, palette, character
poses — from whatever input it's given, via `packages/comic-primitives/src/ComicCover.tsx`
(confirmed varying, lines 101-122). This is proven by the two episodes that DO supply real
input: `content/episodes/001-memory-architecture.md` and `002-loops-forever.md` render
genuinely distinct covers from each other.

**The actual defect is one step upstream:** `packages/episode-compiler/src/stages/
05-emit.ts:293-298` and `:1145-1162`. `coverPoses`/`coverBackground` are OPTIONAL episode
frontmatter fields. Grep-confirmed: only 11 of ~90+ episode `.md` files ever set either field.
Every other episode silently collapses to:

```ts
// :293-298
cover: {
  poses: fm.coverPoses ?? Object.fromEntries(fm.characters.map((c) => [c, "default"])),
  background: resolveCoverBackground(fm),
}
// :1156-1161, the no-coverBackground branch
return {
  variant: "starfield",
  palette: "blueprint",
  opacity: 0.35,
  seed: Number.parseInt(fm.id, 10) || 1, // T10-auto-variety (cover)
};
```

Every character gets pose `"default"`. Every background is `starfield`/`blueprint`/opacity
0.35. The ONLY thing that varies across ~89% of episodes is `seed`, which perturbs starfield
dot phase/position — not layout, not palette, not character pose. That is why covers "all look
the same": they are, functionally, the same cover with dots in slightly different places. The
`// T10-auto-variety` comment shows this was already flagged once and partially patched —
randomizing the seed was a real fix for "identical," but an incomplete one for "meaningfully
distinct," which is what the operator actually needs.

**Separately, confirmed real: the HUD-format standalone thumbnail path exists and works, but is
never invoked from any exposed path.** `packages/hud-sm-shorts/src/render/still.mjs`'s
`--thumbnail` flag and `packages/image`'s `generate-hud-sm-shorts-cover`/
`generate-animated-comic-cover` PNG generators are real and wired via `Makefile:1023-1041`, but
`Makefile:935-947` (the actual ship path, `hud-sm-shorts-render`) never sets `--thumbnail`, and
disk-confirmed (`SA_Media/generated/hud-sm-shorts-thumbs/`, `generated/covers/`) both empty,
untouched since May 11 — never run in normal practice.

**No standalone per-episode companion PNG cover exists at all today** — every
`renders/episodes/<slug>/` directory checked (5 different episodes) contains only the `.mp4`;
zero PNG/JPG cover files anywhere in episode output. The operator has asked for this as new
scope: every rendered episode should emit a companion cover PNG suitable for direct upload as
a custom YouTube/Instagram thumbnail.

NOT DECIDING HERE: whether the companion-PNG-export requirement is itself part of THIS design
fork or is settled separately as an obvious charter-direct addition once an approach below is
picked (leaning toward the latter — exporting a PNG is a mechanical consequence of whichever
cover-input approach wins, not itself a forked decision). Also not deciding: the HUD-thumbnail
wiring gap's fix — that is a smaller, non-forked, single-obvious-answer item (wire
`--thumbnail` into the Makefile path that already exists) and should just become its own
charter directly rather than ride this design filing.

APPROACHES:

- name: "A — derive cover inputs automatically from the episode's own compiled IR"
  evidence: >
    The compiler already resolves per-moment scene/background data (packages/episode-ir's
    ResolvedBackground, LivingBackgroundVariant, per-moment `visual.scene`) and already knows
    the full character list (`fm.characters`) before it ever reaches `05-emit.ts`'s cover
    block. A cover-input resolver could pick, e.g., the highest-visual-density moment's
    background variant/palette and vary character poses by their actual role/emotion in that
    moment, instead of a fixed default — using data that already exists, computed at compile
    time, with no new authoring burden.
  tradeoff: >
    Requires writing real selection logic (which moment "represents" the episode is itself a
    judgment call — density? first appearance? a tagged "hero moment"?) and risks producing
    covers that are technically unique but not necessarily GOOD covers (a moment picked by a
    cheap heuristic could still look bland). More compiler-stage code to maintain and test
    against the property "different episodes get different covers, deterministically."

- name: "B — require authors to set coverPoses/coverBackground, and lint-enforce it"
  evidence: >
    The fields and the rendering machinery already exist and already work correctly when set
    — this is the smallest code change (arguably zero code change, just a new content-lint
    rule requiring the fields on every episode, and back-filling the ~80 missing episodes).
  tradeoff: >
    Proven NOT to happen by default — 89% of real episodes already skipped it despite the
    fields existing for however long they've existed. Back-filling ~80 episodes by hand (or by
    another automated-but-arbitrary process) is real one-time cost, and every future episode
    author must remember to do it or the lint blocks them — reintroduces the exact authoring-
    burden failure mode that produced today's silent collapse in the first place, just moved
    from "silent" to "loud."

- name: "C — keep the hardcoded default as a true fallback, but expand its own randomization
    space instead of deriving anything from content"
  evidence: >
    Smallest possible change to `resolveCoverBackground`'s no-frontmatter branch: seed a
    genuinely wider space (multiple `variant`s, multiple `palette`s, per-character pose
    variety) off the same `fm.id`-derived seed already computed, rather than holding variant/
    palette/poses constant and only perturbing starfield phase.
  tradeoff: >
    Fixes "all look the same" (visually distinct covers, deterministic, no new authoring
    burden) but the variety is decorative, not meaningful — two totally unrelated episodes
    could get visually similar-in-spirit-but-randomly-different covers with no connection to
    what the episode is actually about, which is a weaker answer to "covers are the most
    important lever for whether a video gets watched" than a cover that actually reflects the
    episode's content (approach A).
