---
design: runtime-principal-definition-successor-transport
project: zero-employee
genre: design
created: '2026-09-10'
status: OPEN
---

QUESTION: who may safely execute the first live rehearsal of successor-resume
transport (an app-server `thread/resume`/`turn/start` or `codex exec resume`
call, against either the live Principal thread or a freshly-allocated
scratch thread) without risking a duplicate deciding Principal authority,
and under what containment — given `internal/lifecycle/codex.go`'s
`Start()`/`Inject()` issue those RPCs against a caller-supplied thread id
with no internal liveness or ownership guard, and given the one available
read-only check (`thread/read`) returned `notLoaded` against the live thread
WHILE its real owner was active (Principal's own measurement, `msg_8bf42b8e`)?

APPROACHES:
- name: "Shape A — BOUND TUI ADAPTER: gate on direct OS-level process/tmux observation, never on app-server self-report"
  evidence: "This session, read-only: ps -p 24803/13674/9746/52622 and tmux -S /private/tmp/tmux-501/default list-panes both independently confirmed the live binding's process tree (Codex PID 24803, parent shell 13674, tmux pane %58), cross-checked against the process's own $TMUX/$TMUX_PANE env — exact match. This IS the channel RULING-436 s4's enumeration (see body) finds already closed to a naive resume, because it never asks the app-server anything."
  tradeoff: "Only rehearsed for the POSITIVE case (reports owned while the owner is alive). The NEGATIVE case — the owner has genuinely exited, does the check correctly report vacant without a race against a not-quite-exited process — is unrehearsed and would require observing a real exit event, which this stream did not attempt to cause or wait for."
- name: "Shape B — DELIBERATE OWNER HANDOFF: a durable relinquishment record gates resume, no live probe at all"
  evidence: "Structurally identical to a ResumeReceipt in reverse, per the message envelope skill; immune to the notLoaded trap by construction since it never queries live process or app-server state before gating."
  tradeoff: "Requires the current owner to act (file the handoff) before any resume — does not cover an unplanned crash, where by definition no handoff record can exist. Untested this session: no such record format or filing path currently exists in this corpus."
- name: "Execute the first live rehearsal now, via Principal itself or a RULING-437-shaped isolated worker"
  evidence: "Principal already has demonstrated, sanctioned practice running bounded read-only probes against its own transport (the notLoaded measurement itself). RULING-437 already established a 'pinned source, no forge credentials, signed receipt' isolated-worker pattern for code validation that could be adapted to transport rehearsal."
  tradeoff: "Not evaluated in depth here — naming it as a live option is itself the point of this design filing, not a recommendation. Whoever executes it inherits the same wrong-thread-id risk lifecycle/codex.go's current code offers no guard against."
- name: "Defer any live rehearsal until GAP 1/2 close (a registered instance id becomes the gate)"
  evidence: "Neither the Python relay (SeatKind excludes principal) nor a confirmed-provisioned Go-coordinator registration exists today for Principal (definition-file GAP 1/2, independently re-confirmed this stream: ZEO_INSTANCE_ID absent from the live process's full env, via ps eww)."
  tradeoff: "Cheapest and safest in isolation, but indefinitely postpones item 4's own commissioned deliverable (a validated, ready-to-resume session) behind a separate, unscoped-here piece of work (GAP 1/2 closure) that this stream was explicitly told not to pick up."

NOT DECIDING HERE: which approach Master rules; the unattended-bridge unit's
own design (item 5, reassigned to `runtime-unattended-bridge` per Principal
`msg_b004b558` — this filing is item 4 only); the `internal/lifecycle/codex.go`
shared-file boundary between this stream's future work and that stream's
(RULING-431, derived from live footprint once both streams have actually
touched the file, escalated to Master for agreement — not asserted here);
whether GAP 1 or GAP 2 should be closed, or how; whether `--yolo` is the
intended posture for every future Principal binding (grant profile finding,
not adjudicated here).

---

## Supporting detail: the channel enumeration behind the APPROACHES above (RULING-436 §4's method, applied)

RULING-436 §4: an isolation (here: non-duplication) claim is established by
enumerating the channels through which a second actor could reach and act on
the live thread, and showing each closed — never by listing implemented
properties and inferring closure. Applied here:

| Channel | Reachable by a successor-transport check? | Closed by what, if anything |
|---|---|---|
| App-server `thread/resume` on the live thread id | **YES, directly** — `lifecycle/codex.go`'s `CodexDriver.Start()` (read at lines 90-103, this session) calls `session.call(ctx, "thread/resume", map[string]any{"threadId": endpoint.ProviderSessionID})` **unconditionally**. | **NOT CLOSED** — the channel this design exists to gate. |
| App-server `turn/start` / `Inject()` on the same thread | **YES** — `Inject()` (line 188) is the actual "second decision-maker" event. | **NOT CLOSED**, same missing guard. |
| `codex exec resume SESSION_ID` (CLI) | Untested; presumed to reach the same underlying thread state as the documented CLI-native equivalent. | **UNVERIFIED.** |
| `thread/read` (read-only) | Its own answer is unreliable evidence about ownership (the `notLoaded` trap). | Not a duplication channel itself, but a **poisoned source of truth** for any check gating the channels above on its answer. |
| A fresh `Allocate()` (new `thread/start`) on a different, server-issued id | Cannot by construction collide with the live thread. | **CLOSED by construction** — why a scratch-thread rehearsal is a materially different risk than touching the real id (though still not attempted this session — see below). |
| Environment/registry lookup (`ZEO_INSTANCE_ID`, relay `seat_type`) | Unset/absent — there is nothing to query. | **NOT CLOSED, and not closable by this design** — a standing gap (GAP 1/2), named, not solved here. |
| Process/tmux observation | Read-only `ps`/`tmux list-panes`, exercised this session with zero RPC interaction. | **The one channel already demonstrated safe** — Shape A above. |

## What this stream did NOT do this session, and why

Zero app-server or `codex exec resume` calls were issued against any thread,
live or scratch. Three reasons, in full: (1) the reused code has no internal
safety net against a wrong thread id, and the live id appears verbatim in
this session's own relayed messages — a copy-paste risk with no code-level
backstop; (2) even a closed-by-construction scratch thread requires starting
a new provider-native process on this host, which this stream's own original
execution boundary (never rescinded) forbids without a stated exception; (3)
Principal's own instruction is explicit: "if you cannot validate transport
without briefly instantiating a second authority, do NOT do it: file that as
the design fork and escalate to me" — this filing IS that escalation.

## Whether the live Codex conversation can itself be resumed (stated deliverable, not a side note)

**In principle: yes** — the installed CLI and the App Server both expose the
operation (Principal's own measurement), and the calling code is already
wired to issue exactly that RPC. **In practice, against the live thread,
specifically: this stream did not attempt it and recommends nobody attempt
it** until either Shape A's negative case or Shape B's protocol exists and is
proven safe — the transport's EXISTENCE is proven; its SAFE USE against a
live, owned thread is the open question this filing escalates rather than
closes.
