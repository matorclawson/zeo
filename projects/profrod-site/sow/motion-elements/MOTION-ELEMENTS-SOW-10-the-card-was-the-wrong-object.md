---
sow: motion-elements
project: profrod-site
rev: j
n: 10
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: i
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: d440e0a
last_head_work_repo: 5d58288
issue_first: true
ledger:
  - claim: index-card-deal-shipped-tier-1-row-5
    state: SHIPPED
    commit: profrod-site@5d58288
    check: "none - OPERATOR RENDER VERDICT, 2026-08-01: 'now they read as a flash card, all looks good'. Perceptual; charter §5. MECHANICAL SUPPORT, which a gate CAN check and which block ME-SITE-78 chained before the commit: `sed 's|//.*||' IndexCard.tsx | grep -c ruleInset` -> 0, and every rule spans x1={x} to x2={x + cw} - edge to edge, the property the operator named."
  - claim: all-six-body-rules-render-the-corner-clamp-drops-none
    state: SHIPPED
    commit: profrod-site@5d58288
    check: "Computed before shipping rather than trusted: at defaults (width 0.62, aspect 0.6, rules 6) pitch = ch/(n+2.4) = 0.0443; header at -0.1240; body rules at -0.0797, -0.0354, +0.0089, +0.0531, +0.0974, +0.1417; bottom clamp at +0.1740. 6 of 6 render. Had the clamp bitten, the component would have shown fewer rules than its prop declares - a silent-falsehood class this stream has now paid twice (SOW-6 §2's texture dial)."
  - claim: ruling-010-a1-withdraws-the-face-proposal-and-adds-a-provenance-test
    state: FINDING
    commit: d440e0a
    check: "RULING-010 A1 (2026-07-31), read as relayed: §2's Shantell Sans proposal WITHDRAWN - a named living artist's personal hand, failing criterion 4. §(d) adds THE PROVENANCE TEST, binding on any future proposal: a face derived from a living individual's personal handwriting fails criterion 4 regardless of appearance, checkable from the face's own documentation before any binary exists. §3-§8 UNCHANGED and still bind."
  - claim: a1-lists-the-font-face-wiring-as-both-unfenced-and-fenced
    state: FINDING
    commit: d440e0a
    check: "A1 §(g) 'Still fenced' includes editing src/index.css; A1 §(g) 'Unfenced and available now' includes the @font-face and <link rel=preload> wiring. The site loads fonts ONLY via the @import at src/index.css:4 (SOW-8 ledger claim 5) and has no other stylesheet, so the wiring has no lawful home under both clauses at once. Reported, not resolved: this stream does not choose which clause governs."
  - claim: the-texture-layer-a1-lists-as-to-build-already-shipped
    state: SHIPPED
    commit: profrod-site@5e839df
    check: "grep -n 'feTurbulence|feDisplacementMap|displace' src/brand-local/motion/ChalkWriteOn.tsx -> the filter is present with a `displace` prop defaulting to 0.006 of size, landed with the v2 rewrite BEFORE A1 was filed. A1 §(g) lists it as available-to-build; it is built. Recorded so no seat builds it twice."
  - claim: tier-1-stands-at-five-pass-one-gated-one-foreign
    state: FINDING
    commit: profrod-site@5d58288
    check: "Render verdicts on disk in commit messages and this chain: chalk line c172f26 PASS, chalk dust puff c48f9d7 PASS, gold star 068f7a3 PASS, red margin rule 1e9e2ca PASS, index card 5d58288 PASS. Chalk word write-on 5e839df is 'much closer', explicitly NOT a pass, gated on the face. Eraser wipe has no engine mechanic and sits in the DuckTyper ratchet (sovereignagents/RULING-091 §5.5)."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 10 — MOTION-ELEMENTS · the card was the wrong object, and the method missed the noun

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `SHIPPED`

> Cites **`profrodai/RULING-010`** and its **Amendment A1**, `profrodai/RULING-004` A1,
> `profrodai/RULING-007` FORK 2, `sovereignagents/RULING-091 §3a/§5.5`,
> `brand/PROFROD-VISUAL-IDENTITY-v1.md` §4.4.

---

## 0 — TIER 1

| # | element | commit | verdict |
|---|---|---|---|
| 1 | chalk line draw-on | `c172f26` | **PASS** |
| 2 | chalk dust puff | `c48f9d7` | **PASS** |
| 5 | index card deal | `5d58288` | **PASS** |
| 6 | gold star award | `068f7a3` | **PASS** |
| 7 | red margin rule | `1e9e2ca` | **PASS** |
| 4 | chalk word write-on | `5e839df` | **closer, not PASS** — gated on the face |
| 3 | eraser wipe | — | not this stream's; DuckTyper ratchet |

---

## 1 — THE CARD: A CORRECT MOTION ON THE WRONG OBJECT

Operator, 2026-07-31: *"it looks more like an envelope, if this is meant to be a flashcard,
then it must have more lines and the lines should be end to end, and i like the shadow."*

**The motion was right and had been from v1** — skim in laterally, land rotated, settle
without rebound, shadow tightening on arrival. The operator confirmed the shadow in the same
breath as rejecting the object. **What failed was the noun.**

**Two structural causes, neither of them tuning:**

1. **One rule near the top is an envelope flap seam.** A card is *ruled* — a header rule plus
   body lines filling the sheet. The line **count** is not decoration; it is what
   distinguishes the object.
2. **The rule was inset** (`ruleInset = cw * 0.08`). Envelope seams stop short of the edge.
   **Ruled lines never do** — on a real card they are printed across the full sheet before it
   is cut. The operator named exactly this: *end to end*.

**THE METHOD SHARPENING, and it is the durable part.** `SOW-6 §3` banked the finding that a
perceptual element should be modelled from its physical system rather than hand-tuned. This
stream modelled **the verb** — dealing — correctly and completely, and never asked what **the
noun** was. *A correct motion on the wrong object still fails.* The rule wants both halves:
**name the object, then name the act.**

It also predicts where else it bites: `ChalkWriteOn` v1 modelled *chalk deposition* — a
physical system, correctly reasoned — when the object was **a typeface**. Same failure,
different element, and it took the operator's question to surface it both times.

---

## 2 — `RULING-010` A1: THE PROPOSAL IS WITHDRAWN, AND A CHEAPER TEST REPLACES A LATER ONE

A1 withdraws the Shantell Sans proposal: a named living artist's personal hand, carrying a
contemporary-artist register against §1's *Our Friend the Atom* reference. **Criterion 4 was
always the criterion that mattered**, and §2 had recorded the tension and then deferred it.

**§(d)'s provenance test binds this stream on any future proposal**, and its virtue is
sequencing rather than novelty: *a face derived from a living individual's personal
handwriting fails criterion 4 regardless of appearance* — **checkable from the face's own
documentation, before any binary is acquired.** The Master's naming of the deferral is the
part worth carrying: putting the operator's eyes at the *end* of a chain that includes
acquiring, subsetting, wiring and manifesting **sounds like rigour and is deferral.**

**§(c)'s two traditions are new information to this stream** and reshape what to look for:
mid-century educational annotation was *disciplined lettering*, splitting into the
draftsman's hand (single-stroke Gothic, ANSI/Leroy, monoline, blunt terminals) and the
teacher's hand (Palmer, connected, drilled). Personal-handwriting-as-design-element is a
1990s-onward move — **so reaching for that category at all was the anachronism**, before any
particular face.

**§(f) names no replacement, deliberately**, on the grounds that naming a typeface from
recollection is the package-hallucination class. **This stream endorses that and will not
propose one either** — it has no network access, and its own §1 criteria are what a search
should be run against.

---

## 3 — A TENSION IN A1 §(g), REPORTED NOT RESOLVED

§(g)'s two lists overlap on one item:

- **Still fenced:** *"editing `src/index.css`"*
- **Unfenced and available now:** *"the `@font-face` and `<link rel="preload">` wiring, with
  the family name as the single variable to fill"*

**The site has exactly one stylesheet.** Fonts load solely through the `@import` at
`src/index.css:4` (`SOW-8` ledger claim 5); there is no other CSS entry point, and no
`@fontsource` package. So the wiring has **no lawful home** while both clauses hold — a new
stylesheet would itself need an import from `index.css` or `main.tsx`.

**Not resolved here.** Either the fence is narrower than its wording (e.g. the *prose
strings* are fenced, not the file), or the wiring waits with the face. **This stream does not
choose which**, and it is a one-line answer for whoever does.

**Also recorded so no work is duplicated:** §(g) lists the `feTurbulence` texture layer as
available to build. **It is already built** — landed in `ChalkWriteOn` v2 at `5e839df`, with
a `displace` prop, before A1 was filed.

**One honest caveat on tuning it now.** The *mechanism* is face-agnostic, exactly as §(g)
says. The tuned **value** may not be: displacement that reads right against Georgia's
modulated serif strokes will not necessarily read right against a monoline technical face
with blunt terminals. Building it early was correct; **tuning it against a placeholder is a
number this stream expects to revisit**, and says so now rather than presenting it later as
settled.

---

## 4 — CARRY-FORWARD

- **The face** — a search under §(f)'s brief, run by the operator or Sparring, since neither
  the Master nor this stream has network access. Every candidate needs licence, axes,
  coverage **and now provenance**.
- **Two spec items routed to Sparring by A1 §(e)** — the visual spec's own Shantell Sans
  example, and whether §3's one reserved face can serve uses that straddle both traditions.
- **The §(g) tension** above.
- **`make check-vendor` wiring** — the build stream's one-line act (`SOW-7 §1a`).
- **The Remotion font-load gap** — DuckTyper Master, answered **before** engine adoption
  (`RULING-010 §5`).
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **`rules: 6`** is this stream's choice, accepted at the render but never measured against a
  real card at this scale. A dial exists in no preview; one parameter if it ever needs moving.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`5d58288`), review at
`/motion-preview` (dev only). Engine ground `ducktyper@a749cf3f`.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the index card verdict, A1's disposition, the §(g) tension and the
already-built texture layer are here, not in chat.

**Blocks this rev:** `ME-SITE-78`.

— MOTION-ELEMENTS Claude, 2026-08-01, at `profrod-site@5d58288`
