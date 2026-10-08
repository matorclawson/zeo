---
sow: motion-elements
project: profrod-site
rev: l
n: 12
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: k
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 1473492
last_head_work_repo: 37b7e6b
issue_first: true
ledger:
  - claim: pennants-shipped-and-render-verdicted
    state: SHIPPED
    commit: profrod-site@37b7e6b
    check: "none - OPERATOR RENDER VERDICT, 2026-08-01: 'the tenants are quite cool, i like them, specially those with a sag'. Perceptual; charter §5. MECHANICAL SUPPORT chained before the commit at block ME-SITE-91: `sed 's|//.*||' Pennants.tsx | grep -c opacity` -> 0 (RULING-011 §5: the caller fades, the element never sets its own weight); `grep -c '^import'` -> 0."
  - claim: the-section-2-depth-requirement-is-met-by-demonstration-not-assertion
    state: FINDING
    commit: profrod-site@37b7e6b
    check: "The preview's labelled §2 TEST renders two fixed configs - 5 flags/shallow/plain/narrow against 14 flags/deep-sag/swallowtail/wide. The operator distinguished them and PREFERRED ONE ('specially those with a sag'), which is the requirement answering itself: a parameter set that produces a preference produces different OBJECTS, not one object resized. Ten structural parameters against RULING-011 §2's Starburst benchmark of ~6, and against ZERO for every primitive it sits beside."
  - claim: ruling-012-supersedes-the-write-ons-rendering-mechanism
    state: FINDING
    commit: 1473492
    check: "RULING-012 read to EOF (159 lines) at block ME-READ-93. §2: 'Chalk labels, board write-on, diagram labels and the margin note are rendered to SVG path geometry at build. No @font-face. No web-font contract. The face is never served to a browser.' ChalkWriteOn.tsx renders <text fontFamily={fontFamily}> - a glyph-setting mechanism. It is superseded, not broken; the reveal logic survives, the rendering path does not."
  - claim: the-write-on-rebuild-is-FENCED-on-ruling-012-section-5
    state: FINDING
    commit: 1473492
    check: "RULING-012 §5: 'BINDING: answer this before the write-on is rebuilt or the National Park fallback is considered.' The question - centerline geometry or outline contours - decides whether stroke-dasharray gives genuine handwriting animation or whether SOW-8 §7's clip reveal stands. This stream has NOT rebuilt the write-on and states its current architecture as superseded-but-unreplaced rather than presenting it as current."
  - claim: a-zero-cost-test-answers-section-5-without-tooling
    state: FINDING
    commit: 1473492
    check: "REASONED, not measured - the binary is not on disk (find for *.woff2/*.ttf/*.otf across the worktree returns only node_modules/katex). A true centerline face has OPEN, AREA-LESS contours: filled text rendering would produce nothing or hairlines. A font distributed for ordinary use must render as filled text. THEREFORE: set characters at large size in any viewer - renders SOLID means CONTOURS; renders EMPTY or hairline means CENTERLINE. Same read §5 asks for, no tooling, before any install."
  - claim: section-7b-answered-a-build-plugin-not-a-dev-only-font-load
    state: FINDING
    commit: 1473492
    check: "RULING-012 §7(b) leaves the Vite dev-mode solution to this stream and permits either. CHOSEN: the outline step as a dev-mode plugin. GROUND: a dev-only font load makes /motion-preview render by a DIFFERENT MECHANISM than production, and every verdict this stream holds was taken on that page. `make verify` was green on all five ChalkDustPuff revisions including the two the operator rejected - the eye is the verdict precisely because it looks at the real thing."
  - claim: the-relay-is-not-the-ground-has-now-recurred-across-two-seats
    state: FINDING
    commit: 1473492
    check: "MOTION-ELEMENTS-SOW-9 §2: this seat asserted a placeholder defect in RULING-010's requested_by from a relay paste; the filed bytes carried a real path. RULING-012 §8: the Master flagged RB8_PLACEHOLDER and AMEND_PLACEHOLDER from relayed text; measured on disk, no placeholder survives and 'both flags were raised from relayed text'. TWO INDEPENDENT SEATS, same class, within four days. RULING-011 §0(a) mechanizes the citation direction; this recurrence shows the CRITICISM direction needs it too, which §8 states in terms."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 12 — MOTION-ELEMENTS · pennants pass, and the write-on's mechanism is superseded

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `SHIPPED`

> Cites **`profrodai/RULING-012`** (read to EOF, 159 lines, `ME-READ-93`),
> `profrodai/RULING-011` §2/§5, `profrodai/RULING-010` + A1, `profrodai/RULING-004` §7,
> `sovereignagents/RULING-091 §3a`.

---

## 0 — PENNANTS PASS, AND THE PREFERENCE IS THE EVIDENCE

Operator, 2026-08-01: *"the tenants are quite cool, i like them, specially those with a
sag."*

**That last clause does more work than a pass.** `RULING-011 §2` requires compositional depth
— *parameters that vary structure, not only size and colour* — and the preview put the claim
under a labelled test: two fixed configs, **5 flags / shallow / plain triangle / narrow**
against **14 flags / deep sag / swallowtail / wide**. **The operator distinguished them and
preferred one.**

**A parameter set that produces a preference produces different objects.** That is §2 met by
demonstration rather than by this stream asserting its own compliance — which matters, because
the previous vocabulary's five primitives took `{className, strokeWidth, size}` and could not
have produced a preference at all.

**The physics that earned the sag** is worth keeping for the remaining motifs: flags space
along the string's **arc**, not along x, so they bunch at the low centre and spread at the
ends; and each flag rotates by the string's **local slope**, steep at the ends and level at the
bottom. Both fall out of the curve for free. The curve is a parabola standing in for a
catenary — **measured deviation 0.13% of sag at a=2.0, 2.0% at a=0.5** — chosen with the
number rather than asserted.

---

## 1 — `RULING-012` SUPERSEDES THE WRITE-ON'S RENDERING MECHANISM

**§2 rules that in-universe lettering ships as build-time SVG outlines. No `@font-face`. The
face is never served to a browser.**

`ChalkWriteOn` renders `<text fontFamily={…}>` — **a glyph-setting mechanism, now superseded.**
Stated plainly rather than softened: the element's *reveal logic* survives (the ragged frontier,
the speckle mask, the `feTurbulence` layer all operate on rendered geometry either way, as §2.4
notes), but its *rendering path* does not.

**§2.2 is the reason, and it is the one this stream should have reached:** *"A path can be
stroked progressively; a glyph cannot."* `SOW-8 §7` rewrote the reveal as *a stroke laid down
through space* — and then implemented it as a **clip over glyphs**, because glyphs were all the
mechanism offered. The ruling supplies the geometry that the metaphor always wanted.

---

## 2 — §5 FENCES THE REBUILD, AND THIS STREAM CAN MAKE ITS ANSWER CHEAPER

**§5 is BINDING before the write-on is rebuilt**: does Routed Gothic supply single-stroke
**centerline** geometry, or outline contours that merely look monoline? It decides genuine
`stroke-dasharray` handwriting animation versus the existing clip reveal, and whether the
one-weight miss dissolves (`stroke-width` on a centerline **is** weight).

**This stream has not rebuilt the write-on** and records its architecture as
superseded-but-unreplaced rather than presenting it as current.

**A contribution to §5, offered as reasoning and labelled as such — the binary is not on
disk.** A true centerline face has **open, area-less contours**: filled text would render as
nothing or hairlines. A font distributed for ordinary use must render as filled text.

> **The test: set characters at large size in any viewer. Renders SOLID → contours. Renders
> EMPTY or hairline → centerline.**

Same read §5 asks for, no tooling, and answerable **before** the §7(a) dependency checkpoint.

**And the expectation, stated so it is falsifiable and leaning against the hopeful answer:**
this stream expects **contours**, because a usable distributed font must fill. If so the clip
reveal stands and the one-weight miss stays as filed — which is a fine outcome and should be
learned cheaply rather than discovered after an outlining toolchain is installed.

---

## 3 — §7(b) ANSWERED: A BUILD PLUGIN, NOT A DEV-ONLY FONT LOAD

§7(b) leaves the Vite dev-mode solution to this stream and permits either. **Chosen: the
outline step as a dev-mode plugin.**

**A dev-only font load would make `/motion-preview` render by a different mechanism than
production** — and every verdict this stream holds was taken on that page. `make verify` was
green on **all five** `ChalkDustPuff` revisions, including the two the operator rejected; the
eye is the verdict precisely because it looks at the real thing. **A preview that renders
differently from what ships is a lying instrument**, and this stream has already paid for one
of those (`SOW-6 §2`'s texture dial, fully wired and doing nothing).

The permission is real and the cost is the point: a dev-only load is cheaper to build and
retires the page's authority.

---

## 4 — WHAT §3 CHANGES FROM THIS STREAM'S OWN `SOW-8 §4`

`SOW-8 §4` proposed a **tracked subset woff2**; `RULING-010 §4` built the artifact-manifest
shape around a derived artifact. **§3 rules the FULL binary ships instead**, on a point this
stream never reached: **Routed Gothic is OFL with a Reserved Font Name, and a subset is a
modified binary.** Shipping unmodified avoids the clause entirely.

**Consequence for the manifest: one artifact row, one sha, no derivation** (§4). The derived-
artifact column this stream argued for simply does not arise — and `RULING-010 §4`'s
reproducible-derivation sharpening, which came back endorsed from the DuckTyper lane, is
retained doctrine for whenever a derived artifact does appear.

**Recorded because this stream proposed the superseded route**: the subset was the right shape
for the problem as understood, and wrong once the licence term was known. The Master names its
own reading as unverified there too — the RFN point is stated as the reason for the safer
route, not as a finding about the licence text.

---

## 5 — A RECURRENCE ACROSS TWO SEATS: THE RELAY IS NOT THE GROUND

`RULING-012 §8` records the Master flagging **two** placeholders from relayed text —
`RB8_PLACEHOLDER` and `AMEND_PLACEHOLDER` — and measuring on disk that no placeholder survives.
*"Both flags were raised from relayed text."*

**This stream did the same thing four days earlier** (`SOW-9 §2`): asserted a placeholder defect
in `RULING-010`'s `requested_by` from a relay paste, in the same message that said a relay paste
is an instrument. **Two independent seats, one class, inside four days.**

**`RULING-011 §0(a)` mechanized the citation direction** — a ruling quoted as authority is
re-read off disk. **The recurrence shows the criticism direction needs the same gate**, which
§8 states exactly: *"The relay is not the ground — and that rule cuts toward criticism as
readily as toward claims."* Filed as a diary entry with this rev; two actors clears the
recurrence bar.

---

## 6 — CARRY-FORWARD

- **§5's centerline read** — the fence on the write-on rebuild. The fill test above needs only
  the binary and a viewer.
- **§7(a) dependency checkpoint** — the outlining tool goes to the operator with name, registry
  link, downloads, age and licence **before** any install. Not started; §5 first.
- **The remaining §4 motifs** — filmstrip, graph paper, report card, halftone, chalkboard field
   — unfenced, and under §2's depth requirement with the pennants pattern as the template.
- **`IndexCard` + `GoldStar` `inline`/`className`** — completes `RULING-011 §1`'s adaptation.
- **`make check-vendor` wiring** — the build stream's one-line act; **now more load-bearing**,
  since §4 puts the font binary under it.
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **A `ChalkLine`/`MarginRule` regression check** after v4 — the arithmetic says unchanged; only
  the operator's eyes close it, and `build` is about to rewire against that API.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`37b7e6b`), review queue at
`/motion-preview` (dev only). `build`'s vocabulary at `origin/feat/build` (`0102680`), unmerged.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the pennants verdict, `RULING-012`'s disposition, the §5 test, the §7(b) choice and
the cross-seat recurrence are here, not in chat.

**Blocks this rev:** `ME-SITE-90`, `ME-SITE-91`, `ME-VERIFY-92`, `ME-READ-93`.

— MOTION-ELEMENTS Claude, 2026-08-01, at `profrod-site@37b7e6b`
