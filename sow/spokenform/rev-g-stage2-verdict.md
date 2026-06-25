# SOW: Spoken-Form Notation — Rev G (Stage-2 Verdict + Notation-Presentation Fork)

**Status:** stage-2 emit/sync CORE is proven; the visual verdict surfaced a
presentation gap that is **not a clean close**. This rev records the verdict, the
byte-level corrections learned in flight, two emit omission bugs (mine, being
fixed), and a scope/design fork for Master on notation *presentation* (a carded
element). It does **not** close stage 2.

Supersedes nothing; extends Rev F (`65936ae`).

---

## 1. What's proven — the hard part is done

- vitest **37/37** (real repo, real types).
- typecheck **green** (`tsc -p tsconfig.json --noEmit`).
- lint:ci **green**.
- Gates **green** on materialized 925:
  - `dead-highlight`: **4 auto-emitted anchors checked, 0 dead** — every emitted
    anchor (`query`, `summation`, `squared`, `dot`) lands inside its moment's ASR
    word timings, so the highlight tracks the spoken word.
  - `905 no-clobber`: **2 authored bindings, 0 synthetic** — 905 untouched.
- Materialize works: 925 retimed 8.6s -> 32.3s (the verbalizer expanded the sum,
  as designed; `inline-sum-02` +822% drift is that expansion).

The verbalize -> anchor -> emit `notationVisual` -> ASR-matched highlight machinery
is correct end to end. **The sync — the genuinely hard part — is done.**

---

## 2. The verdict — presentation inadequate

Four midpoint stills rendered. Data right, presentation poor: the auto-emitted
formula renders as **bare floating KaTeX** (accent-colored, top-center, no
container), easy to miss. Operator ask: a deliberate, native-looking element like
the code block — not "weird output text in the background."

---

## 3. Root cause — read from the render path

- `Equation.tsx` (`render-remotion/viz/notation`) wraps KaTeX in a single `<div>`
  carrying only `fontSize`, `opacity`, `color` — **no background, border, padding,
  or card.** It forwards an optional `style` to that div; that is the only hook.
- `NotationDispatcher.tsx` (`comic-episodes/dispatchers`) renders `<Equation>`
  positioned via the panel-layout engine, with **no card chrome**.
- The code block's "native" look is `CodeBlock.tsx`'s card: `background`,
  `borderRadius: 12`, `boxShadow: 0 18px 48px rgba(0,0,0,0.28)`, a header bar with
  traffic-light dots, a padded body.
- **No notation has a card today — not even the canonical 905 reference.** 905 is
  positioned display-KaTeX with `\term` highlights, rendered through the same bare
  `Equation`.

So **"reuse the shipped 905 render path" got the DATA right but inherits the path's
bare presentation.** Faithful reuse still yields bare KaTeX. That is where the
"reuse the path" assumption fell short for a standalone formula overlay: the path
was built for an authored, in-context equation beside a speaker, not for an
auto-emitted overlay expected to read as a first-class element on its own.

---

## 4. Two emit omission bugs — mine, fixed independently of the card

The verdict also exposed that mine rendered *worse than* 905 because I dropped two
fields from the 905 notationVisual shape:

- **(a) `displayMode: true`** — 905 sets it; I omitted it -> mine rendered
  inline-style (cramped: sum limits as small side-scripts instead of stacked).
  **FIXED — patch4** (one-line `synthEquation`). Confirmed in re-render: the sum now
  stacks `5`/`n=2` above/below the Σ.
- **(b) `speakerId`** — the dispatcher positions notation via `speakerId` -> the
  speaker's *settled rect* (`characterRect.ts`: "resolvable speakerId -> settled
  rect; else speakerPosition hint; else centered"). I omitted it -> mine fell to the
  centered fallback (floating top-center). The **bubble event carries the speaker
  id**, and `emitNotation` already reads that bubble (for timing) — it simply didn't
  pass it through. **FIX — patch5:** emit `speakerId` from the bubble -> positions
  mine beside the speaker, like 905.

**Correction to Rev E.** Rev E's "omit -> centered" call was about speaker*Position*
(the grid hint, compiler-only via `speakerPositionForMoment`). But speaker*Id* is on
the bubble and is the dispatcher's PRIMARY positioning path (settled rect). Omitting
it was the actual defect, not a blessed fallback. patch5 corrects this without any
re-derivation Master ruled against — it forwards an id the bubble already carries.

After patch4 + patch5, mine matches 905's CURRENT shape (display-mode, positioned
beside the speaker) — but still **bare** (no card), exactly like 905.

---

## 5. The fork for Master — a carded notation element

The operator's real ask (a code-block-style card) exists for no notation. Proposal:

> A shared notation card wrapper (e.g. `NotationPanel`) in `NotationDispatcher`,
> wrapping `<Equation>` (and the other notation primitives) in a CodeBlock-style
> card that fills the panel rect the layout engine already computes — reusing the
> `codePanelLayout` / card tokens for visual consistency with the code block.

Open questions:

- **(Q-G1) Ownership / scope.** This is a `comic-episodes`/visuals render change,
  beyond phase-sp's "emit + reuse render path." Does phase-sp own it (scope
  expansion into comic-episodes), or does it route to the visuals owner?
- **(Q-G2) Re-skinning the reference.** A shared card re-skins ALL notation
  including the canonical 905 reference -> 905 stills change -> 905 needs
  re-acceptance. Acceptable to change the reference, or gate the card behind a
  flag/variant so 905 is unaffected?
- **(Q-G3) Breadth.** Equation only, or all notation primitives (glossary,
  citation, algorithm)?

---

## 6. Separate sub-issue — bubble shows raw `$...$`

The speech bubble displays the authored text with raw `$Q$` / `$\sum...$`. The
verbalizer rewrote the VOICE (TTS) but not the bubble's display text. This is a
bubble-text concern, distinct from notation presentation. **Recommend handling
separately**, not folded into the card SOW. Reconning the bubble dispatcher to scope
whether it can render `$...$` inline or should show the verbalized form.

---

## 7. Byte-level corrections banked (for the eventual clean close)

- The bubble event carries **speaker-id + timing + sourceLine**, NOT grid position.
- The voice event has **no sourceLine** (only the bubble does).
- Highlight requires `\term{}` *in the latex* — `termBindings` alone bind to
  nothing (905 authors the same `\term` markup).
- `Equation` is a **bare div** (fontSize/opacity/color); the only style hook is the
  forwarded `style` prop.
- The dispatcher positions notation via **`speakerId` -> settled rect** (primary),
  speakerPosition hint (fallback), else centered.
- `bubble.sourceLine` is optional in the schema (`?? 0` guard retained).

---

## 8. Deferred (unchanged from prior revs)

- stage-1.5 code-narrated fold (guard hard-fails it; 925 has none).
- FallbackPort anchor-growth (lands with the live LLM port).
- ~~beside-speaker positioning~~ — now ADDRESSED by patch5 (`speakerId`).
