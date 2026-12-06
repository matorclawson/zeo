# Validation and outstanding integration gates

Tested source is the ordered return series based on supplied dfb881756a0d, with Go 1.27.0, offline vendored dependencies. No live keys, remote APIs or production services were used.

Passed:

- Whole-module test compilation: `go test -run '^$' ./...` (executes no tests).
- `go vet ./...` and `make fmt-check`.
- Pure tests and CLI tests with the race detector:
  `go test -race ./cmd/zeocouncil ./internal/reviewpack ./internal/verdict ./internal/lane -run 'TestPacket|TestAudit|TestStructuredReview|TestScopedKeyGuards|TestIndependentGuard|TestScopeGuard|TestStrictPolicyBoolean|TestStrictVeto|TestReviewCommands|TestTheCatalogueIsTheCommandSet' -count=1`.
- 51 focused guard mutations on disposable source copies. Baseline first passed; each mutation was killed by a test assertion, not by compilation failure. The standard mutation list includes these guards. This subset does not replace the repository-wide mutation gate.
- Five further lane/policy mutation expressions applied and compiled. They are not counted among the 51 killed mutants; their full signing tests remain pending.
- Built CLI and executed both supplied synthetic examples. No token savings or production throughput is claimed.

Blocked:

`ZC_SANDBOX_HOST=no-custody scripts/signer-test-sandbox.sh -- make verify`

The required wrapper exits 127 at `/usr/bin/dscl: No such file or directory` before invoking the gate. Linux bubblewrap also cannot create a namespace on this host. The existing sandbox has not been weakened or bypassed. In particular, `TestStrictReviewIntegration`, `TestStrictConditionProofIntegration` and `TestStrictAuthorBaseIntegration` were compiled but not executed.

Required on the supported gate host, using its installed Go and no-custody proof:

```sh
ZC_SANDBOX_HOST=no-custody scripts/signer-test-sandbox.sh -- make verify
ZC_SANDBOX_HOST=no-custody scripts/signer-test-sandbox.sh -- go test -race ./...
```

The full gate must pass, and zeoreviewer and the Architect must review the Council's own authority changes before any production activation. Also exercise compatible journal restart/rollback, base movement during approval, key revocation on a held condition, and strict-policy activation with existing ready rows on a disposable deployment. The current final result is a review candidate, not an approved release.
