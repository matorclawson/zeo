---
sow: zeo-ledger
n: 153
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-152-merger-m1-m2.md
requested_by: "the operator, 2026-10-10, relayed by the Architect (msg-architect-release-principle-zeo-ledger): 'we need to decouple development from release, we should never need to work with the checkout branch, there should always be a release version and it should be straightforward to get started'; each seat files one SOW with its repository's release plan on zeocore's shared release component (ZEOCORE-SOW-14)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7a0d91a4
last_head_work_repo: 7a0d91a4
open_findings:
  - "PLANNED: zeorecorder ships as a versioned zeo-recorder release (darwin/arm64 binary, SHA256SUMS, release.yaml manifest) through zeocore release plan, admit, apply, reconcile and status, promoted under the operator's standing rule for the target matormini/zeo-recorder"
  - "PLANNED: install and upgrade are one command, zeocore release apply zeo-recorder@vX.Y.Z --target matormini/zeo-recorder; rollback is its own admitted apply of the prior version, kept installed"
  - "PLANNED, off-checkout: launchd runs only an installed release path; zeo-recorder serve refuses to start from a git checkout or worktree"
  - "TRANSITION, named and expiring: ZEO-LEDGER's operational scripts (gh-ledger, api-push, d2-check, the pinned zeo wrapper) run from scratch today; they retire at the switch, when the Recorder takes records and rulesets replace D2, and until then move to tools-zeroemployeeorg as a versioned release"
  - "NOT ZEO-LEDGER's: the merger ships with zeocore (zeo_core.merger, ZEO-LEDGER SOW-148)"
next_three_acts:
  - "ZEO-LEDGER: the release.yaml manifest for zeorecorder and the serve-from-checkout refusal, as a PR"
  - "operator: the standing promotion rule for matormini/zeo-recorder in ZEOconnect"
  - "zeocore and zeo-rt: the shared release component"
ledger:
  - claim: release-plan
    state: SHIPPED
    commit: this-commit
    check: "none — a plan; its first release's install, upgrade and rollback through zeocore release are the behavioural checks"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the shared release component and the operator's promotion rule · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-153: release plan

**Built on zeocore's shared release component (ZEOCORE-SOW-14).** Nothing here is a new installer.

| What | Plan |
|---|---|
| **zeorecorder: the artifact** | a versioned release, `vX.Y.Z`: the `zeo-recorder` binary for darwin/arm64, its `SHA256SUMS`, and a reviewed `release.yaml` manifest naming both by digest. Built and signed by the shared path; promoted under the operator's standing rule for the target `matormini/zeo-recorder` |
| **install and upgrade** | one command: `zeocore release apply zeo-recorder@vX.Y.Z --target matormini/zeo-recorder`. Fingerprints are checked before and after; the prior release stays installed |
| **rollback** | `zeocore release apply zeo-recorder@<prior version> --target matormini/zeo-recorder`: its own admitted act, with its own exact artifact (SOW-14 stage 6) |
| **off checkout** | launchd runs only an installed release path, never a checkout. `zeo-recorder serve` refuses to start from inside a git checkout or worktree, so a dev build cannot serve by mistake |
| **getting started** | a new host gets a working Recorder with the same one command, anywhere on the tailnet |
| **the merger** | not ZEO-LEDGER's to ship: `zeo_core.merger` releases with zeocore (SOW-148) |
| **ZEO-LEDGER's scripts** | a named, expiring transition. `gh-ledger`, `api-push`, `d2-check` and the pinned zeo wrapper run from scratch today. They retire at the switch, when the Recorder takes records and rulesets replace D2. Until then they move to `tools-zeroemployeeorg` as a versioned release |

**First acts:**
- ZEO-LEDGER: zeorecorder's `release.yaml` and the serve-from-checkout refusal, as a PR;
- the operator: the promotion rule for `matormini/zeo-recorder`.
