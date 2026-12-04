# App amendments for the ONE joint CMS v3

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** PROPOSED joint replacements after interim Council AMEND; no build or authority adoption

SOW: zeoapp#257; peer design ZEONEWSROOM-SOW-43. Council msg-zeocouncil-council-cms-joint-v2-29015309 and original record SHA256 b0531c78be094f6e95d13a74c2e4595d82eb7741d6f976449a6a1cf8787c9d75 were read. Reviewed input v2 exact feacf093dd7ed844692ce4b2b419b238c2ae3963/SHA25629015309ab5f10ea11bdb6d8f4105e3f63d70fa3747afdd54eaf47336b71a87d stays immutable. Newsroom folds this contribution and its own F1/F2/F6/F7 fixes into the ONE additive v3.

## F3 — replace joint section 5.1's intent-to-mark and effect text

An approval intent is not a HumanVerdict and cannot authorize an effect. It binds the exact serialized source inputs and their manifest, the preview artifact digest and resource-manifest digest, registered configuration blob/schema/adapter/renderer/dependency/asset pins, verified principal, item/SOW, source base, target and intent/operation identity. Integration and final qualification happen before the final mark. A final mark binds the actual post-integration source head, current policy and the eligible immutable artifact.

A final mark may be issued from that already accepted human intent WITHOUT another human act only when the post-integration artifact bytes and resource-manifest bytes have byte-identical digests to the preview named in the intent, under the same digest algorithms and unchanged covered inputs/configuration/target. Exact file/attribution/CAS and current-pass checks still apply: equal output alone does not bless different bound content or policy. Otherwise retain the human draft, set reopened, obtain the new eligible preview and a fresh human intent; do not carry the old intent's mark forward.

The registered producer renderer must be deterministic for these inputs. Head SHA, current time, random IDs or other ambient state must not change the artifact or resource manifest; no masking or relabelling after rendering to manufacture equality. Producer fixtures must demonstrate the equality and mismatch refusal. This requirement is not an assertion that any current property renderer already meets it.

The effect owner checks current source exactly equals the marked source, current target/policy/dependency coverage, expiry and revocation, and then deploys or airs the MARKED artifact/resources by digest. It NEVER rebuilds or re-renders at the effect. A new final render is a new artifact needing qualification and a mark; remove 'final render' from the example effect-owner list. The App offers no live action from a preview, intent, branch-save acknowledgement or pending verdict.

## F5 — replacement for joint section 5.2: operation state and reconciliation

Keep the Desk's item state separate from this approval operation's phase. App displays an authenticated projection; it neither generates accepted/approved receipts nor changes the work ledger. Every transition below is bound to item, revision, intent, operation, principal/target and immutable input pins. Cached metadata, an author string and an optimistic click are not authoritative events.

`pending` means a known admitted operation is acknowledged at a phase and is waiting for its next authoritative result; the frontend's unacknowledged initial request is labelled Submitting. `uncertain(previous_phase)` means the client cannot establish whether an attempted transition occurred, because the response is lost, disconnected, timed out, invalid or unverifiable. It is not refusal, failure, cancellation or permission to replay.

| Current operation state | Verified event | Next state and App behavior |
| --- | --- | --- |
| reviewable, no live intent | Human requests approval of this exact eligible preview | submitting; persist the request/key, no Approved label |
| submitting | intent accepted with authoritative receipt | intent_accepted/pending write |
| submitting | authoritative refusal proving no intent accepted | refused; keep draft and display scoped reason |
| intent_accepted | attributed write_applied with accepted intent and source CAS receipt | write_applied/pending integration; branch save is not Approved |
| write_applied | admitted integration receipt matching the applied bytes and provenance | integrated/pending qualification |
| integrated | final passes verified, artifact and resource-manifest equal accepted preview, bound pins unchanged | qualified/pending final mark |
| integrated or qualified | binding/artifact/resource/configuration changes, or final pass rejects eligibility | reopened; retain draft, require current preview and fresh intent |
| qualified | verified HumanVerdict and minimum retained evidence receipt | approved; mark binds actual integrated head, artifact, target, policy and expiry |
| any operation awaiting a response | lost/unverifiable response or deadline without authoritative outcome | uncertain(previous_phase); checking, no new write/approval |
| uncertain(p) | reconcile SAME operation/key returns verified acknowledged phase or final receipt | exactly that established phase/outcome; never infer a later phase |
| uncertain(p) | reconcile proves terminal non-application/refusal | refused; preserve draft and evidence |
| uncertain(p) | bounded reconcile deadline reached without proof | remain uncertain; stop automatic retries, surface owner/recovery route |
| intent_accepted with confirmed unapplied write | newer eligible human intent atomically accepted as current | old intent superseded; new operation starts intent_accepted |
| approved | authority's mark expiry reached or authenticated REVOKED event | expired or revoked; immediately disable effect eligibility |
| approved | later change to marked source/configuration/covered inputs | reopened; old mark does not cover new revision |
| approved | verified target-scoped effect receipt | keep mark provenance; record distinct delivery/release outcome, not another approval |
| refused, reopened, superseded, expired or revoked | new eligible preview plus a new human approval request | new operation starts submitting; retain predecessor receipts |

All UNLISTED state/event pairs are refused with no transition or side effect. Duplicate identical receipts are idempotent. Late receipts for superseded sessions/operations are retained as provenance without changing the selected current operation. A phase failure cannot erase an earlier acknowledged attributed write; recover from its actual source head rather than claiming rollback. Any refused or uncertain operation remains ineligible for effect.

There is ONE current live intent per item. A newer accepted intent supersedes the old only through an authoritative owner transaction. Uncertain earlier writes must reconcile before supersession permits another write. The producer's write transaction must atomically check BOTH the current-intent/revision fence and source-base CAS; source CAS alone cannot guarantee that a losing intent with the same base is refused. A superseded intent cannot write or receive a mark. If the prior write already applied, the next operation starts from its actual source and does not silently undo it. The exact fence/service API is an owner prerequisite, not built by writing this table.

Reconciliation is a read of the existing admitted operation, under the SAME key, with owner-defined bounded cadence, attempts and deadline. Repeated read requests may be idempotent; uncertain write/intent submission is not replayed. After the bound, keep Checking/needs owner recovery and the draft. No timeout becomes success or evidence that the write did not apply.

Carry expiry and revocation explicitly: PROPOSED mark expiry cannot outlive the item's due slot; the operator may set an earlier expiry. Operator revocation is an authenticated identity act through Runtime, recorded in the Desk's existing REVOKED event and visible at the effect's atomic check. Who else may revoke, the authoritative clock/service and concrete schema/admission are for the Architect/owners. Do not grant App these powers.

Ground correction: preserved SOW21 v3 at source73717f77135fdfb744f36182d1129ddfbf957803/SHA2569e18e7590f750f2c63ba69b54a47be0ff550a0fae9beb664da3de2e1ae2e0eb9 explicitly calls expiry/revocation a Proposal and says the Architect decision is the ruling of record. Restating that proposal closes the omission; it is not proof an Architect decision or installed implementation existed. The Council wording 'settled' must not promote it into adopted authority. Earlier C1 post-integration marking order remains distinct from this revised pre-integration intent plus post-integration exact-byte mark proposal.

## F4 — joint section 6 / App eligibility

Until an Architect decision of record names the closing path and that route is installed/admitted/qualified, a Kit effect owner REFUSES any send under a CMS mark (`effect_race_unresolved`). A CMS mark is never forwarded as an input to current Kit send. The App presents this route as unavailable and preserves drafts rather than offering a misleading live action. This does not block the article/deck first slice, which excludes newsletter.

The Council's hash-bound prepare/execute, owner-only provider write key, approved digest, lead-time schedule/re-read/checked unschedule is a proposed closing path for Broker/effect-owner review. App holds no provider write key, performs no send/schedule/unschedule and claims no fix to the provider's mutable-broadcast race. Keep the established list-health operator preview route separately scoped; do not relabel it a CMS-marked send.

## F8 — explicit over-bound behavior and evidence leases

PROPOSED first-slice choice for q59: if required editorial diff exceeds256KiB, or retaining a new approval would exceed200 records without an eligible unreferenced eviction, refuse issuing a new mark and retain the human draft; do not silently truncate required approval evidence. Optional learning copies may be reduced to digests only under the separately approved policy. The numerical bounds remain proposals for the operator/Architect route.

Before any mark, durably acknowledge the minimum evidence record: item/revision/SOW, accepted-intent ID, baseline/final source and artifact/resource digests, actual commit IDs, verified attribution, policy/target and preview/mark provenance. If this record cannot be retained, issue no mark. It is not replaced by a UI label or a best-effort asynchronous cache write.

Leases have an explicit bounded expiry tied to the ruled retention window or a named bounded extension/ruling; no automatic indefinite renewal. Never evict active or ruling-referenced evidence to fit a quota. At a renewal/capacity conflict the owner reconciles and either obtains an admitted extension or expires/revokes/refuses the dependent mark/effect according to policy before controlled cleanup. The App shows the capacity/eligibility issue and retains local dirty writing. Retention expiration never implies a provider rollback. Exact duration/renewal policy is not chosen by App.

## Newsroom ownership and acceptance additions

Newsroom implements its own contract amendments F1/F2/F6/F7 in the next joint prose revision; App acknowledges their implications: unknown validation codes refuse branch write/approval (local draft recovery survives), config/adapter changes reopen, and dialect/gate consistency is not supplied by the frontend. Retain original native/attended/effect evidence separation and the no-build-before-approved-design/owner-bindings requirement.

Add falsifiable cases: post-integration artifact OR resource-manifest mismatch reopens; deterministic same-input output is exact and excludes head/time; effect attempts rebuild refuse; unlisted transition/late duplicate cannot grant approval; uncertain earlier write plus competing intent never admits a losing CAS/fence write; expiry/REVOKED blocks effects while retaining draft; oversized/minimum-evidence storage failure grants no mark; CMS-marked Kit send returns effect_race_unresolved. These are required design tests to implement later, not executed proofs.

Newsroom owns v3 assembly and joint Council/Architect review; all new owner interfaces, intent fence and retention choices remain explicit proposals. No edit to Newsroom's source, no parallel authoritative contract, no CMS code/native/GUI/provider/identity/deploy/signing action.
