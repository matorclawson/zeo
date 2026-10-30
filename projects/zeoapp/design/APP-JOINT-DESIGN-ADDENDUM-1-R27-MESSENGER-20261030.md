# Joint App design addendum 1 — r27 counted rule and Messenger delivery

sow: zeoapp-SOW-34 rev13 / Agenda01rev9 / Core54 / Messenger28 / Controlling01

This updates the App consolidated v1 contribution already delivered as msg-zeoapp-app-joint-design-consolidated-v1-20261030T1148Z. Same existing Friday12 Council packet, no second review queue. It supersedes r26-only counted wording and the earlier sender-state-read uncertainty; frozen v1 files remain preserved. Evidence cutoff: 2026-10-30T11:51:43.527809+00:00.

## Current Core input, independently inspected

Core r27 manifest: 394 entries all byte/hash matched, SHA256 59e5a07bed7d0718a3fdec4612b77a7145054c11c861af7301b1963a8b2758ed. calendar_view_v2.draft.py SHA256 8aaf3327274645f447d2912674eeb40b2e6b6c43d93ce1425c707d324fe70869. AST parsed and r26->r27 diff read; no model import, fixture/data script or validator execution.

R26's dropped iff not counted was too narrow. R27 now defines counted as not dropped AND not a conditional waiting for activation; lateness not_counted tracks exclusion. An activated conditional is counted unless dropped. This is a substantive current draft repair, not a re-opening of the earlier sign finding. Counts require live = rows - dropped - conditional_not_activated. The copied 11:18 source has 55 items, 52 live, 2 dropped and 1 pending conditional, including open flashcards-pilot6-drawn excluded until activation. Its exact copied bytes are 73010, SHA256 37c8c40cd56506c85e64dc9c7471c8f7f0fa16c7b1ce120d8b863e84c58661ad. App read the copy directly; immutable publisher commit and live currentness are not independently established by this copy.

Treat that source as a separate versioned observation from a039ed8e, not a rewrite of the 03:51 original. A pending conditional remains visible with its activation condition and not_counted state; do not label it done, dropped, late or on-time solely because it is excluded. Keep author reports of 0 violations distinct from executable App validation.

Additional design acceptance case CAL08: pending open conditional is uncounted with not_counted lateness; activation makes it counted unless dropped; a dropped conditional never becomes counted. Counts reconcile without deleting the visible waiting item. Expected source controls and boundary fixtures must run after implementation; NOT_RUN here.

## Messenger owner contract received

Read the complete Messenger note at /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/intervention-delivery-20261030/DESIGN-intervention-delivery-and-correlation-v1.md and independently matched SHA256 63a7dd28548652555e7ef2968308c17954da7e9ba8fda9ab9c8a52d17b5aa19f. Owner's deployed-source and live export observations are reports, not App-executed API tests.

App adopts this delivery design: one target-specific immutable outbox envelope for each intervention, delivery revision and registered target. Key iv1- plus the first 60 lowercase hexadecimal characters of SHA256 over intervention_id NUL delivery_revision NUL target_seat, fixed 64 characters. Delivery revision is the App-owned monotone transport/episode revision rendered deterministically; it is NOT WorkRef.revision, which remains the canonical material digest. Persist the exact key, body, target, priority and frozen bytes before sending. Body first lines are Intervention-Id and Action-Rev by convention only; the store does not authenticate them. Key-to-intent mapping and conflict evidence remain in App; a truncated-key collision refuses changed content and never causes a silent new key.

Retry an uncertain send with the same key and byte-identical content under current permission; never use the clock to regenerate its body. A correction or escalation is an explicitly authorized new delivery revision quoting the earlier message ID, correlated to the same canonical request episode. It is not a reminted work item or an automatic repeat. A multi-recipient change cannot reuse the same key; use one registered target per envelope. ERP routing is zeoerp under the owner's current registry contract, not a guessed alias.

Bind actual answers by store in_reply_to, not reply prose or body headers. Messenger answers once; a correction is a new correlated message, not an overwrite. Delivered means stored for the recipient, acknowledged means read, answered means a reply exists. None means accepted work, verified completion, actual provider consumption or wake success. App still evaluates the completion predicate and Controlling independent evidence/release.

The supported API POST /v1/export reports sender-visible recipient state. Its since is MESSAGE CREATION time, not a state-change cursor. App must collect from its oldest unresolved send creation bound so a later answer/read on an old send is not skipped, keeping immutable message correlation. One bounded collector call per interval, never per card. The remote CLI export verb is absent; do not invoke it or substitute outstanding-received mail. Export overflow/error keeps status stale/unavailable and preserves unresolved correlations; never falsely close work to shrink the window. If bounded oldest-open windows cannot fit, require owner-supported exact lookup/pagination before claiming complete status, rather than guessing a change feed.

Owner reports intermittent 11-20 second stalls and a 71-second read. This exceeds the earlier PROPOSED 60-second collection/transport budget for at least one observed call. Therefore the five-minute target needs measured whole-loop tests and explicit scheduling/timeout accounting; the old numeric budget is not established performance. Do not weaken the 300-second acceptance predicate or claim a functioning collector from the API note. No new polling process or durable schedule is installed by this addendum.

Additional acceptance cases MSG01: an old unresolved send answered after the last poll appears in the next oldest-open export window; MSG02: lost response yields same-key identical retry and one stored message, changed content conflicts, actual reply correlation uses in_reply_to; MSG03: export stalls/overflows retain stale state and UNKNOWN, without per-card reads or false closure. All remain NOT_RUN by App. Messenger is the owner of its offered existing31Oct18 live contract test; App supplies these consumer cases, not a competing Messenger implementation.

## Unchanged boundary

Single App durable lifecycle and exact-person authority remain mandatory. No API credential, protected custody, collector deployment, native job, new operator ID or consumer approval was created. r27 and this Messenger receiving are design inputs; source implementation follows the existing Council disposition. Agenda is the joint packet lead. Existing incoming Messenger wakes are supported; no timed continuation is registered by this addendum.
