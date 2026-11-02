sow: zeoconnect-ops-SOW-14

# Proposal: an org-custody read identity for zeoconnect-production-01, so routine host reads stop needing the operator (design only, 2026-10-18 22:4xZ; nothing built or run)
Asked by the Architect (ans_193a5f94010fba73). Part of SOW-14 (the same custody work as the migrations design).

## The gap, stated from my records
Every host read ops has built (host_state_read_v1, host_candidate_read_v1, host_window_read_v1, env_google, allowlist reads, host_db_reach_v1) needs the operator's key K1 (the iMac key) for root on the production host. K1 is held by the operator; each run is an operator-typed line. The consumer's own key (id_ed25519_zeoconnect_consumer) is restricted by a forced command (ssh-gate) to the release verbs only; it cannot read anything else. I do not know what the "-02" host's custody-held route looks like; I have not seen it (UNVERIFIED comparison).

## Proposal (three parts, smallest first)
1. READ-ONLY VERBS, no new key yet: extend the host ssh-gate (zeoconnect, reviewed PR; the gate already exists and already runs under a forced command) with a closed set of READ verbs whose output is fixed-shape words: host-state (the Broker unit, timers, intake last run, release, health: exactly host_state_read_v1's remote half), db-reach (host_db_reach_v1's remote half, TCP connect only), and later others by review. The verbs run a root-owned script from /usr/local/libexec, take NO arguments, read no environment file, no log, no key. This part is code in the repo; it deploys with a release like any other.
2. A SEPARATE KEY for those verbs: an ed25519 identity "ops-read", its authorized_keys line with the same restrict + forced command (ssh-gate) and a generation tag, so that a leaked key can run only the read verbs; it is NOT K1, not the consumer's key, and cannot deploy. Installing the line on the host is a ONE-TIME root act (operator or current K1), a council-reviewed line, with a readback.
3. CUSTODY OF THAT KEY, per the operator's rule (keys are handled by ZEOconnect, no keys in files): the private key must not sit in a file readable by a seat. Route: the same ssh-key custody KIND already planned for the Storage Box (route B, zeoconnect builds it after the Gmail merge round), plus a Broker operation (for example host.read, one verb argument from the closed set) that makes the ssh connection from inside custody and returns the fixed-shape words. Ops then calls the operation as a paired device with a grant, and no seat ever holds the key. The Broker host reaching production-01 is itself (it IS that host: the Broker runs on zeoconnect-production-01?) UNVERIFIED: if the Broker runs on the host it may read local state directly with no ssh at all; zeoconnect to say which.
Interim until 3 exists: part 1 plus an operator-typed line as today; nothing gets worse.

## What this does NOT do
No root shell, no write verb, no deploy (the consumer's own gate keeps that), no log or env-file read. Writes (env changes, restarts) stay operator-typed, council-reviewed lines.

## Decisions / unknowns
(a) zeoconnect: confirm the gate can carry read verbs without weakening the release verbs (separate key, separate forced-command table); (b) zeoconnect: does the Broker run on production-01 (then a local read operation replaces ssh); (c) Architect: sequence relative to the Storage Box key kind (one custody kind, two uses); (d) council: review of the gate change and of the one-time install line.
