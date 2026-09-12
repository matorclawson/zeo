**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Frozen wrapper and index-preservation qualification packet

This supersedes all earlier unexecuted local packets. Selected wrapper v7 is
unchanged from org4a3f3d60. New `qualify-v4.sh`, committed at
`5fb562212c06d2ccd71481fed7b1bde732365960`, preserves all27 cases and records the
actual fixture index path through `git rev-parse --git-path index`. It hashes
the index before and immediately after every invocation, including refusals,
requires exact equality, retains both observations and prints the unchanged
index digest on each PASS line. Previous instrument v3 remains intact.

| Exact local artifact | SHA-256 |
| --- | --- |
| `/tmp/zeo-org-prepush-source-20260912-v4.tar.gz` | `d4fe3d81dfb261b1e1d506adf0254ab42a7fa4d7078afbf4880e95b4b11f5d39` |
| `/tmp/zeo-org-prepush-isolated-20260912-v4.sh` | `f6c0c01067d46d48f4ad0b2d758c67a1b96d7ba2172c6cd025dfc3466c17523b` |
| `/tmp/zeo-org-prepush-qualification-20260912-v4.json` | `9b645e74f0d8f862d685ff8386edc24747083a0aea47b6517b00884bc99fd53c` |

The archive is an exact `git archive` selection from org5fb56221 containing only
`tools/hooks/pre-push-batch-v7.sh`,
`tools/stream-instruments/org-go-only-pre-push-v1/qualify-v4.sh`, and
`tools/stream-instruments/org-go-only-pre-push-v1/REVIEW-v5-go-preflight.md`, plus
parent directories. No other private org tree/history is transferred. Both
archive and inner script are embedded as literal base64 in the plan; their
hashes and the complete archive path list are checked before use. The plan has
eleven commands, maximum6063 bytes each, no embedded command newlines and no
workflow interpolation tokens. Syntax, whitespace, payload construction and
command-bound checks were static only; this worker did not execute the plan.

The plan selects the verified clean product worktree
`/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260912-v4`
at exact HEAD `856fd733d8e0f68b422240d87cccbd0906ffc812`. It uses the unchanged
approved Colima/worker/image pins described in REVIEW-v2, including image
`sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a`.
Principal owns admission/install/prepare/run through the existing trusted
controller. No guest-helper retirement fields or cleanup coupling were added,
as explicitly directed; the job preserves its evidence.

The candidate runs as nonroot `nobody` inside the existing confined worker,
with no host `/Users` tree, Docker socket or selected forge/agent credentials.
Existing mounted-checkout ownership preparation and private fixture homes follow
the accepted route. The inner script checks exact source HEAD/clean state,
Go1.27.0 linux/arm64, retired interpreter/tool absence and mount evidence. It
builds the actual existing `cmd/zeo-org-governance` twice with CGO disabled:
Linux/arm64 for the27 actual cases and Darwin/arm64 for later separately admitted
receiving checks. Each binary's Go metadata must show the exact856fd733 revision
and `vcs.modified=false`. Both actual artifact hashes and metadata are retained
and printed. No host-side candidate build or execution occurs.

Evidence is preserved below
`build/org-prepush-qualification-20260912-v4`, including both binaries, source
archive paths, metadata, mount inventory, complete case fixtures, inputs, logs,
exit statuses and before/after index hashes. Complete case logs are printed
even on failure. Success requires actual instrument exit0, exactly27 PASS lines,
its exact completion line, unchanged product status and the final marker
`ORG_GO_PREPUSH_27_CASES_PASSED`. Root is separately running the full product
gate on the same frozen source; this packet does not duplicate that full gate.

The current claim remains prepared source and an executable isolated procedure,
not a passing behavior result or receiving installation. Authoring independently
reviewed the Go preflight and is reviewing the frozen caller. Actual org-range
proof and fixed-hook adoption remain separate, narrowly admitted host actions
after isolated results and artifact receipt. No active hook, shell startup,
service, MCP configuration or installed pin was changed here.
