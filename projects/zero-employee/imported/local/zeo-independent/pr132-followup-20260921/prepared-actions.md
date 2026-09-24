# Prepared authority actions — not executed
Ruling: issue717 comment5754861521. Named operator delegation is required.

PR131 merged as9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b. PR132 currenthead6a67eaf626d49fbf7da49e7049f402a7a0143931 has matchingbase9ed71c3e and exactheadownerapproval. Pipeline56/workflow135/agent4 is running. Old58d06c7a success is historical, not currentheadattestation.

## Controller recovery
Preconditions: fresh inventory still has only admitted open PR132 with base matching currentmain; workerhealthy; no401; lifecyclehold is source_observation_changed.

    /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 ci server retry --runtime-root /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1

Independently verify successful return and holdabsence; then:

    launchctl kickstart gui/501/org.zeroemployee.zeo.ci.controller.org.20260920

Independently read lifecycle and currentheadAppcheck. Do not reset any changed failure.

## Worker plist relocation
Prepared byte-identical plist in runtime-owned directory:
/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/launchd/worker-v3.plist
SHA7ff73bfe7370777a13e8d7557c6bc00138b0eaec6e28eddef64e1ca04f5b2a13.
Manifest worker-v3-prepared.sha256 pins this file, unchanged binary54800dd4, and installed policy bytes. Canonical policy digest remains5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4.

Only after current execution finishes, provider/guest quiescence is independently proved and named relocation delegation is received:

    shasum -a 256 -c /Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/launchd/worker-v3-prepared.sha256
    launchctl bootout gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3

Stop for independent worker exit, agentpaused, gueststopped/empty, ownerabsence. Never manually delete ownership. If cleanup fails, report/reconcile before any start. Then:

    launchctl bootstrap gui/501 /Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/launchd/worker-v3.plist

Retain launchd path/readiness readback. Original evidence copy and prior manifest remain historical. No policy/binary/guest-limit change.

V2 label independently absent (launchctl exit113). No bootout replay needed.
