---
sow: tutorial-courses-nim-review
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: SHIPPED
lifecycle: DECISION-RECORD
binds: [tutorial-courses-nim-review]
requested_by: "ruling: RULING-069"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
issue_first: true
ledger:
  - claim: lesson-03-reranker-deprecation-date-re-verified-and-fixed
    state: SHIPPED
    commit: 04d77c6
    check: "node scripts/content-lint/index.mjs content/courses/nvidia-nim-in-production/lessons/03-embeddings-and-reranking-for-retrieval.md --json  → ok:true, score:94 (floor 89), zero findings"
    gate: "content-lint-loop, RULING-065 s6 89 floor"
  - claim: lesson-02-deprecated-nemotron-model-swapped
    state: SHIPPED
    commit: 04d77c6
    check: "node scripts/content-lint/index.mjs content/courses/nvidia-nim-in-production/lessons/02-chat-completion-and-the-openai-compatible-client.md --json  → ok:true, score:95 (floor 89), zero findings"
    gate: "content-lint-loop, RULING-065 s6 89 floor"
  - claim: lesson-04-internal-consistency-cta-fixed
    state: SHIPPED
    commit: 04d77c6
    check: "node scripts/content-lint/index.mjs content/courses/nvidia-nim-in-production/lessons/04-multimodal-generation-image-vision-video.md --json  → ok:true, score:93 (floor 89), zero findings"
    gate: "content-lint-loop, RULING-065 s6 89 floor"
  - claim: lesson-05-docker-command-corrected
    state: SHIPPED
    commit: 04d77c6
    check: "node scripts/content-lint/index.mjs content/courses/nvidia-nim-in-production/lessons/05-self-hosting-a-nim-container.md --json  → ok:true, score:91 (floor 89), zero findings"
    gate: "content-lint-loop, RULING-065 s6 89 floor"
  - claim: all-five-lessons-re-verified-full-course-lint-clean
    state: SHIPPED
    commit: 04d77c6
    check: "for f in content/courses/nvidia-nim-in-production/lessons/*.md; do node scripts/content-lint/index.mjs \"$f\" --json; done  → 5/5 ok:true, scores 89/95/94/93/91, all >= RULING-065 s6's 89 floor"
    gate: "content-lint-loop, RULING-065 s6 89 floor"
---

# SOW-1 — four confirmed-stale claims found and fixed; course re-verified against NVIDIA's live docs this session

**Created:** 2026-08-20 · **Status:** `SHIPPED` · **Genre:** `DECISION-RECORD`.

Cites `RULING-069` (this stream's charter, binding, cited here to close the `NOT-YET-CITED` inbox
row), `RULING-067` + Amendment A1 (the lessons-05-06 fact-only shipping authorization this review
respects, not re-litigates), `RULING-065` s6 (the 89 floor this review holds every fix to).

## 0 — the stance this review actually ran

Per RULING-069's own instruction, this review started from **"stale until the bytes prove
otherwise,"** not a confirmation pass. Every named model ID, endpoint, docker command detail, and
dated claim across all five lessons plus `_course.md` was re-fetched against NVIDIA's own current
docs THIS session (`docs.api.nvidia.com`, `docs.nvidia.com/nim`, `build.nvidia.com`, cross-checked
against WebSearch where a direct fetch timed out — build.nvidia.com's model-card pages
consistently timed out on WebFetch this session, likely JS-rendered; every claim from a search
summary was corroborated by at least two independent queries or a direct-fetch of a NVIDIA
`docs.*` reference page before being trusted). I am a fresh `zeo-stream` seat with no authoring
stake in `tutorial-courses-nim`'s original work — first message of this session, no prior context
on this course.

## 1 — every claim checked, verdict named explicitly

**Lesson 02 (chat completion):**
- `meta/llama-3.3-70b-instruct` — **CURRENT.** Confirmed live on `docs.api.nvidia.com/nim/
  reference/llm-apis` (direct fetch, this session).
- `nvidia/llama-3.1-nemotron-70b-instruct` (the lesson's "swap the model" example) — **STALE.**
  Confirmed via `docs.api.nvidia.com/nim/reference/llm-apis` direct fetch: absent from the live
  roster. Two independent WebSearch queries corroborate a "This NIM has been deprecated" banner
  on the model's own build.nvidia.com page (WebFetch to that page timed out directly, so this
  finding rests on the docs.api.nvidia.com absence plus two independently-corroborating searches,
  not on the banner text alone). **FIXED**: swapped to `nvidia/llama-3.3-nemotron-super-49b-v1.5`,
  confirmed live on `docs.api.nvidia.com/nim/reference/nvidia-llama-3_3-nemotron-super-49b-v1_5`.
- Endpoint shape (`base_url=https://integrate.api.nvidia.com/v1`, OpenAI SDK, `model=` as the only
  variable) — **CURRENT.** Unchanged pattern, corroborated by NVIDIA's own reference page and
  third-party integration docs (LangChain, LiteLLM) independently.

**Lesson 03 (embeddings and reranking):**
- `nvidia/nv-embed-v1` — **CURRENT.** Direct fetch of `docs.api.nvidia.com/nim/reference/
  nvidia-nv-embed-v1` (page dated "last updated Aug 6, 2026"): no deprecation notice, active.
- Reranking endpoint `https://ai.api.nvidia.com/v1/retrieval/nvidia/reranking` — **CURRENT.**
  Corroborated by LiteLLM's and LangChain's own current provider-integration docs.
- `llama-3.2-nv-rerankqa-1b-v2` and `llama-3.2-nemoretriever-500m-rerank-v2`, the lesson's own
  flagged-for-deprecation models — **STALE, confirmed and fixed.** The lesson's own draft-time
  finding (deprecation scheduled 2026-05-18) was correct as a *prediction* on 2026-08-19/20's
  draft date. Re-checked this session (also 2026-08-20, but ~15 hours later, past enough of the
  day that the scheduled date itself — 2026-05-18 — is now three calendar months in the past):
  two independent WebSearch queries confirm both models are retired and renamed, to
  `llama-nemotron-rerank-1b-v2` and `llama-nemotron-rerank-500m-v2` respectively, cross-confirmed
  by a direct fetch of `docs.api.nvidia.com/nim/reference/nvidia-llama-nemotron-rerank-1b-v2`
  (model ID and request shape both live). **FIXED**: code sample's `model` field and the table
  both updated to the current names; the lesson's own prose reframed from "here's a scheduled risk"
  to "here's what actually happened," which is a stronger, more honest version of the same thesis
  — the lesson predicted its own reranker recommendation would go stale within the year, and it
  did, inside the same course's own shipped lifetime.
- Two-stage retrieval pattern (embed → rerank, top-3-to-5 selection) — **CURRENT**, no library
  API change affects this shape.

**Lesson 04 (multimodal generation):**
- All six "absent from current catalog" claims (SDXL, LLaVA-34B, NeVA-22b, Stable Video
  Diffusion, plus the four replacement names: Stable Diffusion 3.5 Large, Wan2.2, Llama 3.2
  Vision 11B/90B, Llama 3.1 Nemotron Nano VL 8B, Llama 4 Scout/Maverick) — **CURRENT.** Direct
  fetch of both `docs.nvidia.com/nim/vision-language-models/latest/introduction.html` and
  `docs.nvidia.com/nim/visual-genai/latest/models.html` this session confirms every one of these
  claims exactly as the lesson states them — the original authoring stream's recon holds up
  completely here. `meta/llama-3.2-90b-vision-instruct`, `stabilityai/stable-diffusion-3_5-large`,
  and `wan2.2` — all **CURRENT**, confirmed present in the live models table.
- **Internal-consistency finding (STALE, not an external-API issue): the closing CTA.** The CTA
  block said "Self-hosting a NIM container and production GPU sizing are held for a future update
  to this course" and linked back to the course overview (`href="/courses/nvidia-nim-in-
  production"`) instead of forward. Lessons 05-06 were shipped under `RULING-067` Amendment A1
  before this review began (confirmed via `git log` — commit `af40a3c`, "Update nvidia-nim-in-
  production course.md for all 5 lessons shipped, no dangling held language"), but this one CTA
  block in lesson 04 was missed in that update pass. **FIXED**: text and link now point forward to
  lesson 05, framed honestly per Amendment A1's own fact-only/flagged discipline. This is exactly
  the kind of thing §2.5's internal-consistency check exists to catch — an external fetch would
  never surface it; only a full-course read does.

**Lesson 05 (self-hosting):**
- NIM LLM 2.0-vs-3.0 / Dynamo distinction — **CURRENT.** Direct fetch of `docs.nvidia.com/nim/
  large-language-models/latest/get-started/quickstart.html` confirms this near-verbatim.
- Backend auto-selection (TensorRT-LLM/vLLM/SGLang chosen per detected GPU) — **CURRENT**, no
  contradicting finding surfaced.
- **Docker run command — STALE in three details, confirmed against NVIDIA's own live quickstart
  page (direct fetch this session):**
  1. Cache mount path: lesson said `/root/.cache/nim`; NVIDIA's own current example mounts
     `/opt/nim/.cache`. **FIXED.**
  2. Image tag: lesson used `:latest`; NVIDIA's own current quickstart example pins a specific
     version (`:2.0.10`) and this is the currently-documented idiomatic pattern (RULING-069 §2.4's
     best-practice check, not just a correctness check) — a floating tag is a live footgun the
     rest of this course's own thesis (verify before you trust a tag) argues against. **FIXED**,
     pinned to `:2.0.10` to match NVIDIA's own current example exactly.
  3. `--shm-size=16GB` was presented as universally required; NVIDIA's own docs (corroborated by
     WebSearch of `docs.nvidia.com/nim/large-language-models/latest/configuration.html`) scope it
     to multi-GPU setups or GPUs without NVLink — not wrong to include, but imprecise. **FIXED**
     in the surrounding prose, flag kept in the command since it's harmless either way.
  4. Minor completeness gap: NVIDIA's own example includes `-u $(id -u)` and the two setup lines
     (`export LOCAL_NIM_CACHE=...`, `mkdir -p`) the lesson's command implied but never showed.
     **FIXED**, added for a reader who copy-pastes literally.
- GPU-class table (A100 80GB/H100 for most containers, L40S/RTX-class for smaller) — this table
  actually lives in lesson 06, see below; lesson 05 only references the mechanism (per-GPU-SKU
  kernel compilation), which is **CURRENT**.

**Lesson 06 (production deployment, cost, GPU sizing):**
- GPU-class sizing table (A100 80GB/H100 for most LLM containers, L40S/RTX-class for smaller,
  multi-GPU for models exceeding one GPU's memory) — **CURRENT.** Independently corroborated by
  WebSearch of NVIDIA's own support-matrix documentation this session ("Most LLM NIM containers
  require an A100 80GB or H100. Smaller containers like embedding models run on L40S or RTX-class
  GPUs" — near-verbatim match). Direct WebFetch to `support-matrix.html` itself returned an empty
  render (likely JS-rendered), so this verdict rests on WebSearch corroboration from multiple
  NVIDIA-adjacent sources, not a single direct fetch — recorded honestly rather than upgraded to a
  higher-confidence CURRENT than the evidence supports.
- **UNCERTAIN, named and not fixed:** WebSearch surfaced a mention of "Rubin-optimized profiles"
  as a post-GTC-2026 NIM development not mentioned anywhere in lesson 06's sizing table. I could
  not get a confident direct-fetch read on whether Rubin-class GPUs are now a *third* row NVIDIA
  documents alongside A100/H100 and L40S/RTX, or a forward-looking mention not yet load-bearing
  for production sizing guidance — the search summary was itself secondhand (a third-party blog,
  not a NVIDIA `docs.*`/`build.nvidia.com` source) and every direct-fetch attempt at NVIDIA's own
  support-matrix page returned an empty render this session. **Not fixed** — H100/A100 remain the
  documented production workhorse per every source checked, so the lesson's table is not wrong,
  it may be incomplete. Flagged here for a future pass with either better WebFetch luck against
  NVIDIA's JS-rendered pages or direct operator/API-key access to build.nvidia.com's own listing.
- The "this course refuses to fake a cost-crossover number" framing — not a currency claim, holds
  on its own honesty terms, no finding.

**`_course.md`:** description, `whatYouWillLearn`, `prerequisites`, and module descriptions —
**CURRENT**, all consistent with the five lessons as shipped and as fixed by this review. The one
"Lessons 05-06" mention (prerequisites list) is accurate — both lessons are live, matching lesson
04's now-fixed CTA rather than contradicting it.

## 2 — the fix pipeline actually run, per lesson

For each of the four STALE findings: drafted the correction directly in the lesson body,
updated the lesson's own `brief.source`/`brief.receipts`/`brief.lineage` frontmatter fields to
record what was re-verified and when (so a future reader sees the re-check, not just the fix —
the same receipt discipline the original authoring streams used), then ran
`node scripts/content-lint/index.mjs <file> --json` directly (not trusted from memory) to confirm
the fix held the RULING-065 s6 89 floor. All four landed clean on the first pass — no iteration
needed, no editing-to-game-the-metric risk triggered. Scores after fix: lesson 02 → 95 (was
unscored pre-fix in this session, prior ledger claimed 95 originally too), lesson 03 → 94, lesson
04 → 93, lesson 05 → 91. All five lessons re-linted together as a final sweep: 5/5 `ok: true`,
scores 89/95/94/93/91, avg 92.4, min 89 (lesson 06, untouched, sitting exactly at the floor by its
own original design — not a finding, not touched by this review since no STALE claim was found in
it).

Committed as a single scoped commit, `04d77c6`, explicit pathspec (the four touched files only,
verified via `git diff --stat` and `git diff --cached --name-only` before commit — no foreign
files, no bare `git add -A`). Pre-commit hook independently re-ran the linter on all four files
and confirmed the same scores before allowing the commit, per this repo's own gate contract.

## 3 — what this review did NOT do (scope discipline, per RULING-069 s4)

Did not re-open the 5-lesson course map or the lesson-01-folded decision (`RULING-067`). Did not
touch the LangGraph course (a sibling review stream's lane, confirmed already active per its own
recent commit `7ec95a1`, "Fix retired Claude 3.7 Sonnet model string in LangGraph course"). Did
not touch `tmp/tutorials/`. Did not lower or reinterpret the 89 floor — every fix cleared it
without needing to. Did not rewrite any lesson beyond the four confirmed-stale spots — no
wholesale rework, no scope expansion into "this could read better" territory.

## 4 — the one open item

Lesson 06's Rubin-GPU-profile question above is the sole `UNCERTAIN` this review carries forward,
named with exactly what was tried (direct WebFetch to NVIDIA's own support-matrix page, empty
render, likely JS-rendering WebFetch can't execute; WebSearch corroboration from a third-party
source only). Not escalated as a ruling request — it does not block or contradict anything the
lesson currently states, it is a possible *addition* NVIDIA may have made that this review could
not confidently confirm either way. Recorded here per RULING-069 §3's instruction that uncertainty
is reported, never guessed into a verdict.

## 5 — resume pointer

This review's DoD (RULING-069's charter) is met for the NVIDIA NIM course: every claim in all five
lessons plus `_course.md` re-verified against NVIDIA's own current docs this session, four STALE
findings fixed through the real pipeline and lint-clean at or above the 89 floor, one UNCERTAIN
named honestly rather than guessed. No further currency work is owed on this course unless a
future session wants to chase the Rubin-profile question in s4 above. This SOW is `SHIPPED` at
its terminal state for this rev — a future rev would open only on a new finding or an operator
directive to re-run the check further out from today's date.

*A course that shipped honest about a scheduled deprecation gets to be even more honest once that
date arrives and the prediction either holds or doesn't. This one held, and the lesson is stronger
for saying so instead of quietly re-citing a date that already passed.*

— tutorial-courses-nim-review, 2026-08-20.
