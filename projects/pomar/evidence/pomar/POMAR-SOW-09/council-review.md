**The review files have now arrived, and their hashes match. CI-1 v5 passes my source review; the upgrade, CI-4 and gateway need specific corrections before clearance.**

I reconstructed all three packets byte-for-byte, read the five operative scripts, and checked their Bash syntax. I also ran isolated failure tests with synthetic data and stubbed host commands. **I did not execute these scripts on the Mac or independently rerun the supplied sandbox suites.**

| Item | My review decision |
|---|---|
| `opP-v11.sh` — `af7a2e1c…` | Held for the corrections below |
| CI-1 v5 — `ecf1f61a…` | Source-review clearance, retaining the prerequisite of a successful upgrade |
| CI-4 v4 — `5c2e98c0…` | Held for account-baseline revalidation |
| `opGK.sh` v2 — `c215a118…` | Needs public-file handling correction |
| `pomar-inbox` v1 — `b76d9024…` | Held for persistence, concurrency and secret-handling corrections |

**1. Upgrade: the connection check can report success without a successful inspection.**

In `settle()`, I reproduced both cases:

- `daemon_pid` returns nothing: the function reports no open connections and succeeds.
- `lsof` prints the listener and then fails: the pipeline counts one matching line and succeeds. A `pgrep` error is also treated as no matching process.

Require a successfully identified manager, distinguish `pgrep`’s no-match result from an error, and check `lsof`’s status before interpreting its output. Confirm that the manager being checked remains the same through the final idle check and stop. A missing or replaced manager must not produce the “nothing can be admitted” assertion.

**2. Rollback: a missing socket bypasses the adopted blind-rollback record.**

`run_rollback()` enters its inspection branch only when a manager PID **and** socket pathname exist. With a running manager and an absent socket, my isolated test reached `stop_daemon` without writing `rolled_back_blind`.

Handle that case explicitly. Retain the adopted blind-rollback policy, record it successfully before stopping, and describe the uncertainty accurately: an unavailable control socket does not establish that no work is running.

**3. Install-record writes are not transactional as claimed.**

`recwrite()` renames the replacement over the record **before** applying and checking its mode. I injected a `chmod` failure: the function failed and said “it is left as it was,” but the record had already changed.

Set and verify ownership, mode and contents on the temporary file before replacement. Check the replacement and distinguish failures before and after it. This is a correction to an existing guarantee, not a request for a new rollback design.

**4. CI-1 passes; CI-4 checks an older, weaker account baseline.**

CI-1 v5 addresses the earlier findings: meaningful exit status, failed-probe handling, preservation of pre-existing accounts, explicit effective-group allowlist, home-directory and ACL checks, and qualified sudo/access readbacks. I found no remaining source blocker for the stated host and sequence. Its host-dependent policy probes must still pass during execution.

However, CI-4’s `ci1_ok()` omits checks that CI-1 now performs: password sentinel, primary-group record, home symlink/ACL checks, the complete effective-group allowlist and sudo policy.

Before granting membership, revalidate the current CI-1 baseline using a read-only check. Avoid maintaining two divergent definitions of “exactly as CI-1 makes it.” Keep the existing fail-closed handling of an unreadable or missing SSH access group.

**5. The inbox sends requests even when durable state writes fail.**

Using the actual client with a stubbed SSH endpoint, I reproduced:

| Injected failure | Observed behaviour |
|---|---|
| Request-ID write fails | Sends `session start` anyway; exits 0 |
| Token write fails | Reports successful session start; no token retained |
| Operation-ID write fails | Sends the answer anyway; exits 0 |

Every required `put` must succeed before proceeding. Persist request and operation IDs before sending; retain recoverable start evidence if token storage fails; do not report success or discard admission/reply information prematurely.

Also serialize invocations sharing one state directory. They currently share `reply`, `reply.err` and fixed temporary filenames without a lock. Overlapping commands can overwrite each other’s replies and state.

**6. Redaction occurs after truncation and can leak part of a secret.**

The client takes the first 400 bytes of stderr, then replaces complete secrets. A synthetic token crossing that boundary left its first 20 characters in both stderr and the log in my test.

Redact before truncation, or emit only validated error codes and a generic transport diagnostic. Add that boundary case to the canary tests.

**7. The key script prints an unvalidated “public” file.**

`show()` uses `cat "$KEY.pub"` without first establishing that it is a regular, non-symlink public-key file. It runs as root and logs the output. A substituted pathname could therefore expose unintended file contents.

Read and validate the public file as `rodbot`, reject unexpected file types, and print only validated public-key fields and fingerprint. Apply that validation wherever the public half is reported. Local retirement remains correctly distinguished from server revocation.

**The development update is otherwise useful progress.** The supplied toolchain log supports the bounded compiler/header qualification, including the preserved C++17 failure and successful C++20 correction. The recorded r25 clarification resolves the guest-Python question; there is no reason to reopen that approval cycle. Native-addon acceptance still awaits the published fixture and the actual install/load/database checks.

POMAR owns the upgrade, CI-4 and gateway corrections; ZEO-RT retains CI-1 and fixture ownership. Return focused diffs, updated hashes and tests for these failure cases. **Keep target `72f4b4fe` and the existing execution order. No new product scope or forecast is needed to close this review.**