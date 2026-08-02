# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev V)

**Status:** 🟢🔒 **The loop is closed. A real human-reviewed cycle is in the ledger.** Run end-to-end for the first time, `cli.ts 923-fixture-brief-to-episode` presented all four 923 beats to a human at a TTY, captured a verdict on each, and appended **`corrected (2 corrections)`** — emphasis authored onto the `hook` and `cta` beats (`none → high`), the `explain` beat's `high` kept, the `aside` left `(none)`. Every link of the machinery — **brief → labels → `generateEpisode` → sidecar → review CLI → `appendEmphasisReviewCycle` → ledger → `trustQuery`** — is shipped, gated, and now exercised on a real artifact. The §Z.1 self-locking loop (emphasis suppressed before any human could see it) is **structurally broken**: the field survived in the sidecar, reached a human, and their verdict is recorded.

**Supersedes:** Rev U. **Carries forward verbatim** the vision, the §Y design (10a–10j as-built), the §Z sidecar ruling + boundary closure, the §Z.11 ratification, the §Z.12 I/O-realness principle, and the live-action §L design. Rev V **adds §Y.14** (as-built LS-10j CLI), **adds §Z.13** (loop closure + the first-cycle reading + the trust-state), and **adds §Y.15** (the node-22 / vitest forcing function — the toolchain debt this arc surfaced, now tracked).

**Governing doctrine (realized):** *search proposes; the freeze line ratifies; lowering is deterministic.* Rev V is the turn the doctrine ran: the model proposes labels above the freeze line, `generateEpisode` lowered them deterministically into a sidecar, a human ratified them at the freeze line through the review shell, and the ledger recorded what they ratified — with the one link no core can defend (was the presentation real?) answered by a person actually typing four verdicts.

---

## §Y.14 (new) — as-built: the Piece B CLI entry (LS-10j)

*Tarball `phase-ls-10j-review-cli` (sha8 `0f018599`). ADDS `src/review/cli.ts` + its test. Requires LS-10i.*

- **Pure core (5 tests):** `resolveReviewPaths(root, slug)` derives the sidecar / brief / ledger / schema paths from a repo root + episode slug; `briefHashOf(content)` is the cycle's `sha256:`-prefixed brief hash; `summarizeOutcome(result)` is the one-line report (covering the bail path).
- **Thin I/O `main`:** resolves the repo root (sentinel walk-up), reads the sidecar (`readLabelsSidecar`) and brief, builds the `EmphasisFreezeMeta` (now + brief path + hash) and `AppendCycleOptions` (runtime `authoring-ledger/` ledger + schema), and runs `runEmphasisReview`. Not unit-tested — its honesty is the §Z.12 inspection verdict, which the first real run delivered.
- **129 green**; tsc + `eslint .` clean.

---

## §Z.13 (new) — loop closure: the first cycle, and what it means for trust

**The first cycle, read precisely.** A human reviewed all four 923 beats (each presented, each answered — so `reviewed:["emphasis"]` was earned, not asserted) and produced **two corrections**, both `emphasis: none → high`, on `hook` and `cta`. The `explain` beat's generated `high` was kept; the `aside` stayed `(none)`. Outcome: `corrected`. This is richer than the predicted thin datum — the human did not merely keep-or-clear the one existing emphasis; they **authored** emphasis onto two beats that had none, which is exactly the kind of real human signal the ledger exists to accumulate.

**The trust consequence is the correct one.** `trustQuery` (LS-10b) counts a cycle toward a field's trust only if `field ∈ reviewed ∧ field ∉ corrections`, breaking at the first correction (newest→oldest). This first cycle has `emphasis ∈ corrections`, so it does **not** count and emphasis remains **untrusted**. The auto-apply seam (emphasis-flip → size) therefore stays **off** — which is right: a human just corrected emphasis twice, so the system must not begin lowering it automatically. Trust is *earned*, by a subsequent run of clean `accepted` (zero-correction) cycles; one corrected cycle does not — and must not — grant it.

**What is now true.** The doctrine that opened this phase — *writers create Kurzgesagt-quality stories writing only plain markdown narration, the LLM proposes intent above a freeze line a human ratifies, and lowering is deterministic* — is no longer a design; it is a path that has executed once, leaving a real cycle behind. The remaining work is not machinery but **accumulation and the real model**: run real reviews to earn (or withhold) trust, wire the emphasis-flip seam to fire only on earned trust, and swap LS-11's real suggester in as the label source (changing only the caller, never `generateEpisode`'s bytes).

---

## §Y.15 (new) — forcing function: node-22 floor + the vitest 2/3 split

This arc surfaced real toolchain debt that must be reconciled before it bites again:

- **Root cause was node, not vitest.** The workspace declares `node: ">=22"`; runs on node 18 failed (`@sa/intent` / `@sa/llm` unresolved under vite 6). On **node 22 the resolution is correct** (`require.resolve('@sa/intent')` → `packages/intent/src/index.ts`). **Node 22 is the floor** — adopt it as the declared, enforced dev environment.
- **A vitest version split exists.** `packages/narrative-author/package.json` pins `vitest: "^2.1.0"` (→ 2.1.9) while the root lockfile carries `3.2.4`. npm workspace **hoisting nondeterminism** is why the runner flipped between runs (sometimes the hoisted root 3.2.4, sometimes the nested 2.1.x) — and why a green "looked fine" but wasn't stable across a clean checkout. **Reconcile deliberately:** on node 22, probe whether vitest 3 resolves the path-aliased `@sa/*` correctly; if so, align narrative-author to 3.x and drop the split; if not, that's a real vite-6 alias migration (a `vitest.config` / `tsconfig` paths change). Either way, **one vitest across the monorepo**, chosen on purpose.
- **Forcing function:** the next narrative-author cut that touches `package.json` carries this reconciliation, or it is done as a standalone toolchain task first — it does not get to stay implicit under the gate. (§E.4, one layer down: the verdict that counts is a clean `npm ci` under the declared toolchain.)

---

## Roadmap (Rev V) — delta only

| Track | Cut | Status change |
|---|---|---|
| LS | **LS-10i — review-shell skeleton** | ✅ committed. |
| LS | **LS-10j — review CLI entry** | ✅ **committed; first real review run** — `corrected (2 corrections)` appended to `authoring-ledger/cycles.jsonl`. |
| LS | **THE LOOP** | 🔒 **CLOSED.** brief → labels → generate → sidecar → review → cycle → trust, all shipped and exercised end-to-end on 923. |
| LS·op | **Trust accumulation** | **Now live.** Each real review writes a cycle; `accepted` cycles earn emphasis trust, `corrected` cycles withhold it. The first datum is `corrected` (emphasis untrusted). |
| LS | **emphasis-flip seam** | Deferred on **earned** trust (now measurable via real cycles): leave size unset → `applyEmphasisSeam` high→lg only once `trustQuery` returns trusted. Gated on a run of accepted cycles. |
| LS | **LS-11 (real-LLM suggester)** | The label **source** that swaps into `generateEpisode`, changing only the caller. The loop is ready for it. |
| tooling | **node-22 + vitest reconciliation (§Y.15)** | **NAMED forcing function.** node-22 floor; collapse the vitest 2/3 split to one version on purpose. |

*(All other rows carry forward from Rev U: re-derive cut two; v2 tightenings off critical path; `charactersOf` pin banked; LV/LA scoped.)*

---

*Rev V is the turn the loop stopped being a design and became a thing that happened. A brief became labels, the labels were lowered deterministically into a sidecar, a human sat at a terminal and ratified them beat by beat — keeping one emphasis, authoring two more, leaving one alone — and the ledger recorded exactly that: reviewed, two corrections, a cycle. The keystone property held all the way down: the reducer guaranteed presented-implies-honest, and the presentation was real because a person typed four answers no test could have typed for them. The trust query reads the result correctly and withholds auto-apply, because the human just corrected emphasis and trust is earned, not assumed. Every link is shipped; the machinery is closed. What is left is to run it — to accumulate real cycles until trust is earned or withheld on its own evidence, to let the emphasis-flip seam fire only when it is, and to swap in the real model above the line the loop already ratifies. The doctrine ran, and it left a cycle behind to prove it.*
