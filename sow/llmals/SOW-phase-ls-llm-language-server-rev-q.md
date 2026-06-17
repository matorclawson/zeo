# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev Q)

**Status:** 🟢 **The §Z.9 pre-Piece-A recon has been RUN on the full tree, and both confirmations resolve — §Z.9.1 (closed writers) clean, §Z.9.2 (the glob-exclusion lock) PASSES *stronger* than the ruling assumed, but only after correcting a misread in the byte-evidence the original ruling rested on.** Rev Q is a *reality-wins* correction (§E.4): the recon proved Rev N §Z.3's "the `episodes` content collection's md-glob excludes the sidecar" was wrong on the mechanism — **there is no `episodes` content collection** (the cited "line 1366" is a *comment*, not a collection) — and the truth is a more robust lock: `content/episodes/` is absent from the content-collections ingest graph entirely, and every real consumer reads it **by name** (`<slug>.md`) or via a **`.md`-scoped glob**, so a `.labels.json` sibling is invisible by construction, unwidenably. **Piece A is cleared to wire.** No vision changes; the sidecar ruling (§Z.2) is unchanged and now better-grounded.

**Supersedes:** Rev P. **Carries forward verbatim** the entire vision, the §Y design (incl. §Y.9/§Y.10 as-built 10c–10f), the R1/R2 guards, the Rev M storage decision, the §Z sidecar ruling (§Z.1, §Z.2, §Z.4–Z.8 — the boundary-reuse ruling, the artifact model, the operator-lane build-spec, the R2 structural-hardening question), and the live-action §L design. Rev Q **corrects §Z.3** (the byte-confirmation: the mechanism was misremembered; the conclusion holds and strengthens), **resolves §Z.9** (both confirmations, with the one residual eyeball named), and updates the roadmap (recon done; Piece A unblocked).

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* + *reality wins — re-grep before trusting* (§E.4). Rev Q is §E.4 doing its job: **the one read Master Claude insisted on — "inference isn't the read" — caught a wrong claim in the load-bearing structural evidence, and the correction made the lock stronger, not weaker.** A ruling that had rested on "the episodes collection's glob is `.md`-scoped" now rests on "there is no episodes collection, and the compiler reads by name" — which no future edit can widen.

---

## §Z.3 (CORRECTED) — the boundary, re-confirmed by bytes: a stronger lock than the misread claimed

Rev N §Z.3 wrote: *"`content-collections.ts` shows eleven content collections… line 1366 confirms `content/episodes` is a cc collection but the head-40 grep cut off before its `include:`."* **The full-tree read corrects this on the mechanism — and the correction is in the safe direction.**

### What the bytes actually show
The `defineConfig` content array is exactly fifteen collections — `articles, videos, jobs, stackTools, courses, courseLessons, socialNotes, workflows, stackCategories, stackConfig, dailyPosts, protocols, characters, characterShared, briefs` — and **none has `directory: "content/episodes"`.** `grep content/episodes content-collections.ts` returns a single hit, **line 1366, which is a comment** inside the briefs block (`// …the moments are the DERIVED artifact under content/episodes/`). So:

- **There is no `episodes` content collection.** `content/episodes/` is the *output directory* for the derived moments artifact; nothing in content-collections ingests it. The original "the episodes collection's md-glob would exclude a `.json` sibling" was the wrong question — **there is no collection to exclude it from.** Invisibility is by **total absence from the ingest graph**, which is more robust than glob-scope (no glob exists that a later edit could widen to sweep the sidecar in).

### The real ingest boundary — every consumer is by-name or `.md`-globbed
Because content-collections doesn't ingest episodes, the recon's second probe found the *actual* consumers, and every one is structurally blind to a `.labels.json`:

| Consumer | How it reads `content/episodes/` | Boundary kind |
|---|---|---|
| `@sa/episode-compiler` (`07-emit-actions-json.ts`, `extract-ir.mjs`) | **by name** — `content/episodes/<slug>.md` (sourcePath) | structural, **unwidenable** (a by-name read never names the sibling) |
| `apps/preview` CLI, `scripts/sa-episode-inspect.mjs` | **by name** — `content/episodes/<slug>.md` | structural |
| `Makefile` fixtures (`:1586`), `verify-variant-coverage.mjs` (per its comment) | **`.md`-scoped glob** — `content/episodes/fixture-*.md`, `content/episodes/*.md` | structural lock (a `*.md` glob does not match `.labels.json`) |
| `comic-episodes` render, preview server | **staged IR** — `packages/assets/public/episodes/<slug>.ir.json` (a *different directory*, the materialized output) | irrelevant to the content-side sidecar |

So `content/episodes/<slug>.labels.json` is invisible to **every** consumer. The load-bearing one — the compiler — reads **by name**, the strongest possible boundary: it cannot be widened by a future glob change, because there is no glob. **The §Z.2 sidecar ruling stands, now resting on a stronger lock than §Z.3 originally claimed.**

### Bonus confirmation of the §Z.1 premise, from the moment schema
The full `content-collections.ts` also settles the §Z.1 self-locking-loop premise by construction. `MomentSchema` is `.strict()` and has **no `emphasis` field** — characters carry `size: sm|md|lg`, audio carries `register`, and emphasis appears nowhere in the moment vocabulary. So emphasis cannot reach the moments **by schema**, not merely because LS-09a suppresses it at emission: even if emit didn't drop it, cc's `.strict()` parse would reject it. **The sidecar is genuinely the only artifact in which the suggester's emphasis survives** — which is the entire reason the sidecar is the keystone (§Z.1). The recon confirmed the disease and the cure in the same read.

---

## §Z.9 (RESOLVED) — both pre-Piece-A confirmations

### §Z.9.1 — the closed set of `.labels.json` writers: PASS
Full-tree grep: the only writer of a `.labels.json` path is `writeLabelsFile` (`packages/narrative-author/src/write-labels.ts`). Every other hit is the definition, the export, a comment, or a test; **no app/make-target/CLI path writes a sidecar, and no `>`/`>>` redirect targets `.labels.json`.** Since Piece A is not yet wired, `writeLabelsFile` has no production caller at all — the correct pre-wiring state. When Piece A lands it becomes the **sole** generation writer (with `force` on regeneration), and review must never call it. **The async-baseline immutability-during-review rule (§Z.8.2) holds structurally: a closed writer set of one.**

### §Z.9.2 — the glob-exclusion lock: PASS (stronger than claimed; see §Z.3 corrected)
Resolved above. The sidecar is invisible to content-collections (no episodes collection) and to every direct consumer (by-name or `.md`-globbed). **The structural lock the entire sidecar-vs-in-block ruling rested on is confirmed by the read, not the inference — and it is the strongest form of the lock.**

### The one residual eyeball (reassurance, not a gate)
`verify-variant-coverage.mjs`'s *actual* glob — its comment says `content/episodes/*.md`, but the recon surfaced the comment, not the code line. A 30-second `sed -n` over that script closes it. **Not a gate:** it is a read-only coverage script, not the compile path; even an extension-agnostic glob there would at worst hiccup on a stray sidecar during coverage analysis, never corrupt a compile — and the load-bearing consumer (the compiler) is unambiguously by-name. Confirm at leisure; it does not block Piece A.

---

## Roadmap (Rev Q) — delta only

| Track | Cut | Status change |
|---|---|---|
| LS·op | **§Z.9 pre-Piece-A recon** | ✅ **RUN, both confirmations PASS** (one residual eyeball on `verify-variant-coverage`, non-blocking). §Z.3 corrected: no episodes collection; stronger by-name + `.md`-glob lock. |
| LS·op | **Piece A — sidecar-write wiring** | **CLEARED to wire** (§Z.8.1). Needs the LS-08 suggester-CLI call site (where `briefToEpisode` + `writeEpisodeFile` are invoked) to land the precise patch: add `emitLabels(labels, {episodeId, suggesterVersion}) → writeLabelsFile({labelsJson, outPath: labelsSidecarPath(episodeOutPath)})` alongside the existing episode write. |
| LS·op | **Piece B — review shell** | Unchanged: gated on Piece A; **must answer the R2 structural-hardening question (§Z.8.2)** (evidence-of-presentation, partial-presentation semantics). |

*(All other roadmap rows carry forward from Rev P unchanged: emphasis-flip deferred on real trust; re-derive cut two; v2 tightenings off critical path; `charactersOf` pin banked; LS-09c/LS-11/LV/LA scoped.)*

---

*Rev Q is the doc letting the read overrule the memory. Master Claude insisted the `include:` line be read and not inferred precisely because "I didn't find it" is the failure class this program keeps catching — and the read paid off: it caught that §Z.3's byte-evidence was a misread of a comment, that there is no episodes content collection at all, and that the sidecar's compile-invisibility is therefore the strongest kind — total absence from the ingest graph, with the one load-bearing consumer (the compiler) reading by name, unwidenable. The same read confirmed the §Z.1 premise from the other side: the strict moment schema has no emphasis slot, so emphasis cannot survive into moments by construction, and the sidecar is the only place it lives. Both halves of the keystone — the disease and the cure — confirmed in one grep. The recon is done; the closed writer set is one; Piece A is cleared. The next move is the wiring, against the LS-08 CLI's call site — and then Piece B, where the R2 honesty question still waits to be answered structurally rather than promised.*
