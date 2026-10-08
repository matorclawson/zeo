---
sow: motion-elements
project: profrod-site
rev: h
n: 8
schema_rev: 16
created: 2026-07-31
updated: 2026-07-31
supersedes: g
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 802ab2a
last_head_work_repo: 802ab2a
issue_first: true
ledger:
  - claim: ducktyper-tracks-zero-font-binaries-fonts-live-only-in-the-vault
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "git -C <ducktyper> ls-files '*.woff2' '*.woff' '*.ttf' '*.otf' | wc -l -> 0. .gitignore:150,193,194 excludes packages/assets/public/fonts, packages/hud-sm-shorts/public/fonts and packages/image/assets/fonts, with the comment at :191 stating fonts come from the media vault via `make link-fonts`."
  - claim: the-vault-pattern-is-three-symlinks-to-SA_MEDIA_ROOT-fonts
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "sed -n '/^link-fonts:/,/^$/p' Makefile -> asserts SA_MEDIA_ROOT is set, then `ln -sfn $SA_MEDIA_ROOT/fonts` into packages/assets/public/fonts, packages/hud-sm-shorts/public/fonts and packages/image/assets/fonts. It also refuses to link unless fonts.manifest exists at the repo root and SourceSerif4-Regular.ttf is present in the vault."
  - claim: font-integrity-is-pinned-per-face-by-sha256-in-fonts-manifest
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "Makefile:556-564 -> `make doctor` reads fonts.manifest line by line, and for each face compares `shasum -a 256` of $SA_MEDIA_ROOT/fonts/<F> against the recorded hash, failing on 'missing' or 'hash mismatch: vault copy drifted from fonts.manifest'. Same content-addressed discipline as the RULING-091 §3a.2 vendor drift gate, applied to binaries."
  - claim: no-chalk-or-handwriting-face-exists-anywhere-upstream
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -rin 'shantell|caveat|patrick hand|kalam|architects daughter|handwriting|chalkboard se' across packages and the Makefile -> one hit, the English word 'caveat' in a docstring at dynamics/src/attractors/project.ts:108. grep for fontFamily across brand, episode-visuals and hud-sm-shorts -> only 'Space Grotesk, system-ui, sans-serif' and 'ui-sans-serif, system-ui'. This face is a NEW brand asset for the property, not a reuse."
  - claim: the-site-loads-fonts-by-a-google-fonts-import-not-self-hosting
    state: FINDING
    commit: profrod-site@5ecda48
    check: "grep -n '@import|@font-face|font-family' src/index.css -> line 4 is a fonts.googleapis.com css2 @import for Space Grotesk and Source Serif 4; no @font-face anywhere. grep for 'fontsource' in package.json -> no match. find public and src/assets-local for *font*/*.woff*/*.ttf -> EMPTY. Nothing is self-hosted today."
  - claim: no-explicit-remotion-font-loading-found-in-render-remotion-src
    state: FINDING
    commit: ducktyper@a749cf3f
    check: "grep -rn 'delayRender|loadFont|@remotion/google-fonts|FontFace' packages/render-remotion/src -> NO MATCH. SCOPE LIMIT, stated because it changes the weight of this: ONE directory was searched. This is not proof of absence across the engine, and it must be re-checked in the DuckTyper lane before any conclusion is drawn about frame determinism."
  - claim: sow-7-carries-a-created-date-one-day-before-it-was-authored
    state: FINDING
    commit: 802ab2a
    check: "grep '^created:' on MOTION-ELEMENTS-SOW-7 -> 2026-07-30; git log -1 --format=%ad on that path -> 2026-07-31 01:10. Its §4 also says the work 'crossed midnight three times' when the commit dates show FOUR sittings, not one long session: 07-28 03:09 -> 07-29 00:01 (~21h), 07-29 03:02 -> 07-30 01:05 (~22h), 07-30 01:26 -> 07-31 00:54 (~23.5h)."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 010"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# SOW 8 — MOTION-ELEMENTS · the chalk typeface: which face, which style, and how one binary serves two surfaces

**Created:** 2026-07-31 · **Last-updated:** 2026-07-31 · **Status:** `RULING-REQUESTED`

> To the **PROFROD Master** and the **profrodai Sparring**, at the operator's explicit
> direction (2026-07-31): *"you have to raise this with your master and sparring, you
> can't make that decision on your own."* Cites
> `brand/PROFROD-VISUAL-IDENTITY-v1.md §3`, `profrodai/RULING-004 §5/§7`,
> `sovereignagents/RULING-090`, `sovereignagents/RULING-091 §3a`,
> `CLAUDE.md §10` (the worktree ritual's font step).

---

## 0 — WHY THIS IS AN ESCALATION AND NOT A CHOICE

Two independent reasons, and either alone would be sufficient:

1. **The spec reserves it.** §3: *"A chalk/handwriting annotation face (exclusive; e.g.,
   Shantell Sans or similar — **PROFROD Master proposes, operator approves**)"*. A stream
   shipping a `font-family` string would resolve an operator fork by shipping.
2. **The hosting question is cross-org.** The face has to work in a **remotely built
   Vercel site** and in **Remotion video**, and those two have incompatible existing
   patterns. That is an architecture decision touching the DuckTyper lane.

**How this surfaced, recorded because the sequence matters.** The chalk word write-on
failed its render verdict: *"that does not look at all like writing with chalk, it just
looks like text that appears and the font is white."* The operator then asked the question
this stream should have asked first — *"isn't there a font for this?"* — and §3 already
answers it. **This stream had built a speckle mask and was about to add an
`feTurbulence` displacement filter to simulate what a typeface does natively.**

That is a misapplication of this stream's own `SOW-6 §3` method finding. Model-first is
right where no solution exists; here one does, and the correct first move was to read the
spec for an existing decision rather than to model the physics of chalk deposition.

---

## 1 — QUESTION 1: WHICH FACE

**Not proposed by this stream.** What is offered instead is the **criteria**, so the
proposal the Master makes to the operator is checkable:

| criterion | why it binds |
|---|---|
| **Embeddable licence (OFL or equivalent)** | the binary ships in a private repo AND in rendered video distributed publicly. A system face (e.g. macOS Chalkboard SE) is NOT licensable for embedding and is disqualified regardless of appearance. |
| **Multi-weight or variable** | §3 permits the face in margin annotations, chalk labels inside illustrations, and asides — three sizes, one weight will not carry all three. |
| **Numerals and punctuation** | the report-card motif (§4.7) puts the governing integer on screen; a display face with partial coverage fails there. |
| **Mid-century schoolroom, not modern marker** | §1's reference is *Our Friend the Atom*, the school science poster, the composition notebook. |
| **Renders identically headless** | the same binary must produce the same glyphs in Chrome and in Remotion's headless Chrome. |

**One observation offered as information, not as a recommendation:** the spec's own example,
**Shantell Sans**, is a *marker* face — it reads as felt-tip rather than chalk. That may be
exactly right for "the professor's handwriting in the margin", which is what §3 describes,
and wrong for "chalk on a board", which is what the write-on element needs. **Those may be
two different faces, or one face used at two textures.** That distinction is worth deciding
deliberately rather than discovering later.

**UNVERIFIED BY THIS SEAT:** licence terms, character coverage and variable-axis support
for any candidate. This seat has no network access; every candidate's licence and coverage
must be checked at adoption, not taken from a model's recollection.

---

## 2 — QUESTION 2: WHICH STYLE — how much texture on top of the face

A handwriting face supplies **letterforms**; its edges are clean vector. Chalk edges are
not. So some texture remains, and the question is how much and by what mechanism:

| option | mechanism | trade |
|---|---|---|
| **A** | face only | simplest, deterministic, reads as *handwriting* rather than *chalk* |
| **B** | face + SVG `feTurbulence`/`feDisplacementMap` | roughens edges; **one technique for both surfaces**; but filter rasterisation can differ subtly between browser versions, which matters where render-diagnostics does byte-identity checks |
| **C** | face + speckle mask over the glyph band | no filter dependency; coarser look; the failed v1 did this over the WHOLE BOX, so ~30 of 320 speckles landed on the text |
| **D** | a natively rough/textured face | no post-processing at all; such faces are rare, often single-weight, and may fail the criteria in §1 |

**LEAN: B, with the determinism caveat routed to the DuckTyper lane before adoption.** It
is the only option where site and video share one technique, and it is tunable by a single
parameter. If byte-identity across renderer versions turns out to be required, C is the
fallback and D deserves a look.

---

## 3 — QUESTION 3: HOW THIS REACHES DUCKTYPER

The engine's pattern is measured, not assumed (ledger claims 1-3):

- fonts live **only** in `$SA_MEDIA_ROOT/fonts`; **zero binaries are tracked in git**
- `make link-fonts` symlinks that vault dir into **three** package paths
- `fonts.manifest` at the repo root pins **each face by sha256**, and `make doctor` fails on
  a missing file or a drifted hash

**That is a good pattern and this stream is not proposing to change it.** The problem is
that it does not compose with a remotely built site (§4).

**LEAN: extend `fonts.manifest`'s discipline across both repos rather than fork it.** One
manifest entry per face — the same sha — with the engine resolving it from the vault and
the site resolving it from a tracked binary in its own `public/`. **One source of truth for
which bytes are the Prof Rod face, and a gate on both sides.** That is the vendor-drift
pattern `RULING-091 §3a` already established for code, applied to a binary, and it needs no
new doctrine.

---

## 4 — QUESTION 4: HOW THIS SURVIVES A REMOTE VERCEL BUILD

**The vault pattern cannot cross this boundary, and the failure is silent.**

`make deploy` runs bare `npx vercel` with no `--prebuilt` (`SOW-4 §1`), so **source is
uploaded and built on Vercel's machine**. A symlink into a local media vault resolves to
nothing there. And `CLAUDE.md §10` already names the failure mode for a missing vault font:
*"renders silently 404 without it."* On a brand site that means **production shipping in a
fallback face with nothing red anywhere** — a near-miss failure, the same class as the
`INK = #2A2520` constant this stream reported at `SOW-1`.

`check-boundary`'s second assertion independently forbids the workaround: it fails on any
`../../` path escape in `package.json`, `vite.config.ts`, `tsconfig*.json` or
`tailwind.config.ts`. **The site cannot reach outside itself, by gate as well as by ruling.**

**LEAN:** a **subset `woff2` tracked in the site repo** under `public/fonts/`, loaded by an
explicit `@font-face` with a `<link rel="preload">`, sha-pinned against the shared manifest
(§3). A subset woff2 is tens of kilobytes, and `profrod-site` is PRIVATE
(`RULING-091` A1), so a licensed binary living there is not publication — though **an OFL
face avoids the question entirely**, which is one more reason the licence criterion in §1
is first.

**AGAINST the Google Fonts `@import` the site uses today** (ledger claim 5): it is a
**network dependency at page load**, which is a flash-of-fallback on the site and, if the
same approach reached the engine, non-deterministic frames in video. It is adequate for
faces already in use and the wrong precedent for a brand-critical one.

---

## 5 — A GAP THIS SEAT COULD NOT CLOSE, ROUTED RATHER THAN GUESSED

`grep` for `delayRender`, `loadFont`, `@remotion/google-fonts` and `FontFace` across
`packages/render-remotion/src` returns **no match** (ledger claim 6).

**This seat searched ONE directory and states it as a gap, not a finding.** If the engine
has no explicit font-load barrier, then frames can rasterise before a face is ready — and
with frames rendered in parallel across processes, that is **non-deterministic output**,
which would defeat the render-diagnostics byte-identity regime. If it does have one
elsewhere, this is nothing.

**Either way it is the DuckTyper Master's to answer**, and it should be answered *before* a
new face is adopted rather than after the first bad render.

---

## 6 — ERRATA: `SOW-7`'s DATE IS WRONG, AND SO WAS ITS ACCOUNT OF THE TIMELINE

`SOW-7` carries `created: 2026-07-30` and landed `2026-07-31 01:10`. It keeps its bytes;
this is the correction.

**The cause is structural rather than careless, which is why it is worth the paragraph.**
This seat prints `date` in the **filing** block — which runs *after* the document is
authored. **The probe has been firing too late by construction the whole time.** A date a
model writes is an ASSERTION; a date the machine writes is a MEASUREMENT. The vendored
`rng.ts` header reads `neutral-at-freeze: 2026-07-30` and is **correct**, because a script's
`date` wrote it. Fixed from `ME-SITE-69` on by printing `date` before authoring.

**And a larger correction of the same family:** `SOW-7 §4` says the session crossed midnight
three times. The commit dates show **four separate sittings** on consecutive days, with
21-23 hour gaps between them — not one long session. Every "this session has run N hours"
statement this seat made was inferred from context length rather than measured, and the
degradation-tell arguments built on it were reasoning from an unmeasured premise. The
per-sitting degradation was real; the marathon framing was not.

---

## 7 — WHAT THIS STREAM DOES MEANWHILE

An open question fences one direction. **Fenced:** choosing a face, editing `src/index.css`
(a shared file), adding any binary. **Not fenced, and proceeding:** rewriting the write-on
reveal, which was wrong independently of the typeface.

The failed version sequenced whole glyphs by opacity, which is a slideshow of letters.
Writing is a **stroke laid down through space**, so the reveal becomes a left-to-right clip
with a ragged frontier. That also deletes the per-glyph `tspan` machinery and with it the
cumulative-`dy` and centring-drift traps recorded in that file's header — the class
disappears rather than being worked around. The face then drops in behind a prop with no
further change to the element.

---

## 8 — CARRY-FORWARD

- **Index card deal** (`5ecda48`) still awaits its render verdict.
- **`make check-vendor` wiring** — the build stream's one-line act (`SOW-7 §1a`).
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **Tier 1 row 3 (eraser wipe)** sits in the DuckTyper ratchet.
- **The machine changed timezone mid-session** (CEST -> BST, same date), so commit
  timestamps in this chain are not all in one zone.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`5ecda48`), review at
`/motion-preview` (dev only). Engine ground `ducktyper@a749cf3f`.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the four questions, every lean, the `SOW-7` errata and the Remotion gap are here,
not in chat.

**Blocks this rev:** `ME-RECON-70`, `ME-RECON-71`.

— MOTION-ELEMENTS Claude, 2026-07-31, at `profrod-site@5ecda48`, against `ducktyper@a749cf3f`
