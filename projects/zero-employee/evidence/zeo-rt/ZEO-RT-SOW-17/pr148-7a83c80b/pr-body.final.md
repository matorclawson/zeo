R-31 amendment 2 (#729 in the org repo), execution order 4: "Before re-pin 2 … confirm in #147's bytes that the slot swap is a rename of verified bytes and never an in-place write, and that a deploy refuses a slot with no grant record. If either is missing, a fix PR comes first."

The audit is ZEO-RT-SOW-16. The swap was already an atomic rename of verified bytes, but the **grant record was missing**. This PR adds it, plus amendment 2's other conditions.

**Grant records.** A deploy never touches a slot whose first macOS privacy grant is not recorded. Grants are per slot path and signing requirement.
- The runtime writes `<state>/grants/<hash>.json` at a slot's first healthy cycle: running from the slot, the bytes pass the pinned requirement, and the heartbeat is fresh with a completed cycle.
- Deploy-watch records on every pass; `zeo ci deploy record-grants` records on demand, for re-pin 2.
- A deploy touching an ungranted slot **waits**, before building, without counting a failure. It records `deploy.waiting_on_grant` and sends one `deploy_waiting_on_grant` notification per slot (R-31d).

**Verified rollback.** A job is switched only if its current slot bytes pass the requirement. A rollback therefore only restores verified bytes, through the same atomic swap.

**Plist digest checked before and after.** It is re-checked after the health check and after any rollback. A change rolls back, or notifies if it happened during a rollback.

**Signed-log binding.** Signed bytes can never equal the signed build log's digest. Instead, the builder strips scratch copies of the log-proven build and its signed copy, and requires them to be byte-identical except `__LINKEDIT` `vmsize`. On a real build that is exactly the 3 differing bytes (SOW-16), and a one-bit change elsewhere is refused. `SameExceptSignature` is pure Go (`debug/macho`); `signing.json` records `stripped_equal`.

**Supervisor deployable.** It is job kind `supervisor`, the fifth switched job. `zeo ci supervise` writes a heartbeat and a `phase=supervise.pass` line on every pass. Its health check is running from its slot, with a fresh heartbeat after a completed pass.

**Not here:** R-31d's expiry notifications (14 and 3 days) come in a later PR; amendment 2 doesn't gate re-pin 2 on them.

**Tests:**
- `TestDeployWaitsOnASlotWithoutAGrant`: no switch, no install, one notification, no failure counted; recorded only once settled; then the deploy proceeds.
- `TestGrantIsPerSlotAndIdentity`: a new identity means no grant; unsigned bytes are never recorded.
- `TestWatcherWaitsOnGrantBeforeBuilding`.
- `TestDeployRefusesToSwitchAwayFromUnverifiedBytes`.
- `TestDeployRollsBackWhenThePlistChangesUnderIt`.
- `TestConfigAcceptsTheSupervisorAsAJob`.
- `TestSameExceptSignature`: synthetic Mach-O files, where only `vmsize` may differ.
- `TestHostBuilderRefusesSigningThatChangesTheProgram`.
- All existing selfdeploy tests updated.
- On the host, `internal/selfdeploy`, `internal/localci`, `internal/delivery` and `cmd/zeo` pass, and `go vet ./...` is clean.

Qualification: isolated zeoci run PASSED on this exact head `7a83c80b`, 2026-09-23T19:31:12Z to 19:38:56Z. Request `ce4885de8d517cd32aaa1bc6fea094ccd6009c2133b870e79f5e16166deb1978`, plan `ci-review-7a83c80b-v1` (digest `1b6e010e…`), base `fd56359e`, log digest `f84467bf…`, retired receipt `sha256:1b29408030ed5256ef4943813a53ba032f90e6dd6a06dbe08bf7327056bf0244`. The run covered `internal/selfdeploy` ×5 under race, race tests of ten packages, darwin/arm64 cross-compiles, and `make verify GREEN`. It was pushed through `zeo publish` bound to that receipt.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
