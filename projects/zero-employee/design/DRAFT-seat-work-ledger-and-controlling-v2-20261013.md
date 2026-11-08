---
design: seat-work-ledger-and-controlling
project: zero-employee
genre: design
created: 2026-10-13
updated: 2026-10-13
status: OPEN
---

QUESTION: Can Council approve one release program for era-aware SOW authoring, a single cross-host work authority, interruption recovery and controlling, with the unresolved admission and provider contracts explicitly gated?

APPROACHES:
- name: Extend the existing Runtime workledger under one admitted writer
  evidence: Read at zero-employee commit 6155f54dd802379d18116275f912a05b1b0196eb. internal/workledger/record.go defines scope, seat, sequence, operation and content digests. git_store.go AppendSOW serializes an admitted append, retains durable intent and installs commits using ref CAS. Its SQLite lane index is derived, not a second authority. Current transaction_identity.go permits only the fixed Architect ruling/transition pair, not arbitrary task switches.
  tradeoff: Reuses real admission, append and replay primitives. It still needs a global seat invariant, an explicitly admitted transition format and an internal-disk service deployment; current source does not provide these guarantees.
- name: Host-local lifecycle logs reconciled after reconnect
  evidence: Host-local continuation and native receipts already preserve work during outages, but neither those files nor wall-clock order establishes one active SOW when the same seat runs on two hosts.
  tradeoff: Local availability would require distributed writer fencing and conflict resolution before satisfying the operator's invariant. Independent local ACTIVE decisions cannot be admitted as a shortcut.

Proposed direction: extend internal/workledger, with one logical Runtime writer on internal storage and remote admitted clients. This successor replaces draft v1 for review without editing it. It incorporates the Architect's 02:50, 03:00, 03:13, 03:16 and 03:17 messages, Messenger ans_c2fb0a0fd96a5edb, Architect-product ans_e3bfd8df9f6f4b53 and App's seat-ledger input. These are design contributions, not approval or proof of deployed interfaces.

NOT DECIDING HERE: production host/role/port or credential grants, an unaudited per-seat identity implementation, authority failover, a private transcript reader, token targets, actual activation or the separate RULING-474 and mount-loss programs. Before-build questions and rollout gates below preserve these boundaries without discarding their requirements.

## Ground and corrections to v1

The source inspected is 6155f54d, not a claim to have re-read today's golden head. Architect's inventory was independently read by its owner at zero-employee c866ae4e and org e4efbfe16. Before each build, rebase and repeat the relevant byte inventory on the actual source head.

At inspected source, internal/authoring/sow.go:24 writes Rev17; corpus/lint.go:250-252 warns on stale schema and errors on an ahead schema. Canonical doctrine's header is still Rev17 while Rev18 prose has landed. No new report declares Rev18/19 until code and doctrine agree. Rev17 reports remain immutable. Current workledger validation is metadata admission, not proof of actor, publication or merge authority. Current scoped transaction support must not be widened implicitly by a new JSON body.

AS-PLANNED is the computed SollIst verdict in corpus/analytics.go:169, not an abweichung code. V1's inclusion in the code enum is withdrawn. The code set is SCOPE-CHANGED, ESTIMATE-WRONG, BLOCKED-EXTERNAL, DISCOVERED-WORK, INTERRUPTED, REWORK, RECOVERY-REPLAY, IDLE-STALL, FIXED-CONTEXT-TAX and QUALITY-BAR-ESCALATION. A comparable plan with no material variance need not invent a reason.

Current SOW report status and operational work state are separate. DESIGN/PROGRESS describe a report; ACTIVE describes admitted seat focus. Filing a successor report, reading mail or ending a turn never automatically starts, switches or completes a task. A supersedes link advances the reporting chain, not delivery completion.

## Schema eras and completion evidence

Rev18 repairs header/changelog/writer drift and records what actually changed; it does not retroactively impose Rev19 rules. Rev19 adds the fields and checks in this table. A later Rev20 activates blocking message/commit references after the coordinated warning phase, as proposed in the inventory. That activation needs its own dated release/ruling and readiness evidence, not a silently changed environment flag.

| Field or rule | Rev19 contract | Enforcement |
|---|---|---|
| done_when | Runnable predicate and expected verdict on working statuses; a design names its exact review receipt | WARN in read lint, ERROR in commit lint, CI and org gate |
| restaufwand | Nonnegative remaining amount plus explicit unit; compare only equal units | Same working-status gate; checkpoint validation also requires it |
| delivery Soll | repo, kind code/release/deploy/record/class, target branch, required output and verification predicate; standing lane names its period or milestone | Required for working reports from19; no invented future commit/id |
| delivery Ist | Actual commit and source evidence, merge/default-branch readback, kind-specific release/deploy/publication id and URL where applicable, observation time | Required and independently verified for DONE; always ERROR or CANNOT-GRADE on missing/unreadable evidence |
| abweichung | Closed ten-code enum above, required when the existing approved materiality instrument finds a variance | Invalid or unstated material variance blocks commit/CI from19; AS-PLANNED stays a verdict |
| seat and worktrees | Stable seat declaration; worktree ids resolve to host, principal, physical root, repo, branch and all SOW bindings | Typed validation from19; declarations never authenticate a caller |
| mandate | Cost-object kind mandate/SOW/delivery/standing-lane with stable ref and optional period | Missing attribution remains unallocated; no invented cost object |
| sow_ref | Repo-qualified canonical SOW reference, with stream#n as the display form | Counted warning during19; blocking message/commit admission from20 after readiness ruling |

Keep Rev17's integer restaufwand readable. At19 author an explicit restaufwand_unit alongside it; normalize both to amount/unit in the projection. Do not replace the scalar with an incompatible object in historical documents. A standing review lane closes a delivered period/milestone with evidence while its next period remains HELD or starts separately; an endless lane cannot claim its whole mandate DONE.

DONE is an additional resting report status from19 and an operational terminal state. For every kind, its source commit must be an ancestor of the explicitly observed default branch at the named repo; a local branch, PR head, approval or add-only push alone is insufficient. A record delivery names its merged record path/hash; a code delivery names its merged source and verification; release/deploy/class bind their actual issued or published output and kind-specific acceptance. No required URL or deployment is waived by choosing a different kind. Evidence reads are bounded and admitted; unavailable providers return CANNOT-GRADE and refuse DONE. Existing SHIPPED/FINDING semantics remain era-aware and are never silently relabelled DONE.

## One writer and atomic focus changes

Use one Runtime-owned instance of the existing store, on an admitted internal root independent of the external volumes it monitors. Operational state is not generated into a human's org checkout. Board/App SQLite is rebuildable read storage. Clients on Mat and ENG address the same authority; a local transport outbox records uncertainty and never becomes a second lifecycle ledger.

The existing Scope is task/lane scoped. Add an explicit versioned seat-transition record admitted for the affected source and destination scopes, not a general-purpose ruling batch. A switch record contains both the old task's checkpoint and the new task's start/resume. One durable commit/CAS is the linearization point. Under the existing whole-checkout lock, derive and validate the seat's active task across all committed scopes, not only the target lane. Persist an operation digest and expected seat revision; replay of identical operation bytes returns the original receipt, changed bytes conflict. Ack follows durable commit. A stale revision never silently overwrites another host's switch.

Writer epoch, authority identity, seat revision and record hash bind each receipt. An epoch change invalidates cursors; failover is refused unless separately fenced and approved. A crashed or uncertain commit is reconciled by saved operation id and exact committed ancestry. Do not replay the model's work, a remote tool call or a side effect to recover the lifecycle receipt. A malformed or incomplete authoritative chain refuses mutations; it cannot be interpreted as an idle seat.

Proposed commands preserve existing authoring verbs: zeo sow start|pause|resume|done|block, zeo sow status --json. The start/resume operation supports a source-task checkpoint for an atomic switch; pause alone deliberately leaves no ACTIVE task. Start refuses if another task is active; resume refuses DONE. Block requires a named external blocker. HELD is sequencing, not a failed process. A status receipt shows declared focus separately from heartbeat responsiveness and last real progress. The exact CLI flags, errors and service/read schema ship with approved source, not this draft.

Pause/block checkpoints require remaining steps, the next command expressed as argv or explicitly manual action, bindings for every relevant worktree and branch, observed dirty/untracked/stash/unpushed state or a named unknown, and remaining amount/unit. Unknown is permissible for a blocked observation; it is never cleanup permission. A new pause without what remains is refused. The next command is recovery data, never auto-executed from a received message.

## Mail references, attention and the enforcement gap

Messenger owner says deployed attention/v1 batches p1/p2 at coarse breakpoints, with Stop treated as coarse; fine tool-boundary detection is absent. P0 alerts may arrive during a running turn, but receipt/delivery cannot safely abort an indivisible tool call or manufacture its result. Preserve aging bounds, focus policy, request-id dedupe and message receipts. No new transcript reader is introduced.

Keep three different references: sender cost SOW, thread SOW and recipient active work SOW. A reply inherits the thread reference, not the recipient's work focus. Reading, acking or replying within current scope never automatically switches tasks. Messenger P3's proposed different-SOW reply fence is therefore not adopted literally: a metadata mismatch is not proof of a switch. The actor explicitly chooses keep-going or switch at the next safe boundary; Runtime admits the switch and writes the pause/interruption before unrelated work begins. P0 makes attention urgent but does not bypass that record.

Messenger emits message id, priority, claimed sender SOW and its deployed authorization quality. Runtime writes the switch event and interruption cause; it allocates verified interruption cost to the sender's mandate, unknown otherwise. Current tailnet-node plus seat header and local ZMAIL_INSTANCE are operational conventions, not authenticated per-seat security. A message body never upgrades that trust. Owner adoption is required for any new caller grant.

On authority outage, hooks remain bounded and nonblocking: one actionable diagnostic, no retry loop. P0/INCIDENT delivery and response can proceed with an explicit unknown work reference and pending incident metadata. This emergency path cannot authorize an ordinary second ACTIVE task or unrecorded privileged work. If emergency work must run before reconciliation, Council must define its narrowly scoped exception and later incident receipt first. INCIDENT is only for p0 and must acquire a real SOW within one hour; expiry produces a named actionable refusal/escalation, not loss of the urgent mail.

No deployed interface currently fences arbitrary model tool calls. A reply/ack gate alone cannot enforce every work switch. Runtime task/worktree admission and an adopted harness boundary are required for the full guarantee; the design does not present advice text as enforcement. Council should rule on that adapter and the outage exception before the affected build. Same-UID seats retain their stated trust limitation.

## Worktree binding and disk hygiene

Bind a worktree to its task before provisioning and reuse an existing owned tree where suitable. Record host/principal/repository/branch and all bindings; never resolve an ENG path as a Mat path. Worktree creation is a recoverable admitted operation with pending/created/refused receipts, so a crash after allocation is surfaced as an orphan, not a new invisible tree.

Closed bindings make a tree eligible for evaluation, not deletion. Cleanup additionally requires all bindings closed, lease/expiry satisfied, fresh local scope and safety readbacks, no live holder, no dirty tracked or untracked files, no stash and no unpublished commits. Unknown observations refuse. PAUSED, HELD and BLOCKED work is retained; stale age causes chase. Existing orphan/lease/clean safety rules remain in force. Runtime clean writes its own scoped receipt and cannot delete merely because a board row says DONE.

Hourly scan reports unbound trees, unpushed work, work with no PR, unreviewed PRs older than48h, approved/unmerged older than24h, and merged/undeployed deliveries. Each result names seat, SOW, local observation, fix and retention reason. Remote unreachability is unavailable, not clean. Disk byte-time is measured from owner-supported metadata; no repository-wide unbounded write or private file-content scan is introduced.

## Cost, comparison and the shared board

Preserve existing corpus controlling instruments and their materiality/priority rules. Seat is Kostenstelle; SOW/mandate/delivery is Kostenträger. Cost types stay separate: cached input, uncached input, output tokens, compute/CI minutes, disk byte-time, review time and operator minutes. Rate/currency/date are required before monetary totals. Do not equate uncached tokens with cold boots. A boot count requires a trusted context-rebuild signal or remains null.

Runtime receives owner-supported usage metadata keyed by provider/session/turn and cumulative-versus-delta semantics. Idempotent normalization prevents repeated Stop/replay from charging twice. Stop reports cost when available and never DONE. No usage/boot provider contract has arrived in this evidence set; missing fields remain unknown and do not block the lifecycle-only build. Costs are not estimated from transcripts or charged from a skill inventory. An allocation adjustment is an auditable superseding record, not a rewrite. Review/rework go to the causative author's mandate; interruption allocation requires a known sender ref, otherwise unallocated. Protective messages and self-correction are never waste. Rank SOWs, not seats; no token target or punitive quota.

The read projection must carry source/epoch/revision/cursor, observed time and age, explicit ok/stale/unavailable, one ACTIVE task, all paused/held/blocked tasks with their checkpoints, host-qualified worktree ids, plan/actual delivery, interruption provenance, cost units/quality and orphan findings. A missing authority never returns a healthy empty board. New event validation requires complete checkpoints; legacy imported rows with unknown checkpoint are marked legacy-incomplete and chased, not silently filled in.

Default page100, max1000, max response1MiB and max checkpoint16KiB are proposed bounds for source review; overflow uses opaque continuation cursors, never drops rows. A snapshot revision pins all pages. Cursor expiry or epoch change demands a bounded full refresh and visible stale cache until complete. CLI errors expose code, affected SOW, retryability and a concrete fix, without credentials. V1 schema remains a historical draft; its missing delivery/cost/interruption/orphan shapes mean it is not yet a complete consumer contract. The implementation PR must publish the complete closed typed read schema and shared fixtures; App cannot adopt v1 as if this review approved its completeness.

Architect product owns chase policy, initially paused>24h and FLAT/RISING over3 comparable reports, idle>24h, missing checkpoint and unstated variance. Its revision and result are read by App unchanged. Both display unavailable as UNREADABLE. Ex-post per-SOW reports show plan/actual delivery, active and paused durations, interruptions/senders, cost by type and variance. KPIs preserve unknown denominators and distinguish declared ACTIVE from live/progress observations.

## One release train and actual gates

| Order | Owner and artifact | Proof required before promotion |
|---|---|---|
| 1 | Runtime Rev18 repair; corresponding header/changelog | Writer/header agree,17 still readable; no historical edits |
| 2 | Runtime Rev19 lint/authoring, enum and delivery evidence | Era fixtures17/18/19/20; current working fields; bad enum; local-only/DONE missing delivery refused; unavailable evidence cannot pass |
| 3 | Runtime lifecycle CLI/store/read/worktree binding | Two hosts one seat; lost ack; concurrent switch; crash each intent/CAS/receipt boundary; strict checkpoint and no automatic DONE; scoped cleanup refusal |
| 4 | Messenger SOW/reference/attention adapter | Thread/work/cost refs distinct; p0 versus bounded digest; outage no hook loop; incident expiry; idempotence and adopted switch fence |
| 5 | Schema docs, skills, boot docs, agent/profile templates | CLAUDE header/changelog, sow/design/message and other affected authoring skills, BOOT roles, TOOL-RUNBOOK, zeo-stream, .agents profiles and authoring templates agree |
| 6 | Records CI and installed local gates | Actual negative staged-file commit, push and CI refusal with qualified binary pins; changed per-file lint plus corpus/doctrine checks; PyPI workflow replacement in DuckTyper records |
| 7 | Architect board/chase and App read view | Same source snapshot and policy; stale/unavailable shown; bounded refresh; checkpoint row reveals remaining work |

One open source PR per product and each names this program's SOW. The order is the Architect's 03:17 ruling; review each PR with Council and Architect, while retaining a single program-level design review. Prepare and merge the required pieces in dependency order, but coordinate consumer activation and pinned revisions as one release train. A producer binary replacement cannot strand hooks by leaving old SHA pins; exact install/rollback and pin refresh belong to the released activation contract. No product cuts a parallel ledger or enables hard enforcement before its dependencies are ready.

Records repo CI runs per-file commit lint on added/changed SOWs against the approved base, with a full corpus check that applies each record's own schema era. Local pre-commit does the same on the staged blob; pre-push checks actual outgoing objects. Org make verify must invoke those per-file checks, not only corpus integrity. D2 remains add-only/schema/manifest/documentary verification and cannot substitute for source or installed behavioral tests. Actual hook installation is proved by a negative operation; a header that says proposed is not proof of absence or installation. Pin inventories and admitted debt exemptions are explicit and bounded. Older records are not rewritten to clear new failures.

## Questions for the one Council design review

1. Approve extending the existing internal/workledger and the single-writer/ref-CAS design, requiring actual Runtime admission/custody and global-seat recovery proof before activation. Does the proposed single transition record satisfy the cross-scope pause/start transaction, or is a new explicitly admitted batch required?
2. Confirm the separation of report status/work state and thread/sender/work SOW, the checkpoint rule, Rev18/19/20 gate schedule and kind-specific DONE evidence. Reject mismatch-only reply switching; identify the harness enforcement adapter and p0/outage exception before that build.
3. Confirm provider unknowns and controlling guardrails. Cost capture remains in the program, with its provider adapter blocked until supported metadata exists; absence does not manufacture cost or block the lifecycle-only increment.
4. Confirm the source-review bounds and release order. The full consumer schema and actual installed gate evidence are promotion requirements, not claims this documentary draft satisfies.

No source implementation, runtime event, service, private journal read or deployment is performed by this note. The design is OPEN until an exact reviewed approval/ruling names these bytes and any conditions. Next work is review reconciliation and contract closure, then the ordered build PRs.
