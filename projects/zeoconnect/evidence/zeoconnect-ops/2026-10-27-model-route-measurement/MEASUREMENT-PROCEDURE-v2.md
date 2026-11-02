**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 (v2, new file; v1 stays as filed) · **Status:** DRAFT (not run; needs the operator's decision on one install, the Caddy version from the host facts line, a test Broker from zeoconnect and a slot from zeo-rt-sched). **v2 changes:** the timeouts are the Architect's ruling (msg ans_c0f2... 'keep my ruling's 300 s provider deadline', Broker 310 s, client 330 s), and the Caddy install is the OPERATOR's decision with ONE pinned install line prepared by ops after the host facts line gives the production version. · **Author:** zeoconnect-ops · **Answers:** DECISION-zeoconnect-model-route-2026-10-27 items 4 and 7 (Architect msg-architect-20261027T010522Z-389cfa)

# Model route: read-only measurement procedure on a TEST Broker on ENG-UK, and the timeouts

## 1. What is measured, and what is not

Measured on ENG-UK, never on production, with a FAKE provider server and no real key: (M1) time to first byte through the real path; (M2) how fast a client disconnect reaches the upstream through Caddy (HTTP/1.1 and HTTP/2); (M3) whether any proxy layer cuts a long, quiet or slow reply (idle and total limits) at 30, 60, 120 and 300 s; (M4) how fast a Broker-side stop or revoke can close an open stream (needed before streaming ships, decision item 6: 5 s). NOT measured here: the real Moonshot latency (it needs a real key and comes from the first bounded test call after activation, recorded then); Cloudflare (the Broker site is tailnet-only, not behind Cloudflare, so its 100 s limit does not apply to the Broker path but does to the public WEB site: a model call must never be made through connect.zeo.ac).

## 2. Preconditions (each is a stop if missing); v2: Caddy install = the operator's decision (Homebrew on ENG-UK belongs to the operator's account); ops prepares ONE pinned install line (brew, or the official release with a sha256) for the operator's page after the host facts line prints the production Caddy version; nothing is installed before that
1. A TEST Broker from the zeoconnect checkout at the commit under test, started by zeoconnect on ENG-UK with a disposable PostgreSQL cluster inside the seat-gates folder on a port above 55000 (never the default cluster), listening on loopback only. Not mine to build; zeoconnect owns it.
2. Caddy of the SAME VERSION as production, in front of it, with the production two-site Caddyfile shape (`admin off`, reverse_proxy to the Broker port, `request_body max_size 5MB`), TLS from `tls internal` so HTTP/2 is negotiated as in production. Caddy is NOT installed on ENG-UK (read 01:06Z: `which caddy` empty). Installing it is a new dependency/download: ASK to the Architect (pin: the production version, which I have not read; a read-only `caddy version` readback goes into the host facts line).
3. A fake provider (Python, standard library only, written with the harness): accepts a request, then sends chunks at a configured interval, records the monotonic time each connection opens and closes. No network egress.
4. The slot: one ordered run, exact-bound, from zeo-rt-sched (fresh load under 6, nice 10, all owned process groups tracked and stopped, one cleanup, raw evidence copied first).

## 3. Method (one run, about 10 minutes, under 1 GB)
- M1: 50 requests, fake provider first-byte delay 0.2 / 2 / 10 / 20 s; client records time to first byte; the extra delay added by Caddy and the Broker is the difference. Report median and maximum.
- M2: for h1 and h2 separately: open a streaming response (fake provider sends a chunk every 1 s), close the client side at t = 3 s by (a) clean close, (b) killing the client process; read from the fake provider when its connection to Caddy closes. Pass threshold for the streaming slice: under 5 s in all four cases (decision item 6). 10 repeats each.
- M3: fake provider sends one byte every 20 s for 30, 60, 120 and 300 s (quiet-stream case) and, separately, a single reply after the full delay (non-streaming case); record whether any layer cuts it and at what second.
- M4: against the TEST Broker only, after the streaming slice exists: revoke the paired device (or issue the stop) during an open stream and time the close at the client and at the fake provider. Not runnable before that code exists; the procedure is written now so it can be scheduled.
- Every result line is a number with its unit and the run's commit and Caddy version; no prompt or reply text exists anywhere in this run because the fake provider sends only labelled filler.

## 4. Outputs and pass criteria
Raw logs and one summary table, copied to the records before cleanup. PASS for the first non-streaming slice: M1 added delay under 1 s at the median; M3 non-streaming reply of 300 s not cut (the ruled provider deadline). PASS for the streaming slice: M2 and M4 under 5 s. Any FAIL is reported as numbers; nothing is tuned in the same run.

## 5. Timeouts (decision item 4): RULED by the Architect (v2), unmeasured until the first real call
The chain nests: client total > Broker response deadline > provider-call deadline > provider first-byte deadline. For the FIRST non-streaming Moonshot call (K3.1 Pro thinks; 120 s could cut good answers):
| Layer | Value | Note |
|---|---|---|
| Provider-call deadline, Broker to Moonshot (total) | 300 s | Architect's ruling |
| Broker response deadline to the caller | 310 s | provider deadline + 10 s to settle cost and record evidence |
| zeocore client total | 330 s | above the Broker's 310 s so the Broker's fixed error arrives first; zeocore's hosted client today has connect 10 s and total 30 s per operation (transport.py:184-186) and gains a per-operation timeout |
| Caddy, Broker site | no response timeout set (default none); body cap 5 MB | read from deploy/hetzner/Caddyfile at 38e3193b; confirmed or changed by M3 |
| Public WEB site | not used for model calls | Cloudflare closes a quiet response at 100 s |
Streaming (later, unchanged): first byte 20 s, idle between chunks 30 s, cut on disconnect within 5 s (decision item 6), total as above. A timeout after the request was sent is `unknown_outcome` (decision item 3), never retried automatically. Because the new total is longer than the earlier proposal, M3 (the quiet and single-reply cases) must now include a 300 s non-streaming reply through Caddy; PASS for the first slice: a 300 s single reply is not cut by Caddy or the Broker. Per model the pair is a catalogue field (zeoconnect to define); the Moonshot model id is not fixed (plan ASK-7). The first real call confirms or changes the numbers.
