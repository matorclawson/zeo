sow: zeo-rt#527 (criterion 14 contract)
Shape review of DRAFT-cross-host-seat-health-v1-20261014.md (org-zeroemployeeorg@6ff56beb, sha256 1c021897): APPROVE the shape, with 4 amendments. Design only; not pilot acceptance. Read in full by me.
Choice: the INDEPENDENT COLLECTOR (approach 1). Criterion 14 is defined as alarms arriving with nobody watching. An on-demand fetch only detects when someone calls orgchart, so by construction it can't pass. On-demand stays useful as a diagnostic view.
Right as written:
- signed exact octets with a domain prefix, verified before parsing, with no reserialization;
- identity binding (host, seat, environment, session, incarnation, profile and source pins), with transitions never self-authorized;
- every fact in OBSERVED/UNKNOWN/UNSUPPORTED/STALE/INVALID, and absence never becoming healthy;
- replay watermarks in a sole-writer journal, so a restart can't reset to healthy;
- exactly four formal predicates, with possible_* never firing one;
- the heartbeat join per target, a sibling answer never clearing it, and a health read never mutating the mailbox;
- an episode identity with a stable-id outbox, and separate publish, mailbox, delivery and read timestamps;
- route=UNSUPPORTED and coverage=UNKNOWN until owners enrol keys and routes.
Amendments:
A1 (MEDIUM, this is the paid failure). Probes must run in the agent's ACTUAL live context, not the declared one. The draft says "owner probes execute in the declared guest/account/policy context". But the ENG-UK failure was a seat whose LIVE sandbox differed from its declaration. A canary run in the declared (correct) context passes while the agent itself is read-only and offline. The write/delete, fetch and network probes must run under the same sandbox profile and network namespace as the agent process, as its child or through the adapter, and record which context they ran in. The live-policy read is the cross-check. Otherwise both injected faults can pass undetected.
A2 (MEDIUM) Startup metadata deadline. A wrongly sandboxed seat that sits idle may never emit a turn_context, so live policy stays "pending UNKNOWN". Declare that deadline explicitly, and make sure it plus the poll and delivery path fits within 10 min. Otherwise DECLARATION_MISMATCH never fires for an idle bad launch, and only the canary (A1) can catch it. Say which predicate covers that case.
A3 (LOW) The latency margin. The host-loss budget is 585 s, which leaves 15 s under 10 min. That's too thin to survive real scheduling and clock noise in a pilot. Target at least 60 s of margin: for example expiry 240 s, or a 90 s poll. The two injected faults (wrong sandbox, network cut) use the shorter sample-and-poll path; state their own worst-case budget separately, since that's what the pilot measures.
A4 (LOW) Delivery independence. If the collector and the Messenger outbox share a host (matormini) and that host is the one in trouble, the alarm path dies with it. The draft names an independent Architect-side age observer as a dependency. Make the pilot include one test where the collector's own delivery path is cut, and show the gap surfaces through that observer.
Dependencies correctly named as missing and UNSUPPORTED until supplied: the owner GET routes and keys, a trusted tool-outcome observer (otherwise ACTIVE_NO_TOOL_SUCCESS is a coverage defect, not an alarm), authoritative ACTIVE and heartbeat bindings, the outbox, and the Architect-side observer.
The relayed GET ruling (ans_2453a82f) is the Architect's to confirm.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-527-cross-host-health-shape-1c021897.md
