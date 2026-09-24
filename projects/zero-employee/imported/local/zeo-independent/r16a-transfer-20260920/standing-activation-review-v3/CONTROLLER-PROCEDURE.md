# Act5 and Act6 passed; separate Act7 ready

Operator bootstrapped v3 via activate-reviewed-v3 --activate; actual evidence preflight-1443410572. Runtime observations show PREPARING19:34:26Z then ENABLED19:34:36Z. Old stdout BLOCKED lines belong to v1/v2, not v3. V3-specific current observations, launchd state and provider readback establish current state.

Go readiness reads: exact v3 owner digest, agent4 no_schedule=false, fresh heartbeat and correctpool; Runtime pipeline47/workflow118 assignedagent4, clone succeeded and runtime-full-go-gate started. Guest live executable hash matches admitted agent hash; pinned image is executing. Captured provider raw logs and decoded text include make verify. Capacity margin after job writes about53.7GB (~50GiB), above96GiB reserve plus20% floor. Fresh observations regenerated again by controller preflight; historical pipeline45 not reused.

Controller Go tool compiled, --check passed with fresh readiness refresh; publisher/lifecycle/template digests verified against installed bytes, unexpired standing authority; volume/image/clock and worker policy verified. No Keychain probe or controller activation occurred. The runtime alone will read the App key when operator starts it.

Operator Act7, after source review:

```
/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/activate-controller --activate
```

The tool rechecks readiness before a create-once dispatch and starts only the standing controller. Stops for independent lifecycle/App readback. If any check fails, retain output; no blind replay. HTTP401/auth failures pause with no retry. Go source and manifest are included. This is an operator helper, not newly admitted runtime code.

No merge/ruleset/revocation or DuckTyper change. PR132 needs independent exact-head approval and App attestation; current PR readback attached. Next after operator Act7: lifecycle readback, supported runtime request if needed, then unattended receipt/check chain on exact58d06c7a.
