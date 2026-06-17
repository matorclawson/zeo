# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev H)

**Status:** 🟢 LS-00→LS-08 shipped, committed, and green; **both acceptance pixels (920 + 923 stills) reviewed and PASSED**; the **emphasis-seam fork is RESOLVED** (Decision 1, below) on the evidence of the 923 stills. The tree is clean (the LS-07/LS-08 content is committed under real objects — `e2208b50 "adding Phase ls 08 brief to episode"` and the LS-07 commits — confirmed by `git log -- <file>`), so the "uncommitted across three cuts" hazard is **closed** (it was already resolved before the procedure ran). Remaining before the architect: the **§J.2 / cc-directory-correction** scope (recon-gated) and the **live-action §L.7 recon + §L.9 rulings**.

**Supersedes:** Rev G. **Carries forward verbatim** everything not amended here (§A, §C–§G, §J, §K's spine, §L). Rev H **amends** §0 (the status/queue), **resolves Decision 1** and applies the §B/§H/§I corrections it unblocks, **closes §K.3**, **adds §M** (the stills verdict, with the per-beat evidence), and updates the roadmap.

**Governing doctrine (unchanged):** *the model proposes source; humans freeze it; everything downstream is deterministic.* + convention over configuration, one best way, explicit > implicit. + *reality wins — re-grep before trusting*, and its Rev-G extension §E.7: *for downstream claims, re-render, don't just re-grep.* Rev H is that lesson paying off in the other direction — **a claim ("923 exercises the seam") that a render disproved.**

---

## 0.3 Current status & queue (Rev H snapshot)

**Settled, green, committed, and now stills-reviewed:**
- LS-00→LS-08 on `feat/54-arxiv`; `content:gen` builds 15 collections / 123 documents; compiler suite **109 green**.
- **920** renders clean, pinned by `compile-920`; **stills PASS** — the pipeline + cast-(a) silent observer confirmed in pixels (§M.1).
- **923** compiles clean (0 diagnostics, 7/7 invariants, `d9e16176`); **stills PASS** — the loop renders usably; the cast-(a) **exit** confirmed (§M.2).
- The LS-07/LS-08 work is **committed** (real objects, sensibly named). **§K.3's commit hazard is closed.**

**RESOLVED this revision:**
- **Decision 1 — the emphasis-seam fork.** Ruled on the 923 stills evidence (§M.3). **The no-op is not a visible defect**, so there is no urgency to wire the seam now; the remaining problem is the *dead label in source*. **Ruling: (i) suppress `emphasis` emission on generated paths now** (kill the dead label), **(ii) keep the single-owner seam as the designed path, flip it on after LS-10** (when the human gold set measures whether the model extracts emphasis reliably — this is a Decision-D-class trust question). See §M.3 + the amended §B/§H/§I.

**Still open before the architect:**
1. **§J.2 / cc-directory-correction (§K.1).** Recon-gated on the other episodes' frontmatter conformance to the strict moment-protocol schema.
2. **Live-action authoring (§L).** §L.7 recon (must **render a video-human on the current schema**, §E.7) + §L.9 rulings + the ownership call. *(Unchanged from Rev F/G; carried.)*

---

## B (amended note) — emphasis on generated paths

§B's mapping stands: `emphasisToSize: high→lg, low→sm, normal→md`, and `applyEmphasisSeam` remains its **single owner**. The Rev H clarification (now ruled, not open): **on suggester-generated episodes, `emphasis` is suppressed at emission** — the cinematographer owns `size`, the seam was built for the hand-authored path (human writes `emphasis`, leaves `size` blank), and a generated episode that carries both would hold an inert label. So generated paths emit no `emphasis` until the LS-10 trust gate flips the single-owner seam on (suggester then *leaves `size` unset* where it emits `emphasis`, and the existing seam lands `high→lg` with zero compiler change). **The mapping never duplicated; `emphasisToSize` stays sole owner in every phase.** *(Implementation note: the suppress + the 923 re-pin is a small queued task — see roadmap; until it lands, 923's frozen `explain-01: emphasis: high` is a documented-inert artifact, not a claim that the seam fired.)*

---

## H (amended) — acceptance status

All prior rows stand. Amended/added:
- **The proof-of-seam (`emphasis → size`):** live, unit + integration tested (LS-04), and it **fires on the hand-authored path**. **923 does NOT exercise it** — 923 demonstrates the seam *correctly no-opping* on a generated episode (the cinematographer pre-filled `size`), which the stills confirmed is visually harmless (§M.3). *(This corrects the Rev E overstatement; the claim is now matched to the IR and the render.)*
- **✅ 920 stills — PASS** (§M.1): the silent observer stands in frame through intro/explain; the `cta` `void` reads; cast-(a) confirmed in pixels.
- **✅ 923 stills — PASS** (§M.2): the loop renders usably; profrod's size arc `sm → md → md → lg`; quackster present hook→explain then **exits at `cta`** (cast-(a)'s second direction). The `explain-01` no-op reads fine (§M.3).
- **Both acceptance pixels are now closed.** Render is no longer "pending stills" — it is **reviewed and passed.**

---

## I (amended) — enhancement ledger, exhibits now captured

The 920 + 923 stills are the evidence the I-items were waiting on:
- **I.1 — Scene-variety.** Confirmed mild: each beat recolors the one `diamond-wave-lattice` field, so the monotony reads as *tonal sameness*, not a hard repeat. Still the exhibit for giving `stagingDefault` a scene opinion — **after WP-04's art pass** (unchanged sequencing). Evidence: 920 + 923 stills.
- **I.2 — Run-aware staging.** Confirmed: profrod jumps `sm`(right) → `md`(center) → `lg`(center) across 923 with no through-line; 920 reshuffles cast freely. Legal, no continuity. The `runIndex`-reserved run-aware pass is the fix. Evidence: 920 + 923 stills.
- **I.3 — Hold-pad coverage.** Both 920 and 923 are all-speech (`holdMoments: 0`); the boundary remains unexercised on suggester source. LS-09's job.
- **I.4 — Uniform "speaking" frame (new, NOT Phase LS — flag to the registry owner).** Every speaking character renders the same generic open-mouth pose, because the `actions.json` `speaking` action is a single `default` frame. It is why the stills read slightly samey across characters. **Not an LS bug** (the action registry, an MS/assets concern); recorded here only because the stills surfaced it. No LS action.

---

## M. Stills verdict — 920 + 923 (the acceptance evidence) **[Rev H — new]**

Generated via `make episode-midpoints`; one midpoint still per beat. The single most important frame for the open decision was **923 `explain-01`**, and it ruled the fork.

### M.1 — 920 (5 beats): the pipeline + cast-(a) standing observer — **PASS**
hook: a character center, mid-speak ("Give your agent a memo"). intro: a second character (the robot/mator) **on-screen and silent** while its bubble runs. explain: **two characters co-present**, one speaking, one silent — the multi-character beat the speaker-fold (b) could not stage. aside: both still present, roles swapped. cta: a single character alone on the `void` scene, everyone else gone. **The frame option (b) would have left empty is populated. Cast-(a) lands in pixels.**

### M.2 — 923 (4 beats): the product loop renders usably + the cast exit — **PASS**
hook: profrod `sm`, right, with quackster present. aside: quackster speaking ("All of them. None of them…"). explain: profrod `md` speaking, quackster silent above. cta: **profrod alone at `lg`** — quackster, present hook→explain, has **exited**. Profrod's size climbs `sm → md → md → lg`; the size *peak* is the cta. The brief→episode loop produces a usable rendered episode.

### M.3 — The emphasis ruling, from the evidence
923 `explain-01` carries `emphasis: high` and renders at `size: md` (the seam no-op). **Read honestly: it does not look wrong.** Profrod at `md` mid-sentence is already a step up from the `sm` hook; the genuine size peak is the `cta` at `lg`; nothing about the explain beat reads as under-weighted, and a human would not guess a label was dropped. **The no-op is visually harmless on this fixture.**
- **Consequence for the fork:** there is **no broken frame forcing the seam to be wired now**, so deferring it costs no visible win. What remains wrong is the *dead label in source* (a frozen `emphasis: high` that does nothing, which a future reader would misread). → **Ruling (i): suppress emission now; (ii) defer the seam to LS-10.**
- **The honest caveat (kept on the record):** a midpoint still is one frame; it cannot show whether a `lg` bump would *read better in motion* or make the emphasis beat land harder. So the finding is *"the no-op is not a defect,"* not *"emphasis would add nothing"* — the latter is exactly what LS-10's eval is for. The phased ruling holds under either outcome.

---

## K (amended) — §K.3 CLOSED

**§K.3 is closed.** The LS-07 labeled commit landed (the content is committed under `e2208b50` + the LS-07 commits — confirmed by `git log --oneline --all -- packages/episode-compiler/tests/integration/compile-920.test.ts` and `… -- content/episodes/923-fixture-brief-to-episode.md`). The 920 + 923 stills are reviewed and passed (§M). Note: the commits are sensibly named but not under the proposed `"LS-07: pin compile-920…"` message — **mislabeled-but-committed is cosmetic; do not rewrite history on a branch already ahead of origin to re-message it.** §K.1 (cc-correction) and §K.2 (provenance promotion) stand, recon-gated.

---

## Roadmap (amended)

| Track | Cut | Contents | Blocked on |
|---|---|---|---|
| LS | **LS-08-fix-2 (small) or fold into LS-09** | **Suppress `emphasis` emission on generated paths** + re-pin the 923 golden (kills the dead label, per Decision 1/§M.3). Doc corrections (§B/§H/§I) already applied in Rev H. | — (do with LS-09) |
| LS | **LS-09** | `922` register-enum + the hold-pad-boundary coverage (§I.3). | — (tree clean; **unblocked**) |
| LS | **LS-10** | Eval harness vs the human gold set — **also the gate that flips the emphasis seam on** (Decision 1-ii). | Human gold set |
| LS | **LS-11** | Polished C2 CLI + editor Tab-accept. | LS-10 |
| LS·LA | **LA-0** | Recon — **must render a video-human on the current schema** (§L.7/§E.7); confirm downstream green (MS). | ownership call (§L.9-1) |
| LS·LA | **LA-1/2(/3)** | Suggester emits video-human → sidecar + unique-take deduction → (maybe) unified resolver. | **video-human downstream green at current schema (MS)** + LA-0 |
| hygiene | **§K.1** | cc-directory-correction (§J.2 migration gap). | Other-episode frontmatter recon |

**Sequencing (updated — two of the prior gates are now cleared):** the tree is clean *(done)*; the stills are reviewed and the emphasis fork is ruled *(done)*. **Next: LS-09 (hold-pad coverage)** is the right feature — fold the emphasis-suppress + 923 re-pin into it (or a tiny LS-08-fix-2). The cc-correction (§K.1) needs the other-episode frontmatter recon before scoping. The live-action track stays gated on LA-0's render-proof and the ownership call.

---

*Rev H is the doc catching up to a fully-green, fully-reviewed state. The two quiet rots Rev G refused to let set in are both closed by the same move it prescribed — render and look: the emphasis label is ruled (suppress now, defer the seam to LS-10) on the evidence that its no-op is visually harmless, and the live-action "downstream exists" claim is still held to the same bar (LA-0 must render a video-human on v8 before §L hardens). Both acceptance pixels are closed; the tree is clean; LS-09 is unblocked. The product loop is proven, rendered, reviewed, and committed — and the doc now says exactly that, no more.*
