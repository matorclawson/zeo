# Issues 717/719 — overnight preparation, checkpoint 1

2026-09-21. Operator requested unsupervised implementation of both issues.
Local branch `codex/ci-review-reliability-20260921`, base main `9ed71c3e`,
prepared head `1d25f96a`. Nothing in this source packet is qualified or activated.

Prepared: R-21 discovery and signed snapshot evidence; F-21 structured bounded
storage observations; F-23 independently read-back check identity with additive
immutable publication records; first 719 A3/A8 slice (fixed provider diagnostics
and local read-only CLI projection); F-18 socket readiness at install. Exact
implementation and regression-test bytes follow. Installed gofmt and static
commit hooks passed. Candidate compilation, behavioral tests, and make verify
have NOT run: R-20's named execution-venue boundary remains in effect.

PR132 current head `6a67eaf626d49fbf7da49e7049f402a7a0143931`: pipeline56,
workflow135, agent4 completed SUCCESS, full make verify GREEN. Evidence:
`pr131-reconcile-20260921/provider-94305852`. This does not transfer the previous
head's App attestation. The parked controller still needs the named retry/start
act. No restart, relocation, merge, credential, ruleset, owner or DuckTyper act
was performed during this checkpoint.

Act9 Go source follows the patch. Original A-3 fixture SHA
`08b416ef2e4f1ee15b63433f7e90f00db274d978024feb22f030565f61489674` was installed,
revoked, independently read back, and probed in a NEW scratch runtime by the
unchanged qualified binary `54800dd4…`. The probe returned exit1 and exactly
`zeo: delivery.policy_revoked`; additive subset metadata and three negative
subset cases were rehearsed. Evidence directory:
`overnight-717-719-20260921/act9-a3-rehearsal-3685746340`.

Go source SHA `f295681ded708b8130a6e249d34861830e7cb1d640272e7cf375a31a97f61ec0`.
Compiled helper SHA `a8a17e55a1f8969acb23f4aa9b74094649d2daefab22342e9701bb2315790894`.
`--check` STOPPED at the missing independent
`r16a-transfer-20260920/standing-attestation-verified.json`. The helper does not
manufacture that marker. `--revoke` was NOT invoked. Live act9 remains reserved;
this is a reviewed-path preparation and scratch rehearsal, not SOW-01 shipped.

The implementation program remains active. Full 719 ledger/review orchestration,
runtime/UI integration, C-1 custody handling, venue/port/host-key/reboot work and
the other accepted 717 findings remain open. The proposed `require_current_base`
source default is false as R-21 recommends; live policy selection is still Rod's.

## Exact prepared patch (base 9ed71c3e through 1d25f96a)

```diff
