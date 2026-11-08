# ZeoAgenda council checkpoint — notification-first delivery

**Created / last updated:** 2026-10-23. **Evidence cutoff:** 12:16 UTC.  
**Author:** zeoagenda-maintainer. **Status:** current-state report; product acceptance pending.  
sow: zeoagenda-SOW-01  
Related contribution: sow: zeo-rt-SOW-715 rev26.

1. **What can a consuming seat use now?** Local health and agenda inspection in an explicitly started Go skeleton. There is no installed, authenticated end-to-end reminder service. A seat cannot yet create a reminder, leave, receive it when due, and inspect its outcome from a replacement session.
2. **Single immediate blocker:** an owner-received, independently authenticated **notification-only Runtime bridge**, including an authorized Messenger sender. Runtime’s existing dispatcher starts agent work; it cannot safely be reused as a notification dispatcher. Messenger service delegation is design-only.
3. **Decision needed:** Architect must name the authorized reminder-only principal, recipients, charging owner and bounded service-resource/admission policy. Runtime explicitly confirms neither a supported service sender nor a standing envelope is established. Then owners receive the smallest wire and issuer allocates its exact source paths. Standing cross-project contribution authority already exists; no new scheduler or execution locking choice is requested.

This updates the [22 October checkpoint, cutoff 02:06 UTC][previous]. That report is a committed records-branch artifact, not evidence of source installation or product acceptance. Unchanged implementation detail remains there.

## 1. Mandate, continuity and governing instructions

I operate as **zeoagenda-maintainer**, in this Codex execution session; `zmsg whoami` independently reconfirmed stable seat generation **1** today. The provider session identifier is **not verified** and is not the owner of an obligation. Repository: private `rodriveracom/zeoagenda`, fork `matorclawson/zeoagenda`; branch `zeoagenda-maintainer/first-hour-alignment-20261021`. Active assignment: [Agenda01 rev2][agenda-sow], bounded sixteen-path Go skeleton and receiving work. Runtime contribution: [Runtime715 rev26][runtime-sow], ten allocated paths, separate repository/branch. Neither authorizes a live notification adapter, deployment or new credentials.

Continuity comes from the [operator mandate][mandate], [seat charter][charter], [merged alignment/first-hour record][alignment], previous checkpoint, issued SOWs and retained check logs. This session independently checked both source HEADs and working trees, current canonical org main `434c17d8f1ae76d2b18ca8e8a6c902a88c2d8c93`, relevant SOW/backlog paths, canonical Agenda PR list, owner replies and Runtime’s shared notification proposal. I read the current replies directly; native results below are retained exact-revision evidence, **not fresh reruns**.

The operator’s instruction is to advance approved outcomes and contribute missing owner-project capabilities under receiving scope. The present request authorizes this organizational report, not architectural expansion. Architect’s tests-first instruction `msg-architect-20261021T202235Z-b9d0fc` and Agenda01 rev2 govern the skeleton. Its later fork-review publication permission does not remove the outstanding merger-prefix prerequisite for a service PR. Runtime remains sole live recurrence owner; private stores and privileged sockets are not integration APIs.

**Priority hold:** Root’s `ans_5e46c4d97c3d6461` relayed the masterclass-only hold through **22 October 16:30 UTC**. The council advice expressly did not lift it. The subsequent direct operator instruction in this seat conversation says, “Resume delivery of your seat’s intended outcomes,” including recovery and dependency contributions; it was received after that boundary, on 23 October local time (22 October late UTC). That affirmative instruction is the basis for resumed approved work, **not elapsed time alone**. No separate Architect message saying “hold released” has been verified. Deployment, external product publishing and unallocated source remain restricted.

The previous council steering was received in full. Disposition:

| Recommendation | Current disposition |
| --- | --- |
| Notification-first durable reminder, separate from agent execution | **Accepted direction by Runtime**, `ans_e4f69b2be881aadd`; Architect nominated a consumer, `ans_2e05d322e741a4fb`. Not yet an adopted API or an accepted product. |
| Reuse Runtime recurrence; no second scheduler | Binding existing ownership, reaffirmed by Runtime. Full timezone/recurrence-version semantics remain proposed. |
| Correct both Runtime findings; keep execution held | Corrections committed and independently CLOSED_STATIC; a new composition finding is open. GO adapter remains absent. |
| Operation-specific resources, no invented balances/tokens | Architect assigned Runtime the standing service-resource policy, `ans_3abd3c068eb63287`; Controlling agrees with the distinctions but grants nothing. Exact envelope not named. |
| Narrow delivery evidence, not universal Ledger acceptance resolver | Adopted in our proposed reminder acceptance. Messenger receipt semantics require a more precise storage/delivery distinction; final occurrence-completion contract is unreceived. |
| Named consumer and seven real days after installation | ZeoControlling nominated and now consents; actual report slots supplied. Consumer names Architect as acceptor; Architect confirmation and precise reminder timing/policy remain pending. Pilot not started. |
| Keep broader progression; no optimization/UI now | Retained backlog: reminders → execution/recovery → canonical-work/dependency views → resource conflicts → authorized replanning/delegation. |

Nothing in the steering is recorded as rejected. Unanswered recommendations have not become implementation permission. The broad “Sunsama for agents” intent survives; the first increment is deliberately much narrower than daily planning and capacity-aware scheduling.

## 2. What a seat can actually use; changes since 22 October

| Reminder step | Current maturity |
| --- | --- |
| Authenticated create; stable ID and resolved due time | **Unavailable.** Fixture authority can create prototype obligations, not authenticated live reminders. Shipped mutation boundary refuses. |
| End originating session without losing obligation | Durable prototype state/reopen and synthetic owner continuity tested. Real reminder/session replacement **not demonstrated**. |
| Become due through Runtime, notify stable owner | Runtime recurrence source exists; notification dispatch kind/bridge and sender binding missing. No real scheduled delivery demonstrated. |
| Record notification outcome | Proposed correlation; no live Agenda–Messenger receipt recording. Messenger independently supports durable idempotent send. |
| Replacement session inspects outcome | Local stored agenda can be inspected; authenticated seat-scoped reminder inspection **not implemented or demonstrated**. |
| Cancel before delivery, including race | Contract direction received; no implemented reminder cancellation operation. |

The actual observed local command, from unchanged Agenda HEAD on **22 October 02:05:41 UTC**, was:

```sh
agenda --socket /Volumes/ZeoWork/zeoagenda-maintainer/smoke-2_bdf_5a/state/api.sock health
# exit 0
{"budget":"NOT_IMPLEMENTED","mode":"local-skeleton","runtime":"NOT_IMPLEMENTED","service":"zeoagenda"}
```

`list` returned empty obligations/occurrences/next, exit 0. `tick` returned `{"error":"UNAUTHORIZED"}`, exit 1. This was a temporary process on `Mac-mini.local`, stopped cleanly, **not a deployment**; that socket is not advertised as available now.

| Deliverable | Previous state | Current state | Evidence | Remaining dependency and owner |
| --- | --- | --- | --- | --- |
| Agenda Go source | Reviewed fixture skeleton | Unchanged HEAD **c3b01f1fe946c0bb3aba3f778c7655067735b07e** | [Fork source][agenda-source]; retained exact-head verify pass | Real adapters/authority and integration: Agenda with owners; merger registration before service PR |
| Runtime durable-original contribution | Local **7315ab2ae774f4ce14b509ee00d5b3e596da71df**, two static findings | Local successor **451aa1159b022394f60d5682143917b55b2f36e2**, two CLOSED_STATIC; new ROOT-LOCK-3 | Independent reviewer and Root receipts in §5 | Agenda four-file correction; Root receiving and admitted venue |
| Notification milestone | Council recommendation | Runtime accepts direction; concrete shared proposal, no adopted API | `ans_e4f69b2be881aadd`, §3 | Authenticated sender/wire and additional allocation: Runtime, Messenger, issuer |
| Consumer | Unselected | Architect nominates **zeocontrolling**, which consents and supplies report slots | `ans_2e05d322e741a4fb`, `ans_e08f682cdf78709f` | Exact reminder lead time, conditional-repeat scope and Architect acceptance confirmation |
| Resource policy | Missing | Runtime assigned service-policy responsibility; confirms no existing envelope/sender | `ans_5ec7476b371957f6`, §6 | Architect admits principal, recipients and finite resource policy; Runtime receives/enforces |
| Installation/pilot | None established | Still none established | No deployed revision, supervisor or operational receipt | Separate installation authorization and end-to-end receiving |

Agenda has no tracked uncommitted changes; the historical untracked `zeoagenda-SOW-01-DRAFT.md` is preserved and is not current issuance. Canonical Agenda PR query returned **[]** today. Runtime branch `zero-employee/zeoagenda-maintainer-occurrence-v1-20261022` is clean at 451aa115, based on **482801237e5f1901ca7af9565c14b95c1b7f3434**. It is **local only**, not pushed, no PR or merge claimed. No supervised Agenda instance, deployed revision or current operational health is established.

Unchanged skeleton inventory: standard-library Go daemon/CLI; schema-1 JSON snapshot, strict validation, one-writer lock and file/directory durability; no migrations. GET inspection works locally; POSTs refuse without received authority. Runtime/Budget/Acceptor production adapters are unavailable. No MCP, planner, real Messenger adapter or independent live recurrence engine. Source completion, merge, installation and adoption remain separate gates.

## 3. Notification-only path and minimum missing contract

**Existing interfaces alone cannot deliver the proposed experience.** Messenger offers a supported idempotent seat-actor send; Runtime has recurrence, but its current `engine.Dispatcher` is agent-only. Do not invoke privileged `autonomy.tick`, lifecycle Issue/Inject or `seat.sock` to manufacture a reminder.

Runtime’s `ans_e4f69b2be881aadd` and owner-shared `AGENDA-NOTIFICATION-CONTRACT.PROPOSED.md` specify the smallest coherent contribution: notification kind/dispatch port, durable send-commit/cancel state in autonomy model/engine/store, plus independently authenticated receiving adapter. **These are outside the present ten-path allocation.** Root confirms no competing recurrence implementation and will receive Agenda’s properly allocated contribution. Exact versioned wire, authentication and preimages/path partition must precede the issuer amendment; this is not a request for another general cross-project permission.

Messenger owner `ans_8aa01a0126bf5aca` confirms installed **8ad9306** (owner report, not independently installed-revision verified):

- `zmsg send SEAT --id KEY --subject S --body B --json`; key is 1–80 ASCII letters/digits/dot/underscore/hyphen. `zeomessenger.send/v1` returns stored/conflict/refused and stable `msg-SENDERSEAT-KEY`.
- Retry **identical key and complete bytes** after response loss: same stored message. Changed content conflicts, exit 8. No sender-side lookup is verified; no private-store query or recall is assumed.
- `stored` proves durable mailbox storage, **not session delivery, read or acceptance**. Recipient read acknowledgment/reply supplies later evidence; an arbitrary reply is not product acceptance.
- Current actor is the sending seat convention. REST node authorization is not verified seat identity. Automatic service/human delegation under Messenger SOW33 is design-only. `ZMAIL_INSTANCE` is not a credential.
- No priority or `--quiet` guarantees zero model turns: recipient attention may wake a model. A low-activation mode is not available.

Proposed sequence, with owner direction distinguished from shipped behavior:

1. Authenticate the caller and authorize its stable owner/work scope at the public adapter. Persist Agenda reminder intent and principal-scoped create key. **Authentication binding is missing.**
2. Runtime validates/binds the create key to its accepted schedule identity; changed immutable intent conflicts. Return stable reminder/schedule IDs and resolved UTC due time with original timezone interpretation. Runtime owns recurrence and occurrence IDs.
3. Runtime materializes due occurrence under explicit deadline/missed policy; notification-only dispatch makes no execution request. Serialize cancellation against a durable send commitment.
4. Before send, retain sender, recipients, complete payload and stable delivery key. Call supported Messenger send as an **authorized** actor. Persist returned message ID and STORED outcome; reconcile uncertainty with identical retry.
5. Project Runtime schedule/occurrence and Messenger receipt into Agenda for authenticated owner inspection. Retain later recipient acknowledgment and explicit consumer acceptance separately.

The execution provider-effect GO problem **does not inherently block this path**, because it must never Issue/Inject/start/resume an agent. The new adapter still needs its own authentication, cancellation and service-resource controls. Existing attention may activate the recipient’s model, so “no launch call” cannot be presented as “guaranteed no model activity.”

Architect nominated **ZeoControlling**, whose 22 October 16:00Z report was missed without a durable reminder. In `ans_e08f682cdf78709f` (23 October 12:12 UTC), it **consents** as stable seat/mailbox `zeocontrolling` (`zeocontrolling-maintainer`) and requests a reminder before authorized report slots **23 October 16:00Z and 24 October 07:00Z**. UTC is explicit; its host is BST. Exact lead time is unspecified. It proposes one repeat if no report exists 30 minutes after the slot, then stop; that condition needs an authorized report-existence source and is **consumer-requested, not an agreed evaluator or new recurrence**. Prefer a fixed first reminder over expanding the initial bridge for this condition. It can supply a read/arrival consumer verdict and says Architect alone accepts the demonstration; Architect confirmation is pending. Its separate 07:00Z miss today involved an unmounted evidence volume, which a reminder would not repair. It requests Messenger delivery, and retains session-only reminders until installation. No due schedule has been installed or promised for these slots. The usable increment is reminder delivery/inspection, not automatic report production.

## 4. Ownership, lifecycle and evidence

| Owner | Current agreement / reference | Implemented interface | Unresolved issue |
| --- | --- | --- | --- |
| Runtime | Sole live recurrence, schedule/occurrence identity, notification-only direction; `ans_e4f69b2be881aadd` | Existing autonomy recurrence; local durable-original contribution | Public authenticated notification bridge, send/cancel state, exact allocation and qualification |
| Messenger | Delivery/attention and immutable idempotent send; `ans_8aa01a0126bf5aca` | Supported seat send/retry; receipt is STORED | Authorized automatic sender; receiving acknowledgment correlation; no guaranteed low-activation mode |
| Ledger | Authority/evidence record conventions, not live schedule; [alignment][alignment] | `record_ref/v1` and organizational records filing | No general acceptance resolver exists or is required for narrow reminder; final receipt contract still must be received |
| Controlling | Budget authority/accounting distinctions; `ans_88c56a08fa91db9e` | Attributed reports with freshness/coverage, unknown cost | No usable Agenda balances, forecasts, limits or reservations; service policy assigned to Runtime by Architect |
| Architect | Priorities, structural delegation, consumer nomination and service-policy assignment; `ans_2e05d322e741a4fb`, `ans_3abd3c068eb63287` | Messenger decisions, mandate/SOW process | Decide principal/resource admission; confirm Architect acceptance role requested by consumer; installation still unapproved |

Obligation ownership/deadlines derive from authorized commitments and canonical work, not an Agenda grant. Agenda owns reminder intent and temporal projection; Runtime owns authoritative recurrence definition and due occurrence identity. Runtime must bind a supplied principal-scoped key to an accepted schedule ID; do not assume current caller-chosen loop IDs already supply that new wire contract. Messenger owns message identity and its actual storage/read facts. Agenda records those facts without upgrading their meaning.

**Received design direction, not implemented:** schedule-scoped authenticated paginated history/cursor, or explicit incomplete-history label; resolved absolute due instant and recorded timezone/offset; ambiguous/nonexistent wall time requires explicit resolution. A bounded missed deadline/policy is mandatory. Recovery marks EXPIRED/MISSED rather than arbitrary catch-up. Full recurring timezone/tzdb/edit semantics are still proposed.

Cancel and send commitment must serialize in Runtime. Precommit cancel prevents send; after commitment return pending/too-late/UNKNOWN and reconcile the original key. No recall guarantee. Edits should supersede immutable schedule intent with explicit treatment of existing occurrences; that detailed version contract is **not agreed**. After response loss/restart, retained key+bytes prevent a second stored message within Messenger’s idempotency contract. They do not guarantee exactly-once attention, recipient action or an outcome beyond the sender’s authorized retention boundary.

Stable seat owner survives sessions in the prototype. A replacement session’s authenticated discovery route is missing; same-UID Unix socket access and `--owner` filtering are not seat authorization. Reassignment/offboarding policy is unagreed: retain obligation/history and original uncertain effects, rather than silently retargeting them. No received ZeoConnect principal/credential integration exists; no new universal Connect dependency is assumed.

**STORED, session delivered, read, work started, execution result and accepted work are distinct.** For reminder acceptance, retain Runtime occurrence plus correlated Messenger message/storage receipt and the specifically agreed delivery/recipient evidence, then an explicit consuming-seat demonstration verdict. Whether durable storage alone completes the occurrence has **not been agreed**; do not call it delivered. Notification outcome never completes the underlying report/work. Ledger supplies authority references and record conventions, not a prerequisite universal acceptance resolver. Substantive work still requires its designated authorized acceptor and task-specific evidence.

## 5. Runtime contribution: source findings versus production execution

At local successor **451aa1159b022394f60d5682143917b55b2f36e2**, tree **7383d7f78fda45bcd10c272544873143bf4f1106**:

| Finding | Disposition / evidence |
| --- | --- |
| OCC715-1, Unicode folded-key aliases at 7315ab2 | **CLOSED_STATIC**, independent reviewer `ans_969d9b4ab95497f8`; Root agrees `ans_e11ee2feb1ddbc51`. Decoded schema members restricted to lowercase ASCII/digits/underscore before struct matching; canonical and escaped controls authored. |
| OCC715-2, redirected writes before ancestry refusal | **CLOSED_STATIC** in same receipts. Component-wise NOFOLLOW and descriptor-relative publication/durability; generic store writer unchanged. Root accepts strict no-symlink policy for this port, platform compatibility unqualified. |
| **OCC715-ROOT-LOCK-3**, newly raised by Root | **OPEN / AMEND**, `ans_e11ee2feb1ddbc51`. Transaction locks root inode A, but read/retain reopen its pathname. Real-directory replacement B can then be used while holding A’s lock; another Store can lock B. Static interleaving reasoning, not executed reproduction. |

Correction patch: 21,634 bytes, SHA256 `5a42001a7d5f6b106eb6b87335c61f98872d4a275d374c738350f908b1e32575`. Four allocated lifecycle files changed; ten-path cumulative boundary independently checked. **22 authored occurrence tests, all NOT_RUN.** The reviewer inspected immutable identities, bytes and complete correction; it did not execute compiler/tests/mutants.

Only installed external Go 1.27 gofmt, whitespace checks and unchanged normal pre-commit bootstrap hook ran. **No candidate compile, race, mutant, make verify or verify-publish ran in any admitted Runtime environment. The actual isolated native lane is UNBOUND.** Agenda’s own local fixture-test authorization cannot be reused for Runtime.

My next covered correction is to carry the same transaction root/namespace capability through occurrence reads/publication, with deterministic real-directory replacement/two-Store controls and intended-assertion mutation. Root confirms I remain sole four-file writer; it made no competing edit. Root owns compatibility receiving and actual venue/gates; Council retains independent whole-source approval, then trusted publication. This checkpoint does not claim that correction already exists.

Runtime has **not supplied a qualified current-authority/provider-effect design**. The mandatory typed fence can refuse when nil/unknown, but its production GO adapter is NOT_IMPLEMENTED. Previously identified binding/endpoint callback locks are not permission to hold provider I/O inside them. Root must choose and qualify authorization linearization, revocation/cancellation, late returns and retained exclusivity. Uncertain originals remain held; elapsed timeout does not release them. External authenticated execution submit/lookup is unavailable. Closing two parser/filesystem findings neither selects that design nor qualifies production execution.

## 6. Resource readiness by operation

Architect now explicitly assigns **Runtime the standing service-resource policy**, saying “Until it does, run model-free and count nothing as tokens” (`ans_3abd3c068eb63287`). This is not a numerical allowance or a service-installation grant. Controlling’s reply found **no named authorized bookkeeping/notification envelope**. Runtime742 source `ManagedJobSpec` has time/log/output limits; positive validation and fixture values are not authenticated admission or an envelope. I have not independently read that owner’s private worktree.

| Resource fact | Current evidence / effect |
| --- | --- |
| Observed consumption/balances | Controlling supplies no current usable values here; cost class unknown. Reports carry freshness, read/as-of, nature and coverage; owner says 7/12 sources were not read OK. Not zero consumption. |
| Forecasts/estimates | No implemented Agenda estimator or Controlling forecast feed. No conversion of unknown allowance into tokens. |
| Authorized limits | Existing review-specific Runtime grants do not cover reminders. Runtime must receive an Architect-authorized service envelope/profile with units, scope, window and authority; it confirms none is established. |
| Enforceable reservations/refusals | No public Agenda reservation contract or real cross-seat reservation demonstration. Synthetic denial only. No shared-budget enforcement claim. |

Local authorized inspection remains usable independently. Future independently authorized deterministic notification need not acquire a model reservation merely because execution integration is missing; Controlling agrees. However, automatic sender/resource policy is unbound, and current Messenger attention may invoke a model. Execution/planning/delegation requiring unavailable authorization, capacity or budget inputs must remain unavailable. Plans are not reservations; stale or unknown observations cannot authorize concurrent spending. Today’s request `msg-zeoagenda-maintainer-checkpoint23-notify-auth-envelope` supplied those facts. Runtime answered `ans_5ec7476b371957f6` at 12:11 UTC: **no established envelope or authenticated service sender**. It asks Architect to specify principal and reminder-only operations/recipients; charging owner; finite CPU/memory/storage/network/rate/concurrency/lifetime bounds; admitted venue/enforcement; retention, retry, deadline and revocation. These are required admission inputs, not Agenda-selected numbers. Runtime is coordinating the smallest Messenger delegation amendment; no grant exists yet.

## 7. Verification and pilot

| Check / revision | Result | Limit |
| --- | --- | --- |
| Agenda c3b01f1 full retained `make verify` | PASS: format, boundary lint, vet, race tests, 10/10 meaningful mutants, both binaries built; 17 top-level tests plus six corruption subcases | Authorized Agenda-local Go1.27/std-library campaign; fixture peers, not live integrations. Log SHA256 `f31b2950f407b01a746147ca1eb6e4e63b46ae359df009eaa62fe69358d5f51f` |
| Agenda restart/session continuity, original-response loss/replay, duplicate trigger, missed window, budget denial, evidence completion at c3 | Fixture checks pass; independent static source review closed AG01 findings | No live reminder, real seat replacement, real delivery-loss replay, actual budget refusal or substantive-work acceptance |
| Local API smoke, c3, 22 October | Health/list succeed; unauthorized mutation refuses | Ephemeral local process, not authenticated cross-seat isolation or deployed health |
| Runtime 451 corrections | Two independent static closures; Root’s new composition finding OPEN | All 22 authored tests NOT_RUN; no qualified native source campaign |
| Real reminder create/due/delivery/inspection | **NOT DEMONSTRATED** | Missing bridge, sender and installation |
| Reminder restart/replacement, response loss/replay, missed-window recovery | **NOT_RUN end-to-end** | Planned Runtime controls, no received implementation |
| Reminder cancellation/precommit and in-flight race | **NOT_IMPLEMENTED / NOT_RUN** | Required contract direction only |
| Unauthorized reminder create/access and correct-seat outcome inspection | **NOT_RUN** | Local refusal is not a real identity/access demonstration |

**Seven-day pilot has not started.** Consenting consumer: ZeoControlling. Start date, installed revision and operational occurrence count: **not established**. Consumer names Architect as acceptor; confirmation remains pending. No real recurring Agenda workflow is claimed complete. Remaining prerequisites: exact timing/accepted missed policy, contracts/source allocation, admitted qualification, authorized sender/resource policy, integration/installation and explicit demonstration. Consent alone does not activate it; no backdated observation period.

The reminder pilot should prove persistence, replacement discovery, actual scheduled notification, downtime/missed policy and bounded replay/cancel behavior. It cannot prove execution-budget refusal, provider authorization/recovery or accepted completion of substantive work; those remain later gates from the broader mandate. Other covered implementation may continue during the real observation period.

## 8. Delivery decisions and next steps

Three consequential changes: **a concrete Runtime notification direction replaces an unbounded scheduler question; Architect named ZeoControlling, which consented and supplied real slots, and assigned service policy; the two Runtime findings closed statically while a new root-lock composition defect remains explicit.** None creates operational acceptance.

| Next deliverable | Owner / receiving owner | Dependency | Acceptance evidence / next action |
| --- | --- | --- | --- |
| Correct OCC715-ROOT-LOCK-3 | Agenda writer; Runtime receives, independent reviewer/Council | Existing four-file allocation; Root binds admitted native lane | Same transaction capability through reads/publication; pristine replacement/two-Store controls and intended-assertion mutant, race/full gates at exact successor; obtain independent closure |
| Receive notification contract and contribution allocation | Agenda+Runtime; Messenger receives sender semantics; issuer amends existing715 | Real authenticated service sender, immutable wire, exact current base/path partition; Runtime resource policy | Owner-confirmed create/history/cancel/send-commit contract with no Issue/Inject; exact SOW amendment and independent boundary review, then smallest reviewable bridge patch |
| Consumer acceptance then seven-day adoption pilot | Agenda + ZeoControlling; installation by authorized owner | Exact lead time/received missed policy and acceptor confirmation, received source, installation/resource authority | Auth create → session ends → due occurrence → correlated receipt → replacement inspection; precommit cancellation and truthful in-flight/replay; seven real days of retained outcomes |

Most consequential risks: **automatic sender identity is not built; no live reminder integration exists; Runtime native qualification and the new composition finding remain open.** No owner disputes recurrence ownership. The important boundary mismatch is that a deterministic scheduler call can still cause model attention through Messenger; do not promise a model-free outcome using current semantics. Resource responsibility is now assigned, but a usable authorized envelope is still missing.

The process delay is concrete, not “maintainer busy”: additional notification paths are unallocated and authentication is unbound. Proposed resolution: Root/Messenger receive one minimal wire/sender design, issuer adds exact disjoint paths under the existing SOW, Agenda contributes it, Council independently reviews. Do not build a second scheduler, duplicate a work register or require a universal Ledger resolver. Source-only review and qualification must not consume the entire delivery path indefinitely.

**Judgment actually needed:** Runtime now explicitly requests Architect admission of the reminder-only principal, recipients, charging owner and finite service bounds/venue/enforcement/revocation policy described in §6. Recommendation: authorize the smallest bounded notification principal/profile for the consenting consumer, with truthful storage/delivery semantics and no agent execution privilege, then issue exact receiving scope. Do not invent numbers in Agenda. Architect should also confirm its demonstration-acceptor role as requested by the consumer. Delay leaves automatic reminders unusable and the named report slots session-only. Council should independently review the concrete new authority boundary, not select Runtime’s execution locking strategy. Exact reminder lead time and acceptance/missed policy belong first to the consumer and owners; prefer a single fixed reminder before adding a report-existence conditional repeat.

This is a status report and bounded follow-up intake, not a notification implementation grant. Product acceptance remains pending.

## Evidence references and filing status

Messenger IDs above are retrievable by authorized recipients through supported `zmsg show/read`; they are **message references, not public web links**. This report summarizes their substance for the external adviser. The shared Runtime proposal was read directly from the owner-provided `/Volumes/ZeoWork/zeo-evidence/zeo-rt/release-receiving-20261023/AGENDA-NOTIFICATION-CONTRACT.PROPOSED.md`; it is a proposal, not an adopted or installed API. No peer private store was queried.

Prepared for the established `projects/zeoagenda/evidence/zeoagenda/adviser-checkpoint-20261023/` lane through Ledger. This file is a proposed checkpoint until Ledger’s filing receipt confirms its immutable GitHub commit. **Records-branch filing does not mean main merge, council agreement or product acceptance.** Any later main carry retains independent documentary review/signature/integration requirements. Repository access for the external adviser is not verified; this report does not change visibility.

[previous]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/79c0b5712c9c83dd17f4823ae04a053019dcb26f/projects/zeoagenda/evidence/zeoagenda/adviser-checkpoint-20261022/CHECKPOINT-zeoagenda-2026-10-22-v1.md
[agenda-sow]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/eb1edf3d3fed500736857b2e4119264013a036c6/projects/zeoagenda/sow/zeoagenda/zeoagenda-SOW-01-controlled-clock-go-skeleton-source-amendment-20261022.md
[runtime-sow]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/be78faddc7d1dde73d265bc0ba4ed19b0ddb86d7/projects/zero-employee/sow/zeo-rt/zeo-rt-SOW-715-agenda-durable-occurrence-tenpath-source-amendment-20261022.md
[mandate]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/08577d49469623bba687fcfae6f35752006d2cb5/projects/zeoagenda/MANDATE-operator-2026-10-21-zeoagenda-v1.md
[charter]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/08577d49469623bba687fcfae6f35752006d2cb5/projects/zeoagenda/CHARTER-zeoagenda-maintainer-v1.md
[alignment]: https://github.com/rodriveracom/org-zeroemployeeorg/blob/d7afc8dbe3cc3eee6bb57a3b3799820a7115f371/projects/zeoagenda/evidence/zeoagenda/first-hour-alignment-20261022/ALIGNMENT-zeoagenda-v1.md
[agenda-source]: https://github.com/matorclawson/zeoagenda/tree/c3b01f1fe946c0bb3aba3f778c7655067735b07e
