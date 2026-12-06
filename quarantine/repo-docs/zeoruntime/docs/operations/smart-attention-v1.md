# Smart attention, source increment

`zeo org-tools registry attention-plan --config CONFIG --observations EXPORT
--history HISTORY` emits an offline `org-attention-plan/v1` JSON intent. It uses
the same bounded, strict regular-file reader and current session/observer bindings
as `registry live`. It never queues a prompt, sends mail, installs a service,
restarts an actor or renews a lease. M1 activity freshness remains enforced.

`org-attention-history/v1` contains `keys`, `last_nudge` (seat to original
reservation time), and per-item `focus` budgets. Each focus budget retains
`first_at`, `through`, `until` and charged nanoseconds `held`. A live adapter must derive them from the retained notice
journal, including UNCERTAIN attempts, never an actor assertion or a reset empty
history. The offline command leaves history unchanged. Observation sequence
acceptance, authentication and durable clock continuity remain adapter duties.

Fresh complete `mail.asks` supplies unread p0/p1 items. p2 never generates a
nudge. Optional fresh complete `work` contains `observed_at`, `complete`, and at
most 128 `items`: `id`, `revision`, `owner_seat`, `priority`, `state` and `since`.
Only this seat's CHANGES_REQUESTED PRs or owner-admitted ACTIVE tasks are
candidates; RESOLVED items withdraw
attention. The source owner supplies review facts through admitted metadata;
the actor cannot invent its own review, progress or receipt.

A completed turn idle for 20 minutes with an open ask, own PR repair or owned active task produces
one NUDGE at the configured first activity bound. The second configured bound
(default 45 minutes) produces a STALE intent for the Architect. New pending work
does not reset the actor's original idle clock. Original mail delivery age also
triggers the configured p0/p1 first and second bounds. Priority p1 honours focus
bounded to 90 minutes, without resetting item age. `focus_updates` are proposed per-item cumulative
budget charges; `RecordNoticeFocus` must persist them under the same admitted
policy and execution fences before any delivery. Reopening or a consecutive
focus block cannot reset the spent budget. Unobserved intervals are charged
conservatively; missing samples cannot grant extra focus time. Budgets are
independent of cosmetic policy edits and do not disappear when notices rotate.
Ordinary nudges are at least
15 minutes apart per seat; p0 bypasses cooldown and focus, but still waits for a
fresh completed-turn boundary. RUNNING and UNKNOWN turns never receive a nudge.
Each directive names its recipient: NUDGE to the observed seat, STALE and
WAKE_UNREACHABLE to architect. No alert is routed implicitly into an active turn.

Each stage batches due items into `N waiting: top-item, p0/p1`. It carries keys
bound to seat, session, observer, relevant policy/binding digest, item kind, ID,
revision and stage. Original occurrence times are retained separately as
`origins`; changing a reported timestamp cannot re-arm the same key. Withdrawal
is checked before decision and must be rechecked at the delivery boundary.
The directive still carries the full exact configuration digest for admission.
Cosmetic policy/navigation or other-seat edits do not re-arm the stage key.
Policy or session changes require independent admission; a body cannot reseat
its authority. STALE dedupe is distinct from NUDGE. No acknowledgement means
material progress, and useful progress remains separately recorded.

A current wake route UNREACHABLE with a stable failure ID overrides WORKING in
the chart and creates one p0 WAKE_UNREACHABLE intent for the Architect. Repeated
polls and altered timestamps do not re-arm the occurrence. Only an owner-bound
new failure ID after recovery denotes another occurrence. No actor prompt is
attempted through a failed route. Missing route coverage remains unknown.

The existing `standingrecovery.Store` has optional exact-admitted `NoticePolicy`:
Seat, Session, Observer, Digest, CooldownSeconds (900–3600) MaxNotices (1–256), RetentionSeconds (at least cooldown, up to 86400) and
MaxArchivedNotices (1–8192).
Digest is `AttentionPolicyDigest(CONFIG)`. It belongs to the supervised notice
dispatcher policy; it does not grant the observed actor a new execution lease.
Legacy policies omit Notice and preserve their existing digests.
`ReserveNotice` consumes current supervisor and dispatcher execution fences
inside the existing authority/store transaction. It durably reserves UNCERTAIN
before a caller may attempt one submission. Only `first=true` permits an attempt;
exact replay returns false after reopen, overlapping keys refuse, and all stages have a bounded active-window quota. Terminal attempts older than
RetentionSeconds rotate to immutable archive records and consumed-key indexes;
UNCERTAIN attempts never rotate. Archived keys remain consumed across reopen.
Archives have separately bounded notice/key counts (8192 keys maximum), never
automatically deleted. Quota, archive or focus-metadata failure persists a
NoticeHealth occurrence addressed explicitly to architect, stage WAKE_UNREACHABLE,
priority p0, outside the ordinary notice pool. ErrHeld therefore means loudly
unavailable delivery; the live adapter/doctor must surface NoticeHealth even
when ordinary notices cannot be reserved. It may clear only after successful
recovery/reservation, not a poll or lease renewal.
`RecordNoticeOutcome` binds a receipt digest to QUEUED or FAILED_NO_EFFECT;
neither means read, continued work, lease renewal or a successful provider effect.
UNCERTAIN and failed attempts remain consumed. Reconcile ambiguous submission
with the delivery owner instead of blindly retrying or changing the item's key.

No production delivery adapter is installed in this increment. Before deployment,
retain owner-approved sanitised collector/sequence/clock bindings, signed exact
artifact hashes, admitted notice policy and journal roots, and a supported
between-turn queue route on each host. At actual submission recheck turn, current
session, item ownership/withdrawal, focus, cooldown and admission, then retain the
provider receipt. Codex queue acceptance alone is not inbox reading. Messenger
owns its queue transport, failure reporting and ENG-UK installation. Runtime owns
these attention decisions and fences; neither may hide unknown host coverage.

Acceptance requires real idle actors on matormini and ENG-UK receiving and reading
p0/p1 mail without a manual prompt, plus measured busy/focus/rate-limit/crash and
failed-route cases. Synthetic source tests cannot establish that deployment.
