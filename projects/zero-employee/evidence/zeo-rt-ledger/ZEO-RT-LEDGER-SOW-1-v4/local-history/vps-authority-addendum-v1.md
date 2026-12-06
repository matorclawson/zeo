# ZEO-RT-LEDGER-SOW-1 — VPS authority/store boundary

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** PROPOSED joint708 design input under ACTIVE ledger SOW-1.

sow: ZEO-RT-LEDGER-SOW-1

Binding decision read in full: DECISION-vps-messenger-runtime-v2-2026-10-17,
SHA256 `79382d906c24d670749b88958311c99d6ab7aa075b4019a8cbec2d7eabeb4702`.
It supersedes the matormini-only target, optional SSH-only store and resident
host-agent suggestions. Joint queued coordination708 is not this seat's new
active assignment. Seats owns API/SDK/host-local integration, ledger owns
authority store/migrations/contracts, zeocore709 owns the common client.

The ONE authority SQLite store moves by a reviewed custodian migration to
runtime.zeo.ac on a new Hetzner VPS, separate from zeoconnect. Runtime and
messenger have different users/homes/stores/ports/backups/releases/deploys.
Messenger707 deploys first; Runtime deploy follows council/operator decisions.
No live service/user/config/SSH/DNS/store action is authorized by this addendum.

Council early E1: approver service/key, journal and merge register stay on
matormini INTERNAL disk; no part of its write path is moved/proxied to the VPS.

E2: Runtime's protected service signs each projection envelope including
schema/source identity, digest, generation/revision/ledger head, status-source
freshness and observation times. A finite `zeo ... --local` projection-receive
verb on matormini, under an admitted non501 principal, fetches through the
shared709 SDK and verifies the signature/trust root installed by a custodian.
An independently admitted narrow root publisher writes ONLY the fixed local
root-owned projection path after verification and custody proof; a non-root
user cannot claim to chown a file root-owned. Serve independently verifies the
signature, file/ancestor constraints, checkpoints and policy freshness, holds
no Runtime credential and never calls runtime.zeo.ac. Key/trust custody and
the bounded privileged publisher invocation need joint owner/council admission.

E3: A finite local forwarder, dedicated non501 user, reads the full council
journal through its protected Unix socket with reciprocal peer-UID checks,
then submits intact entries/checkpoint lineage through Runtime's admitted
ingest API/SDK. No new network listener on serve. Protected internal-disk
cursor/outbox retains unacknowledged pages and ordered source IDs; Runtime
deduplicates and advances its cursor atomically, not the host on mere send.
No entry gap/timeout is silently skipped. Exact socket/forwarder/API principal
and feed protocol remain joint council/708/709 co-change. Retained checkpoints
are installed in protected custody, not read from seat-writable evidence.

E4: Host acts are finite allowlisted `zeo ... --local` verbs over tailnet SSH,
no resident agent. Per-host dedicated user (never rodbot/root), forced command
with strict argv/schema/size validation, source restriction to VPS tailnet
address, restricted ACL/port, host audit and revocation are prerequisites.
Runtime service alone holds the host SSH key; a separately signed exact act
can further fence stolen transport keys. The exact login users/verbs/keys and
access decision belong to the operator through Architect/council. Ledger
assignment closure never by itself grants exit/root/host-command authority.

E5: Tailnet/device or shared501 credentials prove at most host identity.
Authority-changing assign/switch/transition/status-reopen still requires the
protected Architect/dispatcher boundary and occurrence-bound evidence. No
seat label or PR branch is a principal. No bespoke client auth scheme bypasses
shared709; unresolved enrollment blocks privileged operations.

E6: Messenger spooling is its707/709 requirement: internal-disk bounded durable
outbox, original idempotency key, per-sender order and server deduplication
including single-use replies. Ledger authority writes in the first design
visibly refuse when unavailable; no offline queue can turn an expired signed
act or seat request into later authority. The specialized journal forwarder
queue contains source reports, not assignment commands, and is explicitly
admitted/replayed by original source identities. No outbox on ZeoWork.

E7: Unreachable Runtime read fails closed through shared709; serve refuses an
expired local signed projection. No stale cache past its policy bound. CLI,
--json, exits, timeout/retry/doctor/endpoint configuration remain location-
transparent under the common contract; no caller URL/address choice.

E8: Each host needs an internal-disk timer running a finite healthcheck verb
and an independently reachable operator alert route. Propose host-local
notification plus an already admitted external paging channel independent of
this VPS; Architect/operator must name the actual receiving channel before
claiming acceptance. Test by withdrawing VPS tailnet reachability and proving
delivery, not just queueing. No new external messaging/deploy action is done.

E9: Migration freezes/drains sources, verifies full SQLite/WAL-consistent
backup/copy with schema/counts/hashes/integrity and restored readback, retains
undo, disables the old writer and changes one owner-controlled endpoint only
after proof. No dual canonical writers/shadow database. Ledger extension is
created after protected custody; prototype rows never become trusted. Old
survey clients are mediated and compatibility-qualified, core1/2 preserved.

E10: No provider OAuth/token custody on this VPS. No seat holds a Cloudflare
token; prefer operator-created once-only DNS records. If automation is needed,
custodian holds a named least-scope zeo.ac DNS credential only after review.

Network layers remain explicit: Hetzner firewall denies all public inbound
(optional UDP41641); console bootstrap or temporary22 removed/read back; bind
services only to tailnet and host firewall only tailscale0; tagged iMac,
matormini and ENG-UK devices reach only admitted messenger/runtime ports.
DNS-only messenger.zeo.ac/runtime.zeo.ac point to tailnet, not public service
addresses; readbacks prove public ports do not answer. Messenger names VPS
spec; seats/Architect settle exact runtime port/device tags/host act allowlist.

All open access/protocol choices remain decisions, not invented installed
interfaces. Council reviews messenger707, joint runtime708 and client709
together. Source order264 ->692 ->ledger ->dependent writes remains absent a
new Architect override. The operator's read-only zeo prs slice is planned first
under SOW-1 without pretending to deploy the full VPS/custody migration.
