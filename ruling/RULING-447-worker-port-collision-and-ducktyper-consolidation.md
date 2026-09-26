---
ruling: 447
title: "The worker port collision, the DuckTyper consolidation question, and what happens in which order"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-20
updated: 2026-09-25
landing_commit: self
binds: [zeo-rt]
genre: ruling
legacy_name: R-17
source_text: R-17
source: "org-zeroemployeeorg#717 comment 5751142579"
source_posted_by: rodriveracom
source_posted_at: 2026-09-20T16:39:05Z
source_sha256: a49aa39700358ed0587c30f23de1fff64f92cdeabb201054ed84f5d02214b452
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# Issue 717 — R-17: the worker port collision, the DuckTyper consolidation question, and what happens in which order

**Created:** 2026-09-20 · **Status:** `FINDING` (port correction approved with conditions; DuckTyper consolidation ruled SOW-02, not now) · **Basis:** the operator's Codex transcript for AUTHORITY-05 and WORKER-06 (chat copy; Codex's evidence files under `standing-activation-review-v2/` not read here — every claim below about them is Codex's, marked as such), and the operator's proposal to "disable DuckTyper on Woodpecker and route everything through the runtime." No host claims.

## What happened, as the transcript shows it

AUTHORITY-05 ran through `authority-block-v2.py --install` and Codex reports an independent readback: publisher, plan and lifecycle digests match, expiry `2026-10-20T16:18:36Z`. Accepted on Codex's statement; the binding is what WORKER-06 and CONTROLLER-08 verify mechanically anyway.

WORKER-06 bootstrapped and the worker parked twice, both times correctly and visibly — the C-1 behaviour doing what it was designed to do. First `ci.worker_socket_directory_unsafe`: the policy's `socket_directory` (`/Users/rodbot/.local/share/zeo/org-wps`) did not exist. Codex created it 0700 and kickstarted; that is the recovery act the last review named and it was the right one — but it is also a finding: **F-18, the install path does not create the socket directory the document names**, so a fresh venue is guaranteed to park once. The runtime should create it at `install` or refuse at `install`, not at first `Serve`. SOW-02.

Second `ci.worker_control_tunnel_failed`: host ports 49102 and 49103 are held by DuckTyper's worker. Codex stopped, did not touch the installed policy, validated a correction offline (49202/49203) and asked. That is exactly the conduct the procedure asked for.

## R-17a — the port correction is approved, with conditions

The collision is two integers in a document. It is not caused by DuckTyper being on Woodpecker; it is caused by two runtime workers on one host with the same hard-coded proxy/control ports, and it would recur for a third worker tomorrow. The fix is the document fix Codex prepared, under these conditions:

1. **New version, never an edit.** `org-runtime-worker-20260920-v2`, installed with `ci worker install`; v1 stays on disk as the record of why v2 exists. The plist's `--plan` changes to v2, so `worker.plist` and `activation-prepared.sha256` get new hashes — a v3 of the prepared set, not an in-place edit.
2. **Prove the ports are free and unclaimed**, not just unbound: `lsof` on 49202/49203 (Codex did), and a grep of every installed worker policy on the host — DuckTyper's, agent 3's, and any retired-but-installed document — for `proxy_port`/`control_port` values. `validate()` does not check cross-policy uniqueness, so nothing else will. **N-12:** an install-time host-port uniqueness check across roots (or a port registry) is SOW-02 work; two hard-coded collisions in one day is the recurrence bar.
3. **Owner file before activation.** The worker reached `PREPARING` before parking; `activate-reviewed-v2.py worker` requires the owner file absent. If it is absent, F-14's clean release held through an error exit and that is worth one sentence in the evidence. If it is present and bound to the v1 digest, that is the F-14 hold-exit case: stop, report, do not delete it — the transition path or a ruling decides, not `rm`.
4. Everything else in the v2 document byte-identical to v1 except the two ports and the id; the diff is the evidence.

Then WORKER-06 again, READINESS-07, CONTROLLER-08, ATTEST-09, REVOKE-10 as ruled.

## R-17b — "disable DuckTyper on Woodpecker and route everything through the runtime": yes as the destination, no as tonight's act

The instinct is right and it is where SOW-02 already points: one controller, one admission model, DuckTyper's repo gated by the runtime like everything else, the canary VM reduced to the server's home (F-17). Two CI systems on one mac-mini is precisely the standing manual cost the governing metric counts. But not now, for three reasons that are each sufficient.

The one law. DuckTyper is the content org's production CI; pipeline 38 finished successfully during R-16 and the shared VM is running jobs back to back. Turning its agent off to free two port numbers preempts the operator's production session to solve a problem that has a two-integer fix.

Nothing is proven yet. The org worker has never reached `ENABLED`; the controller has never posted a check. Routing DuckTyper through a gate that has not attested a single PR leaves DuckTyper with no CI while the gate is debugged. The order that never leaves DuckTyper dark is: org gate proves itself on PR 132 → SOW-01 SHIPPED → DuckTyper migrates as SOW-02's first item, with agent 2 retired only after the runtime has attested one DuckTyper PR.

It is not a toggle. DuckTyper's pipelines are a different workload (TypeScript, ~800 s, a different image and workflow) from `runtime-go-v1` on `195bad14…`. "Route it through the runtime" means a DuckTyper server plan and image pin, a DuckTyper publisher policy with the App installed and a ruleset on that repo, the repo added to the worker's admission set or a second pool, and a migration of agent 2's claim under F-14's transition path. That is SOW-02's charter — a few days of the same disciplined rows we just did for the org — not an evening's switch.

**Ruling:** DuckTyper stays on Woodpecker as it is until SOW-01 is SHIPPED. SOW-02 opens with "DuckTyper onto the runtime gate" as item one, ahead of the items already queued (F-11, F-13 canary, F-14, F-15, F-17, F-18, N-6, N-7 plus gui-domain recovery, N-12, publisher renewal, the C-1 BLOCKED/transient split, zeoapp venue, 718). The operator's proposal is recorded as the SOW-02 charter statement in his words: route everything through the runtime.

## For Codex, in order

Apply R-17a (v2 document, v3 prepared set, the four conditions, evidence packet), stop; operator runs `activate-reviewed-v3.py worker`; readback; READINESS-07; CONTROLLER-08; ATTEST-09; REVOKE-10 before `2026-10-03T00:00:00Z`. Do not touch DuckTyper's agent, claim, policy, service, secrets or guest (R-9 stands).