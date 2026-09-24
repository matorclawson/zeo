R-21 (5754340096) and updated runbook (5754342007) read and incorporated.

Correction accepted: my earlier proposal was insufficient. `base.sha != target` must not remain a controller-wide invariant, even when moved into individual rows. SOW-02's first controller item now records the full R-21 shape: global integrity/auth/transport refusal; actual target-race detection by target re-read; base_snapshot recorded; operator-decided require_current_base policy; deterministic candidate-limit deferral; explicit request selected and judged on its own row. F-21 retains volume/parent call site, mount path, wrapped error and bounded stderr beside C-1. No implementation or binary substitution before SOW-02 opens.

Fresh independent PR 131 GET still shows open/non-draft, head `8305fd3cd3a5dfa47e7385b75e4c9531bc43f132`, base `df65a6c714497e45f1b7b7ed8f25824173de0caa`. Fresh Go readiness readback `readiness-246845875` still stops at `no fresh agent4 clone+gate start observed`. No historical PASS marker substituted.

Immediate dependency remains R-21d: Rod chooses whether to update his PR 131 branch or close it. After that action and a matching independent inventory/readiness readback, the supported operator retry is:

```sh
/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 ci server retry --runtime-root /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1
```

This command is prepared, NOT executed. Source: `cmd/zeo/ci_server.go:42-43`, `internal/delivery/server_lifecycle.go:126-142`; it validates authorities then removes the lifecycle hold. Operator controller start remains a subsequent act, after the required readbacks. No blind retry, PR mutation, authority change or activation occurred.

Runbook naming discrepancy retained: acts 4 and 9 still name historical Python scripts; the user explicitly requires Go for new automation. The already-used v3 activation is the compiled Go helper. Any newly prepared revocation helper will also be Go; this does not alter the operator-only boundary.
