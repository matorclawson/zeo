---
sow: tutorial-courses-nebius
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
binds: [tutorial-courses-nebius]
requested_by: "spawn brief, 2026-08-20, citing RULING-211 as charter"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 9c97b9432a5d52cb5e5cb0abe2f15fafcf8fa916
last_head_work_repo: 6a4a382c7e63c724201601ef706cd6a9f012b292
issue_first: true
restaufwand: 6
done_when: "Master/operator rules the course-map proposal below (title, slug, lesson count/themes, relationship-disclosure placement, the open fork on the third model-catalog lesson), citing the ruling number in this chain's next rev; until then, brief-stage work proceeds only on the two lessons named unfenced in s6 below."
ledger:
  - claim: charter-read-in-full-relationship-friend-mechanism-understood
    state: FINDING
    commit: "n/a — read-only, this session"
    check: "Read org/projects/profrod-site/ruling/RULING-211-partner-vendor-content-honesty-as-a-class.md in full. Binding terms: relationship + relationship_since frontmatter (s1), git-dated retroactivity defense not rhetoric (s2), the editorial fence naming what sponsorship may/may not buy — pre-committed now while unpaid (s3), the stranger test against RULING-067's NIM course as landed control (s4), no softer 89-point floor for 'friend' (s5), undisclosed material relationship added to RULING-209 s7's banned-mechanics list (s6). This course ships relationship: \"friend\" per the operator's own word, cited in s1 as the honest, non-null disclosed state."
    gate: "direct Read of RULING-211 in full, this session"
  - claim: two-existing-lessons-with-real-nebius-receipts-read-in-full-confirmed-as-foundation
    state: FINDING
    commit: "n/a — read-only, this session"
    check: "Read content/courses/tools-memory-and-multi-agent-systems/lessons/01-from-ai-model-to-ai-agent-the-edinburgh-case-study-and-two-project-philosophies.md and lessons/08-cli-wrappers-and-in-process-functions-the-two-foundational-tool-paradigms.md in full. Both carry a real, dated, first-party instructor relationship: lineage field in 01 reads 'Rod Rivera (instructor, Nebius Academy AI Performance Engineering, Module 1)'; lineage in 08 reads 'Rod Rivera (Nebius Academy, AI Performance Engineering, Module 1, Week 2)'. Both use api.tokenfactory.nebius.com as a live demo endpoint: lesson 01's needle-in-haystack lost-in-the-middle demo against google/gemma-2-2b-it; lesson 08's CLI-wrapper search lab against meta-llama/Llama-3.3-70B-Instruct and its multi-tool Edinburgh agent lab against Qwen/Qwen3-235B-A22B-Instruct-2507. Also read lessons/03-prompt-caching-model-economics-and-choosing-the-right-model-for-the-job.md in full — its Planner-Executor lab, constraint-saturation ('Triple-Trap') lab, and self-consistency lab all run against named Token Factory models (Qwen3-235B-A22B-Thinking-2507, Meta-Llama-3.1-8B-Instruct, Llama-3.3-70B-Instruct, Qwen3-235B-A22B-Instruct-2507) with the lesson's own lineage field explicitly crediting 'the Nebius Token Factory model catalog (Qwen3-235B, DeepSeek R1, Llama 3.1/3.3, Kimi K2)' by name. This is the course's actual first-party receipt foundation: a real instructor relationship plus real, already-shipped, already-lint-passed demos on the exact product this course teaches — not a cold pitch."
    gate: "direct Read of all three lesson files in full, this session"
  - claim: token-factory-catalog-independently-reverified-this-session-confirmed-volatile
    state: FINDING
    commit: "n/a — external recon, no repo write"
    check: "WebFetch against docs.tokenfactory.nebius.com/ (base overview), nebius.com/services/token-factory (marketing/capability page), github.com/nebius/token-factory-cookbook (code-sample currency), nebius.com/newsroom/nebius-launches-nebius-token-factory... (launch announcement), docs.tokenfactory.nebius.com/post-training/how-to-fine-tune (fine-tuning API reference); WebSearch for 'Papyrax' and for the '26x cheaper' claim's exact attribution. FINDINGS: (1) Token Factory launched 2025-11-05, confirmed via the newsroom press release — genuinely new, matches the spawn brief. (2) Base URL confirmed stable and matching the site's own existing lesson usage: https://api.tokenfactory.nebius.com/v1/ — same base URL already live in the tools-memory-and-multi-agent-systems course today. (3) Model catalog is confirmed volatile exactly as the research brief warned: nebius.com/services/token-factory's live marketing page (fetched this session) names DeepSeek-V4-Pro, Kimi-K3, GLM-5.1, MiniMax-M2.5, Nemotron-3-Ultra as its headline roster, while the cookbook repo (fetched minutes later, same session) names Kimi-K3, DeepSeek V4 Pro, GLM-5.2, Qwen3.5-397B-A17B — a version-number drift (K3 vs a differently-dated GLM point release) inside the SAME session's fetches, confirming the catalog is not just stale-relative-to-training-data but moving between two live vendor surfaces fetched minutes apart. Both sets are entirely different model generations from the site's own existing lessons' Llama-3.3-70B-Instruct / Qwen3-235B-A22B-Instruct-2507 / gemma-2-2b-it — NONE of the receipt lessons' own model names appear on either current vendor page, confirming those lessons' models have already rolled at least one full catalog generation since they were authored. Model count '60+ open models' is consistent across docs.tokenfactory.nebius.com, nebius.com/services/token-factory, and the newsroom release — treated as a stable claim, cited as 60+, never a specific number. (4) Papyrax CONFIRMED real, not a research-brief invention: WebSearch surfaced nebius.com/blog/posts/post-training-in-token-factory and nebius.com/services/token-factory/post-training both describing Papyrax by name as 'the fastest multi-node JAX framework in its class,' Nebius's own distributed training backend powering the Post-Training service, scaling 8-512 GPUs, asynchronous checkpointing, custom fused attention kernels, up to 131k-token context training. NOT found on docs.tokenfactory.nebius.com/post-training/how-to-fine-tune itself (the API-reference page names no Papyrax, just the mechanical lora:true/false parameter) — Papyrax is marketing/blog-surface framing for the engine behind the API, not an API-surface term a lesson's code samples would ever literally reference. (5) Fine-tuning CONFIRMED to support both LoRA and full fine-tuning via one boolean (lora: true/false, default false = full FT) against client.fine_tuning.jobs.create(), confirmed by direct fetch of the docs page's own code walkthrough; only meta-llama/Llama-3.1-8B-Instruct appears as a concrete worked example model ID on that page — the full fine-tunable-model list is a separate, unfetched page, named here as an open recon item for whichever lesson drafts fine-tuning code. (6) The '26x cheaper' claim CONFIRMED real and attributable: a named Prosus case study ('achieved up to 26x cost reductions compared to proprietary models,' '200 billion tokens per day,' dedicated endpoints with autoscaling), sourced to Nebius's own newsroom/marketing materials — this is a Nebius-attributed customer claim, not an independent benchmark, and per RULING-211 s4 must be written into any lesson as 'Nebius states X, attributed to the Prosus case study' never as a neutral 'Token Factory is 26x cheaper' fact. A second claim ('up to 70%' inference cost/latency cut via fine-tuning+distillation) is also Nebius's own framing, same attribution discipline applies. (7) nebius.com/services/token-factory/pricing returned HTTP 404 this session — no live per-token price table found; no specific $/token figure is cited anywhere in this SOW or planned for any lesson without a fresh, dated fetch immediately before that lesson's brief is completed."
    gate: "WebFetch (5 URLs) + WebSearch (2 queries) against Nebius's own current docs/marketing/blog/newsroom/cookbook surfaces, this session, each finding citing its source"
  - claim: structural-precedent-read-nim-sow-1-and-ruling-067-069-072-073-in-full
    state: FINDING
    commit: "n/a — read-only precedent review"
    check: "Read TUTORIAL-COURSES-NIM-SOW-1-course-map-proposal.md, RULING-067 (NIM map ruled: 5 lessons, lesson 01 folded, lessons 05-06 held-then-unheld), RULING-069 (currency review discipline), RULING-072 (Week 0 standard: ungated motivator before Week 1, isPreview true on exactly Week 0 + Week 1 Lesson 1, nothing else), RULING-073 (course taxonomy: TOOL genre requires verified_at + tool_version, the durability stamp), MASTER-CHARTER-PROFROD-COURSE-MIGRATION (lesson-unit law s2, pipeline s4, pilot/ratchet s5), SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING (brief fields + refusal rule s3, non-generic law s4) all in full this session. Also read content/courses/nvidia-nim-in-production/lessons/00-week-0-the-model-name-you-just-copied-is-already-wrong.md and _course.md in full as the Week 0 + TOOL-genre frontmatter structural precedent (relationship field does not yet exist on the NIM course — confirmed by direct read of its frontmatter, consistent with RULING-211 s8's 'does not touch any existing course's relationship: field retroactively... every course predating this ruling is relationship: none by default')."
    gate: "direct Read of nine files in full, this session"
  - claim: slug-and-output-tree-confirmed-unclaimed
    state: FINDING
    commit: "n/a — directory listing, no write"
    check: "ls content/courses/ this session: _staging, agentic-coding-with-cursor, claude-code-for-business, langgraph-agent-orchestration, nvidia-nim-in-production, tools-memory-and-multi-agent-systems, transformation-tracker-with-claude-code, two-architectures, voice-agents-not-chatbots, why-agents-fail, zeo-itam-autumn-2026. nebius-token-factory-in-production is absent — slug confirmed unclaimed."
    gate: "direct ls of content/courses/, this session"
---

# TUTORIAL-COURSES-NEBIUS SOW-1 — course map proposal for the Nebius Token Factory course

**Created:** 2026-08-20 · **Status:** `RULING-REQUESTED` · **Supersedes:** none (first SOW, opens
the chain).

Cites: `RULING-211-partner-vendor-content-honesty-as-a-class.md` (this stream's binding charter —
s1 the `relationship`/`relationship_since` disclosure, s2 the git-dated retroactivity defense, s3
the pre-committed editorial fence, s4 the stranger test against `RULING-067`'s NIM course, s5 no
softer floor for friends, s6 undisclosed relationship added to the banned-mechanics list) ·
`MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (lesson-unit law s2, pipeline s4, pilot/ratchet s5) ·
`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING.md` (s3 brief fields + refusal rule, s4
non-generic law) · `RULING-073` (TOOL genre, `verified_at:` + `tool_version:` mandatory) ·
`RULING-072` (Week 0 standard) · `RULING-069` (currency-review discipline this course will owe
before publish-final, same as NIM/LangGraph) · `RULING-067` (the NIM course as this ruling's own
named stranger-test control) · `TUTORIAL-COURSES-NIM-SOW-1-course-map-proposal.md` (structural
and process precedent for this filing).

## 0 — THE RECEIPT FOUNDATION (read before anything else, per the spawn brief)

Three lessons already live in `content/courses/tools-memory-and-multi-agent-systems/lessons/`
carry a real, dated, first-party Nebius relationship — not invented for this course, already
shipped and lint-passed:

- **Lesson 01** (`from-ai-model-to-ai-agent...`): lineage credits "Rod Rivera (instructor, Nebius
  Academy AI Performance Engineering, Module 1)"; its lost-in-the-middle demo runs live against
  `google/gemma-2-2b-it` via `api.tokenfactory.nebius.com`.
- **Lesson 08** (`cli-wrappers-and-in-process-functions...`): lineage credits "Rod Rivera (Nebius
  Academy, AI Performance Engineering, Module 1, Week 2)"; its CLI-wrapper lab runs against
  `meta-llama/Llama-3.3-70B-Instruct`, its multi-tool agent lab against
  `Qwen/Qwen3-235B-A22B-Instruct-2507`, both dispatched through `api.tokenfactory.nebius.com/v1/`.
- **Lesson 03** (`prompt-caching-model-economics...`): its Planner-Executor, constraint-saturation,
  and self-consistency labs all run against named Token Factory models, and its own lineage field
  explicitly credits "the Nebius Token Factory model catalog (Qwen3-235B, DeepSeek R1, Llama
  3.1/3.3, Kimi K2)" by name.

This is the actual foundation `relationship: "friend"` rests on: Rod has taught a real module for
Nebius Academy and has already built real, working demos against this exact product, months before
this course exists. That is a stronger and more honest receipt base than most vendor-course
proposals get, and it is why `relationship: "friend"` (not `"sponsored"`, not a blank) is the
correct disclosed state per `RULING-211` s1 — an unstated warm relationship discovered later reads
as concealment; this one is stated up front, dated, and grounded in bytes already on disk.

## 1 — INDEPENDENT CATALOG RE-VERIFICATION, RUN THIS SESSION (do not trust the research brief)

Per the spawn brief's explicit instruction, every Token Factory model name/price in the prior
research pass was treated as unverified and re-checked live this session (`WebFetch` against
`docs.tokenfactory.nebius.com`, `nebius.com/services/token-factory`,
`github.com/nebius/token-factory-cookbook`, the Nebius newsroom launch release, and the
post-training API docs; `WebSearch` for Papyrax and the "26x cheaper" claim). Full findings are in
the ledger above; the headline results:

1. **Catalog churn confirmed live, not hypothetical.** `nebius.com/services/token-factory` (fetched
   first) named `DeepSeek-V4-Pro`, `Kimi-K3`, `GLM-5.1` as headline models. The cookbook repo
   (fetched minutes later, same session) named `Kimi-K3`, `DeepSeek V4 Pro`, `GLM-5.2`,
   `Qwen3.5-397B-A17B` — a point-release drift between two live Nebius surfaces inside one
   research session. **None of these names match the three receipt lessons' own models**
   (`Llama-3.3-70B-Instruct`, `Qwen3-235B-A22B-Instruct-2507`, `gemma-2-2b-it`) — those lessons'
   own models have already rolled at least one full catalog generation since they shipped. This is
   the course's own first, real "here is where this breaks" honesty beat, not a hypothetical one:
   the existing receipt lessons are themselves already partially stale on model names, a fact this
   course's own Week 0 or lesson 01 should probably name rather than paper over.
2. **Papyrax is real**, confirmed via Nebius's own blog (`nebius.com/blog/posts/post-training-in-
   token-factory`) and service page (`nebius.com/services/token-factory/post-training`): "the
   fastest multi-node JAX framework in its class," scales 8-512 GPUs, async checkpointing, fused
   attention kernels, training context up to 131k tokens. It is marketing/blog-surface language for
   the engine behind the fine-tuning API — the API reference itself (`docs.tokenfactory.nebius.com/
   post-training/how-to-fine-tune`) never names Papyrax in its own code samples, it just exposes a
   `lora: true/false` boolean. A lesson can credit Papyrax by name as the framework Nebius states
   powers the service, but should not write Papyrax-specific code, because no Papyrax-level API
   surface is user-facing.
3. **Fine-tuning confirmed**: both LoRA and full fine-tuning exist behind one parameter
   (`lora: true` / `lora: false`, default `false` = full FT), against
   `client.fine_tuning.jobs.create(...)`, OpenAI-SDK-shaped. Only `meta-llama/Llama-3.1-8B-Instruct`
   appears as a concrete example model ID on the fetched page — the full fine-tunable roster is a
   separate page, not yet fetched, named here as an open recon item before that lesson's brief
   completes.
4. **The "26x cheaper" claim is real and attributable, not neutral fact**: a named Prosus case
   study ("up to 26x cost reductions compared to proprietary models," "200 billion tokens per day,"
   dedicated endpoints), sourced to Nebius's own newsroom materials. Per `RULING-211` s4, any lesson
   using this number must frame it explicitly as *Nebius's own claim about a named customer*, never
   restated as this course's own neutral finding. A second Nebius claim ("up to 70%" inference
   cost/latency reduction via fine-tuning+distillation) gets the same attribution treatment.
5. **No live per-token price table found** — `nebius.com/services/token-factory/pricing` 404'd this
   session. No specific `$/token` figure is cited in this SOW or planned for any lesson without a
   fresh, dated fetch immediately before that lesson's own brief is completed and re-confirmed
   again at the `RULING-069`-style currency-review stage before publish.
6. **Base URL and API shape are stable** and already proven in production by the site's own
   existing lessons: `https://api.tokenfactory.nebius.com/v1/`, OpenAI-SDK-compatible. This is the
   one part of Token Factory this course can treat as durable rather than needing an at-authoring-
   time re-check per lesson.

## 2 — PROPOSED COURSE MAP

**Title:** *Nebius Token Factory in Production: Choosing, Running, and Fine-Tuning Open Models*
**Slug:** `nebius-token-factory-in-production` — matches the site's existing TOOL-course naming
convention (`nvidia-nim-in-production`, `langgraph-agent-orchestration`), names the product and the
production register directly, and reads honestly next to `nvidia-nim-in-production` on the same
shelf per `RULING-211` s4's stranger test (a reader scanning both course cards sees two hosted-
vs-self-hosted inference products named the same way, not one dressed up and one plain).
**Output tree:** `content/courses/nebius-token-factory-in-production/` (confirmed unclaimed).
**Genre:** TOOL, per `RULING-073` s1 (teaches a named product; perishable by nature; mandatory
`verified_at:` + `tool_version:`/catalog-snapshot date, exactly the NIM course's own precedent).
**Relationship:** `relationship: "friend"`, `relationship_since: "2026-08-20"` (the date this
course's own authoring begins — the honest date for a relationship that predates this course via
the Nebius Academy instructor role, but that this SITE is disclosing as of this rev; open question
on the exact date semantics flagged in s5 below).

Five lessons proposed (plus Week 0 per `RULING-072`, positioned before Week 1 lesson 1, not counted
in the five), each in the 8-15 minute band:

| # | Lesson | Angle | Receipt status |
|---|---|---|---|
| 00 | Week 0 — the motivator (per `RULING-072`) | Why hosted inference on open models, specifically, and why this course discloses a friend relationship up front | Exempt from the refusal rule per `RULING-072` s1 item 5 — synthesis lesson, may reuse the course's own receipts briefly |
| 01 | What Token Factory actually is, and the honest state of its catalog | Managed hosted serving vs. NIM's self-hostable containers (explicit complement-not-duplicate framing); the catalog-churn finding from s1.1 above stated plainly, including that this course's OWN sibling lessons (01/08/03 in tools-memory-and-multi-agent-systems) are already partially stale on model names — the site catching itself, not just the vendor | **Receipted** — Rod's own Nebius Academy instructor credit, the three existing lessons' live demos, cited by file path |
| 02 | The cost/latency decision framework: when open models on Token Factory actually beat a frontier API | Extends lesson 03's existing Planner-Executor/model-tiering material into a Token-Factory-specific "when is this the right call" framework; the Prosus 26x claim used ONLY as an attributed Nebius claim, worked through against a smaller, honest example rather than repeated as fact | **Receipted** — direct sequel/extension of an existing shipped lesson, same course family, cites it by path; the Prosus number is an attributed vendor claim, not a first-party Rod receipt, named as such |
| 03 | Fine-tuning and distillation via the Post-Training pipeline (Papyrax) | LoRA vs. full fine-tuning, the `lora:` boolean, a worked example against a small model; genuinely differentiated content since Claude/GPT don't expose weights to fine-tune — the course's strongest "here is something the frontier APIs structurally cannot offer" beat | **Vendor-fact-substituted, honestly flagged** — no first-party Rod fine-tuning receipt exists yet (unverified either way this session; flagged as an open recon item, see s6); if none exists at brief time, this lesson follows `RULING-067`'s own precedent for lessons 05-06 (a dated, checked vendor fact standing in for a first-party incident, stated as such in the receipts field, never smoothed over) |
| 04 | Reading a 60+ model catalog without guessing: the model-selection-at-scale angle | Parallel framing to the NIM course's own Week 0 ("the model name you just copied is already wrong") — how to check a model's current status/deprecation state yourself rather than trust any course's snapshot, using this course's OWN s1.1 finding as the worked example of catalog drift caught in the act | **Receipted** — the course's own re-verification process this session IS the receipt; a self-referential, honestly-dated worked example |
| 05 | Dedicated/enterprise endpoints: what changes in production | SLA, isolation, autoscaling, the shared-vs-dedicated tradeoff; explicit honest-limits beat per `RULING-211` s4 (no first-party Rod receipt for running a dedicated endpoint at scale — named plainly, same discipline as the NIM course's lessons 05-06) | **Unreceipted, flagged** — same shape as NIM's own held-then-unheld lessons; open question below on whether this ships fact-only now or holds |

This is 5 lessons + Week 0, matching the NIM course's own final shape (5 lessons + Week 0) and
sitting comfortably inside the program's established band. Lesson 04 (model-selection-at-scale) is
the spawn brief's "third, weaker angle" — I am NOT treating it as weak once combined with the
course's own live catalog-drift finding from s1.1: it stops being generic "here is how to read a
catalog" advice and becomes "here is this course itself catching its own sibling lessons' models
going stale, and the two-minute check that would have caught it," which is a genuine first-party
receipt (the recon this SOW just ran), not a hypothetical one. I am proposing it as lesson 04, not
cutting it, on that basis — but flag this as a judgment call open to the ruling, not a mechanical
conclusion.

## 3 — WHY THIS COMPLEMENTS RATHER THAN DUPLICATES THE NIM COURSE

Per `RULING-211` s4's stranger test, this course must sit on the same shelf as `nvidia-nim-in-
production` as an honest, comparable pair, not a copy. The two are genuinely different products:
NIM ships self-hostable containers (TensorRT-LLM/vLLM/SGLang backend, your own GPU); Token Factory
is managed hosted serving plus a managed fine-tuning pipeline (Papyrax), no self-hosting angle at
all. Lesson 03 (fine-tuning) is the sharpest point of difference — NIM's own course cannot teach
this, because self-hosting a container is a different capability than fine-tuning weights through a
managed job API. This course's lesson 02 (cost/latency framework) is also new ground: NIM's course
never asks "when does an open model beat a frontier API," it only teaches how to call NIM once
you've already decided to. Naming this explicitly in `_course.md`'s own description, same as the
NIM course states its own scope honestly.

## 4 — THE STRANGER TEST APPLIED TO MYSELF, NOW, BEFORE DRAFTING

Per `RULING-211` s4, I hold myself to: can this course name Token Factory's own limits as plainly as
the NIM course names NIM's? Concretely, this course commits to naming, in its own body (not just in
this SOW):

- The catalog-churn finding from s1.1 — including that this course's OWN receipt-source lessons are
  already partially stale, not just "the vendor's catalog changes."
- The "26x cheaper" and "up to 70%" figures as **attributed Nebius marketing claims** tied to one
  named customer case study, never restated as this course's own neutral finding.
- No live per-token pricing found this session — the course will not invent one, and will point the
  reader to check the current price page themselves rather than publish a number already unverified
  at authoring time.
- Wherever a receipt gap exists (lessons 03 and 05, per s2's table), the gap is named in that
  lesson's own `receipts` field in the same words `RULING-067`'s amendment used for NIM's lessons
  05-06: stated honestly, not smoothed over or hidden in frontmatter alone.

A course that cannot do this is advertising regardless of the friend framing — stated to myself
explicitly, per the spawn brief's own instruction, so no later stage of this stream rounds the bar
up because "friends."

## 5 — OPEN FORKS, NAMED RATHER THAN GUESSED

1. **`relationship_since` date semantics.** Does this field date from when Rod's Nebius Academy
   instructor relationship actually began (unknown to me — not established this session, and not a
   fact I can verify off public web sources), or from when THIS SITE first discloses it
   (2026-08-20, this course's own authoring date)? `RULING-211` s1 says the date makes the
   disclosure "auditable" via git history, which reads as "when did the site start disclosing this,"
   not "when did the relationship begin" — but the two readings genuinely differ and I am not
   guessing silently. **My lean: `relationship_since: "2026-08-20"`**, the site-disclosure reading,
   because it is the one date I can verify by my own commit, and it is consistent with s2's
   git-log-is-the-defense mechanism (a reader can confirm exactly when this site started saying so).
   If the operator knows the actual instructor-relationship start date and wants that used instead,
   naming it here as the fork rather than picking either silently.
2. **Lesson 05 (dedicated endpoints): ship fact-only now, or hold per `RULING-067`'s original
   (pre-amendment) logic?** NIM's own precedent ultimately shipped its equivalent unreceipted
   lessons fact-only after an explicit operator call weighing completeness against the first-party-
   voice mandate. I am not assuming that same call applies here by default — naming it as its own
   fork rather than silently importing NIM's amended outcome. My lean, stated but not decided: ship
   it fact-only, honestly flagged exactly as `RULING-067`'s amendment specifies, since the operator
   already made this exact tradeoff call once this session for a structurally identical situation —
   but this is the operator's call to make again, not mine to assume carries over automatically.
3. **Lesson count band (5 vs. folding lesson 04 into a Week-0-adjacent preamble, NIM-lesson-01
   style).** Unlike NIM's lesson 01 (a pure landscape survey with no receipt path even in
   principle), this course's lesson 04 IS receipted (the session's own catalog-drift find), so I am
   leaning toward keeping it as a full lesson rather than folding it — but flagging this as the
   "exact how many lessons" fork the spawn brief specifically asked me to name rather than guess.

## 6 — WHAT IS UNFENCED, AND WHAT I DO NEXT WITHOUT WAITING ON THE RULING

Per doctrine, an open question fences one direction, not the whole stream. Lessons 01 (what Token
Factory is, catalog-churn honesty) and 02 (cost/latency framework, direct sequel to an existing
shipped lesson) carry no relationship-disclosure-date ambiguity that blocks drafting, no receipt gap,
and no fork above touches them. **I will move into brief-stage work on lessons 01 and 02 next**,
without waiting for this SOW's ruling round-trip. I will NOT touch lesson 03 (fine-tuning — needs
the receipt-gap fork resolved, or at minimum needs its own fresh recon on whether any first-party
fine-tuning receipt exists before its brief can honestly state a `not-this`/receipts field), lesson
04 (lesson-count fork open), lesson 05 (ship-vs-hold fork open), or Week 0 (should be written last,
once the rest of the course's actual content exists to motivate toward, same ordering logic the NIM
course's own Week 0 — authored after its five lessons — already used).

## 7 — SCORE FLOOR COMMITMENT (`RULING-211` s5, restated so no stream infers a softer bar)

**89**, the same floor as every other course in this program, explicitly not relaxed for a friend
relationship. Every lesson's `content-lint-loop` score is recorded as a `SHIPPED` claim's check in
this chain; a lesson under 89 is not shipped. `render-check` runs on every new route before anything
is called done, same as `RULING-070` requires program-wide.

## 8 — WHAT THIS SOW DOES NOT DO

No lesson authored yet beyond what s6 explicitly opens. No `content/courses/nebius-token-factory-
in-production/` directory created (begins with lesson 01/02's scaffold, next). No per-token pricing
figure cited anywhere. No edit to any file under `tools-memory-and-multi-agent-systems/` (its three
receipt lessons are read-only source material for this course, not touched). No site-nav or
enrollment-surface change. No commercial conversation initiated or implied with Nebius — per
`RULING-211` s7, that is the operator's lane, not this stream's.

## CHANNEL AUDIT

The receipt-foundation read, the independent catalog re-verification (including the Papyrax
confirmation and the "26x cheaper" attribution finding), the proposed map, the three open forks, and
the unfenced next-step decision are all filed here in full — nothing left only in chat for a
resuming Claude to rediscover.

— `tutorial-courses-nebius` stream, 2026-08-20.
