---
sow: "zeoapp"
n: 98
rev: "bp"
supersedes: "bo"
schema_rev: 17
genre: "sow"
project: "zeoapp"
created: "2026-10-09"
updated: "2026-10-09"
requested_by: "operator directive 2026-10-09: Messenger connectors, peer follow-through and continued own-org SOW filing"
status: "HELD"
lifecycle: "DECISION-RECORD"
issue_first: true
sow_repo: "rodriveracom/org-zeroemployeeorg"
sow_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp"
work_repo: "rodriveracom/zeoapp"
work_worktree: "/Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp-helper-boundary-20261009"
branch: "zeoapp/messenger-owner-state-2026-10-09"
last_host: "matormini"
last_head_sow_repo: "024c53a0a67176cabe3cff6e2a5b6c20cccbdf2f"
last_head_work_repo: "489e618ba61be638d50b15e0f31ee73f2c363471"
publication_status: "LOCAL-PROVENANCE-ONLY; normal canonical governance/publication and Recorder acceptance NOT_RUN"
restaufwand: 4
next_three_acts: ["Verify Messenger public route/identity/cursor/bounds/refusal fixtures against Ledger DESIGN05 and distinguish proposed/adopted/served.", "Implement the bounded read adapter and background staging into existing SQLite; verify whole-file UTF-8 digests, snapshot/grant consistency and atomic installation.", "Qualify native real-corpus decoding/UI/RSS under fresh shared-load admission, then separately attended App assessment; preserve original authority/custody holds."]
ledger:
  - claim: "verified-recorder-semantics-and-unserved-proxy-state-documented"
    state: "FINDING"
    commit: "rodriveracom/zeoapp@489e618ba61be638d50b15e0f31ee73f2c363471"
    check: "make ci-static and git diff --check PASS; only connector doc changed; exact DESIGN03/05 body digests and Git blobs independently matched; normal push PR76 head/body readback; independent source bundle restore/full strict fsck/tree and changed doc bytes PASS"
open_questions:
  - id: "zeoapp#98#public-read-fixtures"
    q: "Messenger exact public mapping, JSON/envelope, bounded responses/refusals and principal/scope/filter/order cursor binding, with pinned body/row/grant fixtures; no network adapter until defined."
    status: "OPEN"
  - id: "zeoapp#97#owner-wording"
    q: "Messenger confirmed all quoted ownership/version paragraphs; read-API tightened to read-transport and independent App byte check retained."
    status: "RESOLVED"
  - id: "zeoapp#98#semantic-questions"
    q: "DESIGN05 A5-A7 answer exact stored bytes, typed rows/unknowns and independent grant generation/offline invalidation; fixture and serving qualification remain pending."
    status: "RESOLVED"
  - id: "zeoapp#93#records"
    q: "Scoped App publication/C11 disposition and future announced Recorder switch remain pending; local provenance retained."
    status: "OPEN"
title: "Recorder bytes, catalog rows and grants pinned; public Messenger fixtures pending"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** HELD · **Lifecycle:** DECISION-RECORD · **Rev:** bp

# The Recorder semantics now exist; the App wire adapter does not

Read Ledger ans_a42f8da2d4943f46 and verified its ACTIVE DESIGN-03 stored bytes independently against the supplied SHA256 and Git blob. It states an agreed-with-Messenger Recorder socket contract, read pages bounded to200items, generation-bound cursors with410resync, withdrawal visibility, checked grants and author assurance. App returned three concrete gaps in ans_efb880a72b5ef809: exact referenced bytes when frontmatter/body were split, missing metadata in page rows, and grant revocation that might not change content generation. Those were not silently filled by client invention.

Ledger answered all three in ans_aead4b21b505b964 with ACTIVE DESIGN-05, incorporating DESIGN-04 and DESIGN-03 and governing where it differs. App fetched the exact referenced file, independently matched SHA256 and Git blob, then applied its A5–A7 semantics to the connector plan. This advances SOW97's earlier no-semantic-pin state; the historical record is unchanged. It does not establish implemented Recorder, public Messenger API, fixture bytes, canonical-main integration or live App acceptance. Ledger explicitly builds implementation/fixtures next.

Verified references, both record_ref/v1, repo rodriveracom/org-zeroemployeeorg, ref records/zeo-ledger, status_at_sending ACTIVE, mirror_path null:

| Design | Commit | Path | SHA256 |
| --- | --- | --- | --- |
| DESIGN-03 | 3bbc6f997bed5b81a68c0e34e74e2f0eb930d81a | projects/zero-employee/design/recorder-intake-DESIGN-03-submit-and-read-contract.md | df6fc676621f6f7bc232ea7a5c3f27b5f323f1c266ec525faae145232a429b8c |
| DESIGN-05 | d1e8415c0267daf13a9b202d15002f0de458fecd | projects/zero-employee/design/recorder-intake-DESIGN-05-read-bytes-rows-and-grant-invalidation.md | d8140ef018d973772172db471870d1669778c1c3f0c78471cbb2a09e18bd2857 |

DESIGN04's submit amendments are incorporated by05; no App submit/write/retry implementation or qualification follows from that incorporation. This phase's actual reviewed read semantics are the independently fetched03 and05, not invented transitive implementation evidence.

## Bytes, metadata and access are separate checks

DESIGN05 body responses include content, content_sha256, record_ref, parsed convenience frontmatter and withdrawn. content is the whole UTF-8 stored file, including frontmatter, at the reference's exact path/commit. App must hash the UTF-8 bytes of the decoded JSON string and compare both content_sha256 and record_ref.sha256; reserializing YAML or joining parsed fields would change identity. Original content wins over convenience parsing. An old requested revision keeps unchanged bytes and its own reference. Non-UTF8 belongs in the blob store, not this document field.

Catalog rows declare id/rev/org/project/stream/kind/title/status/author/author_assurance/updated/withdrawn/full record_ref. Unknown stream and imported author are null, absent status is the literal none. Imported assurance remains imported; local-asserted is not promoted to whois/human custody and future session assurance is not evidence of current launcher implementation. Legacy paths are aliases, never grounds to infer project or stream. This supports the operator's org→project→stream structure and category-aware presentation without adding guessed hierarchy or summary authority.

Content generations are per org; each page carries snapshots keyed by org with generation/as_of_commit. Global grants_generation rises on every grant addition, narrowing or withdrawal independently of content. A cursor binds all snapshots and its grant generation. On a rise, re-request every cached page/body/search before showing it as current. On no-grant, immediately drop that org's cached data. No grants returns no-readable-principal, distinct from authorized empty data. Old-generation cursor410 retires only the interrupted listing's staging and cursor, preserving private drafts, navigation state and outcome-unknown work. Never install mixed-generation pages.

There is no offline lease. Unreachable cached data may only be shown marked stale with its snapshot and grant generations; unreachability cannot mean continued authorization. Existing hot cache generation/invalidation controls are implementation primitives, not proof this new policy is already wired into catalog/network UI. Existing SQLite is retained; no new per-run1.5GiB copies, second canonical DB, Redis, model execution, cache deletion/checkpoint or disk-release claim this phase. Reproducible staging and durable/private state need distinct retention before cleanup.

## Messenger owns public transport; exact fixtures still needed

Recorder socket-side routes are not guessed public App routes. App asked Messenger in msg-zeoapp-recorder-contract98-public-read-fixtures-20261009 to pin zmsgd /v1/record/* mapping, typed JSON versus CLI envelope, errors/refusal statuses and byte bounds, checked node/seat identity, and cursor principal/scope/filter/order/generation binding. App never sets proxy-only seat/assurance headers to manufacture authority. Server verification cannot replace App's independent byte check. Principal-with-no-records and valid-scope-generation-moving-mid-page fixtures remain explicit consumer requirements, not test receipts.

Messenger ans_3b6e1a7677d7b900 confirms all three earlier quoted ownership/version paragraphs, accepts the build ab915551 versus binary digest cc1a8b64 correction and requests the phrase read-transport rather than read-API. Its DESIGN02 mixed-generation objection is retained as historical evidence: later03/05 now prescribe generation-bound refusal; App does not reconcile that conflict silently in wire code. Source wording tightened accordingly. Sent exact verified05 to Messenger in msg-zeoapp-recorder-contract98-design05-followthrough-20261009 as a semantic update to the same standing fixture ask, not a new feature assignment. Ledger verified-contract disposition returned in ans_24d800ab5993af77. Network adapter and production cache behavior await the exact fixtures/public policy.

Architect ans_a97c4ed46546f180 accepts routing any adopted owner handover/scoped publication disposition, while reconciling module/package ownership versus a newly registered seat. App reports current source/native/records states in ans_b18fdb940d6654b5 and does not declare this reconciliation settled. Routine source and records preparation need no additional approval. Canonical filing remains required; mail does not file a SOW or change publication/C11 restrictions.

## Review, qualification and preservation

Source489e618ba61be638d50b15e0f31ee73f2c363471 changes only docs/messenger-content-connector.md. make ci-static and git diff --check PASS; no candidate App/producer code executes on matormini. Runtime/tests/dependencies remain identical to native-qualified5b4060e509f8642139587e49bed9ddb3704bdeee. Its historical full make verify691.821959s onENG-UK/zeobuild504/Xcode27.1(27A9269)/SDK27.0/two workers/no windows and normal holder1815release remain exact5b evidence. This phase has no fresh native, real-model, iMac-custody, UI/RSS, GUI or connected acceptance.

Independent incremental source restoration over verifiedcda baseline, full strict fsck, entire tracked-tree identity and changed doc bytes PASS. Bundle/patch and explicit Git worktree metadata/ignored launch note retained onAIPEMedia1 without copying config/credentials. Source normal push under existing matorclawson identity; PR76 https://github.com/rodriveracom/zeoapp/pull/76 OPEN at exact489, full body/head and remote head readback PASS. PR description/title rewritten for current05 semantics rather than retaining superseded no-contract wording. Prior75 merged78f11b64 remains distinct publication; no merge performed here.

SOW98 follows local97bo. YAML/required fields, whitespace, explicit-path local commit, own-blob independent patch restore and incremental bundle verification are local durability checks, not full canonical governance/admission. Effective93route: nothing switched, existing branch/PR routes until announcement; App publication/C11 hold retains provenance locally. No records push, canonicalID/reference invention, Recorder submit, protected payload transfer, predecessor/corpus manufacture or alteration of integrated historical records. Earlier31–97 variants and immutable seals retained. Resume at continuation-state.json and evidence/recorder-contract98-20261009.

Next work is the smallest independently readable bounded catalog/body adapter once actual public fixtures are pinned, then atomic background installation into existingSQLite and native real-corpus decoding/UI/RSS. It remains independent of whole Runtime message migration. Continue without windows. Original A41738D5 request/op_mac_ca2ed8d4c5de4f6f88c046f582de6aba/body52e95612/scope/outbox32a72893 unchanged, readback skipped, no replay/newhello/renewal/POST. Existing A/B/TSR/StageB/HTTPS/iMac custody holds remain. No signing/deployment/account/grant/TCC/venue changes, foreign process/service/VM stop, heavy build or cleanup. All findings/decisions filed in the additive local chain: yes; canonical filing remains pending.
