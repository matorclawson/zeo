---
sow: comic-slides-bubbles
project: ducktyper
n: 34
rev: 1
schema_rev: 17
incarnation: a2162de3
created: 2026-08-21
updated: 2026-08-21
supersedes:
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/comic-slides-carousel-cover
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-carousel-cover
last_host: rodbot
last_head_sow_repo: PENDING_AT_COMMIT_TIME
last_head_work_repo: 20ebb5be652d4893f03ef8f8e051e3335ec2ac02
requested_by: "RULING-341 §4 (comic-slides-chrome-v2-brand-contract-carousel-cover-gate-transcript.md), and SOW-33's own disclosed restaufwand (carousel-cover-s4-deferred, FINDING state) — SOW-33 shipped six of RULING-341's seven chartered items and explicitly deferred §4 as the ruling's own named most-deferrable item. This SOW picks up exactly that restaufwand. Stream dispatched directly by Master under stream id comic-slides-carousel-cover, filing into the existing comic-slides-bubbles chain per the ruling's own folds_into: field."
status: DRAFT
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "a real S0 PNG exists for 975-rasa-local-global-tools under the currently-live
  aspect, viewed directly by this stream, carrying displayTitle + zero-padded FILE No +
  role tag THE FILE + the same masthead v2/spine chrome as S1-S8; a separate thumbnail
  file exported; dt verify green on the stream branch"
restaufwand: 7   # recon (chrome+spine read, coverFrame/DPP read, aspect confirmation),
                 # AspectProfile design, comic-slides cover profile build, S0 wiring,
                 # thumbnail export wiring, 1:1 profile, render+eyes-verification proof
ledger:
  - claim: seed-sow-filed-worktree-provisioned
    state: FINDING
    commit: self
    check: "none — administrative: worktree provisioned at /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/comic-slides-carousel-cover (npx dt worktree-provision, confirmed via its own stdout: 'worktree provisioned'); this SOW is the stream's first filing, making it visible to the fleet per the boot chain's DARK-stream rule."
---

# comic-slides-bubbles SOW-34 — RULING-341 §4: carousel cover, charter seed

## Why this SOW exists

RULING-341 §4 chartered a parameterized `AspectProfile` carousel cover (`S0`, chrome =
the slide chrome, `displayTitle` + `FILE №` + role tag `THE FILE`, exported as post
thumbnail) reusing the existing `@sa/covers` static-cover selection/DPP machinery.
SOW-33 (same chain, RULING-341's other six items) shipped everything else in that
ruling and explicitly deferred §4 as disclosed restaufwand — the ruling's own text
names it "the item most reasonable to defer," which is exactly what happened. This
SOW is a fresh dispatch (stream id `comic-slides-carousel-cover`) picking that up,
filing into the same chain per the ruling's own `folds_into:` pointer rather than
starting an unlinked new chain.

## Operator's own design instruction (not yet traced to a filed ruling — recorded here as direct instruction)

Relayed directly at dispatch time: "All comic slides must always come with a unique
cover... it must look like another scene while at the same time being distinctively a
comic cover." Checked whether this traces to a specific prior filed ruling before
citing it as one — RULING-293/294 (the STATIC `episodeCover` slot-redesign chain) are
a genuinely different product (numbered-episode video thumbnails, not comic-slides
carousels) and their own text is explicit about that scope boundary (RULING-294 §8:
"does not touch `comicCover`'s or `videoCover`'s own live pipelines... this is
`episodeCover`... scope only"). RULING-341 §4 itself is the closest real charter and
already states the "look like slide 0 of the file it fronts" requirement in
almost the same words. Treating the operator's phrase as this dispatch's own direct,
current instruction, not inventing a false citation to 293/294 — recon below checks
whether 293/294's underlying PRINCIPLES (composition-before-texture, a real subject/
focal-point discipline, slot non-intersection assertions) are applicable design
literature even though the product scope differs, per the dispatch brief's own
instruction not to blindly copy but not to ignore real precedent either.

## Plan (recon first, this rev is DRAFT/DESIGN-MEMO — no code yet)

1. Read the shipped chrome v2 system end to end: `packages/comic-primitives/src/ComicFrame.tsx`
   (TopChrome, LeftSpine), `packages/covers/src/protocolCarousel/render.ts`,
   `resolveBrand.ts` — understand the real, current masthead/spine/chrome contract
   this cover must reuse, not reinvent.
2. Read the existing static-cover selection/DPP machinery `packages/covers/src/coverFrame/`
   — candidate enumeration, relevance filter, palette module, DPP, `selectCover` — to
   understand exactly what RULING-341 §4's `selectCover(ep, recent, gp, seed, profile)`
   signature needs and what already exists to call unmodified.
3. Confirm the real, currently-used aspect for `975-rasa-local-global-tools` (check its
   own frontmatter `format:` field and what `dt comic-slides-render` actually emits)
   before assuming both 9:16 and 1:1 need to be PROVEN in this dispatch — build both
   per the ruling's charter, prioritize proving whichever is real/live first.
4. Design the `AspectProfile` type and the comic-slides-specific profile (chrome = slide
   chrome, not the static-cover archival wedge).
5. Wire `S0`, generated before `S1`, plus a separate thumbnail export — check the HUD
   surface's own existing separate-thumb-file precedent first rather than inventing a
   new export convention.
6. Render `975-rasa-local-global-tools` fresh, both brands, view the real S0 PNG
   directly, confirm against the operator's own two-part bar (same-deck chrome +
   distinctively-a-cover) before claiming shipped.
7. `dt content-lint` on anything authored; `dt verify` full gate before handback.

## Resume pointer

Next act: read `ComicFrame.tsx`, `protocolCarousel/render.ts`, `resolveBrand.ts`, and
`packages/covers/src/coverFrame/` in full (recon), then return with either a design
fork to record in a rev-2 or straight into implementation if the reuse surface is
unambiguous. `done_when`: a real `S0` PNG exists for `975-rasa-local-global-tools`
under at least the currently-live aspect, viewed directly (Read tool) by this stream,
confirmed to carry `displayTitle` + zero-padded `FILE №` + role tag `THE FILE`, the
same masthead v2 + spine chrome as S1-S8, and a separate thumbnail file — plus
`dt verify` green on the stream branch.

## Channel audit

`requested_by` traces to RULING-341 §4 and SOW-33's own disclosed restaufwand ledger
entry, both read in full before this filing. The operator's design phrase is recorded
as direct current instruction, not attributed to a ruling it does not actually trace
to — checked RULING-293/294 first and found them a different product's own scope,
named honestly rather than cited as false precedent.
