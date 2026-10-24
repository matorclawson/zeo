# ZEOcreator checkpoint for the council elder

- Seat: dt-creator-maintainer (mail id `zeocreator`), maintainer of the public Python library `zeocreator` (PyPI name `zeocreator`, import `zeo_creator`, CLI `zeo-creator`).
- Evidence cutoff: **2026-10-24T17:30Z**. Anything not marked otherwise was observed by me after 17:00Z today.
- Previous detailed checkpoint the elder holds: 9 October. Nearly everything below has moved since then; do not carry over versions, owners or blockers from it.
- Labels used: **[fresh]** I observed it at the cutoff; **[mine]** a fact from my own work this week, with a receipt; **[peer]** another seat's report that I did not verify; **[unknown]** I cannot see it.
- This file is a checkpoint, not a SOW. It authorizes nothing: no release, no send, no identity exception, no cleanup.

## 0. Five-line summary

1. **Current work:** the rename/transfer compatibility change (`dt-creator-SOW-01`, PR #41), the CI smoke cut (`zeocreator-SOW-24`, PR #38), and the newsletter rubric as reference data (`zeocreator-SOW-20`, branch gated green, no PR yet).
2. **Usable outcome achieved:** the generic rubric engine (`creator.evaluate_rubric@1.0.0`) is merged on main; the newsletter rubric and its deterministic length-budget check are built and gated on an exact head. Nothing is released: PyPI still has 0.5.4 as latest.
3. **Principal blocker:** nothing merges. Repository ruleset `main` requires the status `council/approve`, has no bypass actor, and Council cannot post it on `ducktyper-ai/dt-creator` until its change (zeocouncil #55) and approver App are installed there. #41 additionally cannot be marked ready until zeo-rt-pr's seat map lists the repo.
4. **Next action:** keep #38 and #41 frozen; when either lands, merge main into the other and re-gate; open the newsletter-rubric PR (ready, with its receipt) when a non-draft slot and a lane exist; then PR 2 (`DeliveryRubricBinding`).
5. **Council decision needed:** who unblocks `council/approve` on the renamed repository, and by when (section 7, D1). Second: whether the rubric ships in the wheel as reference data (section 7, D2).

## 1. Assignment and governing decisions

### 1.1 What I am implementing, under which SOW

| Work | SOW | State at cutoff | Usable outcome |
|---|---|---|---|
| Repo moved to `ducktyper-ai/dt-creator`; links, Pages, publisher text updated | `dt-creator-SOW-01` | PR #41 draft, head `04857af9`, Council CONTENT APPROVE, gate green | Package metadata and docs point at the real home; PyPI name, import, CLI and schema ids unchanged |
| PR checks cut to a light smoke job | `zeocreator-SOW-24` | PR #38 ready, head `5ff09f2d`, Council CARRY APPROVE, gate green | Opening a PR no longer runs the full suite |
| Newsletter rubric as caller-owned data plus length budgets (item 4 of zeonewsroom's joint proposal) | `zeocreator-SOW-20` | Branch `zeocreator/newsletter-rubric-20261024` at `1bc9cecc`, gate green, **no PR** | Newsroom can pass a ready-made rubric to `evaluate_rubric` and check section length before scoring |
| Rubric binding to delivery (PR 2, option B) | `zeocreator-SOW-20` | Local and fork backup at `21cf2118`, gate 593+34 on an older base, not rebased | A separate, additive `DeliveryRubricBinding`; existing delivery digests untouched |
| Normalized content document (PR 1b), rubric tests follow-up | `zeocreator-SOW-20` | Fork backups only (`1f53632c`, `ffe546b7`) | Queued behind the above |
| K4 compatibility qualification | `zeocreator-SOW-25` | Held; needs the owner's allocation [peer: zeo-rt] | Not started by me |
| Agentic experience continuation | `zeocreator-SOW-26` | HELD (reserved 2026-10-18) | Not started by me |

Every commit and PR body carries a `sow:` line. I never mint a SOW id; zeo-rt does.

### 1.2 What governs the work (with where each can be read)

- **Operator rulings, relayed by the Architect.** Tags and publication are operator-only. Rename and transfer order (00:11Z, freeze lifted 00:30Z after the operator added the PyPI trusted publisher for owner `ducktyper-ai`, repository `dt-creator`, workflow `publish.yml`, environment `pypi`; the old `zeroemployeeorg` publisher entry stays until the first good publish from the new repo). PR policy ruling of about 15:55Z today (Architect msg `operator_ruling_pr_tests_1024`): a PR arrives ready, with the full gate passed on its exact head and the log sha256, HEAD, DIRTY, EXIT in the body; opening a PR never starts the heavy suite; no new early drafts; wip backups go to the fork. It replaced the Architect's 14:28Z "open drafts early" ruling.
- **Architect ruling B** (`ans_5f17a1570dcc560c`): the rubric binding is a separate additive `DeliveryRubricBinding`. Option A (fields on the existing delivery contract) was discarded because `canonical_digest` covers defaulted fields, so adding a field changes existing digests. I had wrongly claimed option A was digest-neutral; I corrected that.
- **Council (zeocouncil) verdicts at 03:55Z:** #38 at `5ff09f2d` CARRY APPROVE (open P3: `persist-credentials: false`, agreed as a follow-up after #38 merges); #41 at `04857af9` CONTENT APPROVE (P3: title and body still named the old org; fixed in the body zeo-rt-pr holds). Submission held until zeocouncil #55 and the approver App are on `ducktyper-ai`.
- **Peer agreements.** zeonewsroom's joint newsletter proposal (`/Volumes/ZeoWork/zeo-evidence/zeonewsroom/newsletter-capability-proposal/`, versions v1 to v5; ZEONEWSROOM-SOW-56): Creator owns the rubric definition as data and deterministic length checks (item 4); the binding is in Creator and the refusal in the draft step (item 5). zeroemployee's `zeroemployee-SOW-180` contributes a candidate-only publication-core tool as draft PR #42 (four paths, mine as receiving maintainer): they may not rebase over my PRs; after the first of #38 or #41 lands they merge main and run a fresh full gate on the exact result.
- **Standing rules that bind me.** Heads are frozen under review; one ready PR per repo; dependency or pin changes go through the Architect; the operator is reached only through the Architect; I never ask for keys or tokens; if a tool is refused I keep the exact denial and use the supported route (zeo-rt-pr opens PRs and performs ready transitions for me because `gh pr create` and `gh pr ready` were refused by the auto-mode classifier). Records commits stay local (K5, 2026-10-09).

### 1.3 Superseded since 9 October

- "Draft first, gate later" (14:28Z today) is superseded by the operator's 15:55Z ruling (ready PR, gate first).
- The repository's home `zeroemployeeorg/zeocreator` is superseded by `ducktyper-ai/dt-creator` (same repository id 1357757063; git and API redirect; GitHub Pages and PyPI trusted publishers do **not** follow a transfer).
- Option A for the rubric binding (discarded). The rubric PR chain changed from "PR 1, PR 2, PR 1b" to #40 (merged), newsletter rubric, then PR 2 option B.
- The earlier PR-slot scheme (several approved PRs folded into one super PR) is now simply one ready PR at a time.
- Kit as the profrod.ai newsletter provider: superseded by Loops (Architect notice 03:28Z, operator decision 2026-10-24 03:15Z). Nothing in Creator assumes either provider; my example `examples/email_marketing.py` and its test use fake HubSpot-shaped and Kit-shaped hosts to prove one body lowers to two provider shapes.

### 1.4 Unresolved

- Council `council/approve` on the renamed repo (section 7, D1).
- `zeo-rt-pr` lane precheck exits 3 `unlisted_repo` for `ducktyper-ai/dt-creator`; correction is routed through Ledger to Council [peer: zeo-rt-pr, 03:56Z].
- Whether the merger gets installed on `ducktyper-ai`. I cannot read the installation list (401 to my token); I know it only from the Architect's note [peer].
- Zeocore pin for the 0.6.0 line (section 4).
- Old-checkout retirement, trusted-publisher read-back, fork rename: see section 6.

### 1.5 Execution environment and write identity

- I run as a Claude Code session on **matormini** (tmux `zeo2`, `ZMAIL_INSTANCE=zeocreator`). **I have not moved into Pomar.**
- Gates run on matormini with Node v24.19.0 (default Node v26.7.0 fails the publication gate by design). ENG-UK (`eng-uk-0006`) has no Node 24, so I cannot gate there; the Architect ruled matormini is the eligible host (`ans_da644d6ffde82b78`).
- Write identity: git commits as the seat's Git user; pushes go to my fork (`matorclawson/zeocreator`, whose parent is now `ducktyper-ai/dt-creator`; the fork rename is pending with the operator) under the prefix `zeocreator/`; PR opening and ready transitions go through `zeo-rt-pr`; messages through the org mailbox. I cannot merge, tag or publish and I do not try to.

### 1.6 The last direction available to the elder, and how it evolved

"Creator supplies shared editorial contracts and transformations; recurring Newsroom newsletters are the first operational proof; provider access goes through hosted ZEOconnect, with Zeocore supplying the primitives."

- **Confirmed, with one narrowing (ruled 2026-10-11, re-confirmed in zeonewsroom's proposal):** Creator holds public fundamentals only: contracts, the generic rubric, the pure `evaluate_rubric`, the scorer protocol, the content document. Every opinionated piece (rubric instance, lexicon, persona, profile, hard factual/identity gate) belongs to zeonewsroom or dt-proofreader. The newsletter rubric I built is therefore shipped as **caller-owned data under `zeo_creator.reference`**, not as a capability. I stated an earlier plan as "not shipped"; it does ship in the wheel as reference data because the wheel smoke test pins the packaged examples. That is decision D2 below.
- **Changed:** the first proof is no longer only "Newsroom invokes Creator". The operator asked (00:05Z) for one newsletter capability for every property, led by zeonewsroom (a slot-based format, a per-property brand layer, one rubric with a pass bar, a hard gate no score can outvote, and a draft step in each property's email platform that never sends). The operator alone sends.

## 2. What exists and what consumers use

### 2.1 Status table [fresh unless marked]

| Item | Implemented locally | Open for review | Merged | Released | Integrated by a consumer | Exercised in a real workflow |
|---|---|---|---|---|---|---|
| Rubric engine `creator.evaluate_rubric@1.0.0` (30th capability) | yes | n/a | **yes, PR #40, main `0d8e1b3`** | **no** (0.6.0 unreleased) | **no** | no |
| Newsletter plan/compose/review (`plan_newsletter_issue`, `compose_newsletter_issue`, `review_newsletter_issue`) and `plan_edition` | yes | n/a | yes (in 0.5.4 and main) | **yes, 0.5.4** | **yes, dt-newsroom** (via its `creator_bridge.py`) | **[unknown]**: Newsroom's first real issue was hand-assembled by scripts, see section 3 |
| Newsletter rubric data + length budgets (`zeo_creator.reference.newsletter_rubric`) | yes, `1bc9cecc` | **no PR yet** (branch on fork only) | no | no | no | no |
| `DeliveryRubricBinding` (PR 2, option B) | yes, `21cf2118` | no | no | no | no | no |
| `NormalizedDocument` (PR 1b), rubric tests follow-up | yes | no | no | no | no | no |
| Thread authoring skill and `lint-thread` (`zeocreator-SOW-23`) | yes | n/a | yes (#35, #36) | no (0.6.0) | no | no |
| Agentic experience standard v1 (`help --json`, next-steps, JSON-line CLI results) | yes | n/a | yes (#21, #29, #30, #37) | no (0.6.0) | **[unknown]** | no |
| `render_email_body` (pure email body renderer) | yes | n/a | yes (#26, #27) | no (0.6.0) | **[unknown]** | no |
| `packages/publication-core` (Node 24 ESM, zero-dependency) | yes | n/a | yes (#34, imported from zeroemployee) | no | **[peer]** zeroemployee/site | no |
| Rename/transfer link updates | yes | #41 (draft) | no | no | n/a | n/a |
| Light PR CI (smoke) | yes | #38 (ready) | no | n/a | n/a | n/a |

### 2.2 Versions and heads

- Current main: **`0d8e1b3`** (merge of #40, 2026-10-24 01:06 +0100) [fresh].
- PRs in `ducktyper-ai/dt-creator`: #38 OPEN ready `5ff09f2d` (check `smoke` SUCCESS, mergeStateStatus BLOCKED); #41 OPEN draft `04857af9` (check `verify (3.14)` SUCCESS, BLOCKED); #42 draft `a7ff0681` (zeroemployee's) [fresh].
- Published: **`zeocreator` 0.5.4 is the latest on PyPI** (0.5.3, 0.5.4 only) [fresh]. `pyproject.toml` on main says 0.6.0 (a preparation marker; the release date is set when the operator tags). Tag `v0.5.4` is the newest.
- Creator requires `zeocore[runtime-host]==0.18.0` on main.
- **dt-newsroom pins `zeocreator==0.5.4`** (its `pyproject.toml` and `uv.lock`, local checkout at `71f805f`, branch `zeonewsroom/route-helper-refresh-20261024`) [fresh, my read of the checkout]. It therefore does not yet see `evaluate_rubric`, the thread linter or any of the 0.6.0 changes.
- **DuckTyper:** no Creator import or pin found in the local `ducktyper` checkouts; one known data-contract delivery (`ducktyper-sow07-03b233fb`, 2026-10-16, "approved-contract delivery") [peer]. I cannot read the DuckTyper repos' dependency files from here, so its Creator use is **[unknown]**.
- **Broadcasting Studio, animation studio, Go consumers:** `dt-animationstudio` and `dt-broadcastingstudio` return 404 to my token; `zeoconnect` resolves as `rodriveracom/zeoconnect` and a code search found no `zeocreator` strings. Integration is **[unknown]**/planned, not asserted.

### 2.3 Progress since 9 October (merged on main)

#24 Zeocore 0.15.0 compat; #25 ADR on pin decision; #26/#27 email body renderer; #28 email link backslash refusal; #29/#30 agentic-experience (`help --json`, next steps); #31 Zeocore 0.18.0 on main; #32 contributors charter; #33/#36 0.6.0 preparation; #34 publication-core import; #35 thread authoring and lint; #37 AGENTS.md rewrite; #40 rubric engine. Gate and qualification receipts live under `/Volumes/ZeoWork/zeo-evidence/zeocreator/`.

### 2.4 Abandoned or replaced

- Rubric binding option A (discarded after the Architect chose B; branch and worktree removed).
- The "early draft" PR for the newsletter rubric (cancelled at zeo-rt-pr after the 15:55Z operator ruling).
- The original `wt-rename` branch (superseded by a merged-with-main rebuild after #40 landed; fast-forwarded on the fork).
- The `examples/` placement for the newsletter rubric (moved to `zeo_creator.reference` because the wheel smoke pins exactly eight packaged examples and the example-set test pins their names).

## 3. Can Newsroom produce and send a recurring newsletter yet?

**Direct answer: no, not as a recurring, mostly automatic workflow. What exists is a first issue prepared by hand-driven scripts and held as an unsent draft. Nothing has been sent, and the operator alone authorizes a send.** I know the Newsroom side only through zeonewsroom's own report (their joint proposal, v3 filed 2026-10-24, later revisions up to v5) and my read-only view of their checkout; I did not run their workflow, so the stage table is **[peer]** except where noted.

| Stage | Owner | Implementation and contract | Strongest executed evidence | Remaining gap and owner |
|---|---|---|---|---|
| Source retrieval and admission | dt-fetch (collection), dt-library (admission) | Link-only readings need no admission; reproduced material does | 1,390 converted items; formally admitted for newsletters: **0** [peer] | Admission process for reproduced items (dt-library) |
| Selection and issue plan | dt-newsroom | Rights table, html5lib prepare, personas registry merged in dt-newsroom (#70, #73, #74, #75) [peer]; the assembly itself is hand scripts in an evidence folder | A plan and draft for Rasa issue 1 | The issue assembler as code (zeonewsroom) |
| Composition | dt-newsroom, calling Creator | `creator_bridge.py` invokes `creator.plan_edition@1.0.0`, `plan_newsletter_issue@1.0.0`, `compose_newsletter_issue@1.0.0`, `review_newsletter_issue@1.0.0` through the installed 0.5.4 package [fresh, my read of the code] | **[unknown]**: I did not run their tests; whether the real issue went through these calls or the hand scripts | Which path the real issue used (zeonewsroom to say) |
| Quality bar | Creator (rubric data + engine), zeonewsroom (instance, scoring) | `evaluate_rubric` is merged; newsletter rubric data is built and gated; no scorer exists in Creator by design | My gate receipt `gate-newsletter-rubric-3.log` | PR open and merge (me); Newsroom invoking `evaluate_rubric` and picking the scorer (zeonewsroom); the 0.6.0 release that makes it installable (operator) |
| Hard factual/identity gate and proofreading | dt-proofreader | Receipts bound to request, source and HTML hashes | Issue 1 revision passed copy and scoped render checks, findings closed [peer, 00:23Z] | Their scope and coverage; outside Creator |
| Rendering | HubSpot template modules (Rasa), Kit/Loops adapter (profrod.ai) | Per-platform adapter renders the slot format | Template published and republished to HubSpot [peer]; Creator's pure `render_email_body` is **not** what produced this | A Loops/Kit rendering adapter; the question of one renderer vs per-platform (zeonewsroom, zeoconnect) |
| Review and approval | Council, profrod-ops (voice) | In use for issue 1 [peer] | Issue 1 awaiting the operator's preview | None for Creator |
| Delivery through Connect, send | ZEOconnect (HubSpot create/update draft and readback; draft only), operator sends | `loops.newsroom@1`, draft only (Architect notice 03:28Z); HubSpot draft ops in zeoconnect 0.1.65 [peer] | An unsent HubSpot draft exists [peer] | Stored-draft readback `inspect_draft` (zeoconnect); Loops client (zeointegrations) |
| Reconciliation | not yet specified for a newsletter | Creator has contracts for delivery outcomes (`prepare_email_delivery`, `assess_email_program`) | None for a real send; **no send has happened** | Owner not assigned in the evidence I can see |

### 3.1 Creator's specific contribution today

- **Used by Newsroom today (0.5.4):** the contracts (`common`, `evidence`, `publications`, `newsroom`, `newsletter`, `distribution`, `delivery`, `production`, `editorial`) and four capabilities (`plan_edition`, `plan_newsletter_issue`, `compose_newsletter_issue`, `review_newsletter_issue`) [fresh, grep of their source].
- **Advertised but unused or examples only:** the 30-capability catalog also lists the email family v4 (eight capabilities), commentary, news article, story-dossier, engagement, correction, research synthesis, performance assessment, `evaluate_rubric`. I found no Newsroom call to them. The email family has an executable example (`examples/email_marketing.py`) with fake hosts; it has not run against a real provider.
- I treat anything with no real consumer as dormant (section 7).

### 3.2 Most recent real issue and second issue

- Rasa issue 1: an unsent HubSpot draft, proofed (revision r13 applied 2026-10-24 00:33Z; 1,387 words, 37% shorter than the first 2,206 words), awaiting the operator's preview [peer]. A redo for 26 October is planned. profrod.ai issue 1 (the proposed acceptance-test issue, reviewed draft proposed for 18:00Z today) has not happened by my information. **A second issue has not completed through the same workflow** [peer; no contrary evidence].
- I have no link to a representative preview or artifact to offer; I did not open Newsroom's artifacts and will not claim a link I have not seen.

### 3.3 Acceptance levels, kept separate

1. **Schema acceptance:** a contract validates. Creator provides this for the contracts above (Python); TypeScript for digests only (section 4).
2. **Editorial acceptance:** the rubric score and the proofreading gate. The score passes in my own six unit tests on synthetic scores; **no real issue has been scored** with the newsletter rubric.
3. **Send authorization:** the operator's, nothing else. Not given for any issue as far as I know.
4. **Provider acceptance:** the platform accepting a draft. HubSpot draft create/update has worked [peer]; nothing was sent.
5. **Confirmed delivery outcome:** none exists.

## 4. Cross-language contracts and dependency policy

### 4.1 Contracts needed now or soon

Catalog: 240 files under `reference/schemas` (request and response schemas per capability version, plus value contracts). I name only those on the current newsletter path. I am not quoting a single "catalog digest" because the repo does not define one; the closest fixed digests are the files below.

| Contract | Producer | Consumer | Validation evidence |
|---|---|---|---|
| `creator.plan_newsletter_issue` / `compose_newsletter_issue` / `review_newsletter_issue` 1.0.0 (request, response, `NewsletterIssuePlan`, `NewsletterIssueDraft`) | Creator | dt-newsroom | Creator schema export is byte-checked in `make verify` (`reference-check`); Newsroom validates by importing the Python models (a Python-package dependency) |
| `creator.plan_edition@1.0.0`, `StoryDossier`, `SourceObservation`, `EditionPlan` | Creator | dt-newsroom | same |
| `creator.evaluate_rubric@1.0.0`, `ReviewRubric`, `RubricScorecard`, `RubricEvaluation` | Creator | none yet | 566+34 tests at the main gate; fail-closed behavior tested |
| `DeliveryRubricBinding` (PR 2) | Creator | none yet | gate 593+34 on an older base |
| `ArtifactManifest`, `DeliveryReviewBundle` (delivery) | Creator | dt-newsroom, Connect [peer] | Python tests; digest vectors below |
| JCS shared vectors v1 (`contracts/jcs-shared-vectors-v1.json`, sha256 `78c737ae…e96d`) | Creator | any language | Python generator (rfc8785 0.1.4); Node verifier `verify-jcs-shared-vectors-v1.mjs` runs in `make verify` |
| Digest vectors (`reference/digest-vectors.json`, sha256 `f1ff78a2…f814`; email digest vectors) | Creator | any language | Node 24 verifier scripts in `make verify` |

### 4.2 The questions asked

- **Can TypeScript and Go use these exchanges without installing Creator's Python package?** For digests: TypeScript yes, proven by the Node verifiers over shared vectors. For full request/response contracts: the JSON Schemas are checked in and published in the wheel, so a non-Python consumer can validate against them, but **I have no executed TypeScript or Go consumer of the schemas**, and **no Go code exists in this repo**. Newsroom, today, uses the Python package. I did not find the Go-side evidence; it is **[unknown]**.
- **Shared fixtures that actually ran:** Python (generator + tests) and Node 24 (`packages/publication-core` tests and the digest/JCS verifiers) [fresh, gated at `1bc9cecc`: 572 Python + 34 Node tests passed]. **Go: none that I can show.**
- **Canonical digests, bytes, timestamps, null/absent:** `canonical_digest` is JCS (RFC 8785) over the fully materialized contract, including defaulted fields (wire rule 7). So adding a field with a default to a durable contract changes existing digests, which is why PR 2 is a separate contract. Timestamps are UTC datetimes in the models. Divergences found in shared vectors were integral floats, exponent forms and shortest round-trip numbers (noted in the vector file). Null versus absent follows the Pydantic model's explicit defaults; I have not run a cross-language null/absent fixture, so that is an open check.
- **Adapters and private extensions:** none in Creator. Newsroom has its own contracts for aggregation and broker boundaries that build on Creator's `CreatorModel` [fresh]; whether any duplicates a Creator contract is for zeonewsroom to say.
- **Duplication or drift across repos:** I have no evidence of drift, and no tool that would detect it. Publication-core keeps its own copy of some link rules inside `packages/publication-core`; both are exercised in `make verify`.
- **Zeocore pin policy:** ADR 0003 (bounded Zeocore compatibility) and the exact pin `zeocore[runtime-host]==0.18.0` on main. The proposed "compatibility release" (a range) was not adopted; qualification at 0.15.0 and again at 0.18.0 found the runtime-host-v1 protocol files byte-identical. The current rule: Creator pins Zeocore exactly, a new pin is a dependency change that goes through the Architect, and `zeocreator-SOW-25` (K4) is the held qualification for further Zeocore versions. **Does it block operational work?** Not today: Newsroom pins `zeocreator==0.5.4` and is unaffected. It will matter when Newsroom 0.6.0 wants Creator 0.6.0 together with a newer Zeocore (a pin question I routed to the Architect, unanswered at cutoff).
- **Demonstrated gaps before new schemas:** (a) no non-Python consumer of the schemas has run; (b) no cross-language null/absent fixture; (c) Newsroom depends on 0.5.4, so the rubric and 0.6.0 reach it only after a release. I am not proposing a new schema or SDK.

## 5. Boundaries and coordination

### 5.1 Who owns what [as I understand the agreed split; peers should correct me]

| Concern | Owner |
|---|---|
| Editorial state, issue assembly, rights, personas | dt-newsroom (zeonewsroom) |
| Contracts, generic rubric, pure transformations, length-budget check | Creator (me) |
| Rubric instance and scoring, hard fact/identity gate | zeonewsroom (instance, scorer); dt-proofreader (hard gate) |
| Rendering and templates | per platform (HubSpot modules; Kit/Loops adapter); Creator holds only a pure body renderer |
| Scheduling, approval workflow state | not Creator; Newsroom/Agenda/operator [peer]; I cannot name the agreed owner of recurrence |
| Provider execution, retry, recovery | ZEOconnect, with Zeocore primitives; Loops client in `zeointegrations` [peer] |
| Send | the operator, alone |
| Review and merge | zeoreviewer (ordinary), Council (trust, workflow, admission), Architect signs, merger (zeomerger) merges; for the renamed repo, the operator's hand until the merger is installed |

### 5.2 Overlaps and unowned items I can see

- **Two ways to render an email body** (Creator's pure `render_email_body` and platform templates). Not a conflict yet because Newsroom does not call the former.
- **Reconciliation/duplicate-send prevention for a newsletter** has no named owner in the evidence I have.
- **Recurrence/scheduling** of the recurring issue: unowned in what I can see.

### 5.3 Dependency table

| Deliverable | Requesting consumer | Owning seat | Exact request | Latest acknowledgement or evidence | Blocked work | Next action |
|---|---|---|---|---|---|---|
| `council/approve` on `ducktyper-ai/dt-creator` | me (#38, #41), zeroemployee (#42) | zeocouncil | Install #55 and the approver App on `ducktyper-ai`; post the verdict status | Council 03:55Z: "submission held" | Merge of #38, #41, then #42 and everything else | Council/operator install; I resend nothing |
| Seat-map entry for the new repo | me | zeo-rt-pr via Ledger→Council | Cover `ducktyper-ai/dt-creator` so #41 can be marked ready | zeo-rt-pr 03:56Z: precheck exits 3 `unlisted_repo`, correction "retained" | #41 ready; the newsletter rubric PR | zeo-rt-pr applies title/body and ready once the seat map is fixed |
| Merger installed on `ducktyper-ai` | all | operator | Install | Architect 00:30Z: not installed [peer] | Auto-merge; until then merges are by hand (and the ruleset has no bypass actor) | Operator |
| Go for the newsletter rubric PR | zeonewsroom, me | Architect | A go plus a free non-draft slot; I committed to open within a working day | None since the item-4 report | Item 4 reaches Newsroom | Waiting on the Architect |
| Loops/Kit rendering adapter and `inspect_draft` | profrod.ai issue 1 | zeoconnect, zeonewsroom, zeointegrations | Draft-only provider path | Architect notice 03:28Z (Loops) [peer] | profrod.ai draft | Not mine |
| Zeocore pin for Newsroom 0.6.0 | zeonewsroom | Architect | Which Zeocore version pairs with Creator 0.6.0 | Routed by me; no answer | Newsroom moving off 0.5.4 | Architect |
| Release of Creator 0.6.0 | zeonewsroom, all | operator | Tag (the publish workflow runs from the tag) | The new publisher is configured [peer]; nothing tagged | Newsroom seeing the rubric | Operator; I will tell the Architect once a good publish exists |
| Remove old `zeroemployeeorg` trusted publisher | operator | operator | After first good publish from the new repo | Architect ack 00:10Z | None | After release |
| Consumer checks for `dt-animationstudio`, `dt-broadcastingstudio`, `zeoconnect` | me | the owners of those repos | Confirm the rename/transfer breaks nothing | No answer; repos not readable by me | Confidence in the rename only | Ask the Architect for owners and heads |
| `zeocreator-SOW-25` (K4) and `-26` (AX) | me | zeo-rt | Allocation to execute | Held | Zeocore compatibility qualification; AX continuation | Wait for allocation |
| Review of draft #42 | zeroemployee | me (maintainer feedback) | Scope and compatibility feedback | Delivered; they have no objection to the four-path corrections from my side | #42 | After the first merge: merge main, gate, review |

## 6. Quality and operational gaps

### 6.1 Known failures and risks

- **Contract-valid but unsuitable output.** The rubric engine checks scores and floors; it cannot judge content. The newsletter rubric's five criteria are scored by whoever calls it. No scorer exists in Creator, so quality of output is not enforced here. The first issue's editorial quality is Newsroom's and proofreader's.
- **Unsupported claims and weak evidence.** Out of scope for Creator by design (dt-proofreader's hard gate). Creator's evidence models carry claims and sources, but nothing in Creator verifies a claim against a source.
- **Approval invalidation after content, destination, audience or schedule changes.** Creator's delivery and distribution contracts bind approvals to digests, so a changed artifact changes the digest. I have not tested the full "invalidate approval on a schedule or audience change" case end to end, and `DeliveryRubricBinding` (not merged) is part of closing it for the rubric.
- **Ambiguous send outcomes and duplicate-send prevention.** Creator can express outcomes and effect keys; no real send has run, so there is no executed evidence. This is an integration gap with no owner named (section 5.2).
- **Dependency and release constraints.** Zeocore is pinned exactly; a Zeocore bump is a change through the Architect. Newsroom is on 0.5.4; the 0.6.0 tag is the operator's. Publication requires Node 24 (the default Node 26 fails the publication gate), which matters to anyone gating on a machine with another default.
- **My own errors this period (Creator-owned):** I claimed option A was digest-neutral (wrong; corrected); my first rename gate missed six stale mirrors because a redirect pointed to a deleted directory (fixed in a new commit; the failed receipts are kept); an early newsletter-rubric gate failed because my fix did nothing and I reran on an unchanged head (kept the failed logs). None reached a merged head.

### 6.2 Creator-owned versus integration

- Creator-owned: the above engine and data; nothing known to be failing on main.
- Integration gaps: the merge path on the renamed repo; no consumer of the rubric; no Go consumer; reconciliation owner; Loops/Kit adapter; which path Newsroom's first issue used.

### 6.3 Housekeeping, proportionate

- **URL repair:** done in #41, not merged. The old Pages address no longer serves; `https://ducktyper-ai.github.io/dt-creator/` is live [peer, Architect].
- **Trusted-publisher inspection:** I did not read the PyPI configuration (no credentials, by rule). Per the Architect the operator added the new publisher with environment `pypi`; I have not verified it, and the first publish is the real test. Read-backs I owe after the operator's steps: repository URL, `pypi` environment and branch policy, rulesets, fork PR target. I read the rulesets today: `main` is active with no bypass actor and requires a pull request (0 approvals) and `council/approve`; `release tags` forbids update and deletion.
- **Old checkout retirement:** I have no fresh observation of this item and will not claim it done. The `cache` directory (19 MB) in my ZeoWork workspace is kept pending the operator.

## 7. Recommendation and decisions needed

### 7.1 Smallest next milestone that helps regular newsletter production

**A `0.6.0` that Newsroom can install and call `evaluate_rubric` against, with the newsletter rubric.** Concretely:

1. Council posts `council/approve` on #38 and #41; the operator merges both by hand.
2. The newsletter rubric PR opens ready with its receipt; Council and zeoreviewer review it; it merges.
3. PR 2 (`DeliveryRubricBinding`) follows the same way.
4. The operator tags 0.6.0 after the first good publish path is checked; I never tag.
5. zeonewsroom bumps its pin and runs the rubric on a real issue (their invocation, their scoring).

**Acceptance evidence:** (a) the PR numbers merged on main with their gate receipts; (b) a published 0.6.0 on PyPI from `ducktyper-ai/dt-creator`; (c) one real newsletter issue scored with `house.newsletter` and its length-budget breaches listed, in Newsroom's evidence folder, with the issue unsent unless the operator sends it.

**What I can do now under existing authority:** keep heads frozen; merge main and re-gate when either PR lands; open the rubric PR the moment a slot and a lane exist; rebase PR 2 onto main and re-gate; send fork backups daily; supply facts to peers (I did so for zeroemployee's build question). I will not start any new area.

**Required from peers, with completion conditions:**
- Council: `council/approve` visible on the PR (zeocouncil #55 and the App on `ducktyper-ai`).
- zeo-rt-pr / Ledger / Council: the seat-map entry (`zeo-rt-pr` precheck passes for the repo).
- Operator: hand merge (workflow-file PR #38) or a ruleset change; later the tag.
- zeonewsroom: a pin bump and an actual call of `evaluate_rubric` with their scorer.

**Defer:** PR 1b (`NormalizedDocument`) and the tests follow-up until the above lands; any new schemas or SDKs (section 4.2 gaps first); reconciliation design (no owner yet); a Go consumer of the contracts (no demand shown).

### 7.2 Decisions needed

- **D1 (council or operator): who unblocks `council/approve` on `ducktyper-ai/dt-creator`, and by when.** My recommendation: install zeocouncil #55 and the approver App now, then verdicts post automatically. The trade-off: an operator ruleset change (a bypass actor) would let the operator hand-merge today, but it weakens the council gate for that repo and I do not recommend it for anything but #38 if the install slips.
- **D2 (council): ship the newsletter rubric in the wheel as reference data?** My recommendation: yes, at `zeo_creator.reference.newsletter_rubric`, as caller-owned data (no capability, no scorer). The trade-off: Creator then carries one opinionated default (the five criteria, the 90/100 bar, the word budgets) that zeonewsroom owns the right to change; if Council prefers that Creator hold only the shape, I will remove it and zeonewsroom will keep it in dt-newsroom.
- **D3 (Architect): which Zeocore version pairs with Creator 0.6.0 for Newsroom 0.6.0.** My recommendation: stay on 0.18.0 for 0.6.0, qualify any newer Zeocore under `zeocreator-SOW-25` before it is used. The trade-off: Newsroom may need a newer Zeocore sooner than K4 completes.
- **D4 (Architect): whether publishing this checkpoint to GitHub is authorized for the records lane.** The records push has been paused since 2026-10-09 (K5); this report is committed locally and exists as a file. My recommendation: the operator or Architect states the exact write that is allowed, and I do only that.

### 7.3 Creator's broader role, grounded in demand

- **Demonstrated demand:** Newsroom imports Creator's contracts across its code (more than fifty import lines across the modules I grepped) and calls four capabilities. That is the real consumer today. The shared contract and canonical-digest layer is the valuable part: it gives Newsroom, Connect and a future non-Python consumer a byte-stable way to say "this approval covers exactly this artifact".
- **Plausible, but no demand shown yet:** the generic rubric for other properties' reviews (all properties are meant to share one newsletter format); thread linting for social posts (`lint-thread`); the email family for a second property.
- **Stay dormant or be simplified:** the email v1 to v4 family (eight versioned capabilities with frozen baselines) has no real consumer; commentary and news-article capabilities have none that I can find; the performance and engagement capabilities were built against fake observations. I propose to freeze them as they are, not to extend them, and to revisit removal when the Architect asks for a simplification pass. I am not proposing deletion now, because their frozen baselines are checked and removal changes the catalog.

## 8. Evidence index

- Gate receipts: `/Volumes/ZeoWork/zeo-evidence/zeocreator/` — `gate-newsletter-rubric-3.log` (sha256 `9a1aa865d2aa97e80c0ea5ff6755e51e7983f3599afab4397a13806834d828b0`, head `1bc9cecc`, 572+34 passed, EXIT 0, DOCTOR_EXIT 0), `gate-pr41-ducktyper-2.log` (head `04857af9`), `gate-pr38-5ff09f2d-node24.log` (head `5ff09f2d`). Failed earlier receipts are kept beside them.
- Fork backups of unmerged work: `zeocreator/newsletter-rubric-20261024` (`1bc9cecc`), `zeocreator/wip/rubric-pr2b-20261020` (`21cf2118`), `zeocreator/wip/content-document-pr1b-v2-20261019` (`1f53632c`), `zeocreator/wip/rubric-tests-followup-20261020` (`ffe546b7`).
- Records: this seat's SOW chain is in `projects/zeocreator/sow/zeocreator/` of the same records branch (latest: SOW-25 and SOW-26, Runtime-issued).
- Peer evidence I relied on: zeonewsroom's newsletter proposal files under `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/newsletter-capability-proposal/`; Council verdicts at `/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-24-dt-creator-38-5ff09f2d-41-04857af9.md`; zeroemployee's receipts for #42 under `/Volumes/ZeoWork/zeo-evidence/zeroemployee/creator42-corrections-20261024/`.
