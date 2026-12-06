# One-shot seat observation

`zeo observer seats --once --config /absolute/seat-observer.json --json`
uses the existing observer engine and survey store. It never installs a job,
migrates a store, opens transcripts, or sends mail.

The private owner config is closed JSON:

```json
{"schema":"zeo.seat-observer-config/v1","messenger":"/absolute/installed/zmsg","sha256":"<installed executable sha256>","interval_seconds":300}
```

The interval must be300–600 seconds. The metadata command is exactly `zmsg seats`,
with a10-second deadline,64KiB stdout,4KiB stderr and at most256 unique rows.
It requires exactly three TAB fields: valid seat name, architect/operator/stream
type, bounded nonempty registration status. Neither `--json` nor registration
status proves health. Malformed, oversized, failed or digest-changed input
refuses the pass. Operator-type entries are non-seats, including when an old
log exists, and only their excluded count appears in the run result.

All clients must resolve ONE observer/progress store through the common
`~/.config/zeo/shared-store.json`, or an explicit `ZEO_SHARED_STORE_CONFIG`:

```json
{"schema":"zeo.shared-store/v1","survey_store":"/absolute/existing-parent/survey.db"}
```

Both configs require regular0600 single-link same-UID files and real owned
parents without group/world write. A conflicting `ZEO_STATE_DIR` refuses;
without an adopted common config, legacy default selection remains unchanged.
On matormini the selected primary is
`/Users/rodbot/.local/state/zeoarchitect-survey/state/zeo/survey.db`.
The session-cron store is separate survey history unless its owner explicitly
rebinds it. Same-UID ownership is a local convention, not tenant authorization.

Before installation, coordinate both old survey clients: stop their writers,
replace both binaries from qualified merged source, back up and explicitly
migrate stores, then adopt the common config for log/seats/observer. Old clients
refuse schema2. No command above performs these owner actions. Only after that
reviewed sequence may a per-user launchd job call the one-shot verb every300–600
seconds. Activation and live output are separate acceptance evidence.

S2activity, S4focus and S5health remain unadopted. S3reads existing survey PR
metadata; commit/push evidence stays unknown. Delivery is unbound, so no sent
receipt is invented. At800 pending notifications the caller pauses before a
fresh pass with `delivery_unbound_backpressure`. A transaction that would exceed
1000 pending rolls back completely; canceled historical intents do not consume
that pending bound. The existing10000 unacknowledged-history read bound also
refuses a write that would make readers unqueryable. Runtime owns reconciliation:
bind reviewed delivery with real receipts, or perform separately reviewed owner
recovery before resuming. It never deletes an intent to create capacity.

Machine output is `zeo.seat-observer-run/v1`: store, run, seat/gap counts,
pending count, excluded operator count and content-free reason. Success with
gaps and recorded inventory failure return6. Paused runs create no observation.
Other exits:0complete inputs,2usage,3binding/migration/newer store,5busy,1other
store/output failure. Failed observations preserve prior state through the
existing failure-pass record. No healthy-fleet or live-delivery claim follows
from this first scheduled slice.
