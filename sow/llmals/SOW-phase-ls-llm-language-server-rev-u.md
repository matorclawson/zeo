# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev U)

**Status:** 🟢 **The loop's keystone is structural and its shell is drafted.** Master Claude **ratified §Z.11 — `throw`** — and reframed it: the build did not deviate from the Rev P sketch, it caught a **latent bug in the sketch**. `reviewed:[]` for a partial review collides with `corrections ⊆ reviewed`, which would silently drop a real correction; `throw` is the **lossless** form of "partial earns nothing." The ratification carries **one requirement** (`throw` is the core's invariant-backstop, never the bail handler) and **one banked lesson** (§Z.12 — whether `presented:true` is *honest* is an I/O-realness verdict no core can guard). Both are honored by **LS-10i** (`phase-ls-10i-review-shell`, sha8 `e00c0b47`), the Piece B review-shell skeleton: shipped, gated, green (**124 tests, 123 + 1 skip**), with the bail-path proven (a spy append records **zero** calls on bail) and the `PRESENT` step's realness made inspectable (TTY-gated, per-beat blocking prompt).

**Supersedes:** Rev T. **Carries forward verbatim** the vision, the §Y design (10a–10h as-built), the §Z sidecar ruling + boundary closure, and the live-action §L design. Rev U **resolves §Z.11** (ratified), **adds §Z.12** (the R2 I/O-realness principle), **adds §Y.13** (as-built LS-10i), and **records the `cycle.schema.json` snapshot disposition** + the 923 first-cycle shape.

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* Rev U adds the corollary that closes the R2 chain: *the core guarantees presented-implies-honest; whether presented-is-true is real is a reading of the running shell, not a property a test can hold — so the shell is written to make that reading easy.*

---

## §Z.11 (RESOLVED) — `throw` ratified, as the build improving on the ruling

Master Claude ratified `throw` and recorded *why it is more correct than the sketch*: the Rev P `reviewed:[]` was reasoned about the `reviewed` field in isolation, without carrying the `corrections ⊆ reviewed` invariant through. The build carried it through and surfaced the collision — `reviewed:[]` forces `corrections:[]`, so a partial review in which a human *corrected a beat they were actually shown* would **silently drop that real correction**. That is the exact failure class this program exists to prevent (a real human signal vanishing because two constraints collided), and hidden data-loss is worse than a loud refusal. `throw` honors the intended semantics ("partial earns nothing") **without** the data-loss. Recorded as the build catching an error in the ruling, not departing from it.

**The requirement that rides with the ratification:** `throw` is correct **only as the core's invariant-backstop** — the reducer refusing to record a malformed (incomplete) verdicts array, which is a *programming error*. It must **never** be the mechanism that handles a *human bailing*. Those are two different failure modes: a human exits mid-review (the shell's job — graceful "nothing saved") versus the shell built bad input (the reducer's job — throw). If they are conflated and `throw` becomes the bail handler, an expected human action surfaces as an uncaught stack trace. **The shell must detect the bail itself and decline to call the reducer**, so `throw` stays a backstop that, in normal operation, never fires.

---

## §Z.12 (new) — the R2 I/O-realness principle: presented-is-true is a reading, not a test

The reducer structurally guarantees **presented:true ⇒ honest cycle**. Whether **presented:true is itself true** — whether the `PRESENT` step actually surfaced a beat to a human who could meaningfully review it — is **not provable by any test the core can run**. This is the R2 analog of the lesson three tracks have now hit (*render is the only verdict*; `estimateContentWidth`'s correctness and the squash were not catchable by data-gates): the last link is an I/O-realness fact that only inspection of the running system delivers. A shell *can* set `presented:true` on a step that prints to a closed fd, flashes past unreadably, or presents in a technically-shown-but-unreviewable format, and the reducer would accept it — trust bottoms out at the shell's I/O.

**The disposition, therefore, is not "guard it with a test" (impossible) but "make its realness inspectable" (the most the language allows).** LS-10i does exactly this and banks the pattern:
- It **refuses to run unless stdin is an interactive TTY** — `presented:true` cannot be honest when input is piped or a closed fd, so the shell declines to assert it. This raises the bar and makes the requirement visible; it cannot fully prove a human was watching (that is the irreducible verdict).
- It **blocks on a real keypress per beat** (`await rl.question`), with invalid input re-prompting rather than advancing — a reviewer reading the code can *see* that a beat cannot be marked presented without a human typing.

Banked as Piece B's standing principle: **the reducer guards presented-implies-honest; presented-is-true is an inspection verdict, so the `PRESENT` step is written to make its realness obvious.** Any future review surface inherits this obligation.

---

## §Y.13 (new) — as-built: the Piece B review-shell skeleton (LS-10i)

*Tarball `phase-ls-10i-review-shell` (sha8 `e00c0b47`). ADDS `src/review/emphasis-review-shell.ts` + its test; appends the index export. Requires LS-10h. Two-phase installer (validate ADD-drift + index floor, then write) — tested for clean apply, idempotency, the LS-10h floor guard (shell not written on failure), and ADD-drift.*

A skeleton for the operator to finalize (prompt ergonomics, freeze-meta wiring); the **testable core and its proofs are shipped and green**:

- **`parseEmphasisAnswer(raw)`** (pure) — one keypress → keep / set (incl. `null` clear) / bail / invalid.
- **`driveReview(labels, present)`** (pure; **never calls the reducer**) — presents every beat via an injected `present`; on a bail signal **returns immediately** with `presentedCount` (no completed verdicts, no reducer). Only a fully-presented review yields `complete`, whose verdicts are all `presented:true` by construction.
- **`reviewEmphasisInteractive(sidecar, present, freeze, opts, append?)`** — appends **only** on `complete`; on bail returns a graceful `bailed` outcome **without** calling `append`. The `append` seam is the real reducer by default and a spy in tests.
- **`runEmphasisReview(args)`** — the real CLI entry: the TTY gate + the per-beat blocking `present` closure (the §Z.12 inspectable I/O). Not unit-tested — its honesty is a reading.

**The proof (11 tests).** The load-bearing one: on a bail, the spy append records **0 calls** — demonstrating in test that `throw` is a backstop, not the bail path (the reducer is never reached on a human exit). Plus: `driveReview` complete vs bailed; the parser cases; and the **real reducer** against the 923 shape (keep-all → `accepted`/0; clear the explain beat → `corrected`/1, `high → none`). 124 green; tsc + `eslint .` clean.

---

## Disposition — the duplicate schema (act while the diff is clean)

The `diff` is IDENTICAL today, but an **unlabeled** duplicate is how the *next* drift happens (someone edits `sow/` thinking it is authoritative). Resolve now, two acceptable forms:

- **Recommended — collapse to one owner:** `git rm sow/llmals/cycle.schema.json` (the runtime `authoring-ledger/cycle.schema.json` is the single source of truth the validator loads; the SOW prose references it). No duplicate, no drift surface.
- **If a snapshot is wanted in the SOW bundle — label it unmistakably:** rename to `sow/llmals/cycle.schema.snapshot.json` (the filename becomes the label) and/or add a `"$comment"` marking it a read-only snapshot of the runtime schema (do-not-edit, regenerate-from-runtime). Note this intentionally makes it no-longer-byte-identical — which is correct: a labeled snapshot says it is one.

---

## 923 first-cycle shape (banked for the first real review)

The committed `923` sidecar carries **exactly one emphasis-bearing beat** — the explain beat (`high`); hook/aside/cta are all `(none)`. So Piece B's **first** real cycle is a **thin** first data point: all four beats must be presented (for `reviewed:["emphasis"]`), but only one existing emphasis is in play. Keep-all → `accepted`, 0 corrections; touch the explain beat → `corrected`, 1 correction. The first trust-query datum will exercise a single field, not several — known before the review runs.

---

## Roadmap (Rev U) — delta only

| Track | Cut | Status change |
|---|---|---|
| LS | **LS-10h — presentation evidence** | ✅ committed; **§Z.11 ratified** (`throw`, the lossless form). |
| LS | **LS-10i — Piece B review-shell skeleton** | ✅ **shipped, gated, green (sha8 `e00c0b47`, 124 tests).** Bail = no-reducer-call (proven); TTY-gated inspectable `PRESENT` (§Z.12). Operator finalizes prompt ergonomics + freeze-meta wiring. |
| LS·op | **`cycle.schema.json` snapshot** | **DISPOSITION SET** — delete (recommended) or rename+label. Act while the diff is clean. |
| LS·op | **Piece B — operator finalization** | Wire `runEmphasisReview` into a CLI entry point: compute `EmphasisFreezeMeta` (brief hash + ts) and `AppendCycleOptions` (runtime `ledgerPath` + `schemaPath`), point it at the `923` sidecar, run the first real review. |
| LS | **LS-11 (real-LLM suggester)** | Unchanged: the label **source** that swaps into `generateEpisode`, changing only the caller. |

*(All other rows carry forward from Rev T: emphasis-flip deferred on real trust; re-derive cut two; v2 tightenings off critical path; `charactersOf` pin banked; LV/LA scoped.)*

---

*Rev U is the turn the ruling and the build met in the middle. Master Claude ratified `throw` not as a tolerated deviation but as the build catching a latent bug in the sketch — the `corrections ⊆ reviewed` collision that would have made `reviewed:[]` silently lossy — and `throw` is the lossless form of the semantics that was always intended. The ratification carries the distinction that keeps `throw` honest: it is the core refusing malformed input, never the handler for a human exit; the shell detects the bail and declines to call the reducer, so the throw is a backstop that never fires in normal use. And it banks the principle that closes the R2 chain: the core can guarantee presented-implies-honest, but whether presented-is-true is real is a reading of the running shell, not a test — so the shell refuses non-interactive input and blocks on a real keypress per beat, making the one link no core can defend as inspectable as the language allows. The skeleton proves both properties in test, and the loop now has every piece but the operator's final wiring: a producer for the sidecar, a structural reducer for the cycle, and a shell that turns a human's per-beat verdicts into that cycle — present every beat, or append nothing.*
