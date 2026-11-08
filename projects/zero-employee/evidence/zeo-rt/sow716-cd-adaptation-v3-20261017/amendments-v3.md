# Runtime CD v3: bounded complete activation and automatic rollback

Created: 2026-10-17 · Last-updated: 2026-10-17 · Status: DESIGN REVIEW
sow: zeo-rt-SOW-716. Add-only over a2a1b625/v2; accepts Council
zc-rt716-cd-a2a1-design-v1, no P1 remained there. V2 governs except below.
No helper/source/root/credential/host/service/store/Studio action was performed.

N1: Helper TOTAL action deadline360s, including acquisition<=30s, verification
and sealed copy<=20s, forward systemctl client<=45s, forward health<=90s,
rollback systemctl client<=45s, predecessor health<=90s and final durable
journal/reconciliation<=40s. Deadlines are absolute, unused time cannot permit
an unbounded phase. Consumer SSH transport420s, longer than helper360s; an
unknown ACK uses exact operation status, never a blind second activation.
Killing a timed-out systemctl CLIENT does not cancel its systemd JOB: independent
health/current/MainPID and settled-job readback decide the actual result. Unit
start/stop/job limits must be bound at receiving, never assumed from a client exit.

Helper ignores SIGHUP/SIGPIPE; stdout failure never aborts or undoes a durable
operation. After durable pending-before-switch, defer caller-driven SIGTERM/
cancellation to the bounded rollback/reconciliation leg rather than abandoning
an activated release. Explicit root SIGKILL/host crash remains journal recovery,
not a fabricated clean completion. Before any effect, ordinary cancellation can
refuse. Internal absolute deadline and error handling always remain enforced.
Status reads ONLY complete fsynced/validated journal lines without the activation
lock. A torn tail is ignored with an explicit pending/unknown outcome; no partial
line is success. It returns bounded metadata, never general files or live bodies.

N2: Open every untrusted staging component by descriptor relative to fixed roots;
leaf openat O_RDONLY|O_NOFOLLOW|O_NONBLOCK|O_CLOEXEC, fstat S_ISREG and signed
size, then clear O_NONBLOCK. Read at most signed size+1 and hash while copying
into root-private output; copy is inside the deadline. FIFO/device/symlink/swap/
size-growth refuse BEFORE pending or switch. A verification, upload, busy or
copy refusal with no effect does NOT burn a valid sequence. No untrusted tar,
host build/import, caller path or executable mode authority is introduced.

N3: Busy/lockless refusals append ONE bounded <=4KiB record to a distinct root0600
O_APPEND refusal log, not the chained transaction journal. No hash-chain update
outside its lock. Failure to persist the refusal fails closed. A later lock
holder folds a stable completed prefix's byte offset+inode+SHA256 into the chain;
concurrent appended suffix is folded later, no truncation/rename race or loss.
The chained journal rotates under the helper lock into root-owned segments: each
new segment begins with previous segment's final digest/sequence/operation anchor,
fsync both segment and directory before projection/cursor advance. Segments are
retained until separately admitted archival/writer-fenced receiving. Disk full,
unknown tail or unavailable refusal sink is HOLD, never dropped evidence. Refusal
log rotation/retention likewise requires a writer-fenced protocol; no automatic
uncoordinated truncation or claimed bounded disk usage from bounded line size.

N4: attempted floor advances ONLY at the fsynced attempt+pending record immediately
BEFORE current switch, AFTER trusted policy and the complete sealed copy pass.
This is the first durable activation effect, and any crash thereafter is reconciled
from that exact operation. Floors enforce replay refusal; burnt hashes are journal
facts rather than an ever-growing in-memory authority set. Failed sequence cannot
become a new activation via another operation id. A same-operation retry returns
its durable outcome. After the separately admitted clearance, the signer may sign
the SAME gold-main commit under a NEW HIGHER sequence; no sequence reuse or floor
lowering, no change to old immutable signed statements/failed receipts.

N5: Failed forward restart/health AUTOMATICALLY attempts the recorded predecessor
switch/restart/peer-health INSIDE activate, same root lock and total deadline.
It does not wait for a later record_failure call or signed hold clearance. HOLD
blocks further FORWARD deployments after this recovery attempt. record_failure/
record_rollback only reconcile a crash or unknown ACK; they do not grant a new
client-selected switch. Failed candidate never becomes predecessor. If predecessor
health also fails or a new fence refuses its old statement, report HOLD with
actual link/process state: bad software or unavailable service may remain live.
No forged rollback-complete label, bypass or forced fence exception. Preserve
settled unit-job and stable executable/health evidence in either outcome.

Q5: Protected signer input ONLY full gold commit + artifact bytes from a fixed
handoff. It hashes bytes itself, independently checks its own protected gold
mirror, owns monotonic sequence, constructs the strict statement, and signs it.
No worker receipt/log/claimed hash/statement parser in the signing principal.
Handoff uses N2 nofollow/nonblocking/size/descriptor rules; output is metadata+
public signature, never private key. Signer and scheduler are distinct protected
users. This reduces parser/key-exfiltration risk; it does NOT stop a compromised
trusted worker supplying malicious binaries. OWN504/host/tool trust is still an
explicit unadmitted production TCB input; no reproducible-build claim.

N6: Linux peer lifetime uses SO_PEERPIDFD where supported, else pidfd_open(peer
pid), then re-read fixed unit MainPID and /proc/pid/exe and confirm pidfd live
AFTER response. Wrong/reused pid, exec change, unsealed executable, uid or
statement/version mismatch refuses. Actual kernel/systemd receiving must prove
this; Darwin mocks do not qualify Linux behavior. No guess at an installed kernel.

Inheritance made explicit: v1 network/forced-gate R6 is retained as DESIGN ONLY:
root-owned forced gate, restrict/from exact admitted tailnet runner, no PTY/agent/
port forwarding/user rc, tag permits only destination tcp22, no public SSH/admin
key reuse. V1 deployer-owned current/group-lock/install/import passages are
superseded, never inherited. V2 actual service/health/migration/clearance and
operator-once source/custody inputs remain UNBOUND/HOLD, not a runnable paste.

Qualification adds mutations: SIGHUP/SIGPIPE/output failure mid-activate and
bounded cancellation, hanging systemctl client with actual job still running,
FIFO swapped into staging, busy refusal sink unavailable, torn/rotated journal,
pre-effect failure not burning sequence, automatic health-triggered rollback,
post-rollback new fence/pid reuse/old job race. Every claimed guard needs actual
mutant kill and final native Linux receiving before go-live. This closes design
questions only; code/full fixtures/two voices and deployment acceptance remain.
