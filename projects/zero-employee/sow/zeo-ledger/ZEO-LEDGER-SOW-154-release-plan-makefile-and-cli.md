---
sow: zeo-ledger
n: 154
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-153-release-plan.md
requested_by: "the operator, 2026-10-10, relayed by the Architect (msg-architect-makefile-cli-principle-zeo-ledger): 'yes .sh are temporary solutions, all our projects should always provide a makefile and have a cli that other seats can operate and understand'; fold into the release plan"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-cli
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 5558861c
last_head_work_repo: f1c7ded
open_findings:
  - "UNCHANGED from SOW-153: zeorecorder ships as a versioned release through zeocore's shared release component, one-command install, upgrade and rollback, never served from a checkout"
  - "ADDED, the Makefile: verify, build (version stamped), release (verify, refuse a dirty or untagged tree, binary plus SHA256SUMS), install (hands over to zeocore release apply; never copies a binary itself)"
  - "ADDED, the CLI: zeocore's cli_protocol 1, one JSON result line on stdout with ok and outcome, diagnostics on stderr, exit family 0, 2, 20, 1, help and version verbs"
  - "SHIPPED for review: zeorecorder PR 7 at f1c7ded"
  - "TRANSITION, restated: ZEO-LEDGER's shell scripts are named, expiring transitions until a Makefile target over a CLI replaces them or the switch retires them"
next_three_acts:
  - "Architect: review zeorecorder PR 7; operator: merge it"
  - "ZEO-LEDGER: the serve-from-checkout refusal with the Recorder's serve verb"
  - "operator: the promotion rule for matormini/zeo-recorder once the shared release component ships"
ledger:
  - claim: makefile-and-cli
    state: SHIPPED
    commit: zeorecorder@f1c7ded
    gate: make verify
    check: "make verify green on zeo-ledger/cli-protocol; TestProtocol (one JSON line on every path, each exit code, internal detail on stderr only) and TestImportDryRunClassifies; a built binary answers version and help as JSON and exits 2 on an unknown command"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for review and the shared release component · **Lifecycle:** DECISION-RECORD · **Rev:** b

# ZEO-LEDGER-SOW-154: release plan, rev b, with the Makefile and the CLI

**SOW-153's plan stands.** This revision adds the operator's principle: every project has a Makefile and a CLI that
other seats can operate.

| Piece | zeorecorder |
|---|---|
| `make verify` | the gate, as before |
| `make build` | stamps the version into the binary |
| `make release` | runs verify, refuses a dirty or untagged tree, and writes the binary with its `SHA256SUMS` |
| `make install` | hands over to `zeocore release apply zeo-recorder@<version> --target matormini/zeo-recorder`; never copies a binary itself |
| the CLI | zeocore's `cli_protocol` 1: one JSON result line with `ok` and `outcome`, diagnostics on stderr, exit codes 0, 2, 20 and 1, and `help` and `version` verbs |

**It is zeorecorder PR 7,** https://github.com/rodriveracom/zeorecorder/pull/7.

**ZEO-LEDGER's shell scripts stay named, expiring transitions** until a Makefile target over a CLI replaces them, or the
switch retires them.
