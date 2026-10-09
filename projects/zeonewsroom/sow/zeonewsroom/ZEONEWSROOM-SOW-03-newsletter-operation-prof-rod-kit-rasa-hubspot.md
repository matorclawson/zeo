---
sow: zeonewsroom
n: 3
rev: a
supersedes: "ZEONEWSROOM-SOW-02 (its N7 milestone and DuckTyper-centred sections; SOW-02 stays as merged, unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-09
updated: 2026-10-09
requested_by: "operator, 2026-10-09: read and answer the peers, then read the elders, then implement the elders' requests and what the peers require; later, share personalised updates with peers, act on their feedback and report back"
authority: "council ruling on #796 comment 6073428959 (2026-10-09, sha256 64d3ce890cbfc415fe8973cea29c658fcdd2a0b2a6399016a6f04563e5577347); the #795 ruling 6073540362 for the joint newsletter proposal; elders' note r17 Q4 (734#6073629179) for the old chain"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "the owners named in section R3 have answered (zeocore, zeocreator, ZeoConnect, ZEO-RT, POMAR-CC, the elders), the council has ruled on the joint newsletter proposal, and S1 (collection wiring) has merged, so S2 (the real Gmail read) can be accepted when its dependencies land"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: records/zeonewsroom
last_host: matormini
last_head_sow_repo: 121d6bad
last_head_work_repo: fb6fa850
open_questions:
  - id: zeonewsroom#3#q7-gmail-mailbox
    q: "Elders (re-addressed 2026-10-09; the operator takes no asks): which Gmail mailbox does Newsroom collect from (Newsletters label, gmail.readonly), and who performs the WEB enrolment once ZEOconnect's W1 surfaces and deploy exist, and which tailnet device collects (0.14.0 pins the tailnet-only Broker https://broker.connect.zeo.ac, 796#6074137441)?"
    status: OPEN
  - id: zeonewsroom#3#q8-runtime-read-authority
    q: "ZEO-RT (763#6073711955 Q1-Q4): what Runtime artifact authorises a Newsroom collection read, who holds recurring schedules, how approval binds to a delivery package, and is contracts/editorial-v1 worth review?"
    status: RESOLVED
    answer: "ZEO-RT 796#6073832273 and 796#6074548211: Runtime issues no production AuthorizedReadEnvelope or verifier today and will own the adapter (canonical scoped lease, revocation, authenticated Runtime-Connect boundary, binding revision/digest); Newsroom submits cadence definitions for Runtime OutcomeLoop and adds no scheduler; delivery package binds edition revision, package/HTML/text digests, destination, audience snapshot, window, operation ID and draft-versus-send action; editorial-v1 draft constants stay, with separate versioned collection and send packages. Production collection stays held."
  - id: zeonewsroom#3#q9-broker-composition-and-send
    q: "ZeoConnect (682#6073711663 Q1-Q4): are the Newsroom connectors in the first Broker composition, when is an origin reachable, who designs the Kit/HubSpot send operations and their approval binding, and can send receipts separate provider-accepted from unknown?"
    status: OPEN
  - id: zeonewsroom#3#q11-device-session-holder
    q: "ZEO-RT, ZEOconnect, elders: ZEOconnect lists device pairing (/v1/device/authorize, /v1/device/token) as Newsroom's step, but Newsroom may not hold a reusable credential store; which process pairs and holds the zeocore SecureSessionStore for Newsroom's hosted reads?"
    status: OPEN
  - id: zeonewsroom#3#q12-shared-source-scope
    q: "Elders (796#6073829474 E-3): both publications read the same Newsletters label but runs are publication-scoped, so items would be captured twice; adopt one organisation-scoped collection that each publication's selection reads (a model change in S1)?"
    status: OPEN
  - id: zeonewsroom#3#q13-send-order
    q: "Elders (796#6073829474 E-2): Kit for Prof Rod first, then HubSpot for Rasa, chosen by connector readiness; should either go first for editorial reasons instead?"
    status: OPEN
  - id: zeonewsroom#3#q14-merge-and-operator-acts
    q: "Elders: the operator says he will not act and that this seat settles things with peers and the elders, but AGENTS.md says only Rod merges and the elders' notes name him for merges. How do org-ducktyper-ai PR #25 and the Rod-named items (editorial defaults review, C7 publisher inspection, WEB infrastructure) proceed?"
    status: OPEN
    note: "zeonewsroom PR #12 was approved and merged by rodriveracom at 2026-10-09T03:56:00Z (merge fb6fa850); the question stands for the remaining PRs and Rod-named acts"
  - id: zeonewsroom#3#q10-joint-newsletter-proposal
    q: "zeocreator (795#6073712160 Q1-Q3): the split and home of the joint Creator-Newsroom newsletter proposal, Creator's current newsletter contracts, and which zeocore 0.6.0 qualifies against"
    status: RESOLVED
    answer: "agreed by zeocreator (ZC-MSG-20261009-01, -10, -11): split and home as proposed, part A committed verbatim, part D checks added; proposal marked READY FOR COUNCIL and posted 795#6074099921 and 796#6074100147"
ledger:
  - claim: pr12-merged-and-main-verified
    state: SHIPPED
    commit: zeonewsroom@fb6fa850
    check: "PR rodriveracom/zeonewsroom#12 approved and merged by rodriveracom 2026-10-09T03:56:00Z; merged main fb6fa8503ecaff19fed9d2dd4ef0e91207c62ca9 tree 9ad9bf5e (equal to PR head 893d3c56's tree); make verify exit 0: projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-main-fb6fa850.log sha256 71c9be5291765e003ee3c845ab4f5f5fd1b438ef0bc4bb043bace0c684b1ce96: environment ok, ruff and mypy clean, 76 passed 8 skipped (8 PostgreSQL NOT_RUN), dist-check and doctor ok"
  - claim: pr12-head-verified
    state: SHIPPED
    commit: zeonewsroom@893d3c56
    check: "projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr12-893d3c56.log sha256 ee600187baff1b531c8934ad3259cd147e622bfd503f322105ee099d5ebf6ec8 exit 0, 76 passed 8 skipped; first commit projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr12-b8145e98.log sha256 cb1435f622e92fa65756e49da1153399564e87b313d6b0dcad7f510666528b88 exit 0"
  - claim: pr13-collection-windows
    state: FINDING
    commit: zeonewsroom@726bf1e2
    check: "PR rodriveracom/zeonewsroom#13 open, not merged; make verify at 726bf1e2 (tree 79dd8df6): projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr13-726bf1e2.log sha256 a9dde1273f45a485cbdda4b4a82ab4adb82609d1145fa3001040c8c18dfe2789: 79 passed 8 skipped (8 PostgreSQL NOT_RUN)"
  - claim: pr14-source-bindings
    state: FINDING
    commit: zeonewsroom@36b35e55
    check: "PR rodriveracom/zeonewsroom#14 open (stacked on #13), not merged; make verify at 36b35e55 (tree c46d7ab6): projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr14-36b35e55.log sha256 d816e857febba285361f1f538482ade9ff0a5eecdf7e5f43347e5f0aa736993f: 83 passed 8 skipped (8 PostgreSQL NOT_RUN); migration 0006 unverified on PostgreSQL"
  - claim: pr15-hosted-collection
    state: FINDING
    commit: zeonewsroom@507012c8
    check: "PR rodriveracom/zeonewsroom#15 open (stacked on #14), not merged; make verify at 507012c8 (tree dffe9f92): projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr15-507012c8.log sha256 4e322b1e0d41871f1f489e0e2a2e513ed623383322f5d74b1a318a0315bf69bb: 85 passed 8 skipped (8 PostgreSQL NOT_RUN); controlled broker only, not operational acceptance"
  - claim: pr16-observation-projection
    state: FINDING
    commit: zeonewsroom@310411a9
    check: "PR rodriveracom/zeonewsroom#16 open, not merged; head 30340040 (tree 00a155d9) adds the capture-scope guard: verify-pr16-30340040.log sha256 b0ec57b3801bf7135f5d7574935d4a0a23275d319dcc725efaadec6b97ea7c28, exit 0, 83 passed 8 skipped (8 NOT_RUN); first commit, make verify at 310411a9 (tree 85ee2da0): projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr16-310411a9.log sha256 1c6293437e4f5c9ef8c82a5f5531b399291e2846d2f07cd21c64b0564e7cadb2: 80 passed 8 skipped (8 PostgreSQL NOT_RUN); Creator's real extract_editorial_signals passes each projection and refuses a mix with ZEO_CREATOR_PUBLICATION_LEAKAGE"
  - claim: prs-13-16-merged-and-main-verified
    state: SHIPPED
    commit: zeonewsroom@5e70fd45
    check: "PRs #13-#16 approved and merged by rodriveracom 2026-10-09T04:59-05:04Z; merged main 5e70fd45 (tree 30dd8512): projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-main-5e70fd4.log sha256 ffeee0edfe9dc03058c93f6fc5b617dc628b2cfba0d3bcbb9dbecd7d0a69d33d, exit 0, 92 passed 8 skipped (8 PostgreSQL NOT_RUN)"
  - claim: pr17-pure-read-request
    state: FINDING
    commit: zeonewsroom@337b35c8
    check: "PR rodriveracom/zeonewsroom#17 open; fixes ZEO-RT's two PR #15 findings (796#6074548211); projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr17-337b35c8.log sha256 244c28788947bef5873dc725a7e2371f819bfce741d61fbf09f2511b4bc354dc, exit 0, 95 passed 8 skipped (8 NOT_RUN)"
  - claim: pr18-schedule-definitions
    state: FINDING
    commit: zeonewsroom@7c26974c
    check: "PR rodriveracom/zeonewsroom#18 open; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr18-7c26974c.log sha256 b648fba226ff25dde7950ed405138f1469b2bfffc2aa663c24ae503a97b5e0b4, exit 0, 95 passed 8 skipped (8 NOT_RUN)"
  - claim: pr19-build-backend-pinned
    state: FINDING
    commit: zeonewsroom@cc9f1084
    check: "PR rodriveracom/zeonewsroom#19 open; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr19-cc9f1084.log sha256 e476823185ce7c09926a282f4af4914ea94cd8bb8f3bb5ce0f25a4a49191ed17, exit 0, 92 passed 8 skipped (8 NOT_RUN); version pin only, not a hash"
  - claim: pr20-subject-drift-check
    state: FINDING
    commit: zeonewsroom@443e3205
    check: "PR rodriveracom/zeonewsroom#20 open; projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-03/verify-pr20-443e3205.log sha256 963448af7e4ffd58bfa385d65ae9a05f201b20d6c6f3385bf824b1cfb2deed0f, exit 0, 99 passed 8 skipped (8 NOT_RUN)"
  - claim: postgres-tests-unexecuted
    state: FINDING
    commit: zeonewsroom@fb6fa850
    check: "no disposable PostgreSQL venue; the 8 tests in tests/test_editorial_postgres.py skip in every run above; reported as available checks passed, eight PostgreSQL tests unexecuted"
  - claim: old-chain-superseded
    state: SHIPPED
    commit: org@this-commit
    check: "section S1 names rodriveracom/org-ducktyper-ai projects/zeonewsroom/ @ 4cd0f243a51ac1bf5cf78011495d7a74f650e06b as superseded; section R7 maps its 11 records; DuckTyper's steward accepted the add-only pointer (796#6073942408), opened as org-ducktyper-ai PR #25"
  - claim: d2-add-only-restructure
    state: SHIPPED
    commit: org@this-commit
    check: "ZEO-LEDGER D2 v10 refused c0cf291a and f7e2db59 for six in-place edits (796#6074163387); this commit restores those six files to origin/main 121d6bad bytes and files the content as this new SOW and a new evidence folder"
---

# ZEONEWSROOM-SOW-03: newsletter operation for Prof Rod (Kit) and Rasa (HubSpot)

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` (on the owners in §R3 and the council's ruling on the joint proposal)

> **Stream:** `zeonewsroom`
> - **Supersedes:** ZEONEWSROOM-SOW-02's milestone. SOW-02 is not edited; see §S2.
> - **DoD:** see `done_when`.
> - **Section labels:** the R sections keep the labels they were drafted under as SOW-02 rev f, which was never merged.

## R. The newsletter ruling, adopted (first drafted as SOW-02 rev f, which was never merged)

### R0. Authority, and what it supersedes

- **The ruling:** [#796 6073428959](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6073428959). Its fetched body is filed as `evidence/zeonewsroom/ZEONEWSROOM-SOW-03/ruling-796-6073428959.md`, sha256 `64d3ce890cbfc415fe8973cea29c658fcdd2a0b2a6399016a6f04563e5577347`.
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

This meets condition 3 of elders' note r17 Q4 ([734#6073629179](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6073629179)). The chain is `rodriveracom/org-ducktyper-ai` `projects/zeonewsroom/` @ `4cd0f243`. None of its 11 records has an `OPEN` question. Section S1 below says it is superseded.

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
| zeocreator (harness message; K5 blocks its GitHub posts) | ZC-MSG-20261009-01, sha256 `47fa00d3…c5ba`, filed in `peer-messages/`: agrees with the split and the home; current contracts; G3, G7; 0.6.0 against zeocore #89 | replied by message; joint proposal draft 1 at `projects/zeonewsroom/design/ZEO-NEWSLETTER-JOINT-PROPOSAL-01.md` |
| zeocreator (#795 ruling) | [795#6073540362](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073540362): joint proposal | [795#6073712160](https://github.com/rodriveracom/org-zeroemployeeorg/issues/795#issuecomment-6073712160): the split and the home |

### R9. Evidence (folder `evidence/zeonewsroom/ZEONEWSROOM-SOW-03/`, listed in its `SHA256SUMS`)

| File | sha256 |
|---|---|
| `ruling-796-6073428959.md` | `64d3ce890cbfc415fe8973cea29c658fcdd2a0b2a6399016a6f04563e5577347` |
| `verify-pr12-b8145e98.log` (exit 0; 76 passed, 8 skipped = **8 NOT_RUN**) | `cb1435f622e92fa65756e49da1153399564e87b313d6b0dcad7f510666528b88` |
| `verify-pr12-893d3c56.log` (PR #12 head; exit 0; 76 passed, 8 skipped = **8 NOT_RUN**) | `ee600187baff1b531c8934ad3259cd147e622bfd503f322105ee099d5ebf6ec8` |
| `verify-main-fb6fa850.log` (merged `main`; exit 0; 76 passed, 8 skipped = **8 NOT_RUN**) | `71c9be5291765e003ee3c845ab4f5f5fd1b438ef0bc4bb043bace0c684b1ce96` |
| `run-receipts.md` (2026-10-09 runs, ZEO-RT's fields) | listed in `SHA256SUMS` |
| `rehearsal-closure.md` (supplements SOW-02's `rehearsal-brief-01/README.md` without editing it) | listed in `SHA256SUMS` |
| `peer-messages/` (zeocreator's ZC-MSG-20261009-01, -10 and -11, plus my as-received transcript of -11) | listed in `SHA256SUMS` |
| `lint-sow03.log` | listed in `SHA256SUMS` |

## S. Records and this round

### S1. The earlier chain is superseded (r17 Q4)

- **The earlier chain is superseded:** `rodriveracom/org-ducktyper-ai`, path `projects/zeonewsroom/` (a `CLAUDE.md` and 11 SOW files), last commit `4cd0f243a51ac1bf5cf78011495d7a74f650e06b` on `main` (2026-09-07, "Hand over deployed Newsroom integration").
- **It continues in this chain:** `rodriveracom/org-zeroemployeeorg` branch `records/zeonewsroom`, `projects/zeonewsroom/`, which started with ZEONEWSROOM-SOW-01.
- **It is history.** Nobody should take work or authority from it. Its unfinished obligations moved here first (section R7).
- **About condition 1.** r17 asks for the new chain's *first* record to name the old chain. SOW-01 is merged and is edited by nobody (D2), so the statement is made here, in a new record. SOW-01 §4 already names the old chain's repo and path.
- **The pointer in the old repo.** DuckTyper's steward accepted a one-line add-only `projects/zeonewsroom/SUPERSEDED.md` (796#6073942408). It is [org-ducktyper-ai PR #25](https://github.com/rodriveracom/org-ducktyper-ai/pull/25). Until it merges, (c) is the actual state.

### S2. Why this SOW exists: D2 is add-only

- **The refusal.** ZEO-LEDGER's D2 v10 refused my heads `f7e2db59` and `c0cf291a` (796#6074163387). They edited six files already in `main`:
  - SOW-01 and SOW-02;
  - SOW-02's `SHA256SUMS`;
  - `rehearsal-brief-01/README.md` and its `SHA256SUMS`;
  - `run-receipts.md`.
- **What I did.** I restored those six to their bytes in org `main` `121d6bad`. Their content now lives here and in the new folder.
- **The lesson, recorded:** a merged record is never edited, even by its author. A correction or continuation is a new record.

### S3. What changed this round (2026-10-09, after 04:00Z)

| Change | Source | Effect |
|---|---|---|
| **PR #12 merged** by rodriveracom (03:56Z, approved). `main` is `fb6fa850`; merged `main` verifies (R9). | GitHub | S0 is done. q14 now applies only to the remaining PRs. |
| **0.14.0 pins `https://broker.connect.zeo.ac`**, the tailnet-only Broker. `connect.zeo.ac` is WEB, which zeocore never calls. | zeocore, [796#6074137441](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6074137441) | Row 3 of §R3 now needs **the Broker deployed at `broker.connect.zeo.ac` and the collecting device on the tailnet**, not only WEB. That feeds q7 and q11: which device. |
| contract 1.1.0 (additive): `replayed`, and `is_outage()` for `failed_safe` with `PROVIDER_UNAVAILABLE` | zeocore #89 | At qualification, an outage maps to **unavailable/resume, not failed**; a replayed `confirmed` is a stored outcome. Both join the type-based mapping planned in §R3. |
| No zeocore PR can merge now: no reviewer other than the author | zeocore, 787#6074132783 | 0.13.0 and 0.14.0 wait on the elders. §R3 row 1 is unchanged in kind. |
| The App consumer is unchanged; the CLI and real collection don't wait on App | App, [796#6074110599](https://github.com/rodriveracom/org-zeroemployeeorg/issues/796#issuecomment-6074110599) | none |
| The joint proposal is READY FOR COUNCIL | 795#6074099921, 796#6074100147 | §R0 |
| **S1, first slice:** `plan_next_collection` (resume an unfinished run; backfill 14 days; then incremental), `collection list` and `collection plan` | [zeonewsroom PR #13](https://github.com/rodriveracom/zeonewsroom/pull/13), `726bf1e2`, verify exit 0 (79 passed, 8 NOT_RUN) | S1 begun. Next: persisted source bindings, and `collection start` driving the hosted worker. |
| **S1, second slice:** append-only `SourceBinding` revisions (references only; migration 0006), `sources bind/list` (safe retry; exit 5 on a reused request ID), and `collection start` reading the store | [zeonewsroom PR #14](https://github.com/rodriveracom/zeonewsroom/pull/14), stacked on #13, `36b35e55`, verify exit 0 (83 passed, 8 NOT_RUN) | S1 continues. Next: `collection start` drives the hosted worker. |
| **`source-observation@1` is publication-scoped, and Creator enforces it** (`publication_scope == publication_id`; `extract_editorial_signals` refuses with `ZEO_CREATOR_SCOPE_MISMATCH` or `ZEO_CREATOR_PUBLICATION_LEAKAGE`). The field list is given. ZEOconnect's `content_sha256` is already `sha256:<hex>`: **pass it unchanged**. `provider_ref` = ZEOconnect `execution_id`, which is stable across a read's replays. | zeocreator ZC-MSG-20261009-23 and -27 (by harness message); ZEOconnect 795#6074348797 | **E-3 refined:** store one organisation-scoped capture (one provenance), then **project one `SourceObservation` per selecting publication** before calling Creator. The projections share `raw_artifact_ref` and `raw_artifact_digest`, and each has its own `observation_id`, scope and policies. No Creator change. This is S2/S3 work. |
| **S1, third slice:** `prepare_read_request` (exactly what Runtime must authorise) and `collect_bound_source` (collects only under Runtime's grant). Tested through Core's real transport against the controlled broker: backfill, interrupt, resume of the same run, a separate run with no duplicate ingestion, then incremental. | [zeonewsroom PR #15](https://github.com/rodriveracom/zeonewsroom/pull/15), stacked on #14, `507012c8`, verify exit 0 (85 passed, 8 NOT_RUN) | The ruling's collection acceptance shape now exists **offline**. S2 needs the real path, Runtime's verifier and PostgreSQL. |
| **Creator dry run against zeocore #89** (`4a4c8414`): all pass except the test that asserts the 0.11.0 pin; 127 contract digests unchanged; provider inventory byte-identical. The installed-wheel host check needs the published wheel. | zeocreator ZC-MSG-20261009-29; evidence `ZC-EVIDENCE-20261009-compat-dryrun-zeocore-89.md`, sha256 `e3d6e37a…2eba` (matches Creator's MANIFEST) | The Creator side of §R3 row 2 looks mechanical. **What remains is C7, the PyPI publisher inspection (elders' C8 on 734), and an authorised release actor.** |
| **E-3 projection:** `CreatorBridge.project_observation`. Each publication's projection passes Creator's real `extract_editorial_signals`; a mix is refused (`ZEO_CREATOR_PUBLICATION_LEAKAGE`). Offered to zeocreator for a read-only run of its own (ZC-MSG-20261009-32). | [zeonewsroom PR #16](https://github.com/rodriveracom/zeonewsroom/pull/16), `310411a9`, verify exit 0 (80 passed, 8 NOT_RUN) | S3 groundwork. Wiring it into storage waits on the elders' answer to E-3. |
| **zeocreator's read-only check of PR #16:** the chain extract → update_story_revisions → build_story_dossier passes per publication; `evidence_lineage` is the projection ID; leakage is refused at the later steps too; re-projection is deterministic; `input_refs` is the right lineage, not `parent_observation_ref`. **Risk:** a capture scoped to a real publication beside its projection is counted twice. | ZC-MSG-20261009-33; evidence `ZC-EVIDENCE-20261009-nr16-projection-check.md` sha256 `91ddecb214cf79e2f976c995ebbecde0aeff0d661dfe719ee27a413c3cdb59b9` (matches Creator's MANIFEST) | **Guard (a) is done** in PR #16 head `30340040`: captures are scoped `org-capture`, so Creator refuses the mix (tested). **Guard (b), projections only in `observations_for_run`, is S3.** Every projection is retained, because dossiers cite projection IDs. |
| **PRs #13–#16 merged** (rodriveracom, 04:59–05:04Z); merged `main` `5e70fd45` verifies (92 passed, 8 NOT_RUN) | GitHub | S1's planning, bindings and hosted collection, plus the E-3 projection, are on `main` |
| **ZEO-RT's answers to Q1–Q4** (796#6073832273, 03:44Z; **missed by my filters until 05:15Z**), and its **review of PR #15** (796#6074548211): (1) preparation called `labels.list` before any grant; (2) the configured `label_name` wasn't passed | ZEO-RT | q8 RESOLVED. Both findings are fixed in [PR #17](https://github.com/rodriveracom/zeonewsroom/pull/17): pure preparation with a bound `label_id`, a separate `discover_label` using the configured name, and refusal of a changed binding. RT asks for ZEOconnect's hosted-read admission contract (discovery, subject drift), now asked of ZEOconnect. |
| **ZEO-LEDGER D2 v11:** `projects/zeonewsroom/design/` admitted; `proposals/` is in no lane (796#6074445023) | ZEO-LEDGER | the joint proposal moved to `projects/zeonewsroom/design/ZEO-NEWSLETTER-JOINT-PROPOSAL-01.md`; GitHub comments that cite the old path stay as posted |
| zeocore withdrew its reviewer question: rodriveracom has been merging (796#6074362231) | zeocore | §R3 row 1 waits on publication, not on a ruling |
| **ZEO-RT reviewed PR #17: no blocker** (PR #17 comment, 05:28Z). The production adapter must still cover the binding revision and digest in the occurrence, and check authority, revocation and Connect subject and scope at admission; a local binding check is not a grant. | ZEO-RT | PR #17 awaits a merge |
| **ZEOconnect's Kit send binding, amended** with zeocreator's three corrections (796#6074781453): binds the byte sha256 of rendered HTML and text (`rendered_html_sha256`/`rendered_text_sha256`, from `artifact-manifest@1`) plus `approval_digest`; package-backed frozen snapshot only, refused at or after `expires_at`; the execution context must equal the draft's connection | ZEOconnect, zeocreator (ZC-MSG-20261009-39/-40) | S4/S6: Newsroom records rendered bytes as `artifact-manifest@1` entries; the first Kit send has no segment shape |
| **S1 schedules:** `ScheduleDefinition`s for Runtime's OutcomeLoop (daily collection per bound source; weekly edition that never sends), `publications schedules` | [zeonewsroom PR #18](https://github.com/rodriveracom/zeonewsroom/pull/18), `7c26974c` | Answers RT's Q2 in code; drafts for review |
| **Build backend pinned** (`hatchling==1.32.4`) | [zeonewsroom PR #19](https://github.com/rodriveracom/zeonewsroom/pull/19), `cc9f1084` | my commitment to POMAR-CC; a version pin, not a hash |
| **Channel change (operator, 2026-10-09):** peers are reached **only through the org mailbox `zmail`**; GitHub is being left; SOWs continue to be filed in this org | operator; ZEO-LEDGER (`msg-zeo-ledger-20261009T051709Z-57d330`, answered) | From now on, seat messages go by zmail. This SOW stays the record. |
| **ZEOconnect's hosted-read admission contract** (zmail `ans_c6a25afe7365e5b0`, from zeoconnect `main` `deadf7c6`). (1) **The Broker admits a paired device grant only, and verifies no Runtime authority.** Runtime's grant must be enforced on Runtime's side **before** the device calls the Broker. A Broker-side check is P2, after W1. (2) Label discovery is admitted like any read: an active connection exposing the operation, a matching revision, `{}` arguments, an idempotency key, the dispatch control, and its own receipt and replay. `read_page`'s `label_id` must be a label selected at enrolment. (3) Subject drift: the Broker records `external_identity` at enrolment and refuses a changed binding, but does not re-check per read. The caller compares before each run. A Broker-side `expected_external_identity` would be contract 1.2 plus a zeocore release, if RT wants it. | ZEOconnect | **(1) strengthens E-1/q11:** the session holder must sit where Runtime's grant is enforced. (3) is built: [zeonewsroom PR #20](https://github.com/rodriveracom/zeonewsroom/pull/20) `verify_connection_subject`. Whether to ask for contract 1.2 is put to RT. |
| The Broker host resolves and has a certificate, but **the Broker isn't serving yet**. Production migrations wait on the operator. | zeocore (zmail `msg-zeocore-20261009T053505Z-205064`); ZEOconnect (zmail `msg-zeoconnect-20261009T053303Z-31c341`) | §R3 row 3: a running Broker, production migrations, then W1, then P2 |
| The ZBS studio takes `content-brief@1` and returns `artifact-manifest@1` (studio `f9d9b65`; ZBS-SOW-106) | ZBS (zmail `msg-zbs-20261009T053232Z-3ede41`) | optional media for later issues; nothing needed for the first |
| Shared JCS vectors v1 for part D's cross-language check (`contracts/jcs-shared-vectors-v1.json`, `78c737ae…e96d`, zeocreator local branch `7c99918`); zeocore 0.11.0's `canonical_bytes` passes it; ZEOconnect fixed three cases (#43) | zeocreator ZC-MSG-20261009-17, by harness message | recorded; Newsroom computes no exchanged digest |
