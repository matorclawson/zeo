**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Clean-root remaining-command review, revision 1

This bounded read-only review found no additional argument or expected-output mismatch in the receipt, MCP and daemon-prerequisite probes after the parent fixed corpus-cost selector handling. It does not certify execution. The current isolated clean-root result remains pending at filing.

Reviewed source: `dbf1d4acb7ca756f6097918a9cfd32dc698ea773`. Reviewed controller: `/tmp/zeo-clean-root-smoke-v1.sh`, SHA-256 `896332c8d8857ba652ba3581e0c931c915a635b9119ed5bc473099db2afb6b5e`. This follows the procedure in `go-only-clean-root-smoke-20260911-v1.md`; it does not change that script or broaden G05/G20 qualification.

The parent reports the earlier clean-root run `a091bb0d` reached identity, init, scaffold and board, then failed the `--kosten --root` invocation. Parent commit `aad9792` fixes common selector options and adds real CLI ordering regressions. That fix was not duplicated here. The parent reports selected packages passing in the subsequent `7ed4a940` run, with packaged clean-root execution still pending.

## Remaining probes

| Probe | Source trace at the reviewed commit | Finding |
| --- | --- | --- |
| Ordinary command dispatch | `internal/legacyquery/command.go:40` exits without selection when argv begins with an ordinary verb. | `execution`, `mcp-server` and `daemon` bypass the flag-first selector that affected kosten. Their subsequent flags reach their own parsers. |
| Valid execution receipt | `internal/tooling/cli.go:205` parses one path, decodes it, then calls `ValidateReceipt` before printing the execution ID and termination. | `execution validate /work/receipt.json` has the correct arity and preserves the asserted `execution_id=clean-root termination=completed` output. The neutral receipt supplies every required field. |
| Invalid receipt version | `internal/tooling/receipt.go:247` checks the version and emits `unsupported receipt schema_version`; `cmd/zeo/main.go:24` prints untyped errors and exits 1. | The script's exit-1 and `schema_version` assertions match this refusal. The command validates only; it does not write canonical output. |
| Read-only installation refusal | Authoring init reaches `InitCorpus` and returns its filesystem error through the authoring command's exit-1 path. | A uid-65532 attempt to create `/usr/local/bin/forbidden` under root-owned mode-0755 directories should report permission denied. This is a filesystem-dependent expectation for the isolated run, not a source-only pass. |
| MCP process arguments | `cmd/zeo/mcp.go:18` accepts no options and serves stdin/stdout. | The script's `mcp-server` invocation has no extra arguments. Newline-delimited JSON requests match the server framing. |
| MCP protocol responses | `internal/mcp/server.go:64` handles initialize; lines 70, 72 and 85 handle ping, tool enumeration and tool calls. The default method branch emits error code -32601. | The five expected response IDs, version field, empty ping result, listed verifier and unsupported-method code match the script's assertions. |
| Actual MCP verifier | `cmd/zeo/mcp.go:160` passes the supplied absolute SOW path to `corpus.Run`. `internal/corpus/frontmatter.go:102` discovers the corpus starting from that file's ancestors. | The process cwd being `/` does not misdirect this call. The existing scaffold marker provides Rev 17. Corpus lint returns nonzero for FAIL, CANNOT-GRADE or governance ERROR at `internal/corpus/command.go:365`; warning-only governance findings do not invalidate the expected nested exit code 0. |
| Notification handling | `internal/mcp/server.go:53` returns for a missing request ID before parsing parameters or calling a handler. | The notification should produce no sixth response and should not invoke the mutation handler. The separate unit contract is identified below. |
| Daemon prerequisite | `cmd/zeo/main.go:555` parses `run --runtime-root /work/runtime`; line 569 calls `os.Executable` before constructing/running the coordinator. | The supplied command and flag are correct. The Linux Go implementation directly reads `/proc/self/exe`; its absence is the expected refusal before runtime state exists. No proc imitation or additional capability is proposed. |

The Linux executable-path mechanism was also read from the locally installed Go standard-library source `src/os/executable_procfs.go`: the Linux implementation returns the result/error from reading the `/proc/self/exe` symlink. This is supporting source evidence, not execution of the packaged Linux binary. The actual worker must still establish the observed error and exit status.

## Notification evidence limit

The smoke compares corpus file paths and content hashes before and after MCP and checks that a notification produces no response. That comparison does not cover every filesystem metadata change, empty-directory effect, external effect or arbitrary notification payload.

The notification in this smoke names `zeo_relay_send` but omits required sender/recipient arguments. A wrongly invoked handler could refuse those arguments without a visible file change. Consequently, this smoke alone is not an independent proof that mutation handlers were never invoked. The direct source early-return and the existing `internal/mcp/server_test.go:11` test, `TestTransportUsesSharedHandlerAndSuppressesNotificationEffects`, carry that non-invocation contract. `TestReadViewCannotGrantMutationAndIncompleteProjectionIsError` and malformed-input tests cover additional refusal boundaries. Their actual test receipts, rather than source presence alone, are required for a behavioral claim.

The bounded packaged proof remains offline identity, representative authoring/read/receipt commands and an actual MCP verifier call. The missing real procfs dependency leaves daemon service qualification open. Nothing in this review establishes independently received release behavior or closes G20.

No source code, cost fix, smoke script, deployment configuration or test was changed by this review. No candidate binary, interpreter, build or test was executed on the operator host.
