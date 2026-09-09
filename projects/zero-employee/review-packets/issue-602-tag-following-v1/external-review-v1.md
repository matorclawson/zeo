**One narrow correction remains before I accept this follow-up at `20855f1dfeb6067c12ec9e5e3f787679414a07dd`: automatic tag following escapes the new push assignment rule.** The other changes look sound.

I extracted **84 embedded files** and verified their hashes. I inspected the changed paths and tests and independently reproduced the Git counterexample below. I did not run the Go suite or private-host canaries.

**Medium — An assigned-branch push can still publish unassigned annotated tags**

**Locations:** `internal/seatprofile/push_assignment.go`, lines 27 and 37; `internal/seatprofile/workspace.go`, `validateGitConfig`.

The explicit source/destination refspec correctly prevents branch-name ambiguity and foreign-upstream routing. However, the configuration audit permits:

```gitconfig
[push]
    followTags = true
```

Git then supplements the explicit branch push with reachable annotated tags.

**Reproduced sequence using Git 2.43.0:**

1. Create branch `seat/test` and an annotated tag `v9` on its commit.

2. Configure `push.followTags=true`.

3. Execute the exact normalized command:

   ```bash
   git push origin refs/heads/seat/test:refs/heads/seat/test
   ```

4. The disposable remote receives **both** `refs/heads/seat/test` and `refs/tags/v9`.

This violates the new guarantee that a push changes only the assigned branch. No command-line override, concurrent filesystem change or wrapper bypass is needed.

**Smallest correction:** Inject `--no-follow-tags` into the internally constructed push argv. I repeated the experiment with that flag: only the assigned branch appeared remotely. Alternatively, refuse enabled `push.followTags` during configuration validation, but explicit execution policy is preferable here.

**Regression:** Add a reachable **annotated** tag and preexisting `push.followTags=true` to the disposable push test. Assert the complete remote ref set. The existing lightweight same-name tag fixture does not exercise this behavior.

**The remaining follow-ups are adequately addressed for this increment**

| Area                         | Assessment                                                                                                                                               |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Explicit push assignment     | Source/destination normalization is correct, subject to the tag correction above.                                                                        |
| Activation retries           | Retries follow enumerated pre-redemption refusals, reuse the delivered nonce and check the unchanged live intent. Transport ambiguity stops immediately. |
| Repeated status scans        | The redundant initial scan is removed; the two bracketed observations and dirty-state refusal remain.                                                    |
| Verification budget evidence | Approximately **258–260 ms for 512 tracked files** is useful measured evidence. The uncontrolled-cache label correctly limits the conclusion.            |
| Individual canary outcomes   | Separately emitted and asserted booleans improve the evidence over a combined hard-coded summary.                                                        |
| Inherited `PWD`              | Kernel cwd selection addresses the alias problem while retaining actual-repository checks.                                                               |

The retry work improves transient-failure handling; it does not establish recovery from persistent slowness, consumed activation with lost acknowledgement, or stranded reservations. Those remain explicitly open.

**Disposition: `CHANGES_REQUIRED` for this follow-up, limited to automatic tag publication.** My acceptance of `296e92a` remains unchanged. After the focused correction and regression, no broader architecture review is needed from me; full provider restoration and production cutover still require their existing gates.

