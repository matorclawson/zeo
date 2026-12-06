**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

# MCP diagnostic capture and timeout correction

This supplement closes the bounded C1/C3 implementation findings identified after [the first contract audit](go-only-mcp-contract-audit-20260911-v1.md). Principal directed preservation of the frozen MCP capture behavior and timeout classification while keeping standalone `ProbeCodex` partial-result behavior. No further audit scope is added here.

Triage and inbox now return stdout alone in `{exit_code, text}`. Their stderr remains on the server's diagnostic stream. Verify passes one capture writer for both streams, preserving their original emission order instead of concatenating separate buffers. The real server factory wires the shared corpus runner and `os.Stderr`; a typed runner seam allows isolated controls to emit interleaved output through an inert executable.

`tooling.ProbeCodexChecked` adds an error-aware entry point. Each subprocess deadline produces a typed `CodexProbeTimeoutError`, which also unwraps to `context.DeadlineExceeded`. MCP returns that as a tool execution error. The existing `ProbeCodex` entry point deliberately keeps its partial-result behavior, and missing executables or completed nonzero probes retain their diagnostic payloads. Error classification uses context state and types, not matching subprocess error text.

New controls compile only the inert Go fixture at `internal/tooling/testdata/codex-probe-helper`. It emits fixed output, sleeps when instructed to demonstrate deadlines, and never reads provider configuration or contacts a provider. Tests cover all three probe phases, standalone partial-result compatibility, completed success/nonzero controls, stdout-only view payloads, interleaved verification output, and an actual compiled CLI MCP client receiving a timeout tool error.

Only formatting and static diff checks were run in the worker tree. Principal's isolated runner must qualify the new source. Suggested focused command: `go test ./internal/tooling ./cmd/zeo -run 'TestCodexProbeCheckedTimeoutAndStandaloneCompatibility|TestMCPCorpusDiagnosticCapture|TestMCPCompiledDoctorTimeoutContract' -count=1 -timeout=5m`. This does not claim live-provider authentication or release acceptance.
