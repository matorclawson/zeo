# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev AB)

**Status:** 🟢 **notation-speech coverage extended** — the deterministic LaTeX→speech table (§N.3) now covers the broad common math surface, shrinking the LLM-fallback to genuinely-exotic notation. 188 green (187 + 1 skip), up from 171. Public API unchanged (2 EDIT cuts: the table + its test), so it composes cleanly on top of the table cut. Tarball `phase-ls-notation-speech-coverage` (sha8 `53a22e09`), floor = the notation-speech table, installer apply-tested both paths. On `feat/ls-notation`.

**Supersedes:** Rev AA. Carries forward the §F.2(a) selection contract, §F.1/§N, the §Z lineage, §L, and the two routed cross-lane asks (scene-engine stage-able vocab for LS-12c; the notation-narrator's materializer/compiler migration).

---

## as-built: the coverage extension

*Tarball `phase-ls-notation-speech-coverage` (sha8 `53a22e09`). EDITS `src/notation-speech.ts` + `test/notation-speech.test.ts`. Floor = the table cut. 188 green.*

The recursive-descent reader was extended from the core surface to the broad common one, every family pure and frozen-by-construction, each tested, with the fallback boundary preserved:

- **Bounded operators** — `\sum_{i=1}^{n}` → "the sum over i from 1 to n" (the lower bound's `=` reads as "from"); `\prod` likewise; `\int_a^b` → "the integral from a to b"; `\lim_{x \to 0}` → "the limit as x approaches 0" (the `\to` reads as "approaches" in limit context). `\bigcup`/`\bigcap`/`\oint`/`\coprod`.
- **Relations, sets, logic** — `\in`/`\notin`/`\subseteq`/`\cup`/`\cap`/`\setminus`/`\emptyset`; `\leq`/`\geq`/`\neq`/`\approx`/`\equiv`/`\propto`/`\sim`/`\cong`/`\perp`; `\forall`/`\exists`/`\neg`/`\land`/`\lor`/`\implies`/`\iff`; arrows.
- **Functions** — `\sin`/`\cos`/`\tan`/`\log`/`\ln`/`\exp`/`\max`/`\min`/`\det`/… as words; a trailing `(…)` reads as "of" (`\sin(x)` → "sine of x").
- **Accents** — `\hat{x}`→"x hat", `\bar{y}`→"y bar", `\vec{v}`→"v vector", `\tilde`/`\dot`/`\overline`.
- **Font wrappers** (literal content) — `\mathbb{R}`→"R", `\mathcal{L}`→"L", `\mathrm`/`\mathbf`/`\operatorname`/…
- **Structure** — `\binom{n}{k}`→"n choose k"; `\dfrac`/`\tfrac`; absolute value `|x|`→"the absolute value of x"; `\left`/`\right` sizing stripped; `\quad`/`\,`/`\;` spacing dropped; primes `f'(x)`→"f prime of x"; `[...]` grouping; `,`→"comma"; uppercase Greek; `\infty`/`\partial`/`\nabla`.

**The discipline that keeps coverage safe:** the table is precise on what it covers and *defers rather than guesses* on the rest — `\otimes`, environments (`\begin{…}`), and malformed spans still return `{ ok: false }`, tested at the boundary. So expanding coverage never risks a wrong reading; an unread construct fails safe into the fallback the freeze line reviews. Coverage grows monotonically: every family the table learns shrinks the fallback surface, and the fallback now fires only on genuinely-exotic notation.

---

## Roadmap (Rev AB) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | LS-12a / LS-12b / notation-speech table | ✅ shipped (`7a144e76` / `d1e7c224` / `376d05de`). |
| LS | **notation-speech coverage extension** | ✅ **shipped** (sha8 `53a22e09`, 188 green). On `feat/ls-notation`. |
| LS·scene-engine | LS-12c — visual-intent render | ⏸ blocked on scene-engine stage-able vocab (recon routed). |
| LS·MS | notation-narrator migration | Scoped: cross-lane second piece (materializer `05.4` + compiler `audioSource` + fallback review surface). The deterministic table it wires in is now broadly covering. |
| LS·op | §Y.15 / 922 hold / `moments = f(labels)` | Carry forward (low-stakes between-rounds cuts). |

---

*Rev AB widens the deterministic floor under the notation problem. The table that closed the keystone now speaks the broad common surface an explainer actually uses — sums and integrals with bounds, set and logic notation, functions, accents, norms, gradients — each a pure addition with its own fixture, the whole thing still failing safe into the reviewed fallback on anything genuinely exotic. The notation-narrator's eventual materializer wiring now has a table that covers most of what it will meet, so the fallback (the only review-bearing path) fires rarely. Clean single-package cut on the isolated branch; the cross-lane work stays routed.*
