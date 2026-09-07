**Verdict: `CHANGES_REQUIRED` for the console increment at `aae7fb06ce0f774e843da521619ed60a3a16caf0`. Full restoration remains withheld.**

I extracted all **70 embedded files** and verified their SHA-256 hashes against the packet. I inspected the launch, activation, journal, process-identity and credential/action paths and supplied tests. I independently reproduced the Git behaviors below using disposable local repositories and Git 2.43.0. Go is unavailable here, so I did **not** execute the Go guard or independently repeat the private-host canary.

These are three implementation findings within the declared cooperative boundary. None requires hostile same-UID interference or bypassing the generated entry points.

**1. High — The guard audits the assigned repository but executes in the caller’s potentially different repository**

**Locations:** `cmd/zeo/terminal_tool.go`, lines 49, 59 and 76; `internal/seatprofile/action.go`, lines 137 and 151.

The cwd check establishes only that the working directory lies beneath the assigned worktree. `VerifyAction` then audits `expected.Worktree.Path`, while `syscall.Exec` preserves the caller’s cwd.

**Failure sequence:**

1. The assigned worktree contains a nested repository or initialized submodule.
2. The provider enters that directory and invokes the generated `git` entry point.
3. The guard validates the outer repository’s branch, configuration and origin.
4. Git executes against the nested repository’s branch, configuration and origin.

I reproduced the underlying mismatch: the containment check passed, the outer configuration query missed the nested credential helper, and a commit changed only the nested repository.

**Invariant violated:** The repository receiving the operation must be the repository whose identity and effective configuration were verified.

**Smallest correction:** Initially require execution from the exact assigned root and enter its checked directory descriptor before exec. If ordinary subdirectory use is required, resolve and verify the repository/common-directory/registration identity from the **actual cwd**, reject nested repositories without separate assignments, and bind execution to that checked context.

**Regression:** Exercise ordinary subdirectories, nested repositories and initialized submodules through the generated entry point. Unassigned repositories must refuse before any mutation or transport invocation.

**2. High — Abbreviated long options bypass attribution and hook protections**

**Location:** `internal/seatprofile/action.go`, lines 80, 86 and 102.

The validator rejects selected complete option spellings, but otherwise permits unknown long options. Git recognizes abbreviations that the guard does not classify.

These arguments pass the visible validator’s conditions:

| Argument                                          | Independently observed Git behavior                 |
| ------------------------------------------------- | --------------------------------------------------- |
| `commit --allow-empty --amen -m "Replacement"`    | Amends while preserving the previous foreign author |
| `commit --allow-empty --reuse-m=<commit>`         | Reuses the referenced commit’s foreign author       |
| `commit --allow-empty --no-veri -m "Replacement"` | Bypasses a rejecting pre-commit hook                |

The author tests ran with explicit expected `GIT_AUTHOR_*` and `GIT_COMMITTER_*` environment variables. The resulting author was still the foreign author.

**Invariant violated:** Accepted command syntax must not enable author reuse or hook bypass that the entry point expressly prohibits.

**Smallest correction:** Replace the long-option denylist with an explicit per-command grammar. Reject unknown and abbreviated option names; parse option values and `--` correctly. Enforce amend/reset-author rules on parsed options rather than raw token equality.

**Regression:** Run the abbreviated cases through the real entry point and inspect resulting commits and hook execution. Testing only that the validator rejects the full spellings is insufficient.

**3. High — Configured push refspecs bypass the explicit-ref and no-force policy**

**Locations:** `internal/seatprofile/action.go`, lines 55–75; `internal/seatprofile/workspace.go`, line 115.

`git push origin` is accepted without an explicit refspec. The configuration audit permits, for example:

```gitconfig
[remote "origin"]
    push = +refs/heads/seat/test:refs/heads/main
```

If this configuration exists when the spec is prepared, its routing digest remains valid. The leading `+` is never examined by the argument guard because it comes from configuration.

I reproduced a plain `git push origin` forcing a remote branch backwards using a disposable local bare repository. No network or production repository was involved. This reproduces Git’s configured-refspec behavior, not the complete hosted transport path.

**Invariant violated:** A permitted push must not acquire forbidden force or destination semantics from effective configuration.

**Smallest correction:** Require explicit validated push refspecs and reject unsupported configured push behavior, including `remote.origin.push` and enabled mirror mode. Keep destination validation separate from account authentication. A digest proves configuration is unchanged; it does not prove the configuration satisfies policy.

**Regression:** Prepare fixtures with forced, deletion and mirror settings already present before snapshot capture. They must refuse before dispatch. Continue preserving remote-drift rejection.

**What the packet does establish**

The inspected terminal dispatch remains separate from lifecycle admission. Activation requires the recorded child identity, a matching live binding and atomic nonce redemption; terminal events retain `authority: NONE`. Repeated launch/status does not visibly introduce a blind respawn path. Those are substantive improvements over the original design.

The packet also correctly leaves provider restoration, real SSH/HTTPS repository transport, complete crash recovery, reservation release, command/workspace parity and exclusive bridge rollback open. I would not turn those acknowledged exclusions into additional blockers for this bounded increment.

**Fix the three action-boundary defects and submit the corrected head with focused regression evidence.** They contradict guarantees claimed for this increment itself; the cooperative-boundary qualification does not exclude them.

