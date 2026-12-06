# Seat observer source slice (SOW656)

`zeo log --state ACTIVE --what 'implement observer' --sow zeo-rt#656 --json`
writes `zeo.seat-progress/v1` to the existing, reviewed-migration2 survey SQLite file. Logging refuses an absent/older schema; only the reviewed installation step may migrate it after all host clients are current. `zeo seats
--json` reads `zeo.seats/v1`; it performs no network request, file migration,
permission change or lifecycle mutation. Human views state when the observer
is stale. `--since 24h --json` returns a zeo.seat-events/v1 envelope. `--stale` includes unknown idle times. Machine JSON is stdout;
RESULT diagnostics are stderr. Go durations accept48h, not2d.

Log identity comes from the caller's ZMAIL_INSTANCE convention, host and actual
writer PID/PPID/native getsid metadata (positive session id, never ps sess). This is not authentication between
seats sharing an OS user. No --seat impersonation option exists. Log origin is
claimed until an adopted S5 input matches its process lineage. A fresh, historically applicable first mismatch
raises C8 and leaves the previous state unchanged. A verified row is never re-judged against a later restart. The first S5 used to judge it must have a positive getsid and session_started_at <= row.at; a newer session leaves the older row claimed. Missing S5 is a visible gap,
not a mismatch. BLOCKED/WAITING require blocked-on; DONE requires evidence;
what is one line up to200 Unicode characters. Identical semantic lines in60s
return the same log id. SOW defaults to unattributed until an admitted focus
adapter is bound; a SOW frontmatter status does not mint ACTIVE authority.

The observer Engine runs at an explicit5..10minute interval with injected,
owner-adopted Sources and Delivery ports. There is no default inventory reader,
health URL, credential, transcript/session reader, SSH command, daemon install
or mail sender. Content-free input types are internal normalized observations,
not a replacement Pomar protocol. An unavailable inventory refuses a fresh
fleet pass; unavailable per-seat S1..S5 inputs become observer_gap transitions.
C1/C3 and the inactivity half of C6 require actual activity coverage; timestamps
are never synthesized from absence. Current survey metadata does not provide
commit/push/commit-SOW coverage; those S3 fields stay unknown. Ledger-v7 remains
0..1 admitted ACTIVE. Reported SOWs are advisory only; c2_basis=reported makes
that suppression visible. A source-dependent contradiction survives an input
gap. Logging alone cannot clear outside-in C1/C5/C6. Under contract rev e, C3 clears on a new log or30minutes without busy activity. Actual open-PR SOWs come from survey observation.kostentraeger; commit/push timestamps remain unknown.

Notifications are append-only outbox intents. Gaps remain immediately visible per seat, but alerts aggregate to one per source/episode after two unreadable passes; two readable passes are required to reset an episode. Transient pass failures are persisted as gaps and the5..10minute loop continues (no busy retry). C5/C6/C8 and gaps target Architect
p1. Other contradictions target only the existing breakpoint digest, with the
fixed 'what are you doing? log it.' line; no new thread or mid-task keystroke.
A real delivery adapter must dedupe the stable id and return an actual delivery
receipt. No adapter means no sent mark. The30minute escalation clock starts at
actual nudge delivery. Unknown interruption seconds remain null/unknown and
are attributed to the observer. No token or speed score exists. Pending delivery
is visible in pending_notifications and is never reported as sent. Cleared contradictions cancel unsent intents.

Migration2 preserves migration1's bytes/hash and survey rows, extends shared run
with kind/seats, and adds append-only progress, observation, event, contradiction,
notification outbox and receipt tables. Writers use BEGIN IMMEDIATE with the
existing5s busy timeout; readers open query-only mode. Existing backup-before-
migration and last-three retention apply. Existing nonregular store paths are
refused; ordinary existing DB files become0600. Older binaries refuse migration2;
rollback is the reviewed pre-migration backup, never an old binary writing it.
No existing live store is migrated by authoring or testing this source.

Read bounds refuse rather than truncate:10000 relevant progress/events,1000
pending notification intents. Source readers need explicit pagination/archive
adoption before those bounds are raised. All fixtures use disposable roots;
none open an ambient transcript, credential or live service.

Exit contracts: log0 success,2 usage/semantics,3 no identity/store newer,5 busy,
1 other store error. seats0 all inputs readable regardless contradiction/state,
6 unavailable (document still printed),2 usage,4 unknown seat,3 newer store.

This is source and ordinary development evidence only. Publication641 still
requires its admitted signer/qualification binding. Runtime's actual source-
release and deployment route, Pomar76 payload mapping, content-free activity
producer, admitted focus/inventory ports, breakpoint/Architect delivery, cross-
host row transport and one-day observed acceptance remain activation gates.
The installed zeo and old health script are not replaced by these tests.

Install sequencing (not an admitted installation command): (1) qualify the
exact release and inventory every host client; (2) stop old writers and upgrade
all host clients; (3) the Runtime owner's reviewed installer applies the shared
store migration and verifies its backup/rollback; (4) receive adapters and run
the one-day acceptance before retiring old health checks. Step3 is currently
NOT_READY; `zeo log` must refuse rather than perform it.

Getsid1 is launchd's shared, non-distinguishing session: a log can record it as
claimed metadata, but it never produces a verified or mismatched origin verdict.
If a previously applied claimed row later proves mismatched, the view restores
the most recent retained non-mismatch baseline (or UNKNOWN). The immutable row
and historical state_applied:true remain in the C8 record; a forged claim cannot
keep controlling the seat state after rejection.

Every row actually applied while claimed retains only its log ID, timestamp and
process-origin metadata until a historically applicable health input can judge
it. Later rows do not discard that pending audit. Superseded mismatches raise
C8 with `mismatched_applied_rows` and one durable `origin_mismatch_observed`
event per log ID (`state_applied:true`); they do not roll back a genuine current
row. Resolved pending rows are removed. A newer session or SID1 cannot resolve
older claims. At most256 unresolved origin entries persist per seat; after
judging all available entries, excess oldest unresolved metadata is evicted
with one durable `origin_audit_truncated` event per pass (count, oldest/last log
IDs, cumulative total and cap). `origin_audit_dropped` preserves the total in
the seat view across restarts. This explicitly reports incomplete origin audit;
it does not label discarded entries verified or delete immutable progress rows.
A pass without new overflow cannot repeat a truncation event.

A historical applied-forgery C8 stays live until its actual Architect escalation
receipt exists, even if the current progress row is genuine. Absent/failed
sender delivery, subsequent healthy passes and observer/store restarts cannot
cancel its existing outbox intent. The existing receipt overlay then permits
clearing; no second notification channel or duplicate episode is introduced.
