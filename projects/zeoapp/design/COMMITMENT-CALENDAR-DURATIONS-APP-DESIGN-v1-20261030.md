sow: zeoapp-SOW-34 rev13 / Agenda01rev9 / Controlling01 / Core54 shared view design

# Commitment calendar and durations: App receiving for Friday packet

Cutoff 2026-10-30T03:36:58.844607+00:00. Actual Architect P2 msg-architect-architect_app_calendar_card_20261030,03:34Z: Controlling publishes commitment calendar and durations as Markdown+JSON from06:00Z today; add Today/seven-day calendar and durations cards to singleFriday12Z App design; operator social calendar uses the SAME view. Read/no reply. This is authorized design extension, not an observed publication, registered component, implemented UI or new scheduled job.

## Shared calendar view

One maintained Core registered calendar presentation, with Today and seven-day scope, shared by commitments/Agenda and the operator's social media calendar. No App-only calendar renderer or parallel scheduling store. Proposed date scope: operator Today in Europe/London and today plus six following local dates; display timezone explicit and range bounds converted from actual zone rules, never7*86400 at DST. Controlling's06:00UTC run remains a UTC report cadence, not the user's local-day cutoff or proof of scheduler installation.

Canonical source identity and lifecycle remain separate from shared presentation. A commitment refers to its actual source/WorkRef (existing legacy source IDs preserved); a social post refers to its canonical post/work/review packet and Connect approval/outcome. Sharing a dated view does not turn scheduling into work acceptance or public-release permission. Domain badges/filters and source state make the kind of dated fact clear.

| Calendar data | Required semantics / owner |
| --- | --- |
| source identity | Exact existing source id/ref, project and actual WorkRef/digest when adopted; unresolved identity visible, no title-generated ID |
| when | Absolute timestamp/offset or explicit all-day local date, timezone, time_kind due/target/scheduled_not_before/session with source semantics; absent remains undated |
| item state | Actual source lifecycle and observation time; domain-specific approval/delivery/verification facts retained, no normalization to fake done |
| accountable owner | Source-owned responsible seat/person binding, not preparation label or runtime process impersonation |
| lateness | Adopted Controlling late indicator/policy with source cutoff/reason; actual due vs completion/supersession facts needed, unknown marked as such |
| evidence | Immutable report/data refs and per-source observation/collection cutoff, partial/denied/stale status and link to owned source |
| social details | Exact approved text/thread, actual media preview/digest/order, destination/time, Connect daily approval/expiry/current state and precise public/private/inbox/manual outcome |

Late commitments are visibly marked and distinguish due from estimated target. If viewer derives current late display, it must use the received due-policy and actual completion state with trusted clock, never a running process or an acknowledged message. Unknown completion/time remains unknown, not automatically late or on time. A fresh report fetch cannot rejuvenate old source observations.

A social scheduled time means 'not before', NOT a commitment deadline or authority to publish. Held/unapproved/expired posts stay held/visible for explicit new-day list approval, never become auto-dispatched because their time passed. Past social slots show their actual state/reapproval need without applying an unrelated commitment-overdue policy. Expiry remains Europe/London next-local-midnight and unchanged current-dispatch/claim-generation rules. Exact preview/current identity precedes approval, X copy only, inbox/private distinct from published.

Use existing bounded projection/snapshot/scope policy. Filter authorized projects before counts/group/range/sort; empty source vs unavailable source distinct, preserve last labelled stale snapshot on a gap. Undated items stay visible in a separate undated section rather than assigning midnight. Missing report/timestamp yields unavailable/unknown date scope, not empty healthy day. No task creation on render, range change, filter, refresh or observer upsert.

## Durations card

Controlling owns JSON metric names/definitions and provenance; Core receives closed presentation fields and App renders source facts. Do not pre-adopt invented source enums or derive measurements from prose. Proposed display includes item/project/phase, metric label, value+unit when known, observed period/as-of, measured-vs-estimated quality, source/evidence/censoring, and open/closed observation state. Link to the same underlying work, never a second duration-task identity.

Keep distinct: actual active execution, elapsed lifecycle/waiting and owner estimate/planned time, only if Controlling actually supplies each category. A native common T0/E is a deadline window, not a measured duration. A running process/log timestamp is not execution evidence. Acknowledged mail is not work start. Actual event timestamps must be source-backed; crosshost/unknown clock arithmetic is not a measured result. Do not synthesize missing start/finish or report zero for absent duration.

For open intervals, display 'in progress/as of' or source-censored elapsed only when an actual start and adopted clock basis exist; no fabricated completion. Duration from start->finish uses the source's supported clock/provenance; negative/inconsistent interval is UNKNOWN/source error, not abs or clamp. Total-vs-active-vs-wait metrics are never summed or compared as equivalent without source definition. Estimates shown explicitly, never silently promoted to measured actual.

Dates/ranges follow the received report coverage; the card states which intervals/endpoints/sources it covers and any stale/partial records. No performance claim, throughput/SLA or provider-capacity inference from a pretty duration chart. Underlying real execution result and completion evidence remain separate.

## Actions and source join

Existing checkpoint/unblock/explain actions use the SAME current App intervention/ordinary-source work path and canonical identities already received. Calendar/card display enables no new command. Reschedule/defer/propose session/accept day use only source-owned registered actions/current scope; moving an item does not change a commitment due or a content approval. No new operator class or runtime admission from this view. Durations display itself does not create recovery tasks or a timer.

Ask existing owners for finite receiving: Controlling first actual06:00 JSON/Markdown immutable refs, schema/names/bounds/coverage/late-policy and metric definitions/clock quality; Core closed registered calendar+durations mapping in existingFriday12 packet; Agenda actual due/target/no-earlier-than and canonical work/source binding. Owner schema may rename all proposed descriptive fields; no duplicate API/data model is adopted. Request source publication event once, not repeated polling or a parallel report job.

## Meaningful acceptance cases after governing source review

- Same Today/seven-day view renders actual commitment and social rows, retaining independent domain states and IDs.
- London DST scope/day labels correct; fixedUTC06 report cadence not confused with local publishing expiry.
- A due incomplete commitment is late only under actual adopted policy; scheduled-but-unapproved post is held, never an automatically late release.
- Undated, missing source, partial scope and stale snapshot remain explicit; refresh cannot create a task or reset source age.
- Measured closed duration, an open/censored interval, owner estimate and unknown interval remain distinguishable, with no false zero/finish or crossclock synthesis.
- Scope revoke hides unrelated data/counts; actual approval/action checks occur server-side, not from label or chart state.

Authored design acceptance cases, NOT executed tests. Current App receiver/calendar/task/media APIs and actual Controlling reports/collector/daily scheduler are not made live by this note. Friday12 joint design receives these cards, implementation under existing Council/source path; first real view at App activation remains unbound.

Continuation: existing owner-input publication/schema Messenger wakes; no new timer, scheduled run, native/provider job or auto-check claimed. Next concrete result is owner-backed schema/card join with actual report refs in SAMEFriday12 packet. No p2 reply; send substantive design contribution to the owning projects and existing add-only records lane.
