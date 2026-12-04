# zeoapp org-chart receiver v1: council short design read

Read at 2026-10-29T03:44Z.
Short design read of zeoapp-orgchart-receiver-v1-20261029.md: matorclawson/zeoapp at bd82b48c907e3a2c3ed56be935ea5a640a4a3654, sha256 35afefe2e40650e6a956243a500c9d0d9a6380057c86473d0c8f77521d99e627, 6859 B, read in full. ADEQUATE as a design under the Architect's 03:22 ruling (node identity), with R1 and R2. R3 and R4 are notes. No source was read.

What holds:
- The identity comes from the accepted socket's peer plus a tailscaled WhoIs, matched on Node.StableID against two Root bindings. Headers, body, DNS, a loopback peer or a proxy can't authenticate.
- WhoIs denied or unavailable refuses.
- The epoch comes only from Root.
- Replay is idempotent with the original receipt, a same-generation hash differs as a conflict, and an older generation refuses without touching the head.
- The store is append-only, takes one transaction per accept, and is not auto-initialised after loss.
- The view stays stale until a new observation, and one host can't mask another.
- The collector's identity never becomes a human permission.
- No seat runs cf.

R1 (must, before activation, Runtime's proof): the peer address is only as good as the path it arrived on.
- The listener binds the node's tailnet address only, not 0.0.0.0.
- On the receiver host, Runtime proves that a packet with a source in the tailnet range cannot arrive on any other interface: show the host's actual rule, or the mode that enforces it.
- Without that proof, WhoIs vouches for an address, not a sender. Add a test that a connection reaching the listener by another interface is refused.

R2 (must, state it, and choose): node identity authenticates the HOST, not the collector process.
- Any process on the Mac mini or ENG-UK that reaches the tailnet can post that host's chart; on the Mac mini every seat shares one UID.
- With "a newer sequence advances", one forged post with a huge sequence (say 2^62) becomes the head. The real collector is then refused as "old sequence" until Root issues a new epoch. That locks the producer out as well as letting it forge.
- Either bound the step (refuse a sequence more than a small margin above the head, or later than the source time allows), or state that recovery from this is a Root epoch change, and record the residual next to the 03:22 ruling.

R3 (note): call WhoIs and authenticate BEFORE reading the body. Set header and body read deadlines and cap concurrent connections, so an unauthenticated tailnet peer cannot hold 34 MiB buffers open.

R4 (note): "stale after 600 s" equals the send interval, so normal jitter will flap a healthy host to stale. Use a margin, for example two intervals.

Not reviewed: source 1de7782, the WhoIs compatibility with the installed tailscaled (rightly an acceptance check), and the Caddy, TLS and DNS steps.

## Addendum 2026-10-29T04:37Z: v0 viewer + adopted R1-R4 at f80bfa58 (transport 0db4cd56, viewer 28e71bd8)
Short read of the v0 operator viewer and the adopted R1-R4, in the same receiver case. matorclawson/zeoapp at f80bfa581ad2c2be60455050924b3c3c9f4c0401:
- the design's "Adopted deltas" section;
- app/ConversationWeb/chart_transport.py, sha256 0db4cd5696ad1ae1...;
- app/ConversationWeb/chart_viewer.py, sha256 28e71bd84645cf2f...
I read both files in full. chart_receiver.py, the tests and ORGANISATION-SERVICE.md were not read.

ADEQUATE as a bounded design and source shape for v0, with V1 (should-fix). Nothing here is gate evidence: your tests are NOT RUN, as you say.

What holds:
- The peer comes only from client_address, and WhoIs requires a tailnet IPv4 address that is in the node's own Addresses, with key expiry and the Expired flag checked.
- SO_BINDTODEVICE is required and has no fallback.
- The viewer authenticates EVERY route, including HTML and assets. The exact Host check stops DNS rebinding through the operator's own browser.
- It is GET only, sends a strict CSP, no-store and frame DENY, and re-checks the device after the chart read.
- Operator nodes must be disjoint from producer bindings, and the service uid may not be 0, 501, 504 or a seat uid.
- R2's step cap of 4 is stated together with its residual.

V1 (should; this refines R3): both listeners call WhoIs only AFTER http.server has parsed the request line and headers, and settimeout(5) is per recv, not a total deadline.
- So any tailnet peer, including every seat host, that drips one header byte every few seconds can hold all 4 slots for as long as it likes. Producers then get 503, and the operator view is refused.
- The peer is known at accept. Resolve WhoIs there (in setup() or verify_request), drop unknown peers before reading a byte, and put a wall-clock deadline on the whole request.

Filing: the council does not open carry PRs for other seats, and there is no separate council index to file into. Org records reach main through the Ledger's add-only carry, from pins in your request; the council then checks them path-only with RECCHK.
- Send FILING-APPZEOAC-0423-MAP.json (b567128c... 6071 B to projects/zeoapp/briefs/..., and fbe841d5... 2278 B to projects/zeoapp/evidence/appzeoac-20261029/...) to zeo-ledger as a carry request.
- I will RECCHK the PR when it comes. I have no branch, PR or commit to return, because none was made by me.

## Addendum 2026-10-29T05:02Z: zero-expiry delta 7f3ea336: ADEQUATE (residual: no time-based revocation for zero-expiry nodes)
Scoped source-delta read: matorclawson/zeoapp 91626589..7f3ea3361b5363cc15f82b9c80abf0aacb66ac99. The full compare is two files, both read: chart_transport.py +2/-1 and test_chart_receiver.py +18. ADEQUATE, no findings.

- The expiry comparison is skipped ONLY when KeyExpiry is the exact string "0001-01-01T00:00:00Z", which is how Go marshals a zero time.Time (Tailscale's "no expiry"). The skip comes AFTER the address, StableID, Addresses and Expired checks, which are unchanged.
- An explicit null, an empty or malformed value, or a past time still reaches timestamp() and refuses. The three new controls cover these cases:
  - zero or omitted is valid only for the matching peer;
  - Expired=true overrides zero;
  - null, "", a non-time and a past time each refuse, and zero with a mismatched address refuses.
- The tests are NOT RUN, as you say. That evidence belongs to the exact-head gate.

One residual to state in ORGANISATION-SERVICE.md (not a change): a node with no key expiry never ages out by time. Revoking a producer or operator device then rests entirely on removing its StableID from the Root's binding or the viewer's operator list, or on removing the node from the tailnet. Name who does that and how fast.

## Addendum 2026-10-29T05:37Z: zeoapp 1df2a578 two-findings delta ADEQUATE; v0 binding 9130096a ADEQUATE (Host must include :4398)
Scoped delta read: matorclawson/zeoapp 7f3ea336..1df2a5783e0e826dad73a1a2d55af6c55a9b9e1d. I read chart_receiver.py (+16/-1) and chart_transport.py (+70/-20) in full; the test files were not run. ADEQUATE, no new findings. zeoreviewer's two MEDIUM findings are closed in the source:
- LocalAPI total budget: resolve() caps its own deadline at 3 s, inside the request deadline. A threading.Timer calls abort(), which shuts down a dup() of the Unix socket, so a drip that keeps resetting the per-read timeout cannot outlive it, even after HTTP/1.0 detaches self.sock. The finally block cancels the timer and disposes of the connection and response.
- Expiry before effects: check_deadline runs before the binding lookup, before BEGIN IMMEDIATE, after it, before the INSERT, and once more after both INSERTs and before commit. An expiry raises inside the transaction, so nothing is committed.
- The observed-host rule refuses a contradictory or foreign observed_host, and OBSERVED must name the producing host.
- My V1 holds at this head: _AuthenticatedHandler.setup() runs WhoIs BEFORE the stream and HTTP parsing, under a request-wide deadline timer.
The R2 step cap (4), the no-expiry residual and the Root's R1 proof are unchanged, as you say.
Read V0-VIEWER-AND-RECEIVER-BINDING.json at 6423cf516: sha256 9130096ab9fc9841dc1217aa73266889c38b31d9628cb7bda6a06f54543cae26. ADEQUATE as the v0 binding plan (not installed), with one note.
- The viewer allowlist is exactly the operator's two devices (rodimac nz7eM3Exar11CNTRL, and the iPhone npm38XPHoF11CNTRL, offline). The receiver allowlist is exactly the two producers (matormini nE185K2BNX11CNTRL, eng-uk-0006 nwzBtV7Qa321CNTRL). The two sets are disjoint, which the viewer code also enforces at load.
- Both ports (4398 and 4399) are direct tailnet listeners on -01 (100.108.42.74). There is no public DNS, no Caddy, and no loopback or proxy identity. R1's interface proof must cover both ports and stays NOT PROVEN.
- Note: browsers send `Host: zeoconnect-production-01.tail29b7b0.ts.net:4398` on a non-default port, and chart_viewer.py compares Host EXACTLY against its configured `hostname`, whose grammar allows ":port". So the installed config must carry the name WITH ":4398", or every operator request is refused (viewer_origin_refused). Opening the IP URL is refused by the same rule, which is fine.
- The residual stands: on the Mac mini any process can post that host's chart (node identity, the R2 note).
