---
design: cross-host-seat-health-v1
project: zero-employee
genre: design
created: 2026-10-14
status: OPEN
---

QUESTION: Should Runtime collect bounded authenticated owner-signed health snapshots independently of orgchart calls, with a durable alarm outbox, rather than fetch every source afresh on each orgchart invocation?

APPROACHES:
- name: Independent bounded collector, cached coverage projection and alarm episodes
  evidence: Pomar proposes120s observations,300s expiry and authenticated signed GET. Messenger's a7a01d94 named-post reader reports0.20/0.30/1.12s for1/8/64 posts; doctor takes46s. The paid failure was an ENG guest that could not reach mail, so its own status cannot be the collector's trigger.
  tradeoff: Gives orgchart/App one fast bounded read and continuous alarms without a UI or model turn, but requires admitted collector custody, durable replay protection/outbox and an independent collector-age observer. None is installed by this note.
- name: Fetch and join on every orgchart invocation
  evidence: Local passive session metadata and a post-by-name lookup can be read without changing a mailbox. The current roster route is expensive and remote owner endpoints are absent.
  tradeoff: Avoids a new standing collector initially and can support an explicitly requested diagnostic, but UI frequency/host failures control detection latency. It cannot claim continuous criterion14 coverage when nobody calls orgchart.

NOT DECIDING HERE: Endpoint/service activation, health key or reader credential enrollment, UID/provider grants, shell/SSH access, production seat migration, authoritative ledger-writer adoption, existing-agent stop/restart, or criterion14 acceptance. Authenticated owner-signed GET is already reported as the Architect's transport choice; SSH is excluded, including interim use.

## Evidence and current grade

This answers REQUIREMENT-seat-health-visible-to-architect-v1 item4, requirement prefix9bfd7754, alongside Messenger item5. Council's exact acceptance JSON is6efae58aac698dd629cba72707649f97daf5b9a2379a041fdcd4323618c8d7bc at org8a52510e:projects/zero-employee/evidence/zeo-rt/sow523-20261014/criterion14-council-exact/items-v1.json. It requires14 criteria,24h healthy pilots with zero false formal alarms, two owner-injected faults observed by Council and iMac attach. This note supplies a contract and qualification plan, not a pass.

Owner inputs are preserved in sow527 evidence. Pomar's17:23 proposal publishes pomar.seat-health/v1,32KiB,120/300s and outside-guest canaries; ef5a4ee only qualifies declared Codex policy/source, not canaries/live attestation/route. Its17:53 update relays Architect ans_2453a82fdd51af87 choosing authenticated owner-signed GET; RT cannot independently read that reply in its mailbox, so the owner relay is recorded as such and Architect confirmation is requested. Pomar-cc6db8275 reports its own30-package race/verify passes, passive body-free patterns,200-line pattern scan and private-copy executable receipts; this is not RT source qualification or installation. Apple platform binaries cannot use that copy scheme. Acceptance_known or hook finish(known=true) is not independently proved tool success.

Messenger contract rev-b is exact e7c800922477b766d8e8c9348f42436aac4086cfa606393e8bd62fd8827e4161. Its title still says DESIGN/nothing built and its latency says unmeasured; the later owner report a7a01d94 separately establishes a proposed fork implementation/one-run measurements and adds log_delivered_at. No remote endpoint or roster reader is built by that return. The conflicting older text is retained, not silently upgraded into installation evidence.

## Read-only owner route and trust boundary

Proposed endpoint: GET /v1/seats/{registered-seat}/health through an owner-controlled authenticated HTTPS gateway on the admitted tailnet. GET supplies no shell, command, socket path or arbitrary host. RT follows no redirects, enrolls no payload-supplied keys, and never exposes the same-euid sessiond control socket. Transport authentication and payload signature are separate checks. Exact host/server identity, reader principal, allowed seats, public health verification key/algorithm/domain and producer release pin must be enrolled independently by their owners and reviewed. Until then route=UNSUPPORTED and coverage=UNKNOWN; an existing result-envelope or codesign key conveys no health authority.

Sign the exact bounded UTF-8 payload octets with a fixed health-domain prefix; the signature carries an enrolled key id/algorithm. The reader verifies bytes before parsing, with strict byte/depth/cardinality limits and duplicate-key refusal. No reserialization-based signature comparison. Payload must bind host_id, seat, environment_id, root session_id, process identity, incarnation, declared_profile_sha256, producer_source_sha and producer/key scope. Rebinding, key rotation, producer restart or sequence reset requires an independently enrolled epoch/incarnation transition. A payload never authorizes its own transition.

The host wrapper emits observations from outside the guest/model. A guest network cut must not prevent the owner endpoint/outbox from reporting it. Total host loss is a coverage/expiry event at RT, never an empty successful list. Owner probes execute in the declared guest/account/policy context; a broader host process successfully writing a file or reaching the network cannot prove the agent's narrower permissions. No raw environment, screen, prompts, command/output bodies, auth material or protected session transcript enters this route. Codex policy/model/effort reads are metadata-only and bound to the exact root session; argv/default settings cannot satisfy a live-policy observation.

## Closed observation and orgchart contract

Proposed view schema: zeo.seat-health-view/v1. One row per independently registered host/seat/environment binding, including offline/unsupported/missing records; duplicates and inaccessible hosts are visible defects. `complete` means expected cardinality reconciles, never healthy. Each fact is `{status, observed_at, source_kind, source_digest, value}` with status in OBSERVED/UNKNOWN/UNSUPPORTED/STALE/INVALID. Absence cannot become false,zero,empty,stopped or healthy. Old incarnations never fill gaps in the new one.

| Input | Owner and meaning | Refusal/unknown boundary |
| --- | --- | --- |
| Declaration and inventory | Registered host/seat/environment/profile/source pin | Payload cannot create seats or redefine policy |
| Process | Verified host boot/user/PID/birth/session/incarnation | PID alone, TTY or screen output is insufficient; reused/duplicate identity is visible |
| Live policy/model/effort | Owner-observed live metadata plus timestamp | Mid-turn changes reflected; missing startup metadata is pending UNKNOWN with declared deadline |
| Canary | launch/resume id and separately witnessed write/delete, fetch, nonce-mail and live-policy results | No model-produced success; no real peer notification for each probe; missing admitted probe route=UNSUPPORTED |
| Tool progress | Independent operation outcome/error/exit observation, bound to incarnation | lastPTYbyte, known acceptance, hook completion or self-report cannot become successful tool result |
| Session diagnostics | lastPTYbyte, optional actual render-change time, versioned possible_* pattern flags | PTY timestamp is not rendered screen change; possible flags are diagnostic only and never formal alarm/readiness evidence |
| Mail | Last sent/ack/answer metadata and named heartbeat target entries | Creation or log_delivered_at means mailbox entry, not session delivery/read; acknowledgment never means accepted work |
| Commit | Exact last witnessed owned repository commit and observation | Not proof of current work progress or release |
| Environment | Guest-context disk/network probe with source/time | Host network reachability cannot substitute for guest network |
| Work membership | Fresh authoritative ACTIVE SOW/assignment/lease and occurrence | Private run-state or a file named ACTIVE is not a writer receipt; missing authority stays UNKNOWN |

Proposed presentation gives host/environment/session, declaration vs live facts, coverage/freshness, authoritative work membership, last independently successful tool, mailbox/heartbeat observations and active alarm episodes. It names unsupported capabilities instead of advertising a healthy seat. This extends the existing orgchart receiving boundary, including its still-unproved real PID/birth/session metadata and full pilot; it does not transfer the scoped513 test pass into remote coverage.

## Freshness and replay protection

Proposed owner sample interval120s, expiry300s; RT independent collection interval at most120s. Every payload has monotonic decimal sequence within an enrolled epoch, observed_at and expires_at. Repeated unchanged signed samples may remain cached until their original expiry but must not refresh freshness. Sequence rollback, same-sequence conflicting bytes, unknown epoch, wrong identity/profile/source/key, invalid signature, impossible timestamps or excessive future clock skew become INVALID with visible coverage. Proposed allowed clock skew is30s, requiring pilot clock evidence; no host clock is accepted merely because a sample claims it.

Persist replay watermarks and source digests in a reviewed sole-writer journal. Restart without that custody cannot reset watermarks and report healthy; it must reacquire enrolled state or report UNKNOWN. Source timestamps and RT receipt monotonic elapsed time are separate. A timeout/corrupt response preserves the last record's original age; it cannot renew the lease. HTTP401/403/404, truncation, wrong cardinality and whole-store failure each have distinct bounded reason codes. Candidate30s transport timeout and document limits are proposals to qualify, not measured SLA.

## Four formal alarm predicates

| Alarm | Required independent evidence | Trigger |
| --- | --- | --- |
| CANARY_FAILED | Fresh bound owner canary receipt with an explicit failed step | Immediate next collector tick; show step and declared/live policy when relevant |
| DECLARATION_MISMATCH | Fresh independently observed live value differs from enrolled declaration | Next tick, with exact field/expected/observed values; no argv or prose comparison |
| ACTIVE_NO_TOOL_SUCCESS | Fresh authoritative ACTIVE membership continuously covers30m and a trusted complete tool-outcome observation window shows no successful tool | At30m; a missing observer creates a coverage defect instead of inventing an empty success history |
| MISSED_HEARTBEAT_STALE_HEALTH | Authoritative post id, target seat/incarnation, occurrence and deadline; no target answer after deadline; health absent/stale at that occurrence | After one missed heartbeat, not a two-answer chase threshold |

UNKNOWN/INVALID coverage is always visible, including collector failure, missing tool authority, unsupported producer and duplicate identity. It is an operational coverage diagnostic, distinct from the four evidence-backed formal alarms. No possible_panic/read-only/prompt pattern alone fires a formal predicate; quoted source text and a legitimate approval prompt must not create a false formal incident. Formal alarm episodes retain their evidence if later coverage goes unknown; they resolve only on independently verified corrected facts or an owner disposition, never silence.

For heartbeat joins, RT takes the post/target/deadline from the authoritative ledger assignment, not body search, aggregate urgency or project_id (owner's200-post sample has project_id=null). Fetch at most64 named ids per local call; join target log_answered_at against its own deadline. A sibling recipient's answer cannot clear this target. Missing recipient, recipients_truncated with target omitted, malformed/not-found id, exit5/no document, stale transport or conflicting occurrence is UNKNOWN. Ignore the optional owner's overdue flag when per-post deadlines differ. Source log_delivered_at is mailbox delivery only. A read-only health fetch must not acknowledge/answer/mark-told or mutate mailbox files.

## Delivery, outage and latency budget

Episode identity binds enrolled host/seat/incarnation, alarm kind, ACTIVE/heartbeat occurrence where applicable and declaration digest. First/last observation and source digests persist. Send one durable transition notification and bounded reminders to Architect via reviewed Messenger outbox with a stable message id; retry the same occurrence/id after a lost ack, never manufacture a new incident or action. Alarm sender is the external collector/owner, not the faulty seat. Notification includes an assigned monitoring/incident SOW reference, typed reason and safe metadata; its operational SOW/custodian must be assigned before activation.

Publishing an alarm, mailbox delivery, Architect session receipt and acknowledged reading remain distinct timestamps/receipts. Criterion14 requires the independently observed Architect delivery path within10m; an outbox write or silent CLI zero cannot satisfy it. If the collector's host/mail path is down, owner failure retention and an independent Architect-side age/coverage observer must expose the gap. That observer and outbox are dependencies of the existing supervisor programme, not an invented currently installed service. No unknown non-idempotent wake/send effect is automatically replayed.

Proposed worst-case host-loss budget:300s expiry+120s poll+30s transport+30s join/outbox+60s delivery+30s clock skew+15s scheduling margin=585s. This leaves15s under10m and must be measured end-to-end; missing a bound refuses criterion14. Fresh canary/policy faults use the shorter sample/poll path. Periodic guest-context network probes must detect a network cut independently of startup or heartbeat cadence. If heartbeat deadlines are longer, the missed-heartbeat predicate cannot by itself meet10m; no assumption about current heartbeat period closes that gap.

## Qualification and delivery plan

First deliver owner-agreed schema and exact public producer/consumer pins; Council reviews shape/alarms/fault boundaries, then Architect sequences the pure Runtime consumer source. Owners provide their approved authenticated read-only route and enrolled public bindings separately. Build no key/service/SSH path in the pure consumer contribution. One admitted normal ENG receiving gate qualifies pinned decoder/join/freshness/episodes; record original id, source/base/tool pins, full terminal receipts and unknown outcomes. Installation and pilot require their separate release authority.

Required inert controls include valid fresh row, missing host/seat, unknown field/value, duplicate identity/key, wrong profile/incarnation/key/domain/signature/source, rollback/same-sequence conflict, expired/future/unchanged replay, truncated/oversized/deep/duplicate-key JSON, cached error age, ACTIVE authority missing, tool known-but-error/unknown, PTY-only progress, quoted pattern false positive, sibling heartbeat answer, missing/truncated target, malformed/id failure, whole-store exit5, lost notification ack with stable-id resend, collector outage and restart with lost replay custody. These are proposed tests, NOT_RUN; no mock case qualifies the transport or pilot.

Council witnesses owners inject wrong sandbox and guest network cut into dedicated pilot environments. Nobody diagnoses via screen and the faulty seats send no explanatory mail. Record fault time, independent source observation, collector predicate, outbox occurrence, actual Architect delivery/receipt and elapsed duration. Keep three healthy Codex pilots (profrod-book/profrod-profiles/zeonewsroom-scout) plus the dedicated qualification-only Claude environment within their prior roster rules; healthy pilots get zero false formal alarms over24h. All other14 criteria, resource/isolation/stop-unknown/reboot guards and iMac attach remain mandatory. No existing seat migration is justified by this design or owner unit tests.

Requested review: choose collector vs on-demand scope, confirm the relayed GET ruling, and amend exact schema/freshness/receipt/alarm semantics. Owners supply missing tool-success, key/route, registry/ACTIVE/HB/outbox and remote-read bindings. Current operational outcome stays UNSUPPORTED until those dependencies and actual fault/delivery evidence are admitted.
