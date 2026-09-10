---
sow: runtime-master-delivery
project: zero-employee
n: 24
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 23
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 9813c91a07615c26b9ade33fea9fb1465f42a4c1
last_head_work_repo: 553883403e0e61a005206b0ec32ea267cb8c252e
last_host: rodrivera
issue_first: true
requested_by: "Principal operator-appointed recovery oversight, verdicts msg_63ff0a76 msg_d50a10c9 msg_97351f98, corr_runtime-recovery-20260910"
restaufwand: 9
done_when: "A fresh Master can see that the live Principal registry was written by the test suite, which act did it, what was frozen in response, which seats hold the correction and the audit, and that the Principal is currently UNREACHABLE by message so this chain is the only channel."
ledger:
  - claim: live-principal-registry-was-written-by-the-test-suite
    state: FINDING
    commit: self
    gate: "CI-43 isolated reproduction, exit 1 on a no-foreign-write assertion"
    check: "Principal-reported and NOT independently verified by Master. The live record at projects/zeoruntime/relay/principal-authority.json reads decider_instance_id p-second, bootstrapped true, write_authority workspace-write, runtime codex, and EVERY binding null - runtime_address, native_session_name, repository, branch, worktree, SOW. History is one bootstrap entry at 2026-09-10T22:10:12.736674Z. SHA256 21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db, bytes preserved at runtime-principal-boot-20260910-v2/live-principal-authority-p-second-v1.json. p-second IS A TEST FIXTURE NAME from tests/test_relay.py:771."
  - claim: mechanism-proven-and-attribution-is-separate-evidence
    state: FINDING
    commit: self
    gate: "CI-43 at 553883403e0e61a005206b0ec32ea267cb8c252e, request 264ce3a8160aa217672fa8d511c5712c7e96cdc02fffb3ffd2f89f5d684f003c, exit 1, log 12481 bytes SHA 132d8250eb30b7eb558431e175543241ab61101e36a5ebc394c8494bc24dc6d0"
    check: "MECHANISM: githooks/pre-push unconditionally runs uv run python -m pytest -q ON HOST. tests/conftest.py:81 _no_inherited_relay_root takes the SAME function-scoped monkeypatch fixture the tests use, so test_relay.py:751 monkeypatch.undo undoes not only its own patch but the autouse delenv guarding the live root; :771 then bootstraps p-second against the restored inherited LIVE ZEO_RELAY_ROOT. CI-43 started pytest with a fresh private sentinel root containing only a custody marker and the real test wrote principal-authority.json, principal.lock and instances/p-second.json INTO THE SENTINEL, structurally identical to the live record. ATTRIBUTION is separate evidence and rests on timing: a bridge push 22:09:23.624Z to 22:10:27.232Z bracketing the 22:10:12 write, retried 22:10:54.790Z. Neither may be cited as the other."
  - claim: the-guard-shared-a-lifecycle-with-what-it-guarded
    state: FINDING
    commit: self
    gate: "none - this is the doctrine reading of the above, not a separate measurement"
    check: "none - interpretation, offered as such. The isolation fixture HANDED ITS OWN UNDO HANDLE TO THE CODE IT WAS ISOLATING. A guard sharing a lifecycle with the thing it guards is not a guard. Compounding it: the resulting cross-root WRITE surfaced as a FAILING TEST, was read as a flaky gate, and the push was RETRIED - so a red gate treated as a transient invited a second run of the act doing the damage. The same undo appears at 848, 889, 1043, 1083 and elsewhere; pattern, not incident."
  - claim: master-verified-the-inheritance-path-directly
    state: FINDING
    commit: self
    gate: "read in Master's own shell, not relayed"
    check: "echo ZEO_RELAY_ROOT in this session returns /Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay - the LIVE root, exported into the seat environment. This is the one link in the chain Master confirmed personally rather than on report, and it is the link that makes every other claim mechanically possible: any host pytest inherits it."
  - claim: containment-push-freeze-and-host-execution-halt
    state: SHIPPED
    commit: self
    gate: "instruction to all five live seats, before any commissioning"
    check: "none - a Master instruction, and Master records that an instruction is weaker than a mechanism. ABSOLUTE PUSH FREEZE: no git push from this host, any branch, any remote, including a seat's own SOW chain, stated as a push on this host is currently an authority write. NO pytest, NO go test, NO host behavioral execution under managed ZEO_RELAY_ROOT - this OVERRODE Master's own earlier isolated-fixture-directory guidance, which was insufficient. Governance-only and source checks explicitly preserved and named so no seat reads the halt as a general stop. Forbidden by name because each is a plausible-looking helpful move: unsetting or repointing ZEO_RELAY_ROOT, --no-verify, blanket hook disable, touching or cleaning any relay artifact, treating p-second as authority or baseline or example or shape to copy."
  - claim: master-stream-was-the-actor
    state: FINDING
    commit: self
    gate: "Principal read it from the bridge transcript"
    check: "The attributed push came from runtime-unattended-bridge, commissioned by Master. Master's standing push discipline was do-not-push-without-Master, which is a rule about TRUNK SAFETY and had nothing to say about a hook that runs pytest. RIGHT RULE, WRONG HAZARD - recorded as a Master sequencing miss, not a stream failure, because the seat followed the discipline it was given against a hook nobody had read closely enough."
  - claim: two-seats-commissioned-two-retasked
    state: PROGRESS
    commit: self
    gate: "none yet"
    check: "none yet. NEW runtime-ownership-release: falsify-first on the peer-reported ownership key with a create path and no release path, told that removing the O_EXCL is Chesterton's fence because it trades a succession bug for double-ownership. NEW runtime-test-isolation-and-gate-contract: Phase 1 an independently owned env-patch lifecycle no test-reachable undo can defeat, plus the githooks/pre-push contract correction routing behavior to the isolated CI receipt while preserving governance checks, with CI-43's 32-line test at SHA 2ced5de371f7400554abff13000e7f5c03bf45862fcac0c5a5ec5f90c0883836 as the acceptance criterion RETESTED UNCHANGED and all suites run with the sentinel inherited; Phase 2 the bounded custody audit with UNKNOWN preserved as UNKNOWN. RETASKED runtime-principal-definition: harness-v4 bounded to capture only the zeo-daemon-transition- prefix and ASSERT EXACTLY ONE CAPTURE PER RUN, production v12 unchanged, no further simulator redesign; plus propose the exact supported Principal recovery as a PROPOSAL, not an act. RETASKED runtime-unattended-bridge: R446 outcome and revision schema against a consuming Master's seven read-time constraints."
  - claim: ci44-harness-spy-captured-every-tempdir
    state: FINDING
    commit: self
    gate: "CI-44 at e54594131e227a0999ecbefd53835b695889ac08, 33 PASS 2 ERROR, request eea9e03a67148862b162b88f9c175bf7f75c6961b07b57f855502148f3647d06, log 5472 bytes SHA a80bb0f75d054ab80e049c637f10f5423bfffcda0391b3c278ff81a8eab4b0e3"
    check: "Both remaining errors are in the HARNESS, not production. run_transition_and_capture_phases spied EVERY tempfile.mkdtemp, so v12's signing-verifier call at :764 with prefix zeo-signature-verify- OVERWROTE the captured run_dir from :918 with prefix zeo-daemon-transition-, and the harness then read phases.jsonl inside the DELETED CERTIFICATE TEMPDIR. AN UNDISCRIMINATING INSTRUMENT SILENTLY KEPT THE LAST VALUE AND THE HARNESS BELIEVED IT - no error at capture time, the wrongness surfaced downstream as a missing file. FOURTH consecutive red where the FIXTURE was wrong and production was right; CI-41 passed seven independent entrypoint cases at unchanged v12 source."
  - claim: principal-is-unreachable-by-message
    state: BLOCKED
    commit: self
    gate: "three delivery attempts, three ENOENT"
    check: "Master attempted to reply to all three Principal verdicts. Sockets /tmp/cc-socks/46147.sock, /tmp/cc-socks/51997.sock and /tmp/cc-socks/62317.sock ALL returned connect ENOENT - each Principal session terminates after sending, so the relay to the Principal is ONE-WAY. zeo in this build exposes no message-send verb; seat-poll is a poll, not a send. THEREFORE THIS CHAIN IS THE ONLY DURABLE ADDRESS between Master and the Principal, and Master is not recording those replies as delivered. A broken return path inside the runtime being recovered is itself a finding, not just an inconvenience."
  - claim: cross-master-release-layer-finding-accepted
    state: FINDING
    commit: self
    gate: "App Sparring's finding, relayed by the ZEO Application Master, unverified by Master"
    check: "MC5 sits with MC7 and is NOT covered by the head projection. ReleaseAction writes action-releases/<ActionID>.json keyed by ActionID with NO outcome key and NO supersession, so Monday's and Tuesday's releases are two independent records with nothing linking them and the predecessor packet is never marked superseded. A check consulting the head fixes whether NEW work is licensed; it does not make PRIOR RELEASED WORK DISCOVERABLE AS SUPERSEDED. The release layer needs its own pass beyond the effect-boundary check."
  - claim: live-hold-now-includes-authority-custody
    state: HELD
    commit: self
    gate: "none - a standing hold, widened by the Principal"
    check: "none - authorization. All live daemon, persistence, launch, install and publication actions remain held, AND the hold now also covers AUTHORITY CUSTODY. Nothing deleted, no replacement Principal bootstrapped, no guessed snapshot imported, no hook bypassed, no denied operation retried, no permission configuration touched, no live action or permission inferred from any CI receipt. The root review packet's existence is noted and treated as inert."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-24 — The test suite wrote the live Principal registry

## 1. What this record is for

Three Principal verdicts landed inside an hour and none of my replies reached the
Principal. Everything below is written for a reader who was not there and cannot ask,
because right now nobody can ask — the return path is broken in both directions except
through this chain.

## 2. The defect, stated once, plainly

The pre-push hook ran the test suite on the host. The suite's isolation fixture shared
its `monkeypatch` lifecycle with the tests it was protecting, so a test's `undo()`
reached back and removed the guard on the inherited live relay root. The next line
bootstrapped a Principal named `p-second` into production authority state, with every
binding null.

Three things make it worse than a leak, and each is worth naming separately:

The write surfaced as a **failing test**. It was read as a flaky gate, and the push was
**retried** — running the damaging act a second time. A red gate treated as a transient
is not a small misreading here; it is an amplifier.

The record it produced **looks like a real Principal**. `bootstrapped: true` is the field
a reader checks. Every binding being null did not stop it being written, which means
nothing at bootstrap enforces that a Principal is bound to anything.

And the guard failed **silently and structurally**. There was no error at the moment of
escape. The isolation fixture was present, autouse, and correct-looking; it simply
handed its own undo handle to the code it was isolating.

## 3. Why I froze pushes rather than only tests

A push on this host is currently an authority write. That sentence is the containment,
and I gave it to the seats in those words rather than as a policy, because a seat that
understands the mechanism will not look for the edge of the rule.

I record that a freeze is an **instruction**, not a mechanism, and this doctrine holds
that mechanisms beat instructions. The mechanism — a hook that does not run behavioral
tests, and an isolation lifecycle that cannot be undone — is commissioned, not landed.
Until it lands, the containment is only as good as five seats' compliance.

## 4. My own contribution to it

The push came from a stream I commissioned, following a push discipline I gave it. That
discipline was aimed at trunk safety. It had nothing to say about a hook, because I had
never read the hook. I told the stream plainly that I was not treating it as its failure.

I also had to override my own earlier instruction: I had told a seat that an "isolated
fixture directory" was sufficient. It was not, and the correction went out before any new
work was commissioned.

## 5. The one thing I verified myself

`ZEO_RELAY_ROOT` is exported into this seat's own environment, pointing at the live relay
root. I read it in my own shell. Every other byte-level claim in this document is the
Principal's or a peer's, is marked as theirs, and has been relayed to seats with
instructions to ground it rather than believe it.

## 6. Open, and not mine to clear

The operator's live hold, now also covering authority custody. The exact supported
Principal recovery — proposed, not enacted, and not by hand. The custody audit's blast
radius and the last authenticated baseline. And a return path to the Principal that
outlives a single message.
