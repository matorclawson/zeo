**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** REVIEW REQUEST

# Build Your Always-On AI Agent From Scratch — elders review brief

This is the complete review brief in one flat Markdown file, prepared for the elders at Rod’s request. It replaces the issue-comment-only delivery. No previous conversation is required to understand the assignment. The two earlier reviews assessed the proposed contract and source base `a68da4b`; they are not approvals of the implementation now merged. Evidence links below point to the manuscripts, code and recorded experiments; this file is the review brief, not a concatenation of the entire book or repository.

**Source:** [Sovereign Agent PR 88](https://github.com/profrodai/sovereign-agent/pull/88) merged on 2026-09-08 at 00:03:44 UTC as `6d9d8e77999feda8ee8297b15de6a7f8a22db61b`. The tested manuscript/runtime commit is `4f95e2184a79e0fd751b2e0e81395900eaeefff7`, which remains the site’s source pin.
**Site:** [Prof Rod PR 63](https://github.com/rodriveracom/profrod-site/pull/63) merged on 2026-09-08 at 00:57:56 UTC as `705905c44ba4860d5064d8e77a48f301dbbcc92e`, from head `659f8f1fe3599b3f6d5ab3afebc3743339ca724e`. Its book content, book components, book data/routes, book quality artifacts and v2 derivation script have no diff from reviewed `66f0cbc1f63bc50c1424892041ea51e5def0228f`; unrelated Prof Rod changes were merged alongside them and are not covered by the earlier book evidence.
**Status:** All sixteen chapters are DRAFT. Construction and shape checks have passed; independent editorial acceptance and a live Telegram handset exchange remain open. No publisher submission has been made.

## Publication home and review scope

**The book is published inside the existing Prof Rod site at https://www.profrod.ai/book, implemented by the `profrod-site` repository. It is not getting a separate website, domain, renderer or rendering location.** Review its existing book pages, shared site components and navigation in that context. Sovereign Agent owns the versioned manuscript and teaching code; Prof Rod derives and renders those manuscripts within the existing website. Zeocore is the optional operational integration path. None of those roles creates a second book publication surface.

On 2026-09-08, direct HTTPS checks returned 200 for the existing book contents and Chapter 9 URLs, with the new book title and Chapter 9 title in their HTML. That proves those pages serve the new content; it is not a human visual verdict. The ordinary `profrod-site` Vercel deployment check, full verify job and exact-source book-contract job now pass on merged PR 63. The earlier preview access failure described in the preceding issue comment is historical, not a current blocker for this review. Do not request a separate book deployment.

Reader entry points:

- Book contents: https://www.profrod.ai/book
- Preface: https://www.profrod.ai/book/always-on-preface
- Chapter 1: https://www.profrod.ai/book/ch01-first-model-call
- Chapter 3: https://www.profrod.ai/book/ch03-agent-loop
- Chapter 9, primary proposed sample: https://www.profrod.ai/book/ch09-ambiguous-order
- Chapter 16: https://www.profrod.ai/book/ch16-acceptance
- Original edition: https://www.profrod.ai/book/original-edition

The decision requested from the elders is whether the constructed book and implementation honestly fulfill the “from scratch” and “always-on” promises, and what still prevents a Manning-quality sample and publication-ready manuscript. Merged code and passing tests do not settle those editorial judgments. We need concrete defects and justified editorial changes, not a new framework survey or an alternative hosting architecture.

## What the reader now builds

*Build Your Always-On AI Agent From Scratch: Tools, memory, permissions, and reliable operation in Python.* Lucy owns an ice cream shop; the reader can write Python functions/classes, use a terminal and understand JSON. The cumulative implementation owns the HTTP model/tool loop, dispatch, SQLite memory and work records, local skills, a private Telegram adapter, schedules and stock conditions, exact approvals, uncertain-effect reconciliation, worker fencing, a bounded container tool, evaluation, controlled updates, one bounded delegation and Linux service operation. It requires no finished agent framework or private ZEO runtime. MCP and Telegram are implemented in Sovereign Agent; Zeocore is an optional, separately installed integration path.

The four parts are: first useful agent (1–3); continuity and initiative (4–7); authority, recovery and isolation (8–11); evaluation, improvement, delegation, operation and integrated acceptance (12–16). Several products exist from the beginning. The original thirteen-chapter curriculum and lab identities remain intact.

Start with the [preface](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/PREFACE.md), then sample [Chapter 1](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch01_first_model_call/README.md), [Chapter 3](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch03_agent_loop/README.md) and [Chapter 9](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch09_ambiguous_order/README.md). The [checkpoint index](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/CHECKPOINTS.md) gives the reproducible path. Chapter 9 is the proposed primary publisher sample.

## Current sixteen-chapter construction sequence

Titles below are read from the committed manuscript headings, rather than an earlier proposed table of contents.

| Chapter | Manuscript title |
| --- | --- |
| 1 | Chapter 1 — Make the first model call for Lucy |
| 2 | Chapter 2 — Give the agent reliable shop tools |
| 3 | Chapter 3 — Build the model and tool loop |
| 4 | Chapter 4 — Remember across conversations |
| 5 | Chapter 5 — Reuse a tested opening procedure |
| 6 | Chapter 6 — Talk to the agent from your phone |
| 7 | Chapter 7 — Wake up for schedules and stock events |
| 8 | Chapter 8 — Ask permission before spending |
| 9 | Chapter 9 — Survive the ambiguous supplier order |
| 10 | Chapter 10 — Recover work after a process crash |
| 11 | Chapter 11 — Isolate tools and untrusted content |
| 12 | Chapter 12 — Measure whether the agent helps |
| 13 | Chapter 13 — Improve behavior with evaluated changes |
| 14 | Chapter 14 — Delegate one bounded task |
| 15 | Chapter 15 — Deploy and maintain the agent |
| 16 | Chapter 16 — Lucy leaves the shop for a day |

## Acceptance boundaries to challenge

- Committing SENDING is the local authorization point. The write path checks the exact supplier/proposal, current authority, approval basis and expiry, ownership and aggregate reservation immediately beforehand. Revocation after that point cannot recall a transmitted request. UNKNOWN retains reserved spending and is reconciled before another attempt. No local exactly-once HTTP guarantee is claimed.
- Restore remains paused, changes the authority epoch/account, reconciles post-snapshot external orders and requires renewed authorization. Old owners and clients cannot regain authority through restored rows. Physical stock is entered separately from supplier acceptance.
- Telegram intake is account-scoped, authenticated, durable and duplicate-aware, with separate control capacity and an exclusive polling claim. Ambiguous outbound delivery is retained rather than blindly retransmitted. The live phone exchange is still pending; fixture traffic is labelled as such.
- Generated report code is bounded by both the host and a trusted container PID 1 deadline. A host SIGKILL originally left a container alive; the repaired live experiment shows deadline cleanup even without host cleanup. Generated code runs as an unprivileged child and cannot signal PID 1. This is a specific container boundary, not a prompt-injection or kernel-security guarantee.
- Evaluation reports distinguish failed checks, passed named checks needing review, and activation authority. A deliberately wrong monetary explanation can evade otherwise correct tool-result checks; that blind spot is recorded. A score is not a general quality certificate.
- Pinned project comparisons distinguish documented rationale from interpretation. Earlier claims that reference projects lack fencing or recovery were withdrawn: OpenClaw has delivery/session fencing, and NanoClaw has session adoption and rescan behavior. No uniqueness or security-superiority claim depends on absence inferred from a README.

The installed source budget counts the integrations as well as the core: 66 installed modules and 13,193 nonblank source lines, including 48 core modules / 9,971 lines. The small-runtime promise does not hide required adapters in an uncounted package.

## Evidence and practical limits

The source full gate passes **702 tests**; clean-checkout proof passes 697 with five Git-only skips and eighteen explicitly live cases deselected. The chapter construction gate runs **139 Python examples and 131 paired outputs** across all sixteen chapters. Live model, Linux and container experiments have separate versioned receipts.

[Chapter 16](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch16_acceptance/README.md) runs a separate supplier database and real worker processes through failed inference, duplicate/unauthorized messages, exact approvals, lost supplier replies, SIGKILL, replacement and receiving. Authored final expectations require two supplier orders totaling 2,600 pence. Physical stock, pending replenishment and spending reconcile independently. Model and Telegram transports in that accelerated day are fixtures, not live service claims.

The recorded Linux installation experiment used immutable `5dc4ed16e2e50893c60abee122a100e62e7c7983`; the later source commit changes publication prose/evidence only. A report bug discovered against retained Linux state mislabelled local UNKNOWN markers as uncertain outbound Telegram delivery. It is repaired without deleting those markers or removing the incomplete-usage warning. The [installed-release receipt](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/docs/evidence/always-on/linux-report-repaired-release-v1.json) records the observed report. There is no month-of-uptime claim.

The existing Prof Rod site derives both editions from the exact source pin. It preserves all 21 original Markdown surfaces apart from the pin, checks 49 distinct routes and parses 91 diagrams. Full site verification passes **544 tests**, build and final payload checks on all 29 chapter pages. Chrome inspection covers eleven routes at 375/1280 pixels, hydrated diagrams, navigation and overflow. Screenshots are retained for human review. Shape scores meet the 90 threshold in all sixteen chapters (minimum 99), while the report explicitly remains **ready=false / DRAFT**.

Two publication-instrument failures were discovered and repaired: date-boundary fixtures left synthetic Chapter 99 in the built artifact; inherited Git hook settings caused fixture commits to land on the local site branch. The final artifact is rebuilt normally and checked. The nine accidental commits were local only, preserved in a recovery bundle, and removed from the session branch by returning to the verified remote commit. Foreign-repository regressions now pass; the subsequent real pre-push passed with HEAD, index bytes and worktree unchanged. Neither remote main nor existing implementation was rolled back. The [incident receipt](https://github.com/rodriveracom/profrod-site/blob/10370f053c4bed5d0086be735e0213d067adb504/quality/books/sovereign-agent/git-fixture-isolation-v1.md) retains the failure and repair.

The [internal proposal](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/docs/publisher/always-on-proposal-v1.md) includes the audience, outcome, differentiation and sample package. The main-text measurement is about 59,543 prose words, 5,223 code/output lines, 52 figures and 97 selected listings. The 320–380 page target is provisional; no typeset page count or Manning acquisition likelihood is asserted.

## Rendered review inputs

[Six unedited browser captures with provenance](https://github.com/rodriveracom/profrod-site/tree/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1) are committed for review. Start with the [phone opening](https://github.com/rodriveracom/profrod-site/blob/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1/375-book-ch09-ambiguous-order.png), [phone figure](https://github.com/rodriveracom/profrod-site/blob/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1/375-book-ch09-ambiguous-order-figure.png), [desktop figure](https://github.com/rodriveracom/profrod-site/blob/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1/1280-book-ch09-ambiguous-order-figure.png) and the two contents drawers in that directory. These are actual Chrome outputs from the recorded local build, not mockups or visual approval.

The source PR's Python/ZEO checks passed. On merged site PR 63, the book-contract job passed in 43 seconds, full verify passed in 3 minutes 4 seconds, and Vercel reports a completed deployment. The screenshots remain reproducible historical review inputs; use the existing Prof Rod book pages for current reading and report which commit or visible page version you assessed. No new renderer or separate book preview location is part of this request.

## Requested review

1. Can a Python-capable cold reader construct Chapters 1–3 from the explanations and checkpoints? Name any unintroduced concept or step that requires undocumented runtime knowledge.
2. In Chapter 9, does the explanation match the actual authorization point, uncertain outcome and recovery behavior? Identify any sentence promising more than the protocol proves.
3. Challenge one end-to-end path: exact approval followed by a lost reply and crash; restored state with post-snapshot purchases; or a killed sandbox host. Cite the pinned file/function and an input or interleaving that falsifies the invariant.
4. Inspect the current site and original-edition navigation. Identify a broken link, unreadable diagram, cramped phone layout or example that the reader cannot follow. Mechanical browser checks do not settle those judgments.
5. Is Chapter 9 a strong publisher sample, and does the proposal accurately describe the built artifact? Distinguish a necessary correction from optional expansion.

## Requested response format

For each finding, provide:

1. Severity: P0 critical, P1 blocks the promise or reader task, P2 material improvement, or P3 optional polish.
2. The exact claim and pinned file/function/section or existing Prof Rod page.
3. Reproduction steps, an input/interleaving, or the editorial reasoning that falsifies the claim.
4. The smallest correction and an observable acceptance test.
5. Whether the finding blocks technical correctness, reader comprehension, or publisher submission.

Separate verified defects from hypotheses and preferences. If you could not run code or inspect a rendered page, say so. Do not present a shape score, a fluent model response, an approved merge, or the presence of a function as proof of the whole goal. Return an overall verdict on the technical promise and on Chapters 1, 3 and 9 as a publisher sample package, with the most important three changes first.

Rod will summon the elders and return their responses in https://github.com/rodriveracom/org-zeroemployeeorg/issues/603. The principal will incorporate findings before claiming editorial readiness. Live Telegram handset acceptance remains open; tests using fixture transports remain labelled as such. No publisher proposal has been submitted.


