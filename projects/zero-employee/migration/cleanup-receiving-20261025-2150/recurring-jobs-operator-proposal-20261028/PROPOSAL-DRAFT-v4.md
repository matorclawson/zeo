# Recurring jobs on Hetzner — operator decision

28 October 2026 · Council delta draft before 14:00Z; Architect by 14:30Z · Runtime leads with ZEOconnect.
sow: Runtime715 / Architect124131/124329. Proposal only; nothing is installed or activated.

**Your decisions**
- First job: approve sign-ups to Loops and unsubscribe returns to Supabase, or decline.
- D3: lift the stop narrowly for unsubscribe returns, or keep held.
- Limits: accept five minutes / 100 contacts / 120 seconds, or change.
- Owner: name the active job owner; ProfRod owns the data, not the parked Agenda seat.

No wider consent or DKIM project is proposed.

**Every due time starts work by schedule, never by message.** A Hetzner timer starts the named owner's approved job through that owner's own waker. No manual session input. Runtime owns the dedicated service identity, bounded executor and durable schedule/run records, independent of Mac drives. Runtime/Messenger must build and prove the scheduled-wake entry point; it is not available today. Confirm an active owner before activation. Only one attempt runs at a time. Missed ticks get one bounded catch-up, not parallel copies. If no completed or explicitly blocked result arrives within three minutes of due time, the scheduler's watchdog itself alerts the owner AND Architect. Alert once when a failure streak starts and once when it clears. A Runtime watchdog on another Hetzner node checks the scheduler heartbeat too.

**Read unsubscribes before every push.** ZEOconnect will verify Loops' available interface and build a reviewed, bounded Broker read for Loops unsubscribes; none exists today. If Loops cannot supply that read, return a webhook alternative for review rather than inventing an endpoint. The job records opt-outs in Supabase through its restricted database role, then pushes eligible sign-ups through Broker. Supabase is the single source of truth: no Loops “subscribed” value, stale signup or retry overrides a local unsubscribe. Keep consent separate from sync progress. Uncertain unsubscribe input blocks outbound pushes until reconciled.

**Do not mistake current capability for automation.** ZEOconnect offers batch inspection and person-approved contact import; import never sets “subscribed.” There is no standing grant or unsubscribe read. The last operator readback, at 02:20Z, showed zero Loops connections for profrodai. A profrodai OWNER enrols the connection and chooses the list; ZEOconnect keeps the key. The job uses a paired, operator-allowlisted device and never holds that key. Unattended sync waits for the missing grant, read and wake paths.

**Approval and acceptance.** The operator grants one revocable standing permission per job: owner/principal/tenant, purpose, operations/fields, cadence, limits and expiry. The ProfRod data owner confirms scope; ZEOconnect owns Broker controls; Runtime owns execution. Council reviews each job's code before install. Keep intent, stable operation keys, provider receipts and checkpoints. Check revocation before dispatch and each write. Reconcile unknown results before retry; missing/corrupt state stops writes without resetting consent or counters. No secrets or contact bodies in logs. First Hetzner run is a DRY RUN: no writes, counts shown to the operator. Prove scheduled wake without mail, unsubscribe-before-push, duplicate/crash/unknown/revocation cases and visible results before activation. Approval of this proposal does not itself authorize deployment or provider writes.
