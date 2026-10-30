# App contribution to the joint operator-work design — consolidated review v1

sow: zeoapp-SOW-34 rev13 / Agenda01rev9 / Core54 / Controlling01 / Runtime715

Evidence cutoff: 2026-10-30T11:48:17Z. Source observations below retain their own earlier timestamps; this cutoff does not refresh them.

Status: DESIGN FOR THE EXISTING Friday 30 October 12:00Z Council read. This is App's consolidated contribution to Agenda's single joint packet. It replaces App's chronological working notes as the current review entry point, while retaining their evidence. No new implementation, endpoint activation, credential, job, deployment or Council acceptance is claimed.

## Outcome and governing direction

The operator should open a private mobile workspace, see what needs judgment or follow-up, act once, and follow the same durable request through response, evidence, independent verification and actual dependent release. A card that only sends another prompt does not satisfy this outcome. First source acceptance is the ERP loop: locate uncertain/local-only work, request a checkpoint, observe the actual publication and update the registered card within 300 seconds under functioning inputs. Fakes are allowed for that source test and must be labelled. A real phone loop additionally needs actual authorized identity, ready artifacts, installed services and observed consumer behavior.

Binding inputs read: Architect's 29 October 20:26 intervention direction; 21:26 task/day direction; 21:37 identity, authority and sequence ruling; 21:44 Council bindings; 22:41/22:44 daily publishing rules; 23:00 checkpoint direction; 23:02 operator JSON direction; 30 October shared calendar direction. The source charter requires design review before integration code and native execution only in the admitted ENG-UK build account. The newer operator instructions add delivery urgency without authorizing credential or deployment bypasses.

The main-branch SOW34 base record fetched this cycle is revision 1 and does not incorporate all later directions. The old records/zeo-ledger branch fetch returned 404, not a scope denial. Current primary Architect rulings and already integrated App34 supplements supply the later scope cited as rev13 in owner correspondence. This packet does not invent a newer base-SOW publication or request permission already given.

## One authority and identity model

| Fact or mutation | Canonical owner | App behavior |
|---|---|---|
| New operator request ID, request/answer/approval lifecycle, durable events/outbox | App | One record and one WorkRef across Incoming, Waiting, My day and reports |
| Day allocation, estimates, sessions, timing and plan CAS | Agenda | Relay to owner store; never maintain a competing accepted plan |
| Observations, coverage, exceptions, verified-resolution verdict | Controlling | Retain provenance and distinction from caller-reported completion |
| Current operator authority | Connect plus App exact-person D1 | Owner-only attempt/grant/check; current check before every reserved read/action |
| Seat credential issuance and registry | Seats | Verify actual current issuer/org/audience/assignment/scope/expiry/revocation |
| Protected trust/custody, running actor and operation admission | Runtime Root / Seats | Missing supported binding fails closed; no shared-UID substitute |
| Message delivery and correlated reply transport | Messenger | STORED, delivery and acknowledgement are separate from work acceptance |
| Registered schema and rendering | Core | Real registry variants; no App-only replacement or generated executable text |
| Original artifact and dependent-release predicate | Responsible producer/verifier | Bind original bytes and designated verifier, independently observe release |

For a NEW request App alone mints wi_ plus canonical uppercase 26-character Crockford ULID, first character 0..7. The intervention ID is that work_id, not an alias. Existing source IDs remain unchanged. WorkRef is exactly {work_id, source_ref, revision}; revision is sha256: plus 64 lowercase hexadecimal characters of the immutable material. Event/plan/card counters and timing_generation remain separately typed. Unknown IDs never cause report, plan or observation upserts to mint work.

Operator authority is owner-only operator.read/operator.act and App D1 for the exact configured operator person. A second owner is not that person. The closed operator.act set is the eight interventions below, decision.publishing_notice, decision.public_release, decision.spend, decision.repo_visibility, decision.production_go, decision.gold_tag, decision.external_application, decision.outside_org_write, decision.brand_rule and review.own_content. Unknown IDs and free-text action interpretation refuse. Ordinary own-day/request actions use authenticated person/seat identity plus backend source scope, not a guessed Connect class. An ordinary task route cannot relabel or bypass a reserved decision.

Shared rodbot UID, process names, tmux, ZMAIL_INSTANCE, body actor fields, source hashes and credential references do not authenticate a seat. Actual protected issuance and verification remain live dependencies. No fixture principal is admitted to production by this design.

## Eight interventions and observable completion

| Action | Completion condition; acknowledgement is insufficient |
|---|---|
| locate_work | Target returns exact known assignment and artifact location or an explicit absence; independent source inspection confirms the location/status |
| request_checkpoint | A checkpoint answering the specified fields is durably published at an inspectable source reference and correlated to this request |
| request_update | Target returns a substantive scoped update with evidence or a named remaining gap; required source observation is recorded |
| explain_blocker | Typed dependency, accountable owner, release condition and supporting evidence are returned; unknowns stay explicit |
| request_unblock | Receiving owner acknowledges the dependency action, then the defined release condition is independently observed; a forwarded ask is not release |
| verify_delivery | Designated verifier evaluates the exact artifact and consumer predicate, returning verified, contradicted or unverified with evidence |
| request_recovery_plan | Accountable owner publishes a scoped plan with next artifact, dependency owner, proposed dates and acceptance condition; publication does not mean recovery completed |
| escalate | The existing request and its evidence reach the authorized escalation recipient and the required disposition is recorded; forwarding alone cannot assert problem resolution |

Each request freezes issuer, target, action, source subject, exact evidence snapshot, optional response deadline, predicate and verifier. Delivery, acknowledgement, response due, evidence returned, verified outcome and dependent release are separate facts. App owns lifecycle transitions; Controlling independently reports the predicate verdict. A response of done, a button press, a report commit or scheduling cannot write verified completion. Escalate the existing episode rather than repeatedly creating a new request. Preserve the original UNKNOWN send/schedule correlation during cancellation or scope changes.

## Proposed typed commands and durable boundaries

Design-only read routes are /api/work, /api/work/current?work_id=, /api/work/events?after= and scoped immutable snapshot pages. Proposed /api/work/actions dispatches a closed typed envelope: principal-scoped command_request_id, registered action_id, known WorkRef except explicit create, current material/record preconditions, typed input, and expected_plan_revision for plan mutations. Credentials and principal identity come from verified transport/session, never the body. These routes are NOT CALLABLE today.

The received ordinary operations are task.create_request, task.acknowledge, task.report_blocker, task.submit_evidence, task.record_answer, day.propose, day.accept, day.add_today, day.schedule, day.defer, day.delegate, day.decline, day.session_propose and day.session_accept. Creation creates Incoming, not an accepted day. Day deferral changes placement, not the original obligation. Delegation requires source-authorized target acceptance. Sessions require ready revision-pinned work, released dependencies, actual access and honest summed active/preparation/wait estimates. No slot grants execution capacity.

App create/change writes canonical work, immutable material, command dedup/result, event and outbox in one App transaction. Same principal/key and same intent returns the original receipt under current authorization; changed intent conflicts. A lost result is UNKNOWN and reconciles the original key. No replacement key or work ID hides uncertainty. Agenda separately commits plan CAS/dedup/history in its own store. App's durable relay records queued/unknown until Agenda's actual receipt; there is no cross-service atomic-commit claim or direct write into another owner's database.

Approval material follows the existing zeoapp.review-packet/v1 design: typed question/options/target, exact source artifact digests and order, policy scope, completion/verifier and material readiness. Compact sorted ASCII-key UTF8 JSON, no BOM/newline, no normalization, strict schema integers, no floats/NaN/duplicate keys; arrays retain declared order. Hash exact canonical bytes. Missing target bytes may yield an unready request, never a fabricated digest or enabled approval. Approval of work_id@revisionA does not authorize revisionB. Source Git SHA1, report generation time and plan counter are not review revisions.

Proposed bounds remain those already supplied to Agenda: 32 KiB projection; list 50 items and 256 KiB; events 100 and 256 KiB; snapshot 4096 refs and 1 MiB, four per principal/org and 32 global, 600-second issuing-backend monotonic lease; replay at least seven days plus live snapshot pins. Restart/expiry/gap/scope change requires explicit reset/refusal, not healthy empty state. Canonical audit/approval/evidence/UNKNOWN records are not pruned with replay indexes. Ordinary action body 64 KiB; the separately reviewed manual DB evidence route alone may allow 2 MiB while preserving Pomar's tighter semantic slot limits. Existing handler limits are unchanged.

Build snapshots from one committed local high-watermark without network fetches inside the consistency boundary. Stage complete pages and contiguous subsequent events; atomically replace projection and cursor. Authenticate every page and action before exposing scoped content. Filter authorization before grouping/counts. Overflows and missing sources retain explicit gaps and last-known age, never silently truncate review material or refresh observed_at on a fetch.

## Registered cards, current input fit and limits

The six situations are work_location, checkpoint, blocker, decision, request_status and outcome on Core's intervention card design. Project checkpoint is the justified seventh variant under the daily project-card direction. Calendar and durations are separate registered component proposals. Mantle may compose and explain supplied facts; generated prose supplies no action or authority. Action enabled is presentation only. Mobile Needs you groups decision, follow-up and waiting, with one primary action and detail on demand. Deterministic updates need no model call.

Core r26 is independently pinned: 386 manifest entries, manifest SHA256 2fc3a7215ace01d067b958ae470904293f1a07b20bebc82fa658af6c80ea3898. calendar_view_v2.draft.py SHA256 cd5deb6b09870ca836946cd3e5f2e285c02c590eb594e2dda56ed8897c3d89a9; AST parsed only. No model import, validator execution, native qualification or registry adoption. Earlier project-card checkpoint/product-proof repairs, calendar identity/date-performance/range/whole-view repairs and forecast-sign repairs are structurally received. Historical findings remain linked; they are not reopened merely because their records were integrated later.

Published calendar source v2 is pinned at a039ed8e6b224655f2e8d1ae9fe1f3fe9835ecb7, 48382 bytes, SHA256 ecab2cce6d77bb486e8ea5ab4ac221300e04249decffda68774673785eeff7e1. Explicit v1/v2 variants prevent feeding items into a rows adapter. Preserve legacy item_ref, accountable_owner, original and forecast deadlines, typed ordered revisions and completeness, dropped/not_counted, signed original/forecast date performance, source-specific coverage, old PR observation cutoff and session refresh provenance. Date performance is not active execution duration. Actual ENG timing remains unavailable.

App's placement proposal: use forecast when present, otherwise original deadline, otherwise visible undated; convert the selected instant to the explicit Europe/London date. Today is one civil date; week is it plus six civil successors, including DST and month boundaries. A forecast move never erases original lateness. Source-wide aggregates must be labelled as source-wide, not reused as filtered-view counts. Unavailable/unknown hides both dated buckets and undated rows; healthy quiet days still have exactly one/seven empty dated buckets.

Publisher primary ans_de26a350f1b57538 confirms strict >0 for both open counted deadline predicates; at zero neither is past. Another strictly past date or owner-late report can still cause late. Values are snapshots at generation, not live countdowns; done-item finish differences cannot substitute for open-item clock state. The announced 04:17 refresh with past_forecast has not been independently received in this packet; do not fabricate it in the pinned feed. The owner-supplied zero decision resolves the earlier question; it is not a new implementation wait.

Interim org chart was directly read at generation 05:10:25.524877Z: 49 seats, 10 services, 30 gaps, 463582 bytes, SHA256 023e263315942fe9e0d397502bab08c533bf6751a82157b5a843a52ecfcd0400. It was a refreshed observation at receipt, but is historical and stale at the 11:48Z packet cutoff; no later collection is inferred. Seats reports session repeat600 and failed/unloaded LaunchAgent, so reboot survival is not proven. Freshness does not prove authenticated actor binding, health, progress, durable five-minute collection or installed App. Replacement chart742 acceptance remains separate.

## Real work, existing answers and publication

Use the actual OPERATOR-TASKS.json until replacement. Preserve source IDs, per-item updates and evidence links; unknown operation/revision prevents execution but need not hide a readable row. App directly read the refreshed 17-item file at 55e51ace9df8e9fbbe39a6530fd2b8b2ab4fd71c: source operations/revisions were incomplete, as Architect acknowledged. A later announced refresh is not adopted here without actual immutable bytes. No title hashes, placeholder wi IDs or backdated App outcomes.

Pending pilot inventory is an owner-backed Rasa figure-pair review, a ProfRod-links choice within Rasa issue 1, and Connect Tailnet-copy evidence. The full-text review source ID is not the image-pair review ID. Actual current pending status must be rechecked at creation; source calendar done flags alone do not establish an operator answer. Original publishing channel/hold decisions and the DB read were answered/performed outside App; do not ask again to manufacture a phone pilot. Pomar's inventory verification and five-extension graph are real records, not a live phone task or restore acceptance. Tailnet command Council review is closed, while saved-file copy evidence was absent at the last owner observation. Figure assets and final source-policy classification remain actual producer inputs; no engine route or review pixel is invented.

Rasa link sources are the exact r28b reader/preview at c29f060d779734bca6e99619f5c366692a6ee31a, both 6841 bytes, SHA256 45d6b20492c31b79acc65778d2d698739241801d005672346a69d35750f3cd32. The earlier ProfRod newsletter reference was the wrong issue. An owner-reported later completion does not authorize silently substituting its bytes. Asset origin, human review and any outside-publication decision remain distinct.

Social calendar shares the Today/week presentation but retains separate scheduling and authority. Exact daily destination/text/thread/media/order/time-list approval expires at the next Europe/London midnight; additions or changed material cannot inherit approval, and no expired backlog burst is allowed. Connect owns the sole dispatch approval/occurrence ledger; App owns request/answer audit and projects current Connect state. X is copy-only, TikTok inbox is not published, GBP is dropped, ten-per-day cap is unapproved. No email path, new provider credential or competing bot/poller is introduced.

Connect day-list design repairs are structurally received through addendum 4: atomic begin_dispatch current checks; stable occurrence identity across approvals; generation/approval-version/packet/destination/op/key fencing; duplicate begun outcome means NO_SEND. Native SQL concurrency/restart/provider behavior remains untested. Telegram shared-client notices propose durable consumer commits and correlated notice receipts; ACK/open-request does not approve work or prove a reviewed App view. Client raw-batch privacy and read/effect-ack compatibility remain finite contract gaps. No Telegram ingress is installed.

## Acceptance, sequence and remaining owners

The accompanying acceptance matrix identifies exact positive/refusal/crash/consumer cases. It is a design acceptance checklist, not executable test output. Core S1 schema/registry/fixtures/tests gets post-Council scheduler priority ahead of voice gates. Source ERP loop target remains 31 October 18:00Z with labelled fakes allowed. Real phone loop is conditional on S1 gated and merged, then first hour after merge, plus actual identity, deployment and ready-task prerequisites. Architect owns the Friday 18:00Z consumer-time update. No new product approval is requested merely because this packet is consolidated.

| Gap to acceptance | Receiving owner / existing reference | Required next observable result |
|---|---|---|
| Joint design review | Agenda lead / Architect 21:37 and 21:44 | Single indexed packet, Council disposition before integration code |
| Core registry/runtime behavior | Core54 / exact r26 draft | S1 implementation and independent exact-head gate/merge; no App-only substitute |
| Actual seat credential and protected custody | Seats issuer / Runtime Root, Council 21:44 | Supported trust/issuance/current revocation verifier and refusal evidence |
| Operator current authority | Connect19 / renamed classes and D1 | Migration, registered current checks and real admission proof |
| Incremental observation and due timing | Runtime715 / Controlling / Agenda | Adopted source events/collector/registrar and measured <=300-second loop |
| v0 activation C1-C6 | Runtime Root / App34 PR130 conditions | Actual host/interface refusal/revocation/private boundary and device observation |
| Real task material and predicate | RasaOps / Connect / respective source verifier | Current immutable assets/options/copy receipt, real identity and matching verified release |
| Telegram optional consumer | Integrations04 / Messenger / App | Resolved custody/privacy/ack contract and its own gated integration |

Product source PR130 is merged and exact-source R4 full verification passed; that is source qualification, not installation. No source edits or native jobs were started by this design cycle. Normal maintainer review, independent sensitive review, Architect sequencing and supported merger/deployment paths still apply. Source and records publication must not be mistaken for consumer acceptance.

## Evidence and current disposition links

- Product source: https://github.com/rodriveracom/zeoapp/pull/130 (merged).
- R4 evidence: https://github.com/matorclawson/zeoapp/tree/0d08a93dc1acea398887283c7390fd7601b7c46a/docs/evidence/appv0-872d-native-R4-result-20261029
- Canonical policy and owner joins: org PR1598 integrated at 0eeb7f7e9c8a984e79c2c4308de90b39ae065114.
- Calendar source and historical findings: org PR1631 integrated at 48b2dd1b6758d6be123cdc45d2ed97dc7ed28b1a; PR1632 at 9683b64cfe3bbcd2a1166dfbe292a8223cd78378.
- Calendar range/whole-view repair: https://github.com/rodriveracom/org-zeroemployeeorg/blob/9d26d0569c6c18c562e7b10a5e57c2c594ea622c/projects/zeoapp/design/CORE-R23-CALENDAR-STRUCTURAL-CLOSURE-20261030.md
- Forecast-sign repair receiving: https://github.com/rodriveracom/org-zeroemployeeorg/blob/c3daf83cb2c42fe2487a24af1dbdc497d797ebb7/projects/zeoapp/design/CORE-R26-CALENDAR-V2-SIGN-REPAIR-RECEIVING-20261030.md
- Activation conditions remain in projects/zeoapp/sow/zeoapp/zeoapp-SOW-34-PR130-preactivation-C1-C6-20261029.md. C2 host-not-process residual-risk receipt is received; remaining actual deployment proofs are not supplied by the source gate.

No standing timed wake or native job is asserted. Existing same-seat Messenger delivery can resume owner-input work. The exact next independent App action is to turn this reviewed design and acceptance matrix into covered source changes after the existing Council disposition, retaining source-only and native/consumer gates as separate stages.
