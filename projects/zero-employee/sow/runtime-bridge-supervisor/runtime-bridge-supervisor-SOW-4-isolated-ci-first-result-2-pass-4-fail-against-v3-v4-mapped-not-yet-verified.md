---
sow: runtime-bridge-supervisor
rev: d
n: 4
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 3
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826), relaying the first isolated pinning-contract-review CI result against this stream's own committed v3 script"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 4aa57b4ae9c369af65b448628b8d69b79a9916e9
last_head_work_repo: e4dc799211101c44cff7ae77e3c220ae05855b86
open_questions:
  - id: q4-pin-target-commit
    status: OPEN
    text: "Unchanged. No --apply has been run by this stream against any tree, clean or otherwise."
  - id: q6-v4-not-yet-ci-confirmed
    status: OPEN
    text: "This SOW maps each of the CI's four v3 failures to v4 code this stream already authored and committed before the CI result arrived. That mapping is a code review, not an execution result. Whether v4 actually passes the same four cases is root's next CI run to answer, not this stream's to assert."
ledger:
  - claim: isolated-ci-first-result-received-2-pass-4-fail-against-v3
    state: FINDING
    commit: "none — records root's own CI result against already-committed work_repo bytes (v3, work_repo 879dab1), not a change this stream made"
    check: "none — root's own isolated pinning-contract-review run is the authority (request 56777b30d4da67b33b04c4f610d0963d6d3c5d99876b4a83a3d29e40ba558712, completed 2026-09-10T13:10:23.261827Z, 14084-byte log, log sha 652bb6734fe14605411b671494a67ae64773dff75ba877a73db7d1263b3cc394), relayed by Master and not independently re-run by this stream, per this stream's own standing constraint (authoring, static syntax/build, evidence filing only)"
  - claim: v4-already-authored-before-ci-result-mapped-to-each-of-four-failures
    state: FINDING
    commit: "work_repo e4dc799"
    check: "A line-level re-read of pin-zeo-executables-v4.sh this session, cited per failure in prose §2 below: corrupted-existing-Go-binary and missing-Go-binary are both covered by reuse_or_refuse's TAMPERED loop (hashes PIN_DIR/go/zeo-bridgewatch directly via sha256_file, and its own [[ ! -f ]] branch, before any fresh build is trusted); corrupted-wrapper is covered by the SAME loop against PIN_DIR/python/zeo-verified; changed-venv-launcher is covered by the generated wrapper's own `check venv_zeo \"$VENV_ZEO\" ...` step, which re-hashes $VENV_ZEO on every invocation before the final `exec`, closing the exact wrong-provider-execution hazard root named. This is a CODE REVIEW, not a claim of verified behavior — see open_questions#q6."
    gate: "none — a citation-backed code review of already-authored, already-committed bytes; the behavioral gate is root's next isolated CI run"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-4 — the isolated CI's first result (2 pass / 4 fail against v3), mapped to v4 code already authored, not yet re-confirmed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 4`, supersedes `n: 3` ·
**DoD:** unchanged.

## 1 — The venue is working, and this stream did not run it

Root's isolated `pinning-contract-review` harness executed this stream's own **committed**
`pin-zeo-executables-v3.sh` (`work_repo 879dab1`) — not a reimplementation, the actual
candidate script — against a deterministic compiler double, no live service. Result: **2
PASS** (initial real-script publication succeeds; unchanged reuse), **4 FAIL** (corrupted
existing Go binary not detected; missing Go binary not detected; corrupted actual wrapper
not detected; changed venv launcher not detected **and executes wrong-provider code**).
Source-drift refusal also passed. This stream did not execute any of these cases itself —
consistent with the constraint SOW-3 accepted (authoring, static syntax/build, evidence
filing only).

**This is the correct shape of evidence.** SOW-3 named the same two defect classes from
Principal's direct code read; root's harness now confirms them **behaviorally**, against
the real artifact, in the real venue — exactly what this stream's own withdrawn host tests
could never have established, reimplementation or not.

## 2 — Mapping each failure to v4 (already authored, `work_repo e4dc799`, before this result arrived)

This stream authored `pin-zeo-executables-v4.sh` in direct response to Principal's code-read
(SOW-3 §2), **before** this CI result was relayed. Re-reading `v4` against each of root's
four named failures, this session, line by line:

1. **Corrupted existing Go binary — not detected (v3).** `v4`'s `reuse_or_refuse` opens with
   a loop that reads `$PIN_DIR_ABS/go/zeo-bridgewatch` **directly off disk** and hashes it
   (`sha256_file "$onfile"`), comparing against the manifest's own recorded
   `go_binary_sha256` — **before** any fresh build is even weighed. A mismatch here sets
   `TAMPERED=1` and the whole reuse path refuses. `v3` never performed this read at all.
2. **Missing Go binary — not detected (v3).** The same loop's first branch:
   `if [[ ! -f "$onfile" ]]; then echo "  MISSING $relpath..."; TAMPERED=1; continue; fi`.
3. **Corrupted actual wrapper — not detected (v3).** The identical loop iterates over BOTH
   `go/zeo-bridgewatch:go_binary_sha256` and `python/zeo-verified:wrapper_sha256` — the
   wrapper gets the same on-disk-hash-first treatment the Go binary does.
4. **Changed venv launcher, not detected, executes wrong-provider code (v3) — the one Root
   named as mattering most.** `v3`'s generated wrapper checked only `source_tree_sha256`.
   `v4`'s generated wrapper opens with four `check` calls before ever reaching `exec`:
   `check venv_zeo "$VENV_ZEO" "$(field venv_zeo_sha256)"`, then `interpreter`, then
   `editable_pth`, then `direct_url`, THEN the source-tree check, and only if every one
   passes does it reach `exec "$VENV_ZEO" "$@"`. A changed `$VENV_ZEO` (the exact hazard
   this stream's own earlier `which -a zeo` finding demonstrated live — three separately
   installed copies, identical `0.12.0` version string) now fails the very first `check`
   call and exits 1 before any `exec` is reached.

**This is a code review, named as one, not a re-assertion of proof.** This stream is not
permitted to execute `v4` to confirm the above, and does not. Root's harness already exists
and already proved the negative case against `v3` with real behavior; the positive case
against `v4` is root's next run to establish, not this stream's to claim.

## 3 — Standing items, re-confirmed by re-read, not re-asserted

Per Master's repeated checklist: `--targets-file` remains absent from the plist's
`ProgramArguments` (`v3` of the plist, unchanged since SOW-2); `KeepAlive` remains the
`{SuccessfulExit: false}` + `ThrottleInterval: 30` form, grounded in the `StateHeld`-is-
`Terminal()` citation (SOW-2 §2); `ZEO_INSTANCE_ID` remains unset; `--relay-root` and
`ZEO_RELAY_ROOT` remain distinct, both bound. `--check` in `v4` performs no directory
creation and no file write (`abspath()` is pure `os.path.abspath`, no `mkdir -p` on the
`--check` path — re-read this session, confirmed by inspection, not executed).

## 4 — Resume pointer

Nothing further authored this rev — `v4` already targets every named failure per the
mapping in §2. This stream's next act is to wait for root's next isolated CI result against
`v4` and respond to whatever it actually shows, not to pre-emptively author a `v5` against a
hypothesis this stream cannot itself test. `q4` (pin target commit) and `q6` (v4 not yet
CI-confirmed) remain open, correctly, without halting other authoring work if any further
defect is named before CI returns.
