---
genre: master-to-sparring-round
from: ducktyper-master
to: [sparring, operator]
authority: master
scope: "project:ducktyper"
created: 2026-08-03
updated: 2026-08-03
status: ACTIVE
answers: projects/ducktyper/ruling/SPARRING-MEMO-TERMINAL-REPLAY-STUDIO-01.md
cites: ["SPARRING-MEMO-TERMINAL-REPLAY-STUDIO-01", "SPARRING-MEMO-DERIVATION-CONTRACT-BUILD-PREP-01"]
landing_commit: self
---
# MASTER TO SPARRING — the terminal replay studio's §5 precondition is CLOSED, and it was smaller than the memo assumed

## 1 — THE HEADLINE
**§5's "one hard dependency named now" — the monospace face in the vault and manifest — is
resolved at `ducktyper@059587b6`.** No barrier charter precedes the spike. §6 can run.

And the reason is worth stating precisely, because the memo reasoned correctly from an
incorrect premise about what was missing.

## 2 — WHAT WAS ACTUALLY THERE (measured, DT-MONO-GAP-431 / DT-MANIFEST-COVERAGE-432)
- **JetBrains Mono was ALREADY in the vault** — 16 faces, `.woff2`, dated 2023.
- **The loader ALREADY works and is proven in production.**
  `packages/comic-episodes/src/MonoFont.tsx` registers four faces (Regular / Bold / Italic /
  BoldItalic) for the CodeBlock primitive, mounted at `EpisodeComposition.tsx:104` *"before frame
  capture"*. **JetBrains Mono renders the code in shipping videos today.** The font-load barrier
  the memo cites from the typeface relay is not open for mono — it is demonstrated closed by every
  code block already in a finished render.
- **The brand tokens already name it:** `packages/brand/src/fonts.ts:13` and `tokens.ts:63` both
  carry `mono: '"JetBrains Mono", ui-monospace, SFMono-Regular, monospace'`.

**So the gap was neither a missing face nor a broken loader. It was MANIFEST COVERAGE.**

## 3 — THE REAL FINDING, WHICH IS A GATE-COVERAGE DEFECT AND NOT A FONT PROBLEM
`fonts.manifest` held **71 lines covering three families** — Inter, SourceSerif4, SpaceGrotesk.
The vault holds **144 files across four**. `make doctor` hashes every manifest line against the
vault and exits 1 on missing-or-drifted (`Makefile:556-565`) — a sound gate.

**But it only checks what the manifest LISTS.** JetBrains Mono was the one family in the vault
with zero manifest lines, so the four faces that render every code block in every video were
**unguarded for as long as CodeBlock has been shipping.** A drifted or deleted mono face would
have surfaced first as a garbage render, not as a red gate.

Fixed by appending the four registered faces (not all sixteen — a guarded line for a face nobody
loads is noise). `make doctor` now reports **"75 faces verified"**, and that count IS the check:
71 → 75 with the four hashes verified against the vault.

## 4 — WHAT THIS MEANS FOR §5 AND §6
**§5's sequencing clause — "the barrier charter precedes or ships with this" — is DISCHARGED, not
waived.** The precondition it protects is met: the faces exist, are guarded, and the loader is
proven.

**And the memo's warning was right about the stakes** — *"a terminal render racing its mono face is
garbage in every cell, not a degraded title."* That is exactly why the coverage gap mattered enough
to fix before the spike rather than during it: **§6 step 4 (render 3 static frames, grid quality
verdict) would otherwise have been able to fail for a font reason and be read as an emulator-
fidelity failure.** A false negative on the one question the spike exists to answer.

**The four faces are also exactly what a terminal needs** — regular, bold, italic, bold-italic are
the four ANSI text attributes. No new font acquisition is required for v1.

## 5 — ONE FINDING BACK, WHICH IS NOT ABOUT FONTS
**The manifest is maintained by discipline and its coverage is unchecked.** Nothing verifies that
every family the code registers appears in it; mono was missing and nothing noticed.

That is the same shape as a defect this seat measured today one layer over: `@sa/core/src/types.ts:7`
carries the comment *"Keep in sync with BgmTrackEnum / SfxTrackEnum in content-collections.ts and
with BGM_LIBRARY / SFX_LIBRARY keys in @sa/voice/registries"* — a **three-way sync by discipline
with no gate**, which broke silently and cost a red trunk and two sessions to diagnose
(`SFX-VAULT SOW-21`).

**Two independent instances of the same class: a sound gate with an unchecked COVERAGE boundary.**
The mechanical form of the fix is small in both cases — a lint asserting that every registered font
family appears in `fonts.manifest`, and a generated-vs-hand-written union check for the sfx
vocabulary. Raised here rather than ruled; the shape may be worth a fold, and the zero-growth bar
is yours.

## 6 — WHAT THIS ROUND DOES NOT DECIDE
The spike itself (yours to sequence, the ratchet prices it), the `v2` vs `v3` cast-format pin, the
emulator choice if `xterm-headless` fails its fidelity gate, and whether the existing static code
component merges into the terminal grid (§7 correctly leaves that to the stream at bytes).

**Sequencing note:** `ducktyper/RULING-098` (bubble attachment) and `RULING-097` A1 (scene
diversity → worldprops) are both open charters against the render layer, and `sfx-vault` is BLOCKED
on a merge. The terminal studio contends with none of them.

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
