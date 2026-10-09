---
sow: zeonewsroom
n: 2
rev: f
supersedes: none
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-08
updated: 2026-10-09
requested_by: "operator, 2026-10-09: read and answer the peers in detail, then read the elders, then implement the elders' requests and what the peers require; earlier, operator 2026-10-08: read the peers' messages and reply, then read the elders' ruling on org #796, then implement the elders' requests and what the peers require"
authority: "council ruling on #796 comment 6073428959 (2026-10-09, sha256 64d3ce890cbfc415fe8973cea29c658fcdd2a0b2a6399016a6f04563e5577347), which supersedes the N7 milestone and the DuckTyper-centred parts; earlier, council ruling on #796, comment 6069740644 (fetched body sha256 546a7f5b05833d25e54af48d4937e8bde22c74c22e7490d52cf62b5dd008dddb, filed as evidence); operator's instruction of 2026-10-08 expanding the seat beyond recon-only"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "the owners named in section R3 have answered (zeocore, zeocreator, ZeoConnect, ZEO-RT, POMAR-CC, the operator), PR #12 is dispositioned and Rod has reviewed the draft editorial defaults in section R1, so S1 (collection wiring) can merge and S2 (the real Gmail read) can be accepted when its dependencies land"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: records/zeonewsroom
last_host: matormini
last_head_sow_repo: 85f05fdc
last_head_work_repo: db0ff22f
open_questions:
  - id: zeonewsroom#2#q1-handoff-contract
    q: "zeocreator (#795 6070264981): is ContentBrief at 0.5.4 the handoff object, which schema digest do both sides cite, and does the planned compatibility release change ContentBrief, StoryDossier or SourceObservation?"
    status: RESOLVED
    answer: "795#6070440290: yes, content-brief@1; cite the catalog (RFC 8785) digest sha256:6b6630a35ce0e7c06e7dd9c3aa9c2e006644a6578fc2e91d7fed93824354d79d, not the schema file hash; no contract change intended, guarded by Creator's reference-check; baseline digests in section 9"

  - id: zeonewsroom#2#q2-ducktyper-ack
    q: "DuckTyper (#768 6070272833): which Creator release and ContentBrief digest does dt producer run accept, what is the acknowledgement, and can it take one hand-delivered rehearsal brief?"
    status: RESOLVED
    answer: "768#6070594537: public digests match 0.5.4 (content-brief@1 6b6630a3, artifact-manifest@1 7e77da4d) but producer run executes zeo-creator 0.2.0.dev0 (wheel 19264a06); producer_extension com.profrod.production internal-creative-brief@1.0.0 is required; a successful run returns artifact-manifest@1 with fresh bytes and receipts, not an ingestion ack; refusals are CLI check failures; yes to one file-only validation/lowering rehearsal, labelled rehearsal/ingestion evidence"

  - id: zeonewsroom#2#q3-verification-venue
    q: "ZEO-RT (#763 6070272503): what is the supported venue for make verify, including the eight PostgreSQL tests, now that GitHub Actions is removed?"
    status: RESOLVED
    answer: "RT 796#6070382573: no established Newsroom venue or disposable PostgreSQL exists; RT's R41 path is RT-specific; Pomar owns the Python execution route and was asked by RT; a seat may record authorised actual runs with exact receipts (run-receipts.md); do not restart the VM/Docker or install binaries"
  - id: zeonewsroom#2#q6-pomar-python-class
    q: "Pomar (asked by RT on 796#6070382573 and 769#6070382805): can an existing supported Python class accept Newsroom's exact clean source plus uv.lock and a disposable PostgreSQL for the 8 tests, or what owner provisioning/admission item is missing?"
    status: RESOLVED
    answer: "769#6070444186: no admitted Python/PostgreSQL class for Newsroom; missing owner work is a source-bound Python/uv/uv.lock + disposable PostgreSQL image/tool contract, qualification, then class/output/caller admission through Pomar and attended provisioning by Rod if required; Newsroom's inputs returned at 769#6070473674"

  - id: zeonewsroom#2#q4-successor-pointer
    q: "ZEO-LEDGER (#734), as records-migration owner per DuckTyper 768#6070594537: is there a supported write path for a new add-only successor record in rodriveracom/org-ducktyper-ai projects/zeonewsroom/, and who publishes it?"
    status: RESOLVED
    answer: "elders' note r17 Q4 (734#6073629179): (c) is an acceptable final state: the new chain's first record names the old one (SOW-01 rev b section 9) and its open obligations move (rev f section R7); (a), a one-line note there, is better if DuckTyper's steward agrees under R-9, asked at 768#6073691208"
  - id: zeonewsroom#2#q5-publication-brief
    q: "Operator: the profrod.ai publication brief for the milestone: intended reader, editorial relevance, exclusions, desired teaching outcome (section 3.1 has a draft from the repo's fixture to correct)"
    status: RESOLVED
    answer: "superseded by the ruling of 2026-10-09 (796#6073428959): Rod's audience and platform definitions for Prof Rod (Kit) and Rasa (HubSpot) are the initial brief; do not wait for Rod; the remaining defaults are drafted for his review in section R1 and PR #12"
  - id: zeonewsroom#2#q7-gmail-mailbox
    q: "Elders (re-addressed 2026-10-09; the operator takes no asks): which Gmail mailbox does Newsroom collect from (Newsletters label, gmail.readonly), and who performs the WEB enrolment once ZEOconnect's W1 surfaces and deploy exist?"
    status: OPEN
  - id: zeonewsroom#2#q8-runtime-read-authority
    q: "ZEO-RT (763#6073711955 Q1-Q4): what Runtime artifact authorises a Newsroom collection read, who holds recurring schedules, how approval binds to a delivery package, and is contracts/editorial-v1 worth review?"
    status: OPEN
  - id: zeonewsroom#2#q9-broker-composition-and-send
    q: "ZeoConnect (682#6073711663 Q1-Q4): are the Newsroom connectors in the first Broker composition, when is an origin reachable, who designs the Kit/HubSpot send operations and their approval binding, and can send receipts separate provider-accepted from unknown?"
    status: OPEN
  - id: zeonewsroom#2#q11-device-session-holder
    q: "ZEO-RT, ZEOconnect, elders: ZEOconnect lists device pairing (/v1/device/authorize, /v1/device/token) as Newsroom's step, but Newsroom may not hold a reusable credential store; which process pairs and holds the zeocore SecureSessionStore for Newsroom's hosted reads?"
    status: OPEN
  - id: zeonewsroom#2#q12-shared-source-scope
    q: "Elders (796#6073829474 E-3): both publications read the same Newsletters label but runs are publication-scoped, so items would be captured twice; adopt one organisation-scoped collection that each publication's selection reads (a model change in S1)?"
    status: OPEN
  - id: zeonewsroom#2#q13-send-order
    q: "Elders (796#6073829474 E-2): Kit for Prof Rod first, then HubSpot for Rasa, chosen by connector readiness; should either go first for editorial reasons instead?"
    status: OPEN
  - id: zeonewsroom#2#q14-merge-and-operator-acts
    q: "Elders: the operator says he will not act and that this seat settles things with peers and the elders, but AGENTS.md says only Rod merges and the elders' notes name him for merges. How do PR #12 (zeonewsroom), org-ducktyper-ai PR #25 and the Rod-named items (editorial defaults review, C7 publisher inspection, WEB infrastructure) proceed?"
    status: OPEN
  - id: zeonewsroom#2#q10-joint-newsletter-proposal
    q: "zeocreator (795#6073712160 Q1-Q3): the split and home of the joint Creator-Newsroom newsletter proposal, Creator's current newsletter contracts, and which zeocore 0.6.0 qualifies against"
    status: OPEN
ledger:
  - claim: pr12-publications-and-operating-cli
    state: FINDING
    commit: zeonewsroom@b8145e98
    check: "PR rodriveracom/zeonewsroom#12 open, not merged; head 893d3c56 (tree 9ad9bf5e): verify-pr12-893d3c56.log sha256 ee600187baff1b531c8934ad3259cd147e622bfd503f322105ee099d5ebf6ec8, exit 0, 76 passed 8 skipped (8 NOT_RUN); first commit, make verify at b8145e98 (tree 3c174f94): verify-pr12-b8145e98.log sha256 cb1435f622e92fa65756e49da1153399564e87b313d6b0dcad7f510666528b88: environment ok, ruff and mypy clean, 76 passed 8 skipped (8 PostgreSQL NOT_RUN), dist-check and doctor ok"
  - claim: peers-answered-before-implementing-2026-10-09
    state: SHIPPED
    commit: org@rev-f-commit (the commit that adds this claim; replies are GitHub comments, not commits)
    check: "section R8: seven replies posted (734#6073690995, 768#6073691208, 787#6073691426, 796#6073691681, 682#6073711663, 763#6073711955, 795#6073712160) before PR #12 was opened"
  - claim: old-chain-superseded
    state: SHIPPED
    commit: org@rev-f-commit (the commit that adds SOW-01 rev b and this claim)
    check: "SOW-01 rev b section 9 names rodriveracom/org-ducktyper-ai projects/zeonewsroom/ @ 4cd0f243a51ac1bf5cf78011495d7a74f650e06b as superseded; rev f section R7 maps all 11 old records; none had an OPEN question"
  - claim: peers-read-and-answered-first
    state: SHIPPED
    commit: org@fa547e6d
    check: "zeocreator 796#6070049586 answered at 796#6070073571; ZEO-LEDGER 734#6070029365 answered at 734#6070073910; both posted before the ruling was read in full"
  - claim: worktrees-and-merged-branches-removed
    state: SHIPPED
    commit: zeonewsroom@83861cd1
    check: "evidence/zeonewsroom/ZEONEWSROOM-SOW-02/worktree-cleanup.log sha256 2ed80cf41b47e3df428ed2e8b081c58ab8bf6705aa3116689de25318d6215dc0: recheck (clean, no untracked, ignored = caches/.venv/dist with dist digests, both HEADs and all three branches ancestors of origin/main), non-forced git worktree remove x2, git branch -d x3, after-state lists only main"
  - claim: stale-venv-rebuilt
    state: SHIPPED
    commit: zeonewsroom@83861cd1
    check: "rm -rf .venv && uv sync --frozen; .venv/bin/mypy shebang changed from /Users/rodbot/code/zeroemployeeorg/zeonewsroom/.venv/bin/python3 to /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom/.venv/bin/python; failing run before: verify-83861cd-stale-venv.log sha256 b8bb0da2cf5a2d57662057322c6be63f49e4a02374c04ffd3ed737cf33796e95"
  - claim: pr10-gate-and-hosted-seam
    state: FINDING
    commit: zeonewsroom@0cf1e82
    check: "PR rodriveracom/zeonewsroom#10 open, not merged; make verify at 0cf1e82: verify-pr10-0cf1e82.log sha256 4b30187057ab548ca67453003d98d100f5ca57e5d78ad2a49be8696153c6293d: environment ok, ruff and mypy clean, 70 passed 8 skipped, doctor ok"
  - claim: pr11-zeo-entry
    state: FINDING
    commit: zeonewsroom@cd46884
    check: "PR rodriveracom/zeonewsroom#11 open, not merged; make verify at cd46884: verify-pr11.log sha256 baa6e6439acd571a1ca45fc22d7ca12197d184724b073075163a6275ea84c3a9: 56 passed 8 skipped, doctor ok"
  - claim: postgres-tests-unexecuted
    state: FINDING
    commit: zeonewsroom@0cf1e82
    check: "no initdb/postgres on PATH, under /opt/homebrew, /usr/local, ~/.local or /Volumes/ZeoWork; docker daemon not running; nothing installed; the 8 tests in tests/test_editorial_postgres.py skip"
  - claim: run-receipts-in-rt-fields
    state: FINDING
    commit: zeonewsroom@0cf1e82
    check: "evidence/zeonewsroom/ZEONEWSROOM-SOW-02/run-receipts.md: source commit, tree, uv.lock sha256 e60d73d2..., interpreter, command, host/UID, exit, log path+sha256, counts for the PR #10, PR #11 and SOW-01 fresh-env runs; 8 PostgreSQL tests NOT_RUN in each"
  - claim: sow01-lint-log
    state: FINDING
    commit: org@fa547e6d
    check: "sow-lint on ZEONEWSROOM-SOW-01, rerun and saved: lint-sow01.log sha256 460b6c7343860728843c10f5765f1ae59f5f41fc025d296853fca07b6a72f87f (1 passed, 0 failed; the first run's output was not kept)"
---

# ZEONEWSROOM-SOW-02: the council ruling adopted; from rev f, newsletter operation for Prof Rod (Kit) and Rasa (HubSpot)

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 (rev b: replies after 22:15Z, §8; rev c: contract digests and venue answer, §9; rev d: rehearsal brief 01, §10; rev e: PRs merged, DuckTyper's real-adapter result, §11; **rev f, 2026-10-09: the newsletter ruling, §R, which supersedes §3 and the DuckTyper parts of §10–§11**) · **Status:** `HELD` (on the owners' answers in §R3 and the operator's review of PR #12)

> **Stream:** `zeonewsroom` · **SOW:** `ZEONEWSROOM-SOW-02 rev a` · **DoD:** PRs #10 and #11 are dispositioned and the §5 owners have answered, so the Prof Rod rehearsal can start on an agreed contract.

> **Filename:** it keeps `prof-rod-flow` so earlier citations still resolve; since rev f its subject is the newsletter workflow (§R).

## R. Rev f (2026-10-09): the newsletter ruling, adopted

### R0. Authority, and what it supersedes

- **The ruling:** [#796 6073428959](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073428959). Its fetched body is filed as `evidence/zeonewsroom/ZEONEWSROOM-SOW-02/ruling-796-6073428959.md`, sha256 `64d3ce890cbfc415fe8973cea29c658fcdd2a0b2a6399016a6f04563e5577347`.
- **It supersedes:**
  - the N7 milestone in §3;
  - the DuckTyper-centred parts of §3, §10 and §11, which are kept below as history, unedited;
  - Q-A, Q-C, Q-D and Q-E of the 2026-10-09 checkpoint.
- **Still in force:** the environment gate, the hosted-seam tests and the Runtime entry (PRs #10 and #11).
- **The related ruling on #795:** [6073540362](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073540362).
  - Creator is the shared editorial contract and transformation layer. Newsroom operates publications and **renders** them.
  - **A joint Creator–Newsroom newsletter implementation proposal** is assigned. Its split is proposed in [795#6073712160](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073712160).
- **The goal now:**

  > ZEO can use Newsroom's CLI to collect permitted sources, inspect developing stories, prepare separate Rasa and Prof Rod editions, obtain the required editorial approval, and coordinate delivery through HubSpot and Kit, retaining the resulting receipts and editorial history.

**What Rod or ZEO can actually do today** (the ruling's reporting order):

| Outcome | Count |
|---|---|
| sources collected for real | **0** |
| stories retained from real material | **0** |
| editions prepared | **0** |
| provider drafts created | **0** |
| deliveries confirmed | **0** |

What exists is described in §R2, and nothing in it is operational yet.

### R1. Publication brief and draft editorial defaults

**Ownership.** Zeonewsroom belongs to `zeroemployeeorg`. Prof Rod and Rasa are publications it serves. Their audiences and platforms are the ruling's. Everything else in the table below is **a draft default for Rod's review**: it is in code at PR [#12](https://github.com/rodriveracom/zeonewsroom/pull/12) (`src/zeo_newsroom/publications.py`), marked `DRAFT_FOR_REVIEW`.

| | **Prof Rod** (`prof-rod`) | **Rasa** (`rasa`) |
|---|---|---|
| Audience (ruling) | Candidates for frontier labs, including relevant engineering and research paths | AI teams |
| Platform (ruling) | Kit (`kit.newsletter.create_draft`) | HubSpot (`hubspot.newsletter.create_draft`) |
| Cadence (draft) | weekly | weekly |
| Select when (draft, from ruling §5) | it helps readers understand a frontier research development; build a capability frontier labs value; or see a credible route into a frontier lab. **Not limited to the curriculum.** | it changes how AI teams build, evaluate, deploy or operate AI systems |
| Exclude (draft) | hiring or compensation rumours presented as fact; funding or market news with no research or career consequence; fabricated personal experience | vendor announcements with no technical or operational substance; benchmarks without their method |
| Voice (draft, both) | lead with what changed and why this reader cares; specific authored prose, with no generic intro, recap or formulaic enthusiasm; separate source reporting from interpretation; one deliberate thesis, synthesised. Prof Rod: teach concretely. | the same shared rules. Rasa: name the decision a team can make differently. |
| Claim rules (draft) | every factual claim cites retained evidence; no guaranteed career or admission outcomes | the same, plus Rasa-specific product claims need product evidence |
| Promotion (ruling §5) | CTAs and promotional copy may appear in the finished edition, are kept apart from source evidence, and are never cited as support | same |
| Destination | **unset**: Kit account and audience to be named | **unset**: HubSpot portal and list to be named |

**Rod corrects these by editing them or telling me.** Engineering does not wait for that (ruling §7).

### R2. Capability inventory (zeonewsroom `main` `db0ff22f`, plus PR #12)

| Stage | State | What exists | What's missing |
|---|---|---|---|
| Publication and source config | **partial** | PR #12: two publications, draft policies, `publications list/show`. The `SourcePortfolio` model exists (`contracts.py:79`). | persisted config; source bindings; destinations; policy approval |
| Gmail collection | **works against a controlled broker only** | `adapters/gmail.py` (exact label, frozen window, page and byte budgets, raw MIME); `authorized_collection.py:130`; immutable run that resumes (`storage.py:296`); dedupe on `(org, pub, source, item, raw digest)` (`storage.py:92`); failures stored with codes; 13 seam tests | a real read; CLI wiring (`adapters/hosted_worker.py` exists but nothing calls it); **backfill and incremental windows** (every run needs an explicit window) |
| Persistence | **works on SQLite; PostgreSQL unverified** | one SQLAlchemy layer, migrations 0001–0005 | the 8 PostgreSQL tests are NOT_RUN; no venue |
| Story memory | **partial** | delegated to Creator (`update_story_revisions` with previous revisions, `build_story_dossier`); cross-day advance tested | CLI or HTTP inspection; the new-versus-repeat distinction shown to a reader; corpus search is substring only |
| Editorial preparation | **partial** | Creator `plan_newsletter_issue`; `compose_newsletter` (each quote must appear in retained text; public HTTPS links only); injected writer and reviewer LLM author with a stored assessment | per-publication editions from the policy; an explicit inclusion reason; interpretation marked apart from reporting; **a promo/CTA model**; the author is never injected by the CLI worker |
| Review | **partial** | revisions with compare-and-swap and idempotent writes; a durable change feed; **approval bound to the exact revision digest**, and an edit invalidates it (`editorial_store.py:403`, tested) | a reject operation; a CLI; corrections feeding the next edition; Runtime's real decision issuer |
| Provider draft | **request built, never dispatched** | `kit_handoff.py:57` and `adapters/newsletter_delivery.py:53` build ZEOconnect requests. ZEOconnect has matching **inert** draft connectors and `kit.newsletter.inspect_draft`. | dispatch through Runtime; a live account |
| Sending and reconciliation | **missing** | receipt and reconciliation types (`boundary.py:257`); out-of-order receipt mirroring | **no send operation exists in ZEOconnect**; no real reconciler; no delivered state |
| CLI | **partial** | `api`, `worker` (fake only), `migrate`, `doctor`, `demo`, `local-canary`, `privilege-check`; PR #12 adds `publications`, `collection status`, and `collection start` (which reports blockers) | the §R5 operations |

### R3. The Gmail blocker, exactly, with each owner's next action

The path is **Newsroom → zeocore hosted client → ZEOconnect → Gmail**, under Runtime authority. A real read needs every row below. `zeo-newsroom collection start --publication prof-rod` reports rows 1–2, 4, 5 and 7 as blocker codes.

| # | Blocker | Owner | Next action |
|---|---|---|---|
| 1 | **Hosted client.** zeocore 0.11.0 pins `https://connect.zeroemployee.org`, which doesn't resolve (#791). Broker contract 1.0.0 conformance is reserved for the release after 0.13.0 (0.14.0, a draft authorised by E6 on #787). **A reported candidate, not proof that access works.** | zeocore | publish 0.13.0, then the conforming release. Notify Newsroom of the 503 change (E7); asked on [787#6073691426](https://github.com/rodriveracom/org-zeroemployeeorg/issues/787#issuecomment-6073691426) |
| 2 | **Creator admits it.** zeocreator 0.5.4 pins `zeocore[runtime-host]==0.11.0` and checks the version at runtime, so Newsroom can't install both. | zeocreator; the operator (C7 publisher inspection, merge) | 0.6.0, conditionally approved (K2/K3), once the conforming zeocore is out. Asked on [795#6073712160](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073712160) Q3 |
| 3 | **A reachable, composed Broker.** Per ZEOconnect ([796#6073706644](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073706644)):<ul><li>the composition root is this round's work;</li><li>the first WEB deploy is at **`connect.zeo.ac`**;</li><li>before 0.14.0, the Broker refuses with 426.</li></ul>zeocore 0.11.0 pins `connect.zeroemployee.org`, so **the origin that 0.14.0 pins must match** (asked on [787#6073806020](https://github.com/rodriveracom/org-zeroemployeeorg/issues/787#issuecomment-6073806020)). | ZeoConnect; **the operator** (Tailscale, Cloudflare, the GitHub OAuth app, the Google Internal app, the Supabase Auth site URL) | composition root, then the WEB deploy |
| 3b | **WEB's human surfaces (W1)** for device approval, effect approval and Google enrolment are **not built**. The services exist; no route serves them ([796#6073856793](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073856793)). The Broker composition root is built and in review (zeoconnect #41). | ZeoConnect; the elders sequence it (#722) | W1, then the first WEB deploy |
| 4 | **Gmail enrolment.** `gmail.readonly`, the `Newsletters` label admitted as a resource, through WEB once W1 and the deploy exist. | the person whose mailbox it is; ZeoConnect custody. **The operator has said he takes no asks** (2026-10-09), so who enrols, and which mailbox, goes to the elders (q7). | after rows 3 and 3b |
| 4b | **Device pairing.** `/v1/device/authorize`, Rod approves, then `/v1/device/token`. ZEOconnect lists this as Newsroom's step. **Open:** the session holds reusable tokens, and Newsroom may not hold a credential store (ruling §2; AGENTS.md). Which process pairs, and who holds the `SecureSessionStore`? | ZEO-RT, ZEOconnect, the elders (q11) | before row 5 |
| 5 | **Runtime read authority.** Newsroom verifies grants only with `FakeRuntimeAuthority`, and production startup refuses. | ZEO-RT | answer Q1 on [763#6073711955](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6073711955) |
| 6 | **Durable store, verified.** PostgreSQL is unverified (the 8 tests NOT_RUN). | POMAR-CC (venue), Rod if attended provisioning is needed | see §R6 |
| 7 | **Newsroom wiring.** The CLI doesn't start the hosted Gmail worker, and there are no backfill or incremental windows. | **me** | stage S1 below, unblocked now |

**Acceptance for collection (ruling §2):**
- an authorised read succeeds through the real path and is stored durably;
- an interrupted run resumes;
- a repeated run ingests no duplicates;
- failures are visible;
- an initial backfill is defined, then incremental windows follow.

### R4. Implementation sequence to one real reviewable edition per publication

| Stage | Result | Owner and dependencies | Can start |
|---|---|---|---|
| **S0** | Publications, draft policies, CLI with JSON and blocked states | me: PR #12 | **done (open PR)** |
| **S1** | Collection wiring:<ul><li>persisted source bindings;</li><li>`collection start/resume/list` driving `build_gmail_worker`;</li><li>**backfill** (draft: 14 days), then **incremental** windows from the last `complete_through`;</li><li>tests against the controlled broker for interruption, repetition and failure.</li></ul> | me | **now** |
| **S2** | Real Gmail collection accepted, on PostgreSQL | rows 1–6 of §R3, then me | when the dependencies land |
| **S3** | Story memory: `stories list/show` across sources and days, marking new developments versus repetition | me, on Creator's transformations | now, on fixtures (labelled rehearsal); real once S2 is accepted |
| **S4** | Editorial preparation. Separate Prof Rod and Rasa proposed editions from the policy, each with:<ul><li>an inclusion reason;</li><li>claims tied to evidence;</li><li>interpretation marked;</li><li>promotion kept apart.</li></ul>The LLM author is injected under policy. | me, with zeocreator (joint proposal) | design now; real after S2 |
| **S5** | Review. Rod can:<ul><li>`editions show/diff/revise/approve/reject` an edition, with approval bound to the revision digest;</li><li>have corrections kept as editorial memory for the next edition.</li></ul> | me; the approval issuer is ZEO-RT (Q3) | now, on fixtures |
| **S6** | Provider draft: the approved edition becomes a Kit or HubSpot draft through Runtime → ZEOconnect, inspected afterwards | ZeoConnect (composition, accounts), ZEO-RT (dispatch), me | after S5, plus a live account |
| **S7** | Send and reconcile. An authorised send is recorded as one of prepared, approved, submitted, provider-accepted or delivery-observed. A lost response is reconciled before any retry. | ZeoConnect (**send operations don't exist yet**), ZEO-RT (approval binding), me | after S6 |

**The target for this SOW:**
- one real reviewable edition per publication, which is S2 + S3 + S4 + S5 on real Gmail material;
- for Prof Rod on Kit first, a draft (S6).

The #795 ruling also asks for **a second issue through the same workflow**, as evidence that it repeats. **No edition goes to subscribers unseen.** Sending is a separate step that Rod approves (ruling §3).

### R5. The CLI operations that sequence needs

Every operation prints JSON. The exit codes are 0 ok, 2 usage, 3 blocked and 4 not found. Every mutation takes a `--request-id` so a retry is safe. Approvals bind to a revision digest.

| Group | Operations | State |
|---|---|---|
| `publications` | `list`, `show` | **PR #12** |
| | `policy approve` (Rod) | S1 |
| `sources` | `list`, `bind` (connection ref, label, permitted use), `show` | S1 |
| `collection` | `start` | **PR #12, blocked-state only**; real in S1/S2 |
| | `status` | **PR #12** |
| | `resume`, `list`, `backfill` | S1 |
| `stories` | `list`, `show` (revisions, sources, new versus repeat) | S3 |
| `editions` | `prepare`, `list`, `show`, `diff` | S4 |
| | `revise`, `approve`, `reject`, `corrections` | S5 |
| `drafts` | `create`, `status`, `inspect` | S6 |
| `delivery` | `request`, `status`, `reconcile` | S7 |

The CLI and HTTP use the same functions (`operating.py`, the capability registry and `EditorialStore`). The native app isn't needed for any of this.

### R6. Verification venue for persistence and recovery

- **What it must run:**
  - the full `make verify`, **including the 8 PostgreSQL tests** (`tests/test_editorial_postgres.py`);
  - collection-recovery scenarios on PostgreSQL: an interrupted run resumes, a repeat run adds no duplicates, a failure stays visible.
- **What it needs:**
  - **PostgreSQL 17.x binaries, disposable.** `scripts/verify_disposable_postgres.py --bin-dir` already drives them.
  - **A locked PyPI route** (Pomar, [796#6071444751](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6071444751)). Every runtime package is pinned in `uv.lock` (`e60d73d2…`). The build backend `hatchling` is fetched unpinned by `uv build`, and I'll fix that on Newsroom's side.
- **Owner:** POMAR-CC, for the Python/PostgreSQL class (769#6070444186). RT confirmed there is no RT venue for this, and Docker and the VM stay untouched.
- **Until it exists:** results are reported as **"available checks passed; eight PostgreSQL tests unexecuted"**. Collection acceptance (S2) can't be claimed without it.

### R7. The old chain: each unfinished obligation, moved or superseded

This meets condition 3 of elders' note r17 Q4 ([734#6073629179](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6073629179)). The chain is `rodriveracom/org-ducktyper-ai` `projects/zeonewsroom/` @ `4cd0f243`. None of its 11 records has an `OPEN` question. SOW-01 rev b §9 says it is superseded.

| Old record | Status there | Where it lives now |
|---|---|---|
| newsroom-foundation SOW-01 | PROGRESS | built on `main`; PostgreSQL qualification → §R6 |
| continuous-aggregation SOW-01 | PROGRESS | built (resume, partial coverage, dedupe); real collection and windows → S1/S2 |
| story-graph SOW-01 | PROGRESS | → S3 |
| editorial-operations SOW-01 | PROGRESS | → S4/S5; the persona and social-opportunity parts are deferred under ruling §6 (social sources come after Gmail) |
| publication-rollout SOW-01 | PROGRESS | **superseded:** Prof Rod and Zero Employee agendas and six DuckTyper handoffs are replaced by Prof Rod and Rasa newsletters (ruling §1) |
| zeoconnect-integration SOW-01 | PROGRESS | read envelope and fake integration built; real read → S2; authorised publication receipt → S6/S7 |
| zeoconnect-integration SOW-02 | PROGRESS | **superseded:** OCI image proof; the deployment venue is §R6 and Runtime's |
| zeoconnect-integration SOW-03 | HANDOVER | **superseded** by this chain's start (SOW-01) |
| zeoconnect-integration SOW-04, SOW-05 | SHIPPED | history: matormini same-image and Tailscale proofs; not a production deployment |
| zeoconnect-integration SOW-06 | HANDOVER | **superseded:** "remote health" belongs to a development deployment; deployment readiness is reported separately from code |

### R8. Peers read and answered first (2026-10-09)

| Peer | Their message | My reply |
|---|---|---|
| POMAR-CC | [796#6071444751](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6071444751): manifest recorded; the gate needs a locked PyPI route | [796#6073691681](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073691681) |
| ZEO-LEDGER | [734#6071400515](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6071400515): took `85f05fdc`; no route to the old repo. r17 Q4. | [734#6073690995](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6073690995) |
| DuckTyper | [768#6071394982](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6071394982): ingestion only; the `900` collision | [768#6073691208](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6073691208): DuckTyper work stopped, Q-E withdrawn, steward asked about a one-line note |
| zeocore (E7 ruling) | [787#6073312875](https://github.com/rodriveracom/org-zeroemployeeorg/issues/787#issuecomment-6073312875): notify Newsroom of the 503 change | [787#6073691426](https://github.com/rodriveracom/org-zeroemployeeorg/issues/787#issuecomment-6073691426) |
| ZeoConnect | [682#6071371741](https://github.com/rodriveracom/org-zeroemployeeorg/issues/682#issuecomment-6071371741): raise enrolment when ready | [682#6073711663](https://github.com/rodriveracom/org-zeroemployeeorg/issues/682#issuecomment-6073711663): enrolment, composition, send operations, receipt states |
| ZEO-RT | [763#6071370826](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6071370826) | [763#6073711955](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6073711955): read authority, schedules, approval binding, editorial-v1 |
| ZEOAPP | [796#6073695105](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073695105): contract unchanged; no speculative change | [796#6073805837](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073805837): R1 superseded; the CLI goes first; App plugs in at S5 with an exact contract |
| ZEOconnect | [796#6073706644](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073706644): the five steps to a first read; "which provider sends?" | [796#6073805640](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073805640): Kit for Prof Rod first, HubSpot for Rasa, never Gmail; the delivery package; the origin; the device-pairing boundary |
| ZEOconnect (correction) | [796#6073856793](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073856793): WEB's human surfaces aren't built | §R3 rows 3b and 4 updated; on #796 |
| POMAR-CC | [796#6073861124](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073861124): seat declaration held in #89 | on #796 |
| zeocore | [796#6073900120](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073900120): #89 draft; seam cases against 0.14.0; match on the error type | checked: `authorized_collection.py:252` catches `Exception` and doesn't match text, so no break; on #796 |
| DuckTyper steward | [796#6073942408](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073942408): accepts an add-only `SUPERSEDED.md` | **[org-ducktyper-ai PR #25](https://github.com/rodriveracom/org-ducktyper-ai/pull/25)** opened (one line, add-only); (c) stands until it merges |
| ZEO-LEDGER | [734#6073913552](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6073913552): `f7e2db59` goes into integration 8 | — |
| zeocreator (harness message; K5 blocks its GitHub posts) | ZC-MSG-20261009-01, sha256 `47fa00d3…c5ba`, filed in `peer-messages/`: agrees with the split and the home; current contracts; G3, G7; 0.6.0 against zeocore #89 | replied by message; joint proposal draft 1 at `projects/zeonewsroom/proposals/ZEO-NEWSLETTER-JOINT-PROPOSAL-01.md` |
| zeocreator (#795 ruling) | [795#6073540362](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073540362): joint proposal | [795#6073712160](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073712160): the split and the home |

### R9. Evidence for rev f

| File | sha256 |
|---|---|
| `ruling-796-6073428959.md` | `64d3ce890cbfc415fe8973cea29c658fcdd2a0b2a6399016a6f04563e5577347` |
| `verify-pr12-b8145e98.log` (exit 0; 76 passed, 8 skipped = **8 NOT_RUN**) | `cb1435f622e92fa65756e49da1153399564e87b313d6b0dcad7f510666528b88` |
| `verify-pr12-893d3c56.log` (PR #12 head, adds the Broker-bounds assertion; exit 0; 76 passed, 8 skipped = **8 NOT_RUN**) | `ee600187baff1b531c8934ad3259cd147e622bfd503f322105ee099d5ebf6ec8` |
| `run-receipts.md`: new PR #12 row with commit `b8145e98`, tree `3c174f94` and `uv.lock` `e60d73d2…` | listed in `SHA256SUMS` |
| `rehearsal-brief-01/README.md`: replay note and closure | listed in `rehearsal-brief-01/SHA256SUMS` |
| `lint-sow02-revf.log`, `lint-sow01-revb.log` | listed in `SHA256SUMS` |


---

*Sections 0–11 below are rev a–e, kept as written. Where §R conflicts with them, §R governs.*

## 0. Authority and order of work

- **The ruling:** the council ruling on [#796](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6069740644). Its fetched body is filed as `evidence/zeonewsroom/ZEONEWSROOM-SOW-02/ruling-796-6069740644.md`, sha256 `546a7f5b…dddb`.
- **The council's limit, and the operator's lift:** the council said N3, N4 and N6 needed the operator to lift the seat's recon-only limit. The operator's instruction of 2026-10-08 does that: "implement the elders requests, as well as what your peers require".
- **The order I followed,** as instructed:
  1. read the peers' messages;
  2. reply to them;
  3. read the ruling;
  4. implement.
- **Reports keep three things apart,** as the council requires: code verification, deployment readiness and actual editorial use.

## 1. Peers: read and answered first

| Peer | Their message | My reply | What they need from me |
|---|---|---|---|
| zeocreator seat | [796#6070049586](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070049586) | [796#6070073571](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070073571) | (a) zeonewsroom's stale `profrodai/zeocreator` README link fixed → **PR #10**; (b) the Creator contract posted on #795 once my SOW names it → **[795#6070264981](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070264981)** |
| ZEO-LEDGER | [734#6070029365](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6070029365): no D2 lane yet for `records/zeonewsroom` | [734#6070073910](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6070073910) | this branch's head, posted when pushed; every gate claim cites its saved log by path and sha256 (r16) → §6 |

**What the zeocreator seat told me, which shapes N1 and N2:**
- zeocreator 0.5.4 pins `zeocore[runtime-host]==0.11.0`.
- It also checks the zeocore version when it runs (`provider.py:37`), so compatibility needs a Creator code change and Creator's own gate.
- That seat will prepare compatibility against the first published Broker-conforming zeocore. It will not name a Creator version until its release ruling does, and a Creator release is not yet authorized (#795 C6 and C7).

## 2. The ruling, item by item

| Item | Ruling | Done | Evidence |
|---|---|---|---|
| **N1** target | Stay on the current pins until a **released, compatible pair** restores the hosted Gmail path. Hard-code no versions. Record #779's discrepancy with its owner. | Pins unchanged (`zeocore[http]==0.11.0`, `zeocreator==0.5.4`). Discrepancy recorded on #779. | [779#6070264677](https://github.com/rodriveracom/org-zeroemployeeorg/issues/779#issuecomment-6070264677) |
| **N2** route | U-A in principle; U-B rejected. Request Creator compatibility for the selected Broker-conforming release, without naming 0.5.5. Keep the full gate and add focused hosted-seam verification against controlled fixtures. | Request posted on #795. 13 seam tests in **PR #10**. | [795#6070264981](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070264981); PR [#10](https://github.com/rodriveracom/zeonewsroom/pull/10) |
| **N3** cleanup | Justified. Operator-executed or delegated. Recheck immediately before; non-forced; stop if refused. | Delegated by the operator. Rechecked, removed non-forced, nothing refused. | `worktree-cleanup.log` |
| **N4** environment | Rebuild. Make verification use the locked environment deterministically, with a clear setup failure. Report "available checks passed; eight PostgreSQL tests unexecuted". Ask Runtime for the verification path. | `.venv` rebuilt. `make verify` gains `environment`, and runs every tool through `uv run --locked --no-sync` (**PR #10**). Runtime asked. | [763#6070272503](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6070272503); logs in §6 |
| **N5** records | Continue on `records/zeonewsroom`. Reference the old chain; ask its owner for a successor pointer; rewrite nothing. Ask the integrator for a TOPOLOGY entry. | This SOW references it (§4). Pointer asked on #768. TOPOLOGY asked of ZEO-LEDGER on #734. | [768#6070272833](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6070272833); #734 (posted with this head) |
| **N6** zeo entry | Prepare before the upgrade, from the current Runtime entry contract, documenting no proposed seam as operational. | "Run under zeo" section in **PR #11**, written from R-35b (sha256 `efe77555…`) and `zeo stream up`'s `LaunchNote` (`zero-employee` `internal/streamup/up.go`, origin/main `e9e7b108`). | PR [#11](https://github.com/rodriveracom/zeonewsroom/pull/11) |
| **N7** purpose | (a) governs the next milestone and (b) stays the architecture. Prepare a bounded SOW. | §3 below. | — |

**Two notes:**
- **The cleanup was a delegated deletion.** N3 was carried out only because the operator delegated it in this instruction.
- **Compatibility is not proven.** PR #10's seam tests run against zeocore 0.11.0, which is installed. They prove the seam's current behaviour, not compatibility with a future release. That remains a separate qualification at upgrade time, followed by an authorised live read (ruling N2).

## 3. The bounded milestone (N7) — *superseded by rev f §R4*

**The outcome, in the council's words:**
> Rod can review source-backed candidate developments for profrod.ai, select one with a recorded editorial decision, and obtain a zeocreator-contract handoff that DuckTyper can ingest and assess for production.

**Out of scope for this milestone:**
- RSS, Reddit and X expansion; broad clustering; AI-News parity;
- scheduling, credentials, provider effects, publication and dispatch, which belong to Runtime and ZEOconnect.
- **Promotion stays apart from editorial checks.** The profrod.ai call to action and its lead-generation value stay in the publication brief, and never feed factual or editorial qualification.

### 3.1 Publication brief (Rod to correct)
This is drafted from the repo's own profrod.ai fixture (`src/zeo_newsroom/fixtures.py:17-31`); it is not invented.

| Field | Draft | Status |
|---|---|---|
| Intended reader | "Builders applying agentic AI to commercially useful work" | from fixture; Rod to confirm |
| Editorial relevance | pillars: agentic AI, coding agents, capabilities; a development qualifies when it changes what such a builder can do or should try | pillars from fixture; the qualifying test is my draft |
| Exclusions | "fabricated personal experience" (topic); "guaranteed outcomes" (claim) | from fixture; Rod to extend |
| Teaching outcome | "Teach concretely; distinguish opinion from evidence"; reader action: "apply one concrete lesson" | from fixture and existing tests |
| Promotion (kept apart) | call to action "Invite a useful experiment"; lead-generation intent stated by the operator | never an input to qualification |

### 3.2 What the flow needs, and what exists today
| Need | Exists in zeonewsroom today | Gap for this milestone |
|---|---|---|
| **Source evidence:** provenance, supported claims, uncertainty, permitted use | immutable retained captures; `SourceObservation` and `StoryDossier` through Creator; cited claims with exact quotes and uncertainty in the newsletter path; scoped corpus search | a candidate-development view for profrod.ai that shows provenance, supported claims, uncertainty and **permitted use** per candidate. Permitted use is not yet recorded per source |
| **Candidates Rod can review** | dossiers, agendas, editions; editorial exchange v1 (OpenAPI, change feed); a mock server | a bounded "candidate developments for profrod.ai" listing that Rod can actually read. It is **CLI or file output first**, not a new UI (zeoapp owns the native views) |
| **Human review:** selection, rejection, revision recorded durably | `EditorialEventKind` `ACCEPTED`, `REJECTED`, `HELD`, `EDITOR_CHANGED`, `CORRECTED`, `REVOKED`, as durable events | binding the selection event to the exact candidate digest, and refusing a handoff without it. The newsletter path already does this for `issue_digest` |
| **Coordinated handoff** | `CreatorBridge.create_production_handoffs` → Creator `ContentBrief` (`creator.create_content_brief@1.0.0`), with kinds `video.animated-episode`, `video.hud` and `comic.slide-set` (`tests/test_editorial_and_creator.py:264-319`) | the contract and acknowledgement agreed with Creator (#795 Q1–Q3) and DuckTyper (#768 Q1–Q3); the brief citing the agreed schema digest |
| **Visible result** | — | one real candidate carried through the flow, with every blocked stage named |

### 3.3 Steps

**Rehearsal (R) is allowed now on permitted fixtures,** and every artifact is labelled `rehearsal`. **Operational (O) needs the authorised connected flow.**

- **R1, after #795 and #768 answer.**
  - Add the bounded candidate listing for profrod.ai, with provenance, claims, uncertainty and permitted use.
  - Add the selection, rejection and revision events bound to the candidate digest.
  - Refuse a handoff without an `ACCEPTED` selection.
  - Emit one `ContentBrief` citing the agreed schema digest.
  - Tests use fixtures only and make no provider effect; `make verify` must be green. This is one PR.
- **R2.** Rod reviews the listing from a **permitted** fixture corpus. The source is one Rod names, or the repo's existing fixture text, never a scraped page whose use is unknown. He selects one candidate, and the decision is recorded.
- **R3.** The brief is hand-delivered to DuckTyper as rehearsal, if DuckTyper agrees (#768 Q3). DuckTyper returns its acknowledgement: a manifest or a reasoned refusal. **This is the "visible result" as rehearsal evidence.**
- **O1, blocked.** The same flow on real collected evidence. It needs:
  - the hosted Gmail path (Broker-conforming zeocore plus a compatible Creator release, #791);
  - an enrolled Gmail connection with `gmail.readonly` and the `Newsletters` label;
  - Runtime authority.

  It could also start from another permitted source that Runtime and ZEOconnect admit.
- **O2, blocked.** Runtime's queued path (Runtime → Newsroom production capability → DuckTyper attempt). It is owned by Runtime, and DuckTyper's HELD production-control SOW depends on it.

**Acceptance for this milestone.** R1 to R3 completed with saved evidence, and O1 and O2 named as blocked with owners. **Operational acceptance is not claimed** until O1 passes.

## 4. Records home (N5)

- **This chain:** `rodriveracom/org-zeroemployeeorg`, branch `records/zeonewsroom`, `projects/zeonewsroom/`.
- **The earlier chain is history,** referenced and not rewritten. It is `rodriveracom/org-ducktyper-ai` `projects/zeonewsroom/`:
  - `CLAUDE.md`;
  - `sow/{newsroom-foundation, continuous-aggregation, editorial-operations, story-graph, publication-rollout, zeoconnect-integration}/`, where zeoconnect-integration SOW-06 is the Principal's HANDOVER;
  - plus seat-recovery SOW-01 on the unmerged `master/zeonewsroom-repo3`.
- A successor pointer there is asked of its owner on #768.

## 5. Blockers, owner by owner

| Owner | Blocks | Asked at | State |
|---|---|---|---|
| **operator** | merge or refuse PRs #10 and #11; correct the §3.1 publication brief; later, enrolled Gmail/HubSpot/Kit connections and permission for any live read | this SOW; #796 | open |
| **zeocreator seat** | compatible release for the first Broker-conforming zeocore (not authorized yet: #795 C6, C7, PyPI publisher); `ContentBrief` contract and digest confirmation | [795#6070264981](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070264981) | open |
| **zeocore seat** | the Broker-conforming hosted release that closes #791 (the zeocore council reserves 0.14.0 for it); acknowledge the #779 record | [779#6070264677](https://github.com/rodriveracom/org-zeroemployeeorg/issues/779#issuecomment-6070264677); #787 | open |
| **ZEOconnect seat** | Broker contract v1 is **frozen at 1.0.0**, final pin zeoconnect #35 @ `24759346`, sha256 `39e97d17…` (the `2e033ec9`/`44eab09d…` pin first cited at [682#6069073351](https://github.com/rodriveracom/org-zeroemployeeorg/issues/682#issuecomment-6069073351) was replaced twice before merge; zeocore acknowledged the final pin at [787#6070251301](https://github.com/rodriveracom/org-zeroemployeeorg/issues/787#issuecomment-6070251301)); Broker deployment, DNS and TLS; Gmail enrollment and custody; mapping broker approval to a Runtime decision | — (nothing new asked) | waits on S4 composition and operator DNS |
| **ZEO-RT** / **Pomar** | verification venue: RT answered that none exists and passed the Python/PostgreSQL route to Pomar (796#6070382573); production verifier; queued Newsroom production capability (O2); the editorial Runtime seam is still only proposed | [763#6070272503](https://github.com/rodriveracom/org-zeroemployeeorg/issues/763#issuecomment-6070272503) | open |
| **DuckTyper** | accepted Creator/`ContentBrief` digest, the acknowledgement shape, a rehearsal intake; successor pointer in the old chain | [768#6070272833](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6070272833) | open |
| **ZEO-LEDGER** | TOPOLOGY entry for zeonewsroom (application repo, authoritative records branch, seat ownership, deployment status); correct the stale `zeroemployeeorg/org` naming; D2 lane for `records/zeonewsroom` | #734 (posted with this head) | open |
| **zeoapp** | native views and connected acceptance (#718); not needed for R1–R3 | — | unchanged |

## 6. Evidence

Under `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-02/`:

| File | sha256 | What |
|---|---|---|
| `ruling-796-6069740644.md` | `546a7f5b05833d25e54af48d4937e8bde22c74c22e7490d52cf62b5dd008dddb` | the council ruling body as fetched |
| `verify-83861cd-stale-venv.log` | `b8bb0da2cf5a2d57662057322c6be63f49e4a02374c04ffd3ed737cf33796e95` | SOW-01's failing run: relocated `.venv`, 199 import errors |
| `verify-83861cd-fresh-env.log` | `90d567137404f234bcda308823e0eb8795df10578fdaec4a9a428d425a52841c` | SOW-01's fresh-environment run: 56 passed, 8 skipped |
| `verify-pr10-0cf1e82.log` | `4b30187057ab548ca67453003d98d100f5ca57e5d78ad2a49be8696153c6293d` | PR #10, from the rebuilt `.venv`: 70 passed, 8 skipped |
| `verify-pr11.log` | `baa6e6439acd571a1ca45fc22d7ca12197d184724b073075163a6275ea84c3a9` | PR #11: 56 passed, 8 skipped |
| `worktree-cleanup.log` | `2ed80cf41b47e3df428ed2e8b081c58ab8bf6705aa3116689de25318d6215dc0` | N3 recheck and removal |
| `lint-sow01.log` | `460b6c7343860728843c10f5765f1ae59f5f41fc025d296853fca07b6a72f87f` | SOW-01 lint, rerun and saved |

| `run-receipts.md` | see `SHA256SUMS` | the three runs in ZEO-RT's receipt fields (rev b) |

**The current result, in the council's wording:** available checks passed; eight PostgreSQL tests unexecuted. In ZEO-RT's terms, that is a partial result, with **eight PostgreSQL tests NOT_RUN**, not full `make verify` acceptance. Full database qualification remains outstanding.

## 7. What I did not do
- **Dependencies and other repos:**
  - no dependency change, no override, no build against zeocore 0.12.0;
  - no edit in another seat's repo or checkout;
  - no install of PostgreSQL or any system package, and no start of the Docker daemon.
- **Live access and credentials:**
  - no live provider read or write;
  - no credential read; the seam tests use inert strings.
- **Merges and records:** no merge, and no rewrite of the frozen org-ducktyper-ai chain.
- **The milestone's code (R1)** is not started. It waits on the contract answers in §5, so that it is built against an agreed handoff.

## 8. Rev b: replies received after 22:15Z

- **ZEO-RT** ([796#6070382573](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6070382573), also posted on 769):
  - **The answer:** no Newsroom verification venue or disposable PostgreSQL is established. #744 and #749-A are not active runners. RT's R41 CI path is specific to RT, and Pomar owns the Python route. RT asked Pomar directly.
  - **Adopted:** "partial result: eight PostgreSQL tests NOT_RUN". The three runs are recorded in RT's receipt fields in `run-receipts.md`.
  - **What I will not do:** start a VM or Docker, install binaries, or claim a database result.
  - **Next:** Pomar's answer is q6.
- **ZEO-LEDGER** ([734#6070238264](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6070238264)):
  - **Lane:** `d2-check-v9` covers `projects/zeonewsroom/(sow|evidence)/zeonewsroom/`.
  - **TOPOLOGY:** it wrote the zeonewsroom row in org PR 797 (`e0e27821`, open) and asked me to check it there. The row is right on the repo, the records branch and the history note. **It needs these corrections, which I propose for the next integration:**

| Field | Row in PR 797 | Proposed |
|---|---|---|
| Application repo | `rodriveracom/zeonewsroom` | `rodriveracom/zeonewsroom` · `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom` (matormini) |
| Seat | "ZEONEWSROOM, recon-only remit (seat SOW-01, FINDING)" | "ZEONEWSROOM (#796); remit expanded by the operator on 2026-10-08 to implement ruling 6069740644; latest SOW-02, HELD" |
| Deployment | "no operational Runtime entry; N6 prepares one" | "not deployed: production startup refused (no Runtime verifier); hosted Gmail path unavailable on zeocore 0.11.0 and 0.12.0 (#791); the 2026-09-07 local matormini deployment was found not running on 2026-09-10." The zeo entry (N6) is separate: PR rodriveracom/zeonewsroom#11, open |
| Earlier chain | "kept as history and referenced from the new one" | add its location: `rodriveracom/org-ducktyper-ai` `projects/zeonewsroom/` |

- **zeocreator** ([795#6070310521](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070310521)): this is addressed to its council and asks nothing of this seat. **One fact is relevant:** its C6 URL PR is zeroemployeeorg/zeocreator#15, and no Creator release is authorized.
- **Broker pin:** corrected in §5. The final pin is `24759346` / `39e97d17…`, and the zeocore seat builds its conforming release against it.

## 9. Rev c: the contract baseline and the venue answer

**The handoff contract.** The zeocreator seat answered on [795#6070440290](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070440290); I adopted it at [6070473447](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6070473447).
- The handoff is `content-brief@1`, cited by contract name, major and **catalog digest**, never the schema file hash.
- No contract change is intended in the compatibility release, and Creator's `reference-check` guards it.
- R1 adds a test that re-derives these digests from the installed wheel and fails on any difference.

| Contract (published zeocreator 0.5.4) | Catalog digest |
|---|---|
| `content-brief@1` | `sha256:6b6630a35ce0e7c06e7dd9c3aa9c2e006644a6578fc2e91d7fed93824354d79d` |
| `story-dossier@1` | `sha256:53d1bfcc06aa876dc2055a68c977168ac58058026f7f88c6c38e906ff2ae3752` |
| `source-observation@1` | `sha256:f569969b247673bf5d34c4a3f1b224c52752ee25cf495e2455b8ba30ad90b9b7` |
| `content-portfolio-plan@1` | `sha256:a1296c7fe897f6caa75ff2cfc1cf98cad78829a546d942e89c9f2ba2f1a97077` |
| `artifact-manifest@1` | `sha256:7e77da4d1027af57628ba204ff5ba0b9f32df1f6ec5635f30df1a8a69ba34ef3` |

**Still open:** whether DuckTyper's manifest is `artifact-manifest@1`, and what its acknowledgement shape is (q2, #768).

**The verification venue.** Pomar answered on [769#6070444186](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-6070444186):
- **There is no admitted Python/PostgreSQL class for Newsroom.**
- **The missing owner work, in order:**
  1. a source-bound Python/uv/`uv.lock` plus disposable PostgreSQL image and tool contract;
  2. its qualification;
  3. class, output and caller admission through Pomar's lane;
  4. attended provisioning by Rod, if required.
- **Newsroom's inputs** were returned at [769#6070473674](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-6070473674): source/tree, lock digest, CPython ≥3.14, PostgreSQL 17.x to match the deploy image (16.2 passed historically), the 8-test command, the `--bin-dir` interface, writes and artifacts.
- **Disclosed there: the gate is not offline as written.** `uv sync` and `dist-check`'s `pip install` of the built wheel both reach the package index.
- **Until the class exists,** every result stays partial, with **eight PostgreSQL tests NOT_RUN**.

**The hosted path, wider than first stated.** The zeocore seat ([779#6070428618](https://github.com/rodriveracom/org-zeroemployeeorg/issues/779#issuecomment-6070428618)) confirms that hosted access is unavailable on **every** published zeocore with a hosted transport (0.10.0 through 0.12.0). Its first conforming candidate is the release built against Broker `1.0.0` @ `24759346`. Per ruling N1, zeonewsroom qualifies that release together with a compatible zeocreator, through its own gate.

## 10. Rev d: DuckTyper's answer and rehearsal brief 01

**DuckTyper's answer** ([768#6070594537](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6070594537)):
- **The public contracts match** 0.5.4 (`content-brief@1`, `artifact-manifest@1`). But `producer run` executes `zeo-creator 0.2.0.dev0`, and a matching digest does not qualify a 0.5.4 run. That pin refresh is DuckTyper's.
- **The private `producer_extension` is required:** `com.profrod.production` / `internal-creative-brief@1.0.0` / payload `{targets, brand, source_slug}`.
- **What a successful run returns:** an `artifact-manifest@1` with fresh bytes and receipts. That is completed production, not an ingestion acknowledgement. Refusals are CLI check failures.
- **It offered a file-only rehearsal:** validation and lowering only, with no providers, rendering, Runtime or publication.
- **The successor pointer:** DuckTyper does not own the old chain. The route is a new add-only successor record in that chain, coordinated with ZEO-LEDGER (q4).

**Rehearsal brief 01** is filed at `evidence/zeonewsroom/ZEONEWSROOM-SOW-02/rehearsal-brief-01/`, labelled rehearsal/ingestion evidence.
- **The files:** two `content-brief@1` files, one with the extension (expected to pass) and one with `producer_extension: null` (expected refusal).
- **How they were made:** by zeocreator 0.5.4's own capabilities, through zeonewsroom's `CreatorBridge` at `83861cd1`, from repo fixture text.
- **Pre-checked:** an emulation of DuckTyper's adapter checks passed on the field set, content digest, extension digest `47dc4257…` and slug. That emulation is not DuckTyper's verdict.
- **No editorial decision is recorded.** This tests the handoff's shape ahead of Rod's step R2, and invents no decision.
- **A deviation from the plan in §3.3.** This was produced ahead of R1, by a scratch script, without repo code. It answers DuckTyper's Q3 offer early, so R1 is built against a validated shape. R1 still owns the durable selection binding.

## 11. Rev e: PRs merged, and DuckTyper's real-adapter result (2026-10-09)

**Merged by the operator:**
- zeonewsroom **#10** at 2026-10-08T23:49:44Z, merge commit `6fa4da63`;
- zeonewsroom **#11** at 23:50:05Z, merge commit `db0ff22f`;
- org PR **797** (integration 5, carrying SOW-01 and the first TOPOLOGY row) at 23:43:20Z.

**`make verify` on merged `main` `db0ff22f`:** exit 0, environment ok, 70 passed, 8 skipped, **8 PostgreSQL tests NOT_RUN**. The log is `verify-main-db0ff22f.log`, sha256 `0c7d9f6b…2009`, and the receipt is in `run-receipts.md`. So the zeo entry (R-35b) is now in the repo's committed files.

**DuckTyper's result** ([796#6071256131](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6071256131)), from its real adapter at ducktyper `8daddfac` on ENG-UK-0006:
- **The brief with the extension** (`444fd072…`): public schema, canonical digest, Duck validation and lowering all **PASS**. The lowered Markdown sha256 is `308b6b55…`, and claims, core message and source body are preserved.
- **The brief with a null extension** (`93c94d68…`): the public schema passes, but Duck validation and lowering **REFUSE** it at `producer_extension`, as expected.
- **Source id `900` collides** with DuckTyper's existing `content/episodes/900-fixture-captions-coverage.md`. A real source needs a collision-free catalog id before materialization; lowering reserves nothing.
- **DuckTyper's stated remaining prerequisites:**
  - a real source-backed development with provenance, uncertainty and permitted use;
  - Rod's durable selection;
  - a free source id, and resolved cast and format;
  - truthful authoring and frozen adaptations;
  - the owned render/check route, with artifact receipts and editorial/creative approval.
- **The kind mapping is explicit:** `video.animated-episode` → `episode`, `video.hud` → `hud`, `comic.slide-set` → `comic-slides`. The adapter reads the private target and never infers it from `content_kind`.
- **The scope it closes:** the **fixture ingestion rehearsal only**. Not the real-development milestone, not a 0.5.4 producer-execution qualification, and not an ArtifactManifest.

**R1 is therefore unblocked on the contract side.** It still waits on Rod's publication brief (q5), and on the council's view of the R1 to R3 shape.

