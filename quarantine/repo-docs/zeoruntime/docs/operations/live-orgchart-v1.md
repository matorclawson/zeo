# Observed org chart, first read-only increment

The historical `zeo org-tools registry orgchart` remains the claim-journal view.
`registry live` adds a bounded typed projection. It is navigation, never an
execution lease, actor admission, restart/resume instruction or verified claim
of useful work. SOW169 records the Operator request and the complete plan.

`registry live --config CONFIG --observations EXPORT --json` emits JSON;
without `--json`, it emits Markdown. Optional `--write-prefix PREFIX` writes
`PREFIX.md` and `PREFIX.json` atomically **per file**. Both carry one snapshot ID;
readers must refuse a mixed pair. Neither command installs a five-minute job or
modifies a daemon. A failed input cannot replace the previous files. Input is
bounded to 1MiB and regular files; final symlinks, devices and FIFOs are refused.

The explicit `orgchart-config/v1` document contains one `policy` and up to128
`seats`. Policy fields, all integer seconds, are `id`, `refresh_seconds`,
`fresh_seconds`, `p0_nudge_seconds`, `p0_stale_seconds`, `p1_nudge_seconds`,
`p1_stale_seconds`, `activity_nudge_seconds`, `activity_stale_seconds` and
`focus_max_seconds`. Architect defaults are300/300, p0 300/900, p1 1800/3600,
activity1200/2700, focus5400. They are supplied by the configuration, not embedded
as runtime defaults. `fresh_seconds` may not exceed300: fresh collector contact
cannot extend the five-minute WORKING activity window. This command classifies overdue rows. The separate offline `attention-plan`
command and admitted broker notice journal are described in
[Smart attention](smart-attention-v1.md); neither installs delivery.

Each binding declares `seat`, `host`, `user`, `runtime` (`Codex` or `Claude`),
`session`, `observer`, optional public `cwd`, identifier-only `task_ref`, and
optional private `transcript_path`. The operator/owner must permit those public
location identifiers for the shared chart. Do not put credentials or private
descriptions into identifier fields. A manifest is an explicitly reviewed input,
not a registration service or a cryptographic identity boundary between actors
sharing one OS user. Never assemble it by scanning private homes.

A known `seat` can be listed before its execution location or session is known:
leave those fields empty instead of guessing identifiers. Its row stays UNKNOWN
with `EXECUTION_BINDING_UNKNOWN`, and Markdown renders absent values as UNKNOWN.
Until host, user, runtime, session and observer are all bound, observations are
ignored and no transcript path may be configured or accessed. Registration alone
cannot supply an execution binding.

`orgchart-observations/v1` has a `seats` array. Each item identifies `seat`,
`session`, `observer`, positive producer `sequence`, `observed_at`, `source`,
`reachable`, and `turn_state`. Optional times are `turn_at`, `activity_at` and
`material_progress_at`; the last requires `material_progress_ref`. Source is
`observer-events` for a separately admitted sanitised host-observer export, or
`local-mtime` for the stat-only observer. This first increment validates typed
facts and current manifest bindings; it does **not** authenticate remote exports
or persist per-observer sequence high-water marks. Do not feed actor self-reports
as `observer-events` or call a fixture render live coverage. That adapter and
sequence-gap handling remain later increments before a live service install.

`registry observe --config CONFIG --sequence N` emits a local metadata snapshot.
It matches the real hostname (with only `.local` equivalence on macOS) and OS
account to configured bindings. It performs only `Lstat` of their exact named
transcript paths; it does not open/parse transcripts or read their contents.
Nonregular/missing/future-mtime sources are unreachable. This observer never
claims a running turn or material progress: recent mtime alone leaves state
UNKNOWN. `sequence` is assigned monotonically by the owner; this command does
not install a writer or manufacture a durable sequence allocation protocol.

The projection ignores observations for predecessor sessions/other observers.
A current fresh running-turn observation plus activity newer than the configured
fresh bound can show WORKING. Expired evidence remains UNKNOWN until fifteen minutes since its last current
observation; at that boundary it is UNREACHABLE with CONTACT_TIMEOUT. A seat
never observed, or reported only by a predecessor, remains UNKNOWN. Fresh contact
with six-minute-old turn/activity stays UNKNOWN; contact is not activity. A fresh observer
report of an old running turn may show STALE at the inactivity bound. An observed
completed turn can be IDLE only with complete fresh unread coverage; overdue
asks make it WAITING-ON-MAIL, or STALE at the second bound. Source failure is
UNREACHABLE. Material progress is a separate column; transcript writes and mail
acknowledgement are never promoted to canonical work receipts.

Optional `mail` is a future adapter input, not a claim that a cross-seat
Messenger export is currently deployed. It contains `observed_at`, `complete`,
up to128 unread `asks` with `id`, `revision`, `priority`, `delivered_at`, optional
`focus_start`/`focus_end`, and `wake_route` (`YES`, `NO`, `UNKNOWN`, `UNREACHABLE`). Missing,
partial or expired mail is UNKNOWN, not zero. An owner-approved adapter must
derive it from the documented Messenger metadata API, not its store, message
bodies or impersonation of other seats. The projection counts only p0/p1,
measures their age from delivery, never escalates p2, allows p0 through focus,
and caps focus at90minutes without resetting delivery age. Route presence is
coverage, not a successful wake or a provider error.

matormini observation runs under rodbotUID501 for admitted own metadata.
ENG-UK actor observations require their owner-approved observer (rodbotUID503
where confirmed). The zeobuildUID504 verification venue does not acquire access
to other users' transcripts. Missing ENG-UK or Messenger input remains visible
as unknown coverage. A future authenticated export, existing recovery-store
fences/durable stage dedupe, exact-head gates, and checksum-pinned Operator
installation are still required. This increment changes no service, host
permissions, protected identity or provider session.

A current-binding `UNREACHABLE` wake route carries `wake_failure_id` and
`wake_failure_at`. It overrides even fresh WORKING activity with
UNREACHABLE/WAKE_UNREACHABLE; a fresh activity poll cannot clear a retained route
failure. The owner must report route recovery.
