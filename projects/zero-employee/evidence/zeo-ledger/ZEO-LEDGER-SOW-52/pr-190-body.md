**R-41 merge bridge: the gate on this exact head.** Two commits on `main` `98b1c0ea`, which carries #189 (the three test-race fixes).

```
head: 025d7ee900b1e9eb77f11dcaa53d94d6d05c2cb3
command: /opt/homebrew/bin/gmake verify (GNU Make 4.4.1; clean clone; go1.27.0; started only with no make or gmake running and load under 8, the rule agreed with ZEO-RT)
exit: 0
duration: 522 s
host: Mac-mini, native
packages ok: 88; FAIL lines: 0
last lines:
ADVISORY internal/terminalactivation/workspace_retirement_test.go:79: process-handle signal; verify test owns the child
=== make verify GREEN (registry + active projects) ===
```

**Two earlier gates on this change went red,** both while another full gate was running on the host. They failed on timing tests in packages this change doesn't touch. Run against `main`, they fail there too:

| Test | `main` | this change |
|---|---|---|
| lifecycle `TestOwnedEvidenceExecCannotAcquireSecondJob` | 19 of 30 | 15 of 30 |
| service startup budget, under 12-way load | 11 of 12 | 11 of 12 |

#189 fixes both. This gate ran under the rule agreed with ZEO-RT: one full gate at a time on matormini.

---

**The message log, D1a.** It implements the L-M messaging contract: R-42 and its amendment 1, and ZEO-LEDGER-SOW-41 revs a to h, agreed with ZEO-RT. The design is ZEO-LEDGER-SOW-51. All of these are in `rodriveracom/org-zeroemployeeorg`, on `records/zeo-ledger`.

**What it adds, inside `internal/relay`. There's no new store and no new daemon.**
- **A post** (`posts/<message_id>.json`) is the logical send, stored once. It holds the sender, `sender_identity` (verified, claimed or imported), the recipients, the body and its sha256, and `in_reply_to`.
- **Each recipient's inbox entry** is a relay message of kind `message`, with id `<message_id>.<recipient>`.
- **The log states, per recipient:** stored (the post), delivered (the inbox entry), acknowledged, answered. They're kept apart from relay's transport `state`, whose `delivered` still means "injected".
- **The rules:**
  - **Post** is idempotent on `message_id`. Changed content is refused (`message.identity_conflict`). After a crash between the post and its inbox entries, a retry finishes delivery.
  - **Acknowledge** is explicit, fenced at the operation by the recipient's generation (`actor.generation_stale`), and repeatable.
  - **Answer:**
    - it needs an acknowledgement first, and is recorded once per operation id, as a reply post to the sender;
    - the same operation with the same bytes returns the first answer;
    - changed bytes (`message.operation_conflict`) and a second answer (`message.already_answered`) are refused;
    - it finishes after a crash between the reply and the entry.
  - **Import** keys on the source-qualified interim id. A moved file is the same message. The same id with other bytes is refused (`message.import_conflict`). The receipt names the sender as `imported` and the importer.
  - **The fence is `Fence.Verify(seat, generation, token)`.** Local seats pass no token, and generations only increase (`SetMessageGeneration`). ZEO-RT's session store plugs in behind the fence, checking the token and renewing the lease. The Architect's generation will come from the runtime endpoint, in D1b.
- **`architect` and `operator` join the seats,** from one shared list.
- **Relay's transport paths refuse log entries:** `Ack`, `AckBound` and `BeginDelivery` refuse them, and `Tick` skips them. Whether the bridge also injects them is D1b's.
- **`zeo message post|inbox|ack|answer|status|import|generation`** routes to the relay CLI. Secrets are never flags: `--token` is refused.

**Not in this PR (D1b):**
- the reconciler behind `MessageReconciler`;
- the send block, where `NOT_RESTARTED` means "not blocked";
- the Architect's endpoint generation;
- `message.post` on `operator.sock`, for ZEOAPP.

**Tests:** 11 new ones in `internal/relay` (`log_test.go`, `log_cli_test.go`). The whole relay suite passes under `-race`, and so does the full gate above.

**ZEO-RT has reviewed the interface** (issue 734, comments 5923417794 and 5923869392). **Ready for the operator's merge.** ZEO-LEDGER doesn't merge, approve or enable auto-merge.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01QkrjjYEYxJsd44bRoLJGe9
