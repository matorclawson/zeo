---
sow: comic-slides-bubbles
project: ducktyper
n: 35
rev: 1
schema_rev: 17
incarnation: a2162de3
created: 2026-08-21
updated: 2026-08-21
supersedes: 34
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/comic-slides-carousel-cover
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: stream/comic-slides-carousel-cover
last_host: rodbot
last_head_sow_repo: PENDING_AT_COMMIT_TIME
last_head_work_repo: 0e327e06ffc8167e49d13e2f8e57ecf3d5efe987
requested_by: "RULING-341 §4 (comic-slides-chrome-v2-brand-contract-carousel-cover-gate-transcript.md)
  and SOW-34 (this chain's own seed); PLUS a real, substantial scope
  addition relayed directly by Master mid-dispatch (outro slide + PDF
  export) — folded into this same stream rather than a second dispatch
  since it touches the exact same render pipeline (protocolCarousel/
  render.ts, entry.tsx) the cover work was already extending."
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
done_when: "a real S0 PNG exists for 975-rasa-local-global-tools under the
  currently-live aspect, viewed directly, carrying displayTitle +
  zero-padded FILE No + role tag THE FILE + the same masthead v2/spine
  chrome as S1-S8; a separate thumbnail file exported; a real outro slide
  rendered from existing OutroSlide/BrandOutro machinery; a single
  multi-page PDF (cover -> slides -> outro) assembled from the real
  rendered bytes; all four proven under both zero-employee (default) and
  profrod brands; dt verify green on the stream branch — MET, this rev."
restaufwand: 0
ledger:
  - claim: carousel-cover-s0-synthesized-and-rendered
    state: SHIPPED
    commit: ducktyper@0e327e06
    check: "npx dt comic-slides-render --protocol=975-rasa-local-global-tools
      (both no-flag default and --brand=profrod) -> S0 PNG (1080x1080) viewed
      directly via Read tool both times: masthead v2 (right-aligned role tag,
      zero-padded FILE No000975 badge, left spine with series+URL) identical
      chrome to S1-S8; role tag reads THE FILE (ComicFrame's new
      roleTagOverride prop, no new SlideType); a real displayTitle band
      (TitlePlate.tsx) shows the protocol's own viewer-facing title; the
      deck's own real opening speaker (Mator, confused pose, matching S1)
      leads the cover, no dialogue bubble present. Second export confirmed
      via direct `ls`: rasa-local-global-tools_thumbnail.png, a real,
      separate file (byte-identical to S0's own bytes)."
  - claim: cover-character-selection-real-bug-found-and-fixed
    state: SHIPPED
    commit: ducktyper@0e327e06
    check: "Direct debug trace against the real render proved
      content-collections reorders protocol.characters[] (975's own
      authored [mator, profrod] parses to ['profrod','mator']) -- an
      earlier version of pickCoverCharacterId trusted that array's first
      entry and rendered Prof Rod (a supporting role in this specific
      story) on the cover of a deck Mator opens and closes. Fixed to read
      slides[0]'s own first character ref (a structural signal that
      survives the reordering) as the primary source; characters[0] kept
      only as last-resort fallback. Re-rendered after the fix: Mator
      confirmed correctly on S0, both brands."
  - claim: file-badge-thefile-clip-real-bug-found-and-fixed
    state: SHIPPED
    commit: ducktyper@0e327e06
    check: "First real S0 render showed THE FILE's own ink-stroke clipping
      FILE No000975's trailing digit ('1/9') at 1080px -- confirmed via a
      cropped close-up (sharp .extract, viewed directly). Root cause:
      InkedBadge's own WEIGHT_WIDTH_CORRECTION safety factor (1.18,
      calibrated pre-dispatch for the four existing role-tag labels)
      under-measured THE FILE's own narrow-glyph-heavy 8-char string at
      weight 800. Bumped to 1.24; re-rendered and re-viewed -- clean real
      margin, confirmed both brands. All four PRE-EXISTING role-tag labels
      (THE PROBLEM/THE SOLUTION/THE DETAILS/YOUR MOVE) re-rendered and
      re-viewed after the bump (S1/S8 PNGs) -- unaffected, still clean."
  - claim: aspect-profile-live-format-confirmed-1x1-not-9x16
    state: FINDING
    commit: ducktyper@0e327e06
    check: "grep/read of packages/covers/src/protocolCarousel/render.ts's
      own aspectForFormat() + packages/image/src/formats/data.ts confirmed
      dt comic-slides-render's own --format default (linkedin-carousel)
      resolves to '1x1' aspect at 1080x1080px, NOT 9:16 -- corrects the
      dispatch brief's own assumption. Built to prove 1:1 first per the
      real, live format; 9:16 was not separately built or proven this rev
      (no live comic-slides carousel consumer currently requests it; the
      cover/outro/PDF machinery is aspect-parametric via fmt.width/height
      already threaded through, so a future 9:16 caller is not blocked,
      just not independently rendered/verified here)."
  - claim: static-covers-v3-selectCover-dpp-gp-correctly-not-reused
    state: FINDING
    commit: ducktyper@0e327e06
    check: "none -- a design-fork finding, not a runnable check. Read
      packages/covers/src/coverFrame/gate/selectCover.ts (RULING-316 §5)
      in full: built for the numbered-EPISODE thumbnail rotation
      (episodeId, a tracked last-8-shipped-covers manifest history, a
      preference-GP fitted on operator pairwise judgements, composeWorld's
      prop-placement system) -- none of which exist or apply to a
      comic-slides protocol (renders once, as one carousel, no 'recent
      covers' concept). Reused coverPoses instead (protocolForCoverSchema's
      own field, already live in 975's own frontmatter and already
      consumed by comicCover's HeroSpotlight/EnsembleStage/
      TypographicDrama designs) -- the real, existing, product-appropriate
      selection mechanism. Reasoning recorded in full in
      synthesizeCoverSlide.ts's own header."
  - claim: outro-slide-reused-existing-machinery
    state: SHIPPED
    commit: ducktyper@0e327e06
    check: "Confirmed by direct read that comic-episodes' own ComicFull.tsx
      (video/Remotion path) already wires OutroSlide/BrandOutro via its
      own showOutro param, but protocolCarousel/render.ts (the STATIC
      carousel path) had NO outro step at all before this dispatch. Reused
      OutroSlide (@sa/comic-primitives) unmodified via a new comic-outro
      RenderRequest kind in entry.tsx. npx dt comic-slides-render (both
      brands) -> S9 PNG viewed directly: zero-employee brand shows
      ZERO EMPLOYEE ORGANIZATIONS masthead, @zeroemployeeorg handle, 4
      platform icons, Nebius/Rime/Speechmatics tech-partner cards,
      zeroemployee.org footer, 'Season 1 . Episode 975' label; profrod
      brand shows PROF ROD masthead, @profrodai handle, profrod.ai footer,
      'Class session . Episode 975' label, serif type + red accent --
      both brand-resolved correctly via the SAME brand/active module-load
      mechanism the rest of this render already uses, no new brand wiring
      needed."
  - claim: outro-frame-blank-bug-found-and-fixed
    state: SHIPPED
    commit: ducktyper@0e327e06
    check: "First outro render produced a real, confirmed 4986-byte blank
      white PNG (viewed directly, matching entry.tsx's own documented
      blank-render signature). Root cause traced directly (not guessed):
      playwrightRenderer.ts's own renderRequest construction defaults
      `frame: opts.frame ?? 0` -- omitting frame in the render.ts call
      does NOT fall through to entry.tsx's own OUTRO_SETTLED_FRAME
      fallback the way every other optional field does, because 0 is not
      null/undefined and short-circuits that later `??`. OutroSlide's own
      fadeIn (lerpClamp(frame,0,8,0,1)) is fully TRANSPARENT at frame 0 --
      the opposite of comic-slide's own 'frame 0 is fully visible'
      convention. Fixed by passing frame: OUTRO_SETTLED_FRAME=110
      explicitly in the renderComponent call. Re-rendered: S9 now 611635
      bytes (zero-employee) / 615272 bytes (profrod), real content
      confirmed by direct view."
  - claim: pdf-export-shipped
    state: SHIPPED
    commit: ducktyper@0e327e06
    check: "Researched both real options before building (npm view pdf-lib
      version confirmed a real, standard, no-native-deps library exists;
      confirmed Playwright's own page.pdf() would require restructuring
      the render loop into one continuous laid-out HTML document, since
      this renderer does N separate page.goto()+screenshot cycles per
      slide -- real, avoidable risk to the already-proven screenshot
      pipeline). Chose post-hoc PNG-to-PDF assembly (pdf-lib, one
      full-bleed page per already-rendered PNG at its own real pixel
      size). npx dt comic-slides-render (both brands) -> rasa-local-
      global-tools.pdf, 10 pages, verified programmatically (PDFDocument.
      load -> getPageCount()===10, each page 810x810pt = 1080px*0.75,
      matching the real PNG pixel size exactly, confirmed via sharp
      metadata on S0). Page 1 and page 10 independently extracted
      (pdf-lib copyPages into single-page PDFs) and rasterized via macOS
      Quick Look (qlmanage -t) -- an INDEPENDENT renderer from the one
      that wrote the file -- both viewed directly via Read tool: page 1
      is the correct S0 cover (Mator, THE FILE, title, no clipping), page
      10 is the correct, fully-settled outro. Repeated for --brand=profrod
      -- page 1 confirmed correct (PROF ROD masthead, red accent, no
      clipping)."
  - claim: full-gate-green-on-stream-branch
    state: SHIPPED
    commit: ducktyper@0e327e06
    gate: "dt verify"
    check: "dt verify (full pre-push gate) run directly from the worktree
      -> 'verify complete: pre-push gates pass', all 6 stages green, only
      3 pre-existing non-blocking warnings (video-variant registry
      convention notices, unrelated to this dispatch, same warnings
      SOW-33 already documented as pre-existing). Independently
      re-confirmed a second time by the repo's own pre-push git hook
      during `git push -u origin stream/comic-slides-carousel-cover`
      (hygiene, sfx-enum-check, lint:ci across every workspace, typecheck
      across every workspace, full test suite across every workspace) --
      all green, branch pushed successfully to origin."
---

# comic-slides-bubbles SOW-35 — RULING-341 §4 carousel cover, plus a real mid-dispatch scope addition (outro slide, PDF export): SHIPPED

## Summary

Picks up SOW-34's own seed (RULING-341 §4, the carousel-cover restaufwand
SOW-33 disclosed and deferred). Recon confirmed the real, live comic-slides
carousel chrome system (masthead v2 + spine, `ComicFrame.tsx`) and the real
existing static-cover selection machinery (`packages/covers/src/coverFrame/`)
before writing any code — found that the ruling's own `selectCover(ep,
recent, gp, seed, profile)` pseudocode names a function built for a
genuinely different product (numbered-episode thumbnails with a tracked
shipped-cover history and a preference-GP), and that `coverPoses`
(already live in 975's own frontmatter, already consumed by the
`comicCover` designs) is the real, product-appropriate reuse target for
comic-slides — a real design fork, resolved and documented in
`synthesizeCoverSlide.ts`'s own header rather than blindly wiring in
machinery that doesn't fit.

Mid-dispatch, Master relayed a real, substantial scope addition from the
operator: every render must also carry an outro/last-page slide (reusing
existing `OutroSlide`/`BrandOutro` machinery, not rebuilt) and a
multi-page PDF export alongside the individual PNGs. Both fold into this
same stream rather than a second dispatch — same render pipeline
(`protocolCarousel/render.ts`, `entry.tsx`), sequencing them serially
after the cover work reached a solid, provable state avoided any
merge-conflict-with-myself risk.

## What shipped

1. **S0 cover**, synthesized at render time (never authored in
   `content/protocols/*.md`) from the protocol's own `coverPoses` +
   opening-speaker signal. Same masthead v2 + spine chrome as every
   other slide; a new `roleTagOverride` prop on `ComicFrame` swaps only
   the displayed role-tag text to `THE FILE` (no new `SlideType`, no
   schema cascade across the two packages/two brand YAMLs that would
   have required). A real `displayTitle` band (`TitlePlate.tsx`) gives
   the cover its own distinct visual weight. Exported a second time as
   `<slug>_thumbnail.png`.
2. **Outro slide**, reusing `OutroSlide`/`BrandOutro` (`@sa/comic-primitives`)
   unchanged — the same component the video (Remotion) render path
   already used via `ComicFull.tsx`'s `showOutro`, now also wired into
   the static carousel path via a new `comic-outro` render kind.
3. **PDF export**, one file per protocol render (`<slug>.pdf`), all pages
   in order (cover → S1..SN → outro), assembled post-hoc from the
   already-rendered PNG bytes via `pdf-lib` — chosen over Playwright's
   `page.pdf()` after checking both real options (see the ledger's own
   `pdf-export-shipped` entry and `assembleCarouselPdf.ts`'s header).

## Real bugs found and fixed via direct render (not assumed, not guessed)

- **Cover character selection** picked the wrong character (Prof Rod
  instead of Mator) on the first real render, traced to
  `content-collections` silently reordering `protocol.characters[]`
  relative to the authored frontmatter — fixed to read the deck's own
  structural opening-speaker signal instead of a reorderable array.
- **`THE FILE` badge clipped `FILE №000975`'s own trailing digit** at
  1080px on the first real render — a real glyph-width-estimation gap in
  a previously-tuned safety constant, not a positioning bug. Fixed and
  re-verified against all five role-tag labels (four pre-existing plus
  the new one), not just the one that broke.
- **Outro rendered fully blank** on the first attempt — traced to a real
  driver-level default (`frame: opts.frame ?? 0`) that silently defeated
  an in-browser fallback, freezing `OutroSlide` at its own fully-
  transparent entrance frame. Fixed by passing the settled frame
  explicitly at the call site that actually controls it.

## Verification trail

`dt verify` green (both a direct run and the repo's own pre-push git
hook, independently, both full 6-stage gates). Every ledger claim above
checked against real rendered bytes: direct PNG views via the Read tool
(S0, S1, S8, S9, both brands), a direct PDF page-count/dimension check
via `pdf-lib`, and two independently-extracted PDF pages rasterized by
macOS Quick Look (an independent renderer from the code under test) and
viewed directly.

### File paths for operator-eyes verification

- Cover (S0), default brand: `/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_S0_linkedin-carousel.png`
- Outro (S9), default brand: `/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_S9_linkedin-carousel.png`
- Thumbnail: `/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools_thumbnail.png`
- PDF (10 pages, cover→S1..S8→outro): `/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools/rasa-local-global-tools.pdf`
- Profrod-brand render (full 10-slide deck + thumbnail): `/Users/rodbot/Documents/SA_Media/renders/comic-slides/975-rasa-local-global-tools-profrod-final2/`

## What this does NOT do

Does not independently render or verify the 9:16 `AspectProfile` — the
real, live format for `975-rasa-local-global-tools` (and every current
comic-slides consumer, confirmed via direct code read) is 1:1
(`linkedin-carousel` → 1080×1080). The cover/outro/PDF machinery built
here is aspect-parametric (threads `fmt.width`/`fmt.height` throughout,
no hardcoded 1:1 assumption in the new code), so a future 9:16 caller is
not structurally blocked, but this dispatch did not fabricate a render
for a format nothing currently requests. Does not touch the static
`episodeCover`/`comicCover` products (RULING-293/294/297's own separate
scope) — this SOW's cover work is comic-slides-carousel-specific
throughout.

## Channel audit

Every design fork is recorded in the touched files' own headers, not
just in this SOW: `synthesizeCoverSlide.ts` (character-selection
priority, `selectCover`-reuse rejection, SlideType-vs-override choice),
`assembleCarouselPdf.ts` (PDF-assembly-method choice), `entry.tsx`/
`render.ts` (the outro-frame bug). The mid-dispatch scope addition is
recorded as exactly that — a real instruction relayed by Master,
addressed in full within this same stream rather than silently dropped
or partially claimed.
