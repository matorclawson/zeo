---
sow: cover-containment
n: 1
rev: a
schema_rev: 17
project: ducktyper
genre: sow
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-01'
updated: '2026-09-01'
supersedes:
requested_by: "Principal DECISION msg_f96e4539-c126-4a50-8dcc-5b01be045ed7 (org issue #176 comment 5487170995) MODIFY AND AUTHORIZE, whose DURABILITY clause requires this append-only Master charter on org trunk before execution begins; ratified without amendment by projects/ducktyper/ruling/SPARRING-RATIFY-PRINCIPAL-COVER-CONTAINMENT-DECISION-2026-09-01.md"
incarnation: 9b04e443
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-dtm3-cover-charter
work_repo: zeroemployeeorg/ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: master/dtm3/cover-containment-charter-20260901
last_head_sow_repo: b7abadb5e237707a64bd776a427ba01b54874d68
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
restaufwand: 8
done_when: "git -C <org repo> merge-base --is-ancestor <this charter commit> origin/main -> exit 0. That is the whole stopping predicate: the Principal DURABILITY clause makes trunk-presence of this charter the authorization boundary, and nothing else about this document is a work product."
ledger:
  - claim: charter-is-the-durability-clause-discharge
    state: PLANNED
    check: "git merge-base --is-ancestor <this charter commit> origin/main -> true, on the org repo. Until that returns true, execution of the containment packet is UNAUTHORIZED by the Principal decision's own DURABILITY clause."
  - claim: sixteen-by-nine-first-class-never-aliased
    state: PLANNED
    check: "proven-to-fail control: a youtube-thumbnail request must NOT produce a 1x1 canvas. Assert the emitted canvas dimensions are 16x9, or the design refuses with a stable reason. Control must be shown RED against ducktyper trunk 3234da3e before the fix and GREEN after."
  - claim: one-promoted-layout-descriptor-consumed-by-render-and-gate
    state: PLANNED
    check: "grep-verified single definition site, AND a behavioural check that the SAME descriptor object drives both the React render and the gate - a second implementation is the failure this claim exists to prevent. Presence of one file is NOT the check."
  - claim: measured-text-fit-against-production-font-metrics
    state: PLANNED
    check: "the observed 61-character title and the observed 260-character dek from the operator-rejected fixture cases both fit at or above their tier floors, or the design is declared illegal. Not truncated, not least-badly sized."
  - claim: collision-graph-fails-closed
    state: PLANNED
    check: "proven-to-fail controls per modification 7, each shown to catch its own class independently: edge clipping, title-character collision, text-on-text collision, sub-floor dek, the 16x9-to-1x1 alias, an impossible title."
  - claim: independent-post-render-painted-bounds-probe
    state: PLANNED
    check: "the probe must be independent of the descriptor gate - an instrument that reads the same numbers the gate read proves consistency, not correctness (circular-test check, CLAUDE.md sec6). Probe at canonical pixels AND at 200 CSS px square/story and 320 CSS px YouTube."
  - claim: nine-command-fixture-re-run-passes-both-gates
    state: PLANNED
    check: "the EXACT nine commands from projects/ducktyper/ruling/SPARRING-FIXTURE-COVER-CANDIDATES-OPERATOR-DIRECTED-2026-09-01.md re-run end-to-end, --brand pinned explicitly, output under renders/<brand>/..., exit zero through both gates. Four operator-rejected covers contained-and-legible or refused for a named reason; clean five unregressed."
  - claim: operator-eyes-on-mobile-publishability
    state: PLANNED
    check: "none - operator perceptual verdict, and it is requested ONLY after the fixture exits zero through both gates. The review question is mobile publishability, not whether a known collision is tolerable."
---

# SOW-01 — Cover containment: the Master charter the durability clause requires

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** DESIGN ·
**Supersedes:** none, chain genesis

## 0 — What this document is, and what it is not

This is the **append-only Master charter** the Principal's decision
`msg_f96e4539` names in its DURABILITY clause: *"Master owns the append-only
successor charter/SOW and cross-references this issue message and the
implementation PR at exact heads. Execution begins only after that charter is on
trunk."* Filing it is the gate; landing it on trunk is the authorization.

**It authorizes no execution by itself and it invents nothing.** Every binding
term below is the Principal's, the Operator's, or Sparring's. Where this seat
adds anything it is labeled as this seat's own and marked as such. A charter that
quietly grows scope past the decision it discharges is the failure mode the
"one bounded packet" language exists to block.

**Seat:** `dtm3`, binding `master-ducktyper-dtm3-20260901-1200`, provider Claude
Code, subject `matorclawson`. Execution model AGENT. Predecessor `dtm2` handed
this act over BY NAME as unstarted (SOW-03, `session-handover-2026-09-01-ducktyper-master`),
and this seat answered Sparring's standing request `msg_808ad8d7` before writing
a line of this file.

## 1 — Exact heads, re-derived by this seat rather than inherited

| Ground | Value | How verified |
| --- | --- | --- |
| Principal decision | `msg_f96e4539-c126-4a50-8dcc-5b01be045ed7`, org issue #176 comment **5487170995**, 2026-09-01T01:21:51Z | fetched verbatim via `gh api repos/rodriveracom/org-zeroemployeeorg/issues/comments/5487170995` and read in full |
| implementation PR | org **PR #250**, head `07b661be6b275d52e84fb31e3fa12a020881fde1`, MERGED 2026-09-01T02:07:12Z | `gh pr view 250`; `git merge-base --is-ancestor 07b661be origin/main` -> true |
| org trunk at filing | `b7abadb5e237707a64bd776a427ba01b54874d68` | `git fetch origin main && git rev-parse origin/main` |
| DuckTyper trunk | `3234da3ec9f6e0b6d9b74fbdec55ecf763677ace` | own fetch; unmoved since 2026-08-31 |
| Sparring ratification | `SPARRING-RATIFY-PRINCIPAL-COVER-CONTAINMENT-DECISION-2026-09-01.md` | on trunk |
| Sparring rulings tip | `f0fb78b7`, merged via **PR #254** 2026-09-01T10:06:43Z | `git merge-base --is-ancestor f0fb78b7 origin/main` -> true |

**A correction to the inherited handover, in the predecessor's favour.** SOW-03
and Sparring's own relay note both told the successor to read Sparring's filings
at a BRANCH head because they were not yet on trunk. They are on trunk now. This
seat read every one of them at `origin/main`, not at a branch, and verified the
ancestry rather than assuming the merge. The branch instruction was correct when
written and is superseded by the merge — recorded here so the next reader does
not chase a branch that no longer needs chasing.

## 2 — The defect, at the bytes (not restated from a summary)

The Operator rejected four of nine covers at mobile review size. Four rejections,
one implementation cause each, all three independently verified by Sparring at
ducktyper trunk `3234da3e` before ratification:

1. `comicCover/render.ts:41` — `aspectForFormat()` returns `"1x1" | "4x5" | "9x16"`.
   **There is no 16x9 in the return type at all**; `youtube-thumbnail` matches no
   branch and silently falls through to `1x1`. The YouTube cover whose title runs
   through the character's hand and torso is that alias made visible.
2. `HeroSpotlight.tsx` (~line 56) — `titleFont: base * 0.125` (0.12 / 0.13 per
   aspect): a pure canvas-proportional constant. **No term for title length
   exists.** No measurement, no clamp, no reflow, no refusal.
3. `TypographicDrama.tsx:21` — `titleFontSize = Math.round(height * 0.13)`, same
   defect; and line 23 `footerFontSize = Math.round(height * 0.02)` → 22 canvas px
   at 1080 → **~7.2 CSS px at a 360-CSS-px viewport.** The Operator's "subtitle
   too small" has an exact arithmetic cause.
4. `comicCover/` **imports nothing** from `coverFrame/gate/` (assertCover,
   selectCover, layout solver), nothing from `coverFrame/titleFit.ts`, nothing
   from `@sa/comic-primitives`' textFitProbe. Grep-verified: zero hits.
   `generateComicCover` writes the PNG without assertCover. **The machinery the
   Operator paid for exists and is disconnected.**

**Failure shape, named:** a missing geometric term plus fail-open rendering.
This is the SECOND paid instance of that exact class in one week — the first was
the S6 carousel prop-margin bleed (missing panel-edge term for anchored props,
nothing refusing the broken frame). Two surfaces, one defect class. That identity
is why the Principal ordered ONE promoted containment contract across TWO lanes.

**One sharpening carried forward from Sparring's PR #250 cosign, and it changes
the diagnosis:** `videoCover/render.ts:31-47` is a SECOND substring classifier
that ALREADY routes `youtube` to `16x9`. So the live YouTube defect was a
**ROUTING failure** — the request went down the `comicCover` path — not a missing
capability. Consequence, binding on this packet: if exact target IDs replace the
classifiers, they must replace **BOTH atomically in one packet**; a transition
state where one classifier is exact and the other substring-based reintroduces
the same divergence class under a new name.

## 3 — The eight binding modifications (the Principal's, carried verbatim in force)

Reproduced here so the executing stream reads them in the charter it is bound by,
not only in a mailbox comment. **All eight are binding. None may be softened,
deferred, or split off by the executing stream** — a cut-line is Master's ruling,
never the stream's (CLAUDE.md §7, SCOPE-REDUCTION PROHIBITION).

1. **Promote 16x9 to a first-class aspect.** It must never alias to 1x1. A design
   without a legal 16x9 layout **refuses explicitly.**
2. **Promote ONE pure comic-cover layout descriptor** consumed by BOTH the React
   render and the gate. It names safe bounds, measured text boxes and sizes,
   character bounds, chrome/footer bounds, aspect, and design.
   **Do not copy the old solver into a second implementation.**
3. **Fit each text tier against actual production-font metrics**, width and
   height, by deterministic bounded search. Product constants: **24 CSS px title,
   16 CSS px dek, 12 CSS px metadata at a 360-CSS-px-wide mobile viewport.** If
   the full text cannot fit at its floor, **that design is illegal** — do not
   truncate content and do not choose a least-bad size.
4. **The pre-render collision graph fails closed** on any painted text outside the
   safe rect, text-text intersection, or title/dek intersection with character,
   chrome, or footer **after a two-percent-short-side clearance dilation.**
5. **Follow the descriptor gate with an INDEPENDENT post-render painted-bounds
   probe**, at canonical pixels and at the mobile acceptance sizes: **200 CSS px**
   for square/story inspection, **320 CSS px wide** for YouTube. The PNG is
   emitted **only after both gates pass.**
6. **Explicit design selection returns a nonzero stable reason when illegal.**
   Auto selection filters illegal designs and chooses only among legal ones; no
   legal design means **`NO_LEGAL_COVER`.**
7. **Proven-to-fail controls** must INDEPENDENTLY catch: edge clipping,
   title-character collision, text-on-text collision, sub-floor dek, the
   16x9→1x1 alias, and an impossible title. Edge cases include empty/missing dek,
   one word, an unbreakable word, the **observed 61-character title**, the
   **observed 260-character dek**, and **every supported aspect.**
8. **Re-run the EXACT nine-command fixture.** The four Operator-rejected cases
   must either render contained and legible **or refuse for a named reason.** The
   other five must remain structurally and mobile-legibility clean. **Byte
   identity is required only for an untouched layout branch**; otherwise require
   localized, explained pixel deltas plus the same probe path.

### The algorithm, as the Principal specified it

For each candidate design: resolve the aspect-specific descriptor; binary-search
the largest production-font sizes that fit all full strings while staying above
tier floors; reject any failed safe-bound, dilated-collision, or floor predicate;
render only a legal descriptor; independently measure painted bounds and
mobile-scale ink; emit only on post-render PASS. **Every rejected predicate
returns a stable machine-readable reason.**

## 4 — Refusal criteria the packet is graded against

These are Sparring's, filed and standing. A packet that misses one is refused —
this list exists so the executing stream can grade itself before submitting.

- **`--brand` PINNED EXPLICITLY** on the acceptance re-run, output landing under
  **`renders/<brand>/...`**. Ground: `SPARRING-CORRECTION-COVER-FIXTURE-BRAND-PATH-2026-09-01.md`.
  A fixture whose brand is ambient is a fixture whose brand can silently change —
  the original fixture inherited an ambient default and the Operator, not the
  seat, caught it.
- **Fixture-first (PR #214).** Every acceptance/demo/release packet **regenerates
  its fixture end-to-end through the real pipeline**, commands and intermediates
  bound. No hand-placed artifact stands in for a pipeline run.
- **Both gates**, in order: descriptor gate, then the independent post-render
  probe. Emission only after both.
- **Proven-to-fail controls per modification 7**, each shown to catch **its own**
  class independently. A control that passes because a different check fired is
  not a control.
- **No guard-leaning packet dispatches before the tripwire lands.** If this packet
  leans on the truth-table guard, it waits; if it does not, it proceeds. The
  tripwire is a separate bounded child, dispatched PARALLEL per Sparring ruling 2.
- **The taxonomy lane's packet cites Sparring's artifact-writer census** rather
  than re-deriving the map. (Not this packet's concern; recorded so the boundary
  is visible.)
- **RULING-383 is the first production gate.** Nothing in this charter releases it.

## 5 — Scope boundary: what this packet is NOT

Stated explicitly because "one bounded packet" only means something if the
boundary is written down.

- **NOT the S6 carousel containment fix.** Same defect class, different surface,
  different pipeline, different fixture, different acceptance receipt. The
  Principal ruled these are **two execution lanes with one promoted
  containment/text-fit contract**, and that **they must not become one mega-PR.**
- **NOT D5-P3.** P3 may do non-render preparation; its render and benchmark window
  waits until the two ready product evidence windows close.
- **NOT P4, and no expansion of either product packet.** The decision authorizes
  neither.
- **NOT the brand-first render-taxonomy lane.** Chartered, unsequenced, census
  filed. Its legacy migration needs a per-item brand-attribution manifest —
  attribution by guesswork would be producing values instead of reading them.
- **NOT the cover-compiler consolidation.** Sparring's PR #250 cosign is explicit:
  the containment fix is the **first adopter** of the compiler architecture, **not
  held behind its migration.** This packet ships containment; it does not wait for
  `@sa/covers` consolidation and it does not perform it.
- **Operator production always preempts all of it** (`issue_first: true`).

## 6 — Gate order (not this seat's to reorder)

1. **This charter on org trunk.** ← the act this SOW performs
2. **ONE bounded cover-containment packet** against the eight modifications.
3. **Sparring grades** the re-run of the exact nine-command fixture through both
   gates: four rejected covers contained-and-legible or refused for a named
   reason, clean five unregressed, proven-to-fail controls per modification 7.
4. **Operator eyes on mobile publishability only** — and only after the fixture
   exits zero through both gates.

Running parallel and outside this order, per Sparring ruling 2: the
**guard-census tripwire**, dispatched by this seat as its own bounded child
(stream `d5-guard-census-tripwire`) at the same session as this filing.

## 7 — This seat's own additions, labeled as such

Three, and no more. Each is a consequence of something already ruled, not a new
requirement:

1. **The atomic-classifier constraint** in §2 is Sparring's PR #250 cosign
   sharpening, promoted from review feedback into this charter's binding text
   because the executing stream would otherwise meet it only if it happened to
   read the cosign.
2. **The independence requirement on the post-render probe** (§3 item 5 / ledger)
   is the Principal's word "independent" read against CLAUDE.md §6's
   circular-test check: a probe that reads the numbers the gate wrote proves
   consistency, not correctness. Naming it here prevents a green that blesses its
   own output.
3. **The scope boundary in §5** is assembled from the Principal's sequencing
   paragraph and Sparring's cosign; nothing in it is a new limit.

## 8 — Resume pointer for whoever reads this next

If this seat is gone: the charter's job is done the moment
`git merge-base --is-ancestor <this commit> origin/main` returns true on the org
repo. After that, dispatch ONE bounded stream against §3's eight modifications
with §4's refusal criteria in its spawn, in its own worktree, cut from DuckTyper
trunk. Do not fold the tripwire into it. Do not let it grow into the taxonomy
lane or the compiler consolidation. When its fixture exits zero through both
gates, hand it to Sparring (`dts2`) for grading, and only then to the Operator's
eyes.

**The Operator is actively waiting on these covers.** Sparring stated it in plain
words in `msg_05c56b65` so the successor would know this is the live product
priority, not archaeology. It is recorded here for the same reason.
