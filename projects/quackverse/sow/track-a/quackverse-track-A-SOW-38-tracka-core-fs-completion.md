---
sow: quackverse-track-A
n: 38
predecessor: quackverse-track-A-SOW-37-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev16.md
project: quackverse
corpus: org
rev: 16
created: 2026-07-09
updated: 2026-07-11
supersedes: 15
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev17.md (2026-07-11); ratifications GRANTED before supersede
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: 85aadd8f
last_head_sow_repo: 52c99d0
ledger:
  - claim: allowed-roots-sandbox-R2
    state: SHIPPED
    commit: 85aadd8f
    check: "pytest test_suite.py -k 'escape_with_dotdot or outside_basedir or unsafe_flag' → 3 passed. R-2 was NARROWER than the roots-list ruling: recon proved single-base_dir sandbox ALREADY enforced (../ escape → path_escape_attempt, absolute-outside → path_outside_base_dir, both in coerce_path normalize.py:86-110). The only gap was a param-name mismatch: code had unsafe_disable_sandbox, tests expect unsafe_allow_absolute_paths. Renamed 11 refs across factory.py+base.py to match behavior; corrected warning+docstring that overclaimed 'disables ALL sandboxing' (it only allows absolute; ../ stays blocked — MUST-NOT verified: create_service(unsafe_allow_absolute_paths=True).read_text('../../etc/passwd').error_info.type == 'path_escape_attempt'). cold mypy clean."
  - claim: result-contract-transitional-R1
    state: SHIPPED
    commit: 2e592af9
    check: "R-1 transitional (KEEP-ALIAS): .ok canonical + documented .success alias; core/fs-internal consumers migrated. Track-A gate (F13): core/fs-internal .success readers → 0. Product-wide sweep = Master's charter."
  - claim: step6-stranded-callers
    state: SHIPPED
    commit: "c5200f07 (Fix3) + 871e9b46 (Fix2) + ce865840 (Fix1)"
    check: "3 stranded callers fixed forward: coerce_path repoint (the init death, resolved), get_path_info→normalize_path_with_info, PathResult.data→.path per-read origin-bound. init runs clean (config-not-found, no AttributeError)."
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP"
    check: "rg _is_file_locked utility_operations.py:335 present (KEEP)"
  - claim: baseline-debt-classified
    state: FINDING
    commit: f547bc2
    check: "core/fs 17 style + results.py prop-decorator + 2 base.py IntegrationResult type-arg (Fix-1-revealed). ROUTE EMPTY. → type-debt-cleanup."
  - claim: paths-own-success-mixed-surface
    state: FINDING
    commit: 901c4905
    check: "core/paths OWN results keep .success (correct per §PATHS-SCOPE); route to a paths charter."
  - claim: type-debt-cleanup
    state: DRAFT
    commit: pending
    check: "one commit: 17 core/fs style + results.py prop-decorator + 2 base.py IntegrationResult type-arg. DIFF-CLEAN, one concern."
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep 'never raises'"
---
# SOW — Track A: core/fs Completion (Rev 16 — R-2 SHIPPED narrower than ruled; two items for Master to ratify)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (R-2 shipped, but narrower than the roots-list ruling AND touched a security-flag's contract — both need Master ratification; work is not blocked, but the scope+security decisions should be on the record)

> **30-second orient.** R-2 SHIPPED (`85aadd8f`) — 3 sandbox tests green — but it was NOT the roots-list you ruled. The recon proved the single-base_dir sandbox already fully enforced (../ escape + absolute-outside both blocked in coerce_path); the tests failed only on a parameter-name mismatch (`unsafe_disable_sandbox` vs the tests' `unsafe_allow_absolute_paths`). So R-2 shipped as a rename + doc-honesty fix — NARROWER than ruled (no new machinery, honoring MINIMAL strictly). Two things for you to ratify: (1) the scope narrowing, (2) a security-semantic decision I made renaming the flag + correcting docs that overclaimed. Neither blocks the remaining work (type-debt cleanup, service-contract doc), but security-contract calls shouldn't be self-authorized.

## What changed from Rev 15
- **R-2 SHIPPED `85aadd8f`** — sandbox tests green via a rename, not a roots-list build.
- Two ratification items raised (below): scope-narrowing + security-semantic.

> ## RATIFY 1 — §SANDBOX-SCOPE narrowed by recon (scope)
> You ruled "build a minimal per-instance allowed-roots LIST." The §4 recon (A4-sandbox-recon/recon2) found the roots-list was **unnecessary**: `coerce_path` (normalize.py:86-110) already enforces `../` escape (→`QuackPathEscapeError`→`path_escape_attempt`) and absolute-outside-base_dir (→`QuackPathOutsideBaseDirError`→`path_outside_base_dir`), and `base.py` already wires it. The 3 tests failed ONLY because they pass `unsafe_allow_absolute_paths=` while the code named the param `unsafe_disable_sandbox`. So R-2 = rename the param to match + fix overclaiming docs. **This is NARROWER than ruled — less code, no new machinery — honoring MINIMAL more strictly than the roots-list.** Flagging because it diverges from the literal ruling; confirm the narrower shape is acceptable (I believe it's the correct MINIMAL, but you ruled a list and I built a rename).

> ## RATIFY 2 — security-flag semantic (the one that actually needs your eyes)
> The flag was named `unsafe_disable_sandbox`, and its warning claimed it "disables ALL sandboxing" including `../` escape checks. **But the behavior only ever permitted absolute paths outside base_dir — `../` escape stays blocked regardless** (proven: `coerce_path`'s absolute-path gate at line 92 and the `../` escape check at line 108 are independent branches; MUST-NOT verified behaviorally — `../` blocked even with the flag True). So the old name+warning OVERCLAIMED — they described a broader bypass than the code performs. I renamed to `unsafe_allow_absolute_paths` (name matches behavior) and rewrote the warning+docstring to state accurately: permits absolute paths, `../` escape remains blocked. **The decision I made: align name+docs to the safer actual behavior.** If the INTENDED contract was full-sandbox-disable (behavior is the bug, not the docs), that's your call — but the current behavior is the safer one, and I'd argue a flag that permits `../` climbing is rarely desirable. Ratify: is allow-absolute-only (../-always-blocked) the intended contract? I believe yes; confirming because it's a security boundary and I shouldn't self-authorize a security-contract rename.

## R-2 as-built (85aadd8f)
Renamed 11 `unsafe_disable_sandbox` refs → `unsafe_allow_absolute_paths` across `factory.py`(4) + `base.py`(7). Corrected the base.py warning and factory.py docstring which claimed "disables ALL/path safety checks" → now state "permits absolute paths outside base_dir; '..' traversal escape check remains active." 3 tests pass; MUST-NOT (`../` blocked with flag True) verified; cold mypy clean. The sandbox ENFORCEMENT was pre-existing; R-2 reconciled the API name + doc honesty.

## Remaining Track-A (each DIFF-CLEAN, one concern, no ruling needed)
- **type-debt-cleanup** — one commit: 17 core/fs style (no-untyped-def+type-arg) + results.py prop-decorator + 2 base.py IntegrationResult type-arg (Fix-1-revealed). ROUTE empty.
- **service-contract-documented** — write core/fs/SERVICE-CONTRACT.md ("never raises" public contract).
Then re-declare R-1 SHIPPED against the F13 core/fs-internal-readers-at-0 whole-tree audit.

## Doctrine-drift log (for DOCS-SORT)
- **§SCOPE-NARROW-BY-RECON (new):** a ruling that scopes a BUILD ("build a roots-list") can be over-scoped if the recon proves the capability already exists; the honest move is to build the narrower actual-gap (here: a rename) and flag the narrowing to the ruler — narrowing toward LESS code honors MINIMAL, but still needs ratification since it diverges from the literal ruling.
- **§SECURITY-DOC-IS-CONTRACT (new):** a security flag's warning/docstring IS part of its contract; when a rename or behavior-check reveals the docs overclaim (warn of a bypass the code doesn't perform), correct the docs to match proven behavior — a lying security warning is a defect even when tests are green. Surface the semantic to the ruler.
- **§MUST-NOT-BEHAVIORAL (reinforced):** renaming/touching a security flag requires a behavioral MUST-NOT check of the dangerous case (here: `../` stays blocked with the flag True) — not just the tests' happy-path asserts.
- **§ORIGIN-BIND-REASSIGN · §INHERITED-ATTR-FALSE-GREEN · §MYPY-INCREMENTAL-STALE · §PATH-ANCHOR-CONSISTENT · §GATE-COMPLETENESS(F13) · §STASH-BASELINE · §SOW-COMMIT · §SHARED-MAIN** — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `85aadd8f` (local, unpushed). SHIPPED: R-1 transitional (2e592af9), R-2 sandbox (85aadd8f), §STEP-6 (ce865840/871e9b46/c5200f07), R-3 (KEEP). FINDING: baseline-debt, paths-own-success-mixed. **AWAITING RATIFY:** §SANDBOX scope-narrowing + security-flag semantic (neither blocks). **NEXT (never-stop, no ruling needed):** type-debt-cleanup commit (17 style + results.py prop-decorator + 2 base.py IntegrationResult type-arg) → service-contract doc → re-declare R-1 SHIPPED against F13 whole-tree core/fs-internal-readers-at-0 audit → whole-subsystem-green for Master's merge gate. Each DIFF-CLEAN, cold-mypy+behavioral, one cwd anchor, report SHA. SOWs commit myself Track-A path only. last_head_sow_repo 52c99d0.
