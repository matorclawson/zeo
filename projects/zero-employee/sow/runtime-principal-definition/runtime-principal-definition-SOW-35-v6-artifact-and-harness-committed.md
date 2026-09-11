---
sow: runtime-principal-definition
n: 35
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-34-refusal-evidence-precise-five-defects-already-fixed.md
requested_by: "Master zeoruntime-master-g5: v5 returned with five further defects -- candidate_ever_ran answers a present-tense question (is it running now) when the question that matters is past-tense (did it ever run), and no present-tense probe can prove the negative, so current absence must never license an automatic revert; the bootout-failure branch reported a revert as successful without verifying it, silently swallowing a copy failure; staging used an exists-then-copy pattern vulnerable to a TOCTOU race and a broken-symlink bypass of the exists check; bootout's own exit code was trusted as proof the old daemon is gone without a readback; and the after-check trusted only the status RPC's self-reported source SHA with no independent PID/executable identity check. Form change, binding from here: produce ONE executable artifact with every failure-path outcome explicit, write isolated harness cases for root to run under mocked subprocess calls and owned paths in isolated CI, and stop rewriting entire scripts into SOW prose each round -- the artifact is the deliverable, the SOW records the decisions. Signing unchanged: a permission-proposal artifact now exists at root evidence, not installed, not acted on, nothing happens until an actual user resolution is confirmed and relayed."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: afaae5e77518bde84653e483ec4d2dc28d350c3a
last_head_work_repo: 5eec5faf76f8d32c7be141009e663a244f7bd096
issue_first: true
ledger:
  - claim: v6-artifact-committed-work-repo-lint-and-format-clean
    state: SHIPPED
    commit: "zero-employee@5eec5faf76f8d32c7be141009e663a244f7bd096"
    check: "scripts/phased-daemon-transition-v6.py (533 lines, SHA256 fc52f0f181f3b0bd1c18cfd5a30819de4f18163037a32d663eb70e73936cebe9) and scripts/phased-daemon-transition-v6-harness-test.py (389 lines, SHA256 65a766df6b3d6feea4268f0dd84a22fb883602db88f09490c7dd1c10162a46a4). The repo's own pre-commit gate blocked the first attempt on both ruff format-check and ruff lint (two genuine unused imports in the harness); fixed by running ruff format and removing the unused imports, not by --no-verify -- re-lint and re-format both report clean, python3 -m py_compile succeeds on both from their committed location. Not run against any real deployment; not pushed, per RULING-437."
    gate: "ruff format --check && ruff check (the repo's own pre-commit gate, genuinely triggered and genuinely fixed, not bypassed) plus python3 -m py_compile"
  - claim: five-defects-fixed-in-the-committed-artifact
    state: FINDING
    commit: "zero-employee@5eec5faf76f8d32c7be141009e663a244f7bd096"
    check: "See s1 below for the fix-to-code mapping by function/line region and the specific harness test that exercises each one, including TestRunTransitionFix1NoAutoRevertOnBootstrapFailure, which asserts the on-disk plist is STILL the candidate (no silent revert occurred) after a fake nonzero bootstrap exit combined with a fake unregistered-afterward launchctl state -- the exact scenario the prior version would have wrongly treated as proof of safety."
    gate: "n/a -- artifact and test citation; harness execution is root's, under isolated CI, per instruction"
  - claim: signing-permission-proposal-noted-not-acted-on
    state: FINDING
    commit: none
    check: "signing-permission-ui-proposal-v1.md at .../runtime-principal-boot-20260910-v2/, independently re-hashed this round: 9198b6178f0cce17ba9780300af4d7a33008ffc84563d167c78748e31e2fc65d. Read in full: proposes a single exact-command Allow rule for /permissions, in local project scope, naming the same already-reviewed absolute script/input/output this stream's own SOW-33/34 already cite; explicitly states no permission file has been changed and the proposal does not itself authorize a retry. No settings installed, no retry attempted, no action taken by this stream on this artifact -- noted for the record only, per instruction."
    gate: "n/a -- evidence citation only, zero action taken"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-35 — v6 artifact and harness committed to the work repo; SOW records decisions, not the script (supersedes SOW-34)

Per the form change: the deliverable is now
`zero-employee@5eec5faf76f8d32c7be141009e663a244f7bd096`,
`scripts/phased-daemon-transition-v6.py` +
`scripts/phased-daemon-transition-v6-harness-test.py`. This SOW records what
changed and why, cites the artifact by path/digest/commit, and does not
re-embed the script.

## 1. Five defects — fix-to-code map

| # | Defect | Where fixed |
|---|---|---|
| 1 (the deep one) | `candidate_ever_ran` answered "is it running now," not "did it ever run" — a present-tense probe cannot prove the past-tense negative | Removed entirely. **Any** call to `launchctl bootstrap`, regardless of exit code, now marks the point past which no automatic revert is attempted at all (`run_transition`, phase 4, the comment beginning "Fix 1, the deep one"). A nonzero bootstrap exit becomes just one more input to phase 5's already-existing no-auto-revert failure classification, never a branch that tries to prove safety. Exercised by `TestRunTransitionFix1NoAutoRevertOnBootstrapFailure`: fakes a nonzero bootstrap exit AND an unregistered-afterward `launchctl list` (exactly what the old code would have read as "proven never ran") and asserts the on-disk plist is **still the candidate** — no silent revert occurred. |
| 2 | Bootout-failure branch claimed a revert succeeded without checking | New `verified_revert()` helper: attempts the copy, then reads back the digest and reports exactly what it finds — `(True, "verified: ...")` or `(False, "copy raised ...")` / `(False, "digest ... != ...")`. The caller's abort message quotes this real detail, never an assumed outcome. Exercised by `TestVerifiedRevert`, including a copy-failure case and a digest-mismatch-after-copy case. |
| 3 | Staging was exists-then-copy: a TOCTOU race, and a broken symlink bypasses `.exists()` | New `exclusive_copy()` helper: opens the destination with `O_CREAT \| O_EXCL`, which fails atomically on **any** existing directory entry, including a dangling symlink. Used for the backup, the candidate executable, and the final plist swap. `TestExclusiveCopy.test_refuses_broken_symlink_fix3` asserts `Path.exists()` is `False` for the symlink (proving the old bypass) while `exclusive_copy` still refuses. |
| 4 | `bootout`'s exit code alone was trusted as proof the old daemon is gone | New `old_daemon_gone()` readback: checks `launchctl list <label>` is genuinely absent **and** no live process still runs the old executable path, before `bootstrap` is ever called. `TestRunTransitionFix4BootoutNotProven` fakes a zero-exit `bootout` with the label still registered and asserts `bootstrap` is **never called**. |
| 5 | After-check trusted only the status RPC's self-reported SHA | New `independent_service_identity()`: reads the live daemon's PID from `launchctl list <label>`'s own output and that PID's actual `ps -o comm=` executable path, independent of anything the socket RPC claims. Folded into phase 5's pass/fail alongside the RPC readback. `TestIndependentServiceIdentity` covers both the identified and the not-registered cases. |

## 2. Harness — what it is, and what it deliberately is not

`phased-daemon-transition-v6-harness-test.py` is stdlib `unittest`, no new
dependency. Every `subprocess.run` call is a fake injected via a `runner`
parameter threaded through every function that needs one; every file lives
under a `tempfile.mkdtemp()` fixture the test process owns. `Config` is a
dataclass so a full fake deployment (31 fleet entries, 3 protected
processes, real-format `ps -o lstart=` strings including a deliberate
single-digit-day case) can be built in `EndToEndFixtureMixin.build_env()`
without touching any real path.

**Not run by this stream** — `python3 -m py_compile` only, per the standing
instruction that root owns CI and the isolated executor. The commands to
run it (`python3 -m unittest scripts.phased-daemon-transition-v6-harness-test
-v` from the repo root, or any pytest wrapper) are named in the harness
file's own module docstring for whoever runs it.

## 3. Signing — noted, not acted on

`signing-permission-ui-proposal-v1.md`, independently re-hashed this round
(`9198b617...`, exact match), proposes a single exact-command `/permissions`
Allow rule for the same already-reviewed script/input/output this stream's
SOW-33/34 already cite. **No settings installed. No retry attempted. No
action taken on this artifact by this stream** — noted for the record only,
per explicit instruction. Nothing happens toward signing until an actual
user permission resolution is confirmed and relayed.

## Holds, unchanged

Nothing executed against any real daemon, plist, or binary. Codesign HELD as
refused, not retried. Sparring-classifier denial HELD. No permission-mode
setting anywhere; no permissions file touched. 31 consoles + `93826` +
`24803` + `dryrun-principal` untouched. No authority to standby Principal.
Signing/launch decision remains neither this stream's nor Master's.

## Location and commit record

The transition script and its harness are committed **locally** to the
work_repo (`zero-employee@5eec5faf76f8d32c7be141009e663a244f7bd096`),
**not pushed**, per RULING-437. This SOW is committed locally to the
sow_repo, **not pushed**, per the same ruling. Nothing executed.
