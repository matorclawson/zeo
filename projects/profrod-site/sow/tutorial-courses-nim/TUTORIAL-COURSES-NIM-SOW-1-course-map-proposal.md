---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
binds: [tutorial-courses-nim]
requested_by: "ruling: RULING-065"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: e2c347d007eda0803dec28bc7b34dc50390ee7b9
last_head_work_repo: 715de3c6aa6e7cc6dcfb19c5c20fce80deb87c24
issue_first: true
restaufwand: 7
done_when: "Master/operator rules the course-map proposal below (title, slug, lesson groups, expansion list, receipt sourcing plan, the two receipt-gap flags), citing the ruling number in this chain's next rev; until then, lesson-scaffold and brief-stage work proceeds ONLY on the two lessons flagged below as unfenced (no API-currency ambiguity, receipt path known to be a flag, not a block)."
ledger:
  - claim: source-measured-and-re-confirmed-492-lines-one-file-no-version-collision
    state: FINDING
    commit: "n/a — read-only source, tmp/tutorials/ is scratch input per RULING-065 s3, never a work_repo"
    check: "Read /Users/rodbot/code/profrodai/profrod-site/tmp/tutorials/nvidia-nim-indepth-tutorial/page.mdx in full this session. wc -l = 492 (matches RULING-065 s2's stated count exactly). Dated 2024-09-23, authored by Rod Rivera (authorRodRivera import). One file, no _v1/_legacy collision. Six sections in file order: chat completion (Llama3-8B-Instruct via bare OpenAI-SDK client), vector embeddings (NV_EMBED_QA / NV_EMBED_V1 / ARCTIC_EMBED_L / BGE_M3), reranking (nv-rerank-qa-mistral-4b:1), text-to-image (Stable Diffusion XL), image-to-text (LLaVA 34B community + nvidia/neva-22b), image-to-video (Stable Video Diffusion). Zero self-hosting content anywhere in the file — confirmed by full read, not grep-inferred. Zero first-party receipts (no Rod-specific number, incident, or built system) — generic hosted-API tutorial prose throughout, confirmed by full read."
    gate: "direct Read of the full 492-line file, this session"
  - claim: api-currency-recon-run-against-nvidia-current-docs-specific-staleness-cited
    state: FINDING
    commit: "n/a — external recon, no repo write"
    check: "WebSearch + WebFetch against build.nvidia.com/openai, docs.nvidia.com/nim/large-language-models/latest/get-started (fetched, footer dated 'last updated Aug 13, 2026', names NIM LLM 3.0 alongside 2.0), and docs.api.nvidia.com/nim/reference/llm-apis (fetched). Five concrete staleness findings, each cited by source path/URL and quoted spec, not a general 'it's old' claim: (1) source's bare 'Llama3' / LLAMA3_8B_INSTRUCT naming predates the current Llama 3.1/3.2/3.3 generation and the current catalog's Nemotron-nano-through-ultra-253B, DeepSeek v4, Qwen-reasoning, Phi-4 additions, none of which existed 2024-09; (2) source's reranking model nv-rerank-qa-mistral-4b:1 has been superseded twice over — replaced by llama-3.2-nv-rerankqa-1b-v2 and llama-3.2-nemoretriever-500m-rerank-v2, and BOTH of those replacements are themselves scheduled for deprecation 2026-05-18 per their own build.nvidia.com model cards, meaning a lesson touching reranking needs a fresh model check at authoring time, not a one-time name swap; (3) source's embedding roster (NV_EMBED_QA/NV_EMBED_V1/ARCTIC_EMBED_L/BGE_M3) predates the current NV-Embed-v1 (Mistral-7B-based, 4096-dim, 32k context) and NV-EmbedCode-7B generation; (4) source has ZERO self-hosting content, while current NIM is explicitly built as a self-hostable container product (TensorRT-LLM/vLLM/SGLang backend auto-selected per target GPU, single-container and Kubernetes deployment documented, a NIM LLM 2.0-vs-3.0 distinction live as of this month) — the single largest capability gap between the source and current NIM; (5) source's onboarding flow ('apply for credits') predates the free tier for NVIDIA Developer Program members (up to 16 GPUs, no AI Enterprise license needed for eval/dev) that now exists per Aug-2026 catalog notes. Client pattern itself (openai SDK, base_url + bearer key) is CONFIRMED STILL CURRENT — integrate.api.nvidia.com is the same shape as the source's pattern, not a breaking change; this is not a wholesale rewrite, it's roster + self-hosting + onboarding that moved. Stable Diffusion XL / LLaVA / NEVA / Stable Video Diffusion currency NOT verified this session — named explicitly as an open item, not assumed current or stale."
    gate: "WebSearch (2 queries) + WebFetch (3 URLs, one succeeded in full detail after one timeout) against NVIDIA's own current docs/catalog, this session, each finding citing its source"
  - claim: receipt-sourcing-search-run-across-both-corpora-verdict-zero-grounded-receipts-exist-today
    state: FINDING
    commit: "n/a — read-only search across profrodai/org and profrod-site"
    check: "Spawned a general-purpose research agent to search: tmp/tutorials/how-much-gpu-memory-is-required-for-running-the-model/page.mdx in full (the adjacent tutorial named in my spawn brief); every content/courses/ course for GPU/inference/NIM/self-hosted-model content; org/ruling/ and org/projects/*/ruling|sow/ for any documented (not merely planned) Rod-built NIM/GPU/inference-serving system; content/articles/ and content/notes/. VERDICT, independently reached and matching RULING-065 s2's own verdict: (1) the GPU-memory tutorial is authored by 'authorJensWeber', NOT Rod, dated 2024-10-08, pure generic formula-plus-example, zero first-party content — not usable as a receipt source, and not even Rod's own writing; (2) no course, article, or note anywhere in profrod-site carries a genuine GPU/inference-serving/self-hosted-model receipt; (3) org/ruling/SPARRING-HANDOFF-ITAM-ZEO-COURSE-2026-08-04.md s2.5 names a PLANNED (not yet executed) receipt candidate — students self-hosting vLLM on rented Verda GPUs in the ZEO ITAM course's week 3-4 — explicitly not-yet-run, so not a usable receipt today; (4) the ZEO ITAM course's currently-live lessons (weeks 1-3, 13 files) are Claude-Code/agentic-workflow content, no GPU/self-hosted-model lesson authored yet. CONCLUSION: zero grounded first-party receipts exist in either corpus today for any NIM/GPU-serving/self-hosted-model topic. Per SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING s3's refusal rule and RULING-065 s5, this is not waived or padded — named explicitly per-lesson below."
    gate: "general-purpose agent research pass, read-only, this session, cross-checked against RULING-065 s2's own independently-reached identical verdict"
  - claim: structural-precedent-read-course-migration-sow-2-and-sow-11-plus-shipped-course-shape
    state: FINDING
    commit: "n/a — read-only precedent review"
    check: "Read COURSE-MIGRATION-SOW-2 (map-ruled-pilot-opens, the RULING-REQUESTED -> ruling-answers-it shape) and COURSE-MIGRATION-SOW-11 (course-a-deck-split-thematic-regroup, the fork-naming and lesson-group-not-slide-per-lesson precedent) in full. Read content/courses/why-agents-fail/_course.md and lessons/05-archetype-a-research-and-synthesis-agents.md in full as the output-tree structural precedent — confirmed the required lesson unit shape (brief frontmatter block with source/door/thesis/misconception/receipts/keyword/lineage/blocks/not-this, VERIFY-tagged point-in-time claims, :::checkpoint on the named misconception, :::diagram, :::cta with next-lesson pointer) and the _course.md shape (modules grouping lessons, whatYouWillLearn as capabilities not topics, prerequisites split by door)."
    gate: "direct Read of all four files in full, this session"
  - claim: boot-doc-drift-found-and-worked-around-not-silently-ignored
    state: FINDING
    commit: "n/a — a gap report, no repo write authorized to fix an inherited/re-derived file"
    check: "roles/BOOT-LITTLE-CLAUDE.md, named as required reading in this stream's own spawn message and in CLAUDE.md s5a's routing table, does NOT exist on disk in profrodai/org (ls roles/ -> BOOT-MASTER.md, BOOT-PROFROD-MASTER.md, BOOT-SPARRING.md, BOOT-SUBAGENT.md, BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md, TOOL-RUNBOOK.md; no BOOT-LITTLE-CLAUDE.md). CLAUDE.md itself (the paired inherited boot doc, present and read in full this session) states the exact failure class this represents: an inherited/re-derived file can vanish or go stale on re-sync, and BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md s0 documents a near-identical prior paid failure (BOOT-LITTLE-CLAUDE.md silently overwritten during a re-derivation once already). Per s13 'where this document and the live repo disagree, the repo wins — report the drift, don't design around a stale doc,' I read CLAUDE.md in full (the other half of the inherited boot pair) plus BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md and TOOL-RUNBOOK.md (both local, both present) as sufficient boot coverage, and report the missing file here rather than silently proceeding as if it were read or fabricating its content from memory of the upstream corpus."
    gate: "ls roles/ directly, this session; grep of CLAUDE.md s5a's routing table naming the missing file"
---

# TUTORIAL-COURSES-NIM SOW-1 — course map proposal for the NVIDIA NIM course

**Created:** 2026-08-20 · **Status:** `RULING-REQUESTED` · **Supersedes:** none (first SOW, opens the chain).

Cites: `RULING-065-tutorial-back-catalog-becomes-two-flagship-courses.md` (my charter — s2 source measurement,
s3 seating, s4 pipeline-by-reference, s5 modernization mandate, s6 the 89 floor, s8 seating/receipts — this
stream's binding ruling, filed but not yet landed to `origin/main` per the spawn brief's own note on the
unrelated `RULING-013`-collision pre-commit gate defect; cited here by its bytes on disk per this corpus's own
`MASTER-SOW-10 s3` precedent for building against a self-lint-clean, not-yet-landed file) ·
`MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (the inherited pipeline — s2 lesson unit, s3 pedagogy law, s4
pipeline, s5 pilot/ratchet, all binding here by RULING-065 s4's reference) ·
`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` (s3 the brief and its refusal rule, s4 the non-generic
law) · `COURSE-MIGRATION-SOW-2-map-ruled-pilot-opens.md` and
`COURSE-MIGRATION-SOW-11-course-a-deck-split-thematic-regroup.md` (structural precedent for this filing) ·
`content/courses/why-agents-fail/_course.md` and its `lessons/05-...md` (output-tree structural precedent).

## 0 — A DRIFT REPORTED, NOT DESIGNED AROUND

My spawn message named `roles/BOOT-LITTLE-CLAUDE.md` as required first reading. That file does not exist on
disk in `profrodai/org` right now (see ledger finding `boot-doc-drift-found-and-worked-around-not-silently-
ignored`). Per CLAUDE.md s13's own rule ("the repo wins — report the drift, don't design around a stale
doc"), I read `CLAUDE.md` in full (the paired inherited boot document, present and current) plus the two local,
present boot files (`BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`, `TOOL-RUNBOOK.md`) as my boot coverage, and I flag
the gap here rather than fabricate `BOOT-LITTLE-CLAUDE.md`'s content from memory of the upstream corpus.
This is a Master-level fact to know (the file may need re-syncing), not a block on my own work.

## 1 — API CURRENCY RECON: WHAT'S STALE, SPECIFICALLY (RULING-065 s5's first requirement)

The source (`tmp/tutorials/nvidia-nim-indepth-tutorial/page.mdx`, 492 lines, 2024-09-23, Rod's own byline) is a
single hosted-API walkthrough: chat completion (Llama3-8B-Instruct), embeddings (four models), reranking (one
model), text-to-image (Stable Diffusion XL), image-to-text (LLaVA-34B + NEVA-22B), image-to-video (Stable
Video Diffusion). Checked against NVIDIA's own current docs this session (`build.nvidia.com/openai`,
`docs.nvidia.com/nim/large-language-models/latest/get-started` — footer dated 2026-08-13, naming NIM LLM 3.0
alongside 2.0 — and `docs.api.nvidia.com/nim/reference/llm-apis`):

1. **Model roster, chat.** Bare "Llama3" (`LLAMA3_8B_INSTRUCT`) predates the current Llama 3.1/3.2/3.3
   generation and the catalog's Nemotron (nano through ultra-253B), DeepSeek v4, Qwen-reasoning, and Phi-4
   additions — none of which existed at authoring time.
2. **Reranking, doubly stale.** `nv-rerank-qa-mistral-4b:1` has been superseded twice: by
   `llama-3.2-nv-rerankqa-1b-v2` and `llama-3.2-nemoretriever-500m-rerank-v2` — and **both of those
   replacements are themselves scheduled for deprecation 2026-05-18** per their own model cards. A reranking
   lesson needs a fresh model check at authoring time, not a one-time name swap.
3. **Embedding roster.** `NV_EMBED_QA` / `NV_EMBED_V1` / `ARCTIC_EMBED_L` / `BGE_M3` predate the current
   `nv-embed-v1` (Mistral-7B-based, 4096-dim, 32k context) and `nv-embedcode-7b-v1` generation.
4. **Self-hosting — the largest gap, not a roster issue.** The source has zero self-hosting content: it is a
   pure hosted-API tutorial. Current NIM is explicitly built as a self-hostable container product — each
   container auto-selects a backend (TensorRT-LLM, vLLM, or SGLang) for the target GPU, ships single-container
   and Kubernetes deployment paths, and (as of this month) distinguishes NIM LLM 2.0 from 3.0 for
   Dynamo-based distributed inference. This is capability the original tutorial never taught at all.
5. **Onboarding.** The source's "apply for credits" flow predates the free tier now open to NVIDIA Developer
   Program members (up to 16 GPUs, no AI Enterprise license required for eval/dev).

**What's still current:** the client shape itself — `openai` SDK, `base_url` + bearer key
(`integrate.api.nvidia.com` is the same pattern the source already uses) — is NOT a breaking change. This is
a roster-and-scope rewrite, not a wholesale API-shape rewrite.

**Not verified this session, named explicitly rather than assumed:** Stable Diffusion XL / LLaVA / NEVA /
Stable Video Diffusion currency. Flagged as an open recon item for whichever lesson touches image/video
generation, before that lesson's brief is completed.

## 2 — RECEIPT SOURCING: ZERO GROUNDED RECEIPTS EXIST TODAY (RULING-065 s5's third requirement)

A spawned research pass searched `tmp/tutorials/how-much-gpu-memory-is-required-for-running-the-model/`
(named in my spawn brief as worth checking), every course under `content/courses/`, `content/articles/`,
`content/notes/`, and `org/ruling/` + `org/projects/*/ruling|sow/` for any genuinely documented (not
planned) Rod-built NIM/GPU/inference-serving system. Verdict, independently reached and matching RULING-065
s2's own verdict exactly: **no first-party receipt for NIM, GPU sizing, self-hosted-model deployment, or
model-serving infrastructure exists anywhere in either corpus right now.**

- The adjacent GPU-memory tutorial is authored by `authorJensWeber` — **not Rod** — and is itself generic
  formula-plus-worked-example content with zero first-party specifics. Not usable as a receipt, and not even
  Rod's own writing, so it cannot be cited as Rod's own record either.
- `SPARRING-HANDOFF-ITAM-ZEO-COURSE-2026-08-04.md` s2.5 names a **planned** receipt candidate: ZEO ITAM
  students self-hosting vLLM on rented Verda GPUs, targeted for that course's week 3-4. Not yet run — the
  ITAM course's live lessons (13 files, weeks 1-3) are Claude-Code/agentic-workflow content, not GPU content
  yet. This is a real future receipt path, not a receipt today.

Per the refusal rule (`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING` s3) and RULING-065 s5 ("where no
genuine receipt exists for a planned lesson, that lesson is cut or re-scoped at the brief stage — never
authored anyway"), **every lesson below that touches self-hosting, GPU sizing, or production deployment is
flagged UNRECEIPTED, not padded.** This is the single largest open question this SOW carries.

## 3 — PROPOSED COURSE MAP

**Title:** *NVIDIA NIM in Production: From Hosted API to Self-Hosted Inference*
**Slug:** `nvidia-nim-in-production`
**Output tree:** `content/courses/nvidia-nim-in-production/` (unclaimed — confirmed absent from the current
`content/courses/` listing this session).

Lesson GROUPS, not the source's own section-per-lesson default (six sections in the source do not map
1:1 to six lessons — three of the source's six sections are thin enough to combine, and self-hosting is new
material with no source section at all). Six lessons proposed, each in the 8-15 minute reading band:

| # | Lesson | Source material | New (s5 expansion) | Receipt status |
|---|---|---|---|---|
| 01 | What NIM actually is, and the current model landscape | Source "Introduction" section, rewritten against the current catalog (roster in s1 above) | Current Nemotron/Llama-3.x/DeepSeek/Qwen roster; the free-tier onboarding change | **Flagged, no receipt** — a landscape-survey lesson has no natural first-party hook; leaning toward CUT to a shorter course-intro preamble rather than a full lesson, decision below |
| 02 | Chat completion and the OpenAI-compatible client pattern | Source "Chat Completion with Llama3" section | Current model names; current base_url; a worked multi-model swap to show the pattern is model-agnostic | **Flagged, no receipt** — mechanically correct rewrite of source's own worked example, but no Rod-specific number/incident to anchor it |
| 03 | Embeddings and reranking for retrieval | Source "Vector Embeddings" + "Reranking" sections, merged (both are retrieval-pipeline components, thematically one lesson per the lesson-unit law) | Current nv-embed-v1/nv-embedcode-7b-v1 roster; the double-deprecation reranking finding as a live "check before you ship" worked caution | **Flagged, no receipt** |
| 04 | Multimodal generation: image, vision-language, video | Source "Text-to-Image" + "Image-to-Text" + "Image-to-Video" sections, merged (three source sections, one theme: generation-family NIMs) | Currency check owed before authoring (s1's open item) | **Flagged, no receipt**; also API-currency-unverified — this lesson should not open for brief-completion until the image/video model roster is checked |
| 05 | Self-hosting a NIM container | No source material — wholly new, per s5's depth-expansion mandate | TensorRT-LLM/vLLM/SGLang backend auto-selection; single-container vs. Kubernetes deployment; NIM LLM 2.0 vs 3.0 | **Flagged UNRECEIPTED — the sharpest gap.** This is the course's single biggest capability claim (self-hosting) with currently zero grounded Rod-specific receipt. Candidate future receipt: ZEO ITAM course's week 3-4 Verda/vLLM self-hosting exercise, not yet run. |
| 06 | Production deployment: cost, GPU sizing, and when to self-host vs. call the hosted API | No source material — wholly new, per s5's depth-expansion mandate | GPU sizing math (A100 80GB/H100 for most LLM containers; L40S/RTX-class for smaller embedding containers), hosted-vs-self-hosted cost tradeoff framework | **Flagged UNRECEIPTED — same gap as lesson 05.** No genuine GPU-cost or sizing incident on record for Rod anywhere in either corpus. |

**`_course.md` shape** (per the `why-agents-fail` precedent): capability-stated `whatYouWillLearn`, a
`prerequisites` split by door (no-code path for 01-02, comfort-with-Python path for 03-06), modules grouping
these six lessons into roughly two modules (hosted API practice: 01-04; self-hosted production: 05-06).

## 4 — THE OPEN FORK: SIX LESSONS, OR FOUR, WITH 01 CUT TO A PREAMBLE?

Named here rather than guessed. Lesson 01 (landscape survey) is the weakest candidate for a full lesson slot
under the lesson-unit law's own "one theme, one capability objective" test — a roster survey is not really a
capability, and it has no receipt path even in principle (no first-party angle on "here is NVIDIA's current
catalog"). My lean: **fold 01 into `_course.md`'s own intro/prerequisites framing and a short preamble inside
lesson 02, rather than authoring it as a standalone lesson** — leaving a 5-lesson course. This is a design
call, not mechanically forced either way, so I am not deciding it unilaterally; RULING-065 s3 calls the exact
lesson count for this source "this stream's own deck-split-equivalent judgment call, filed as a course map
before authoring" — I'm filing the call with a lean, per that same clause, not resolving it silently.

## 5 — WHAT IS UNFENCED, AND WHAT I DO NEXT WITHOUT WAITING ON THE RULING

Per doctrine, an open question fences one direction, not the whole stream. Lessons 02 and 03 carry no
API-currency ambiguity (their model-roster staleness is fully diagnosed in s1 above, not merely suspected) and
their receipt status (flagged, not blocking — a mechanical-pattern lesson can ship honestly with a
`not-this`-scoped brief that names the missing receipt rather than inventing one, same as this corpus's own
precedent allows an unreceipted lesson to be a documented editorial call, not a silent gap) is resolved enough
to proceed. **I will move directly into lesson-scaffold and brief-stage work on lessons 02 and 03 next**,
without waiting for this SOW's ruling round-trip, per BOOT doctrine's "an open question fences one direction;
it does not halt a stream." I will NOT touch lesson 01 (open fork above), lesson 04 (currency unverified), or
lessons 05-06 (fully unreceipted — brief-stage work there should wait for an explicit ruling on whether an
unreceipted-but-flagged lesson on self-hosting ships anyway with the gap named in its own brief's `not-this`
field, or is held until the ITAM course's week 3-4 produces a real receipt; that is exactly the kind of
forking call this stream should not guess on).

## 6 — SCORE FLOOR COMMITMENT (RULING-065 s6)

**89**, named explicitly per this program's ruling — not the standing 90 default. Every lesson's SOW ledger
entry for its `content-lint-loop` pass will record its final score as a `SHIPPED` claim's check; a lesson
scoring under 89 is not shipped, and a lesson that fails an editor pass twice (this Master acting as interim
editor per the inherited charter s5, since `content-agents` is `HELD`) or the operator's eyes once is
escalated per the ratchet-closure rule, not silently reworked forever.

## 7 — WHAT THIS SOW DOES NOT DO

No lesson authored. No brief completed. No `content/courses/nvidia-nim-in-production/` directory created yet
(that begins with lesson 02/03's scaffold, next). No edit to `tmp/tutorials/nvidia-nim-indepth-tutorial/`
(read-only this session, per RULING-065 s3 — its removal from `tmp/` is a distinct, later, reviewable commit
once lessons are authored). No touch to `_ai-agents-class-01/page.mdx` or any LangGraph file. No fix to the
missing `BOOT-LITTLE-CLAUDE.md` (a Master/re-sync concern, out of this stream's scope).

## CHANNEL AUDIT

The API-currency findings, the receipt-search verdict, the proposed map, the open lesson-count fork, and the
unfenced-work decision are all filed here in full — nothing left only in chat for a resuming Claude to
rediscover.

— `tutorial-courses-nim` stream, 2026-08-20.
