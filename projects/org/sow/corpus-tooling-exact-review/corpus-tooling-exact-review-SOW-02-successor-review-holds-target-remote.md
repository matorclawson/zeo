---
sow: corpus-tooling-exact-review
n: 2
schema_rev: 17
project: org
status: HELD
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06
abweichung: DISCOVERED-WORK
branch: stream/corpus-tooling-exact-review/sow-01
incarnation: 2579f4cc
last_head_sow_repo: ce9739a89981c0e10ebc019c6176c2a339ced201
last_head_work_repo: d855604bc64420bae1d6b3314a6164a16dbe5c4a
last_host: matormini-01
resume_cost: 5
sow_worktree: /private/tmp/org-corpus-tooling-exact-review-filing
supersedes: 1
work_worktree: /private/tmp/zero-employee-corpus-tooling-exact-review
---

# Corpus tooling exact-head review — SOW-02

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Verdict

Runtime PR `rodriveracom/zero-employee#75` at exact remote head `d855604bc64420bae1d6b3314a6164a16dbe5c4a` and org PR `rodriveracom/org-zeroemployeeorg#544` at exact remote head `95b81ac3cb6c69d4450b0d6debdbba782f5f8b7c` remain **HELD**. This successor review is an independent finding, not an implementation act, approval, merge, or ruling.

The previously reported ordinary-data redaction defect is repaired. The repaired head nevertheless violates its stronger no-target-execution contract through Git remote-helper dispatch, and its rendered evidence still states that an intentionally refused command ran. Both are release blockers for an instrument that writes durable findings about untrusted repositories.

## 2. P0 — target-controlled Git remote helper executes without containment

`survey_identity()` trusts `refs/remotes/origin/HEAD` when present, but otherwise calls `git ls-remote --symref origin HEAD` (`src/zero_employee/cold_start.py:93-111`). Git resolves `origin` through target-owned `.git/config`; an `ext::` remote helper is executable target configuration.

Independent disposable reproduction at the assigned SHA configured `protocol.ext.allow=always` and an origin whose `ext::` helper touched a marker outside the target checkout. Before `survey_identity()` the marker was absent. After the call it existed; the `git ls-remote --symref origin HEAD` evidence row was present with exit `128`. No target gate was invoked. This falsifies the module and skill contract that target-controlled commands never execute without an approved containment provider.

The repair must obtain default-branch evidence without invoking target-selected transports/helpers, or explicitly refuse the remote query under the same containment boundary. A regression must use a disposable `ext::` helper and assert zero outside effect.

## 3. P1 — refused commands render as commands that ran

A disposable repository carried a `Makefile` whose `verify` target would create a target marker. `run_full_survey()` correctly did not execute `make verify`; the marker stayed absent. The generated body nevertheless rendered `` `$ make verify` (exit None) `` beneath the blanket label `Evidence (exact command run, real exit code...)` (`cold_start.py:1012-1032`).

The synchronized skill at org SHA `95b81ac3` and runtime SHA `d855604` states: `A rendered shell command means that safe probe actually ran`. That claim is false for every configured target-owned gate that becomes `CANNOT-COMPLETE`. Proposed/discovered-but-refused commands need a mechanically distinct evidence mechanism and renderer label; only actual `_run()` rows may say they ran.

## 4. Prior P0 repaired and checklist controls passed

An independent adversarial fixture used the same inert marker in Git HTTPS userinfo, query, and fragment. The fixture marker remained present in `.git/config`, proving the source retained it, while it was absent from the in-memory survey, rendered body, and persisted SOW. The output rendered `example.invalid/acme/widget` and an explicit sanitized-remote output policy.

The same fixture checked out `feature` while `origin/HEAD` named `trunk`; the finding rendered `default_branch=trunk` separately from `current_branch=feature`. Focused tests also proved contributor count rendering, executed `docs/` presence probes, TODO and issue rough-age buckets, and the bounded committed credential-pattern scan retaining path/line/class while omitting matched values.

The complete 41-test cold-start suite passed. It covers empty-chain SOW-01, legacy-partial next ordinal with predecessor path and SHA-256, full-tail write-free no-op, explicit compatibility no-op, malformed/duplicate and concurrent ordinal refusal, corpus-output overlap refusal, and nonexecution of malicious Makefile targets. These passing controls do not cover the target-controlled remote helper found above.

## 5. Gates, mirrors, and immutable refs

Both local detached heads, remote branch refs, and hosted PR `headRefOid` values matched the assigned full SHAs before review. Runtime hosted Python, Go, macOS, and ZEO checks were green; deep governance was explicitly skipped.

Runtime `make verify` passed: format, lint, release-fragment, 1,105 Python tests, one documented sibling-org digest-hook skip, isolated wheel/sdist installation, and every configured Go package. Org `make verify` passed 88 tests, 7/7 envelope self-tests, 8/8 mirror self-tests, identity/doctrine gates, and honestly reported format/lint/typecheck as not configured.

The runtime packaged skill and both org skill mirrors were byte-identical at SHA-256 `a20aa41ac7502ac5446d3671da4d3d9a7e1c07a7853710f59eedb9bc857adfa2`. This means the false rendered-command claim is synchronized, not mirror drift.

## 6. Resume pointer and channel audit

Repair forward without editing implementation SOW-01, SOW-02, or SOW-03. Freeze new immutable runtime and org heads. Delta-review the remote-helper nonexecution regression and distinct executed/refused evidence labels, then rerun the inert remote-redaction fixture, the full cold-start suite, mirror identity, and both `make verify` gates.

All decisions, ruling requests, and findings from this successor review session are filed in this SOW chain: yes. There is no ruling request. No implementation branch was modified and no merge was performed.
