# Design inputs and connected-contract discovery

Discovery date: 2026-09-18. This is an engineering evidence index, not a new governance document or organizational-seat ruling. Read-only discovery inspected the actual documents below. The shared commission is Rod's current conversation instruction; no separately versioned shared commission brief was located. Its canonical document/URL and the cross-session handoff mechanism remain to be supplied or established with the owners.

## Exact design sources

The organizational corpus was inspected at `13040dd82a3470dbf0d2c547b92521c2f444509a` in `/Users/rodbot/code/zeroemployeeorg/org`. Paths in this table are relative to that repository. Commits identify the last change to the inspected file, not an inferred current ruling.

| Input | Path / record | Last-changing commit | Git blob |
| --- | --- | --- | --- |
| Shift-model briefing, message `msg_4e4384aa-ba49-40f4-a0cd-c7f83fe0a8b8` | `projects/zero-employee/evidence/unified-experience-2026-09-08/ZEO-APP-briefing-shift-model-2026-09-08.md` | `69f9196ca50499495a7c84809b6c366690320f16` | `70a17239404bc2cdcef51f50c2904fe82a4d0a67` |
| Console-mock v4 review, September 9 | `projects/zero-employee/evidence/unified-operator-2026-09-09/elders.json`, comment `5594628958` | `b3ae34ca147ef264de7478b30afee43408977fff` | `33f859b2675d0fc370b839600e5a220b11637b93` |
| September 9 design-ruling draft | `projects/zero-employee/evidence/operator-composition-2026-09-09/operator-and-elders.json`, comment `5594320410` | `98ba48f23811ddb40a1beb427fc3141e64eac1e2` | `30cf90c380eec26704e9149fa8badbdeaf6acf81` |
| Disposition clarifying that draft's authority | `projects/zero-employee/briefs/ZEO-APP-OPERATOR-CONSOLE-DESIGN-BRIEF-2026-09-09-Rev-1.md` | `98ba48f23811ddb40a1beb427fc3141e64eac1e2` | `dbb613afcdc3284c3cfed4095d65cb75fc6a1d47` |

Original review records: [console-mock review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5594628958), [ruling draft](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5594320410), [Operator's negative visual verdict](https://github.com/rodriveracom/org-zeroemployeeorg/issues/614#issuecomment-5594254644). These references were read through the preserved local JSON, not assumed from a conversation summary.

The September 9 text is explicitly a reviewer-authored draft **for the Operator to issue**, even though its body contains `FROM: Operator`. The disposition explicitly warns against treating it as a newly signed Operator ruling. Mechanics acceptance and Rod's rejected visual verdict are separate facts.

Native repository inputs, read in full:

| File | Last-changing source commit | Git blob |
| --- | --- | --- |
| `app/Operator/Operator-Design-System-2026-09-09-Rev-3.md` | `5a77eccb29c6fb9b1b4835e207a48044d6947bc6` | `ae9676571ccb315fa903de77c7367c2f51e85ca5` |
| `app/DesignStudies/OperatorConsole/Operator-Design-System-2026-09-09-Rev-1.md` | `4437dfbf36d0eb12a8e199d81c403d927080eab6` | `0385a444a943703f3b587100108d57ce885d874e` |

Native Rev2 was also read to confirm the supersession chain. Rev3 explicitly supersedes Rev2, which supersedes native Rev1. The older console study is contextual inspection reference; Today governs the current application hierarchy. The shift-model briefing is binding product direction, while the mock critique applies that direction to the rejected console-first composition. Rod's current commission governs this new implementation and its ownership boundaries.

## Consequences for this slice

- Today is the current shift's runtime-proposed attention plan against the human calendar: ordered decisions with recommendation, consequence and duration. It is not an inbox, generic task list or machine-activity calendar.
- Zeo proposes scheduling; Rod ratifies or corrects. The proposal opens as the prepared editorial artifact at its turn. Search, summon, history and deliberate inspection remain available.
- Existing navigation is organization identity/scope, Today, Meetings and History. The console belongs beneath Details, not in a new primary destination. This slice does not imply five editorial sections.
- Swift owns native presentation: opaque readable paper, selection and editing, native controls and SF Symbols, adaptive layout, keyboard focus and reduction settings. Runtime supplies semantic identity and permitted actions.
- Rev3 keeps old plan snapshots from resurrecting resolved or changed work. History restores the same work/receipt. An effect receipt is not outcome acceptance; the current commission specifically removes the review from Today after the durable Runtime decision while keeping operation progress retrievable.
- Rev3 does not promise an invented tomorrow-at-nine shutdown, fake actor progress or simulated outcomes as real. Fixtures are rendering evidence only.
- Compilation, native execution, real-window inspection and Rod's perceptual acceptance remain distinct claims.

## Current backend workspace discovery

The active Newsroom worktree is `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom-connected-20260918`, inspected at HEAD `cb06346336b06bf3de155f574bc7f013d1d8df40`. The new `src/zeo_newsroom/editorial_contract.py`, `editorial_api.py`, `editorial_store.py`, `editorial_auth.py`, `editorial_mock.py`, `kit_handoff.py` and migration `0005_editorial_exchange.py` were untracked work owned by the other active session when inspected. No files there were changed. The sibling connector worktree is `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-connected-20260918`.

The observed contract calls itself **Editorial exchange 1.0** and explicitly describes a **proposed Runtime seam**. It must not be reported as a frozen, agreed or deployed cross-service interface merely because source exists.

- Scoped REST root: `/v1/organizations/{organization_id}/publications/{publication_id}/editorial`.
- Read routes: `snapshot`, `changes`, `items/{item_id}`, `revisions/{revision_id}`, `operations/{operation_ref}`. Expired change cursors return 410 with snapshot recovery.
- Revision save: POST `items/{item_id}/revisions` with `request_id`, `expected_base_revision_id`, `content`. Acknowledgement is immutable `Revision`; stale base is 409 `REVISION_CONFLICT`.
- `ActionRequest` binds contract version, request ID, work reference, scope, item ID, revision ID/digest, `create_provider_draft`, and a Kit destination containing connection ID, audience reference and configuration digest. Its stable intent key omits the retry request ID and binds the exact effect content/destination.
- There is deliberately no Newsroom action-admission endpoint. `RuntimeReader` is an injected protocol resolving durable decisions and receipts. Missing runtime composition returns 503 `RUNTIME_SEAM_UNAVAILABLE`.
- POST `runtime-decisions` takes only a decision reference, resolves it through Runtime and requires `editorial.runtime_sync`; it does not accept a client-authored decision ledger. Read/write permissions are separately checked at the service.
- Receipts distinguish pending, unknown, created and failed draft states, verified link, observation reference and linked attention. `publication_authorization` remains `not_authorized`; `observed_delivery` remains `not_observed`.

No agreed Runtime adapter, immutable contract tag/commit, shared fixture release, cross-session handoff channel or real connected acceptance receipt was found by this discovery. Those are precise coordination gaps, not evidence that the active owners have no implementation. The draft PR text `/tmp/zeonewsroom-newsletter-pr.md` links [connector PR 6](https://github.com/rodriveracom/zeoconnect/pull/6), but is a mutable local lead rather than a shared contract. Legacy Creator contracts under `/Users/rodbot/code/profrodai/zeocreator` are not substituted for the current exchange.

## Required build venue and local CLT restriction

Source `CONTRIBUTING.md`, last changed at `8d22c36d536edb558ce3fadc7fbc5ed76c4583bb`, explicitly states: “Native app builds, tests, signed-window probes, service tests, and runtime candidate execution require the approved venue.” It explicitly permits host `make format` because it only parses/formats. `make verify` and focused test commands belong in the isolated worker. This restriction was read from the canonical extraction-source worktree, not inferred from a missing toolchain.

The corpus project instructions `projects/zero-employee/CLAUDE.md` (last change `ad4ef887acba045edca3aed41a9f02b888f1605e`) import `claude-md/CLAUDE.md` and name the verification gate. `ruling/RULING-435-destructive-host-commands-in-tests.md` specifically prohibits destructive host tests and held host test execution pending isolation review; it does not by itself say every compiler invocation is destructive. The broader native-build venue requirement comes directly from CONTRIBUTING.

`docs/migration/go-only-native-qualification-route-review-20260911-rev2.md` documents the independent hosted mechanical route: GitHub-hosted macos-15, arm64, image `20260907.0337.1`, developer directory `/Applications/Xcode_26.3.app/Contents/Developer`, Xcode 26.3 build `17C529`, SDK 26.2. A different hosted image refuses admission; the moving runner label does not guarantee the old image. It explicitly separates hosted compilation/tests from graphical, custody, signing and receiving-machine acceptance. `docs/migration/operator-native-workflow-validation-20260912-v1.md` records prior zero-job workflow failures and an unexecuted correction, not a successful native run.

Therefore local Command Line Tools compilation is not an authorized substitute for the required native venue. Local Xcode 27's unaccepted license and absence of the pinned qualified venue must remain named capability gaps; do not accept a license, silently relax toolchain pins, or turn a local compile into acceptance. Source review, data validation, syntax-only script checks and extraction documentation can continue without claiming native build/test completion.

Operator clarification (2026-09-18): neither shared commission brief nor agreed cross-service contract is confirmed to exist. These are pending owner artifacts, not presumed missing files. Runtime worktree `/Users/rodbot/code/zeroemployeeorg/zero-employee-architect-reliability-20260916` is a reliability/native-qualification commission; read-only inspection at `51304c490303caa4c454036cd7a2152a651c99ad` found no editorial agreement. Its worktree was clean and unchanged.

2026-09-19 update: the Operator supplied the confirmed shared brief and immutable content package. Current content/editing implementation and remaining Runtime boundaries are recorded in [the development handoff](newsroom-development-handoff-20260919.md) and [development evidence](evidence/newsroom-content-development-20260919.md). Earlier provisional discovery describes the prior checkpoint; it is not the current content contract.
