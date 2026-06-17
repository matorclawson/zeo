# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev AA)

**Status:** 🟢 **notation-speech table SHIPPED** — the notation-narrator's deterministic spoken face (§N.3): a pure, frozen-by-construction LaTeX→speech reader over the common math surface, plus the injected LLM-fallback seam (stubbed). 171 green (170 + 1 skip). The keystone holds: the 924 formula the narrator read aloud as source — `$\text{MAS} = \text{MAS-GPT}(Q)$` — now speaks as **"MAS equals MAS-GPT of Q"**, deterministically and review-free. Tarball `phase-ls-notation-speech-table` (sha8 `43fa3fa2`), 2 ADD + 1 EDIT, floor LS-12b, installer apply-tested both paths. **Operating model changed:** per-track branches adopted — LS now works exclusively on `feat/ls-notation`. Two cross-lane recon asks routed out (LS-12c's scene-engine vocab; the notation-narrator's materializer/compiler migration); neither blocks in-lane work.

**Supersedes:** Rev Z. Carries forward the §F.2(a) selection contract (shipped), §F.1/§N (ratified), the §Z lineage, §L.

---

## Operating model — per-track branch isolation (adopted)

The four-tracks-on-one-shared-branch arrangement was the root cause of every commit incident this program (the `add -A` sweeps, the mislabel, the mis-reset) — independently diagnosed from two vantages, so a structural fact. The fix, now in force:

- **LS works on its own exclusive branch, `feat/ls-notation`**, cut from the clean integration tip (which includes `d1e7c224`, the last shared-branch LS commit). LS commits and pushes ONLY there.
- **`feat/54-arxiv` is integration-only** — no direct commits; it receives reviewed merges from track branches at milestones.
- **The standing check before any git action:** *am I on `feat/ls-notation`, pushing to `feat/ls-notation`?* Exclusivity is the whole point.
- Because the working tree is now LS-only, `git add -A` is safe again and HEAD is stable across turns. The explicit-path habit + `.gitignore`/gate defenses stay on top as defense-in-depth.

---

## as-built: the deterministic LaTeX→speech table (§N.3)

*Tarball `phase-ls-notation-speech-table` (sha8 `43fa3fa2`). ADDS `src/notation-speech.ts` + `test/notation-speech.test.ts`; EDITS `src/index.ts`. Floor LS-12b. 171 green.*

The dual of `notation.ts`: where `extractNotation` masks math out of the writer's prose, `speakMath` turns a math span's LaTeX INTO speakable English so the narrator never voices `$…$` as source. A small recursive-descent reader over the common surface:

- **Operators in place:** `=`→"equals", `+`→"plus", `-`→"minus", `<`/`>`→"less/greater than"; `\cdot`/`\times`→"times", `\leq`/`\geq`/`\neq`/`\approx`, `\pm`, `\div`.
- **Structure:** `\frac{a}{b}`→"a over b", `\sqrt{x}`→"square root of x", `\text{X}`→literal "X", function application `f(x)`→"f of x".
- **Scripts:** `x^2`→"x squared", `x^3`→"x cubed", `x^{n+1}`→"x to the n plus 1"; `x_i`→"x sub i".
- **Greek** (alpha…omega).

**Frozen-by-construction (§N.3):** `speakMath` is a pure function — a covered span's spoken form is deterministic, so it needs **no human review**. What the table can't read returns `{ ok: false }` — the LLM-fallback case, which (per the ruling) is the *only* case that needs freeze-review. The fallback is an injected seam (`NotationFallback`); `narrateNotation(latex, fallback)` composes table-first, fallback-on-miss, tagging the source (`"table"` | `"fallback"`). This cut stubs the fallback (tests pass a fake); a real model + the freeze-review surface ride the cross-lane second piece.

The table is precise on the common surface and **defers rather than guesses** on the rest (`\otimes`, environments, malformed spans → fallback) — the boundary is tested explicitly, so coverage gaps fail safe into review, never into a wrong reading.

---

## Cross-lane recon asks (routed out, neither blocks LS)

**1 · LS-12c — scene-engine stage-able vocabulary → scene-engine lane.** LS-12c (render the boxes) is correctly *blocked on another lane's design input*, not on a ruling. Its describes-a-visual vocabulary has to map onto what the scene engine can actually stage; designing it blind is the design-against-undefined-target anti-pattern that has bitten three times this session (the affine fit, the tail-join edge-style, the carry-verbatim brief-structure). So the question goes to the scene-engine lane as recon:

> *What is the scene engine's vocabulary of stage-able elements — boxes, labels, props, positions, transforms — and what is their typed shape? The suggester's `visualIntent` (the unselected paragraph remainder) needs a closed vocabulary to type into that the scene engine can consume.*

LS-12c's vocab + the sidecar review-surface change firm up once this returns.

**2 · notation-narrator — materializer/compiler migration → cross-lane second piece (flagged).** The destination is ruled (option ii: spoken form authoring-time-frozen, human-reviewable). With the deterministic table now proven in-lane, the second piece is the migration: wire `speakMath`/`narrateNotation` into the materializer's `05.4-narrate-code` path and the compiler's `audioSource` discriminator (the empty-text placeholder), and add the freeze-line review surface for the spoken forms (only the fallback-sourced ones need review; table-sourced are frozen-by-construction). Coordinated with the materializer/MS lane; sequenced after this cut.

---

## Roadmap (Rev AA) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | LS-12a / LS-12b | ✅ shipped (`7a144e76` / `d1e7c224`). |
| LS | **notation-speech table (§N.3)** | ✅ **shipped** (sha8 `43fa3fa2`, 171 green, keystone formula proven). On `feat/ls-notation`. |
| LS·scene-engine | **LS-12c — visual-intent render** | ⏸ blocked on scene-engine stage-able vocab (recon routed). Designs on return. |
| LS·MS | **notation-narrator migration** | Scoped: cross-lane second piece (materializer `05.4` + compiler `audioSource` + fallback review surface). Sequenced after the table. |
| LS·op | trust accumulation / emphasis-flip / re-derive / §Y.15 / 922 hold / LV·LA | Carry forward (low-stakes between-rounds cuts). |

---

*Rev AA is the clean in-lane cut that advances the thing that matters while the cross-lane questions resolve in parallel — which is exactly what the per-track branches now make safe. The notation problem's deterministic half is closed: the formula that got read aloud as LaTeX source now speaks as English, deterministically and review-free, and everything the table can't read fails safe into the fallback the freeze line reviews. LS-12c is held at the right line — its vocab is another lane's knowledge, so the question went out rather than getting guessed; the notation-narrator's wiring is the cross-lane piece that follows the proven table. And the operating model that caused every commit incident is replaced by isolation: LS on its own branch, the standing branch-identity check before every git action, integration by reviewed merge. The keystone shipped on real bytes; the next in-lane brick is laid; the cross-lane work is routed, not built blind.*
