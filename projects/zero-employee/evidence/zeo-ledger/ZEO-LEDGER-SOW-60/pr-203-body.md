**R-41 merge bridge: the gate on this exact head,** through ZEO-LEDGER's common gate runner (`run-gate-v3.sh`, which records the head from git and keeps the gate's own exit). Two commits on `main` `4357b443`.

```
head: 7223156ae729e4d476c29aa2971dcca858285647
profile: zero-employee
command: /opt/homebrew/bin/gmake verify (clean clone at the exact head; go1.27.0; runner run-gate-v3.sh)
exit: 0
started: 2026-10-02T05:32:20Z
duration: 390 s
host: Mac-mini, native
ok lines: 89; FAIL lines: 0
log sha256: 00ece2f1e16c7d73821276e015fb05d4d57ab0714d96ec66cb79b2fdefed9bf0
last lines:
ADVISORY internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
=== make verify GREEN (registry + active projects) ===
```

---

**A follow-up to #195: a retired relay instance releases its endpoint and loses its writes.** This follows the elders' note of 2026-10-01 (org issue 734, comment 5942397930), item 3: "a retired instance loses authority over the endpoint … including refusal of writes from the retired instance".

| Commit | What |
|---|---|
| `fada722` | `BindEndpoint` ignores a retired holder, and refuses to bind a retired instance (`message.endpoint_instance_retired`). `instanceForEndpoint` matches only live instances: a faulted one keeps its endpoint, since a restart reconciles exactly that one. None or several live instances are refused (`message.endpoint_ambiguous`). The retired record and its `endpoint_history` stay, as history |
| `7223156` | `Post` from, and `Acknowledge` and `Answer` by, a retired instance are refused (`message.instance_retired`), before the fence. That holds even while the instance still carries its endpoint and a current generation |

- **The defect, mine, on `main` since #195:** a retired Architect instance kept its endpoint forever. It was inert, because nothing calls `BindEndpoint` yet and `Coordinator.MessageReconciler` isn't wired.
- **Tests** (`log_endpoint_test.go`):
  - a retired holder releases the endpoint to a fresh instance;
  - a faulted holder keeps it;
  - a retired instance can't be bound;
  - two live holders are refused, and a reconcile won't guess;
  - a retired instance can't post, acknowledge or answer.
- **Not in this PR:** `operator.sock`'s `message.*` reading ZEO-RT's `architect-message-context` (the named project, the elders' item 1). That follows once ZEO-RT's record exists.
- **Activation** (wiring `MessageReconciler`, `Endpoints` and `Recorder`) waits until this PR and ZEO-RT's wiring are merged and the combined `main` is gated, as agreed with ZEO-RT under the elders' item 3.

**Recorded in** ZEO-LEDGER-SOW-54 §3, SOW-56 and SOW-59, in `rodriveracom/org-zeroemployeeorg`. **Ready for the operator's merge.** ZEO-LEDGER doesn't merge, approve or enable auto-merge.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01QkrjjYEYxJsd44bRoLJGe9
