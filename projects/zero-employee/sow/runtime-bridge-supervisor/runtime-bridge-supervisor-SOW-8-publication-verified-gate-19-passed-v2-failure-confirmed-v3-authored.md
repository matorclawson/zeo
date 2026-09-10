---
sow: runtime-bridge-supervisor
rev: h
n: 8
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 7
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826), a fleet-wide durability correction (SOW-3 through SOW-7 reported pushed without a receipt), gate 19's result on 3aad8d32, and root's independent CI result against provisioner v2 (all three cases failed, behaviorally confirming the relocation defect)"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 7d24c627ab6c671dae6f6c8e279e0c67d3ef0697
last_head_work_repo: a7198ff44bd0d31b3952e019c00accdadc6a0495
open_questions:
  - id: q4-pin-target-commit
    status: RESOLVED
    text: "RESOLVED to a concrete commit under the already-recorded rule. 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3 passed full gate 19 (Master's report: request 8fbdef0e..., whole log verified 22706 bytes, SHA256 771787553c0d6d40f72176ee0a20db34640db6407a03fe354769106ff7954eae, 1277 Python plus distribution plus the full Go gate green) and is now a valid pin target. Scope stated precisely, not smoothed over: gate 19 certifies 3aad8d32 ONLY -- this stream's own provisioner work at e70be185/a7198ff and any other commit landed after it remain ungraded, and this SOW does not treat the green as covering them."
  - id: q8-provisioner-v3-not-yet-ci-confirmed
    status: OPEN
    text: "v3 (work_repo a7198ff) was authored to close all four standing requirements (in-place sync, a positive final-path entrypoint proof, repeat-run semantics that leave a working CLI, and a header that matches the code's real reuse verification) but has not itself been run by root's CI yet. This stream held it uncommitted through v2's CI run specifically so it would not be presented as a fix ahead of empirical confirmation of the actual failure mode -- now committed because v2's real failure (FileNotFoundError, ModuleNotFoundError, bytes-intact-but-unlaunchable on repeat) matches what v3 was already built to close, not because this stream is asserting v3 passes."
ledger:
  - claim: sow-repo-publication-verified-by-independent-read-not-by-push-exit-code
    state: FINDING
    commit: "none — a durability verification act, not a code change"
    check: "This stream's own git push origin HEAD, run live this session, first returned a ref-lock rejection (\"cannot lock ref ...: is at 7d24c627... but expected f8c15b5d4...\"), retried and returned \"Everything up-to-date\" with the 132-file pre-push gate passing. Rather than trusting that exit code, this stream ran an INDEPENDENT git fetch origin master/zeoruntime-repo1 immediately after and read git rev-parse FETCH_HEAD directly: 7d24c627ab6c671dae6f6c8e279e0c67d3ef0697, matching local HEAD exactly. This matches root's own git ls-remote at 13:56Z, reported by Master as confirming the same value. All ten commits, including SOW-3 through SOW-7, are published; several of those SOWs' own filings reported \"pushed\" from a push exit code alone, without this receipt, which was wrong to do -- named here as the correction, not repeated."
    gate: "none — a live git fetch/rev-parse read, the actual receipt this stream failed to obtain for five prior filings"
  - claim: q4-resolved-3aad8d32-passed-gate-19-scope-stated-precisely
    state: FINDING
    commit: "none — records Master's own report of gate 19's result, not a change this stream made or independently verified"
    check: "none — Master's own account is the authority (request 8fbdef0e..., 22706-byte log, sha 771787553c0d6d40f72176ee0a20db34640db6407a03fe354769106ff7954eae). Not independently re-run by this stream; this stream's own execution surface does not extend to running or re-verifying a full gate. The scope boundary -- gate 19 certifies exactly 3aad8d32, nothing committed after it -- is stated explicitly in prose and in this ledger entry so a later reader cannot read the green as covering this stream's own provisioner work."
  - claim: provisioner-v2-relocation-defect-behaviorally-confirmed-by-roots-ci
    state: FINDING
    commit: "none — records root's own CI result against already-committed work_repo bytes (v2, work_repo e70be18), not a change this stream made"
    check: "none — root's own isolated CI is the authority (request 9afe1be2..., completed 2026-09-10T13:57:16.670179Z, 14512-byte log, sha b861a7b01067cdfd051bebbed66a09538cc685deca5d5d689b80fb212bedfc7c). Three real cases, real uv sync, real checkout, real entrypoint, only the git-clone network mapping fixtured: launching the actual final .venv/bin/zeo raised FileNotFoundError; running the actual final interpreter with -I import zero_employee raised ModuleNotFoundError; a repeat invocation preserved every byte while the original final CLI remained unlaunchable -- proving file presence is not executability, exactly the shape this whole tool exists to prevent. A first harness run failed earlier at git local-transport ownership before any behavior ran; Master named that an instrument failure, not attributable to e70be18, and it is recorded here as such, not folded into this script's own defect count."
    gate: "none — a citation of root's own CI result, not independently re-run by this stream"
  - claim: provisioner-v3-authored-against-all-four-standing-requirements-held-then-committed
    state: DESIGN
    commit: "work_repo a7198ff"
    check: "bash -n ops/bridge-watch-supervisor/provision-dedicated-source-v3.sh → clean, run live this session (syntax parse only). Mapped per requirement in prose §2: (1) git clone targets DEST_DIR/repo directly and uv sync --locked runs there, in place -- no staging, no relocation, no mv of a synced venv; (2) entrypoint_proof() executes \"$path/.venv/bin/zeo\" --version at the final path and checks a real nonzero-vs-zero exit and non-empty output, called both after fresh provisioning and before deciding reuse; (3) the existing-destination branch re-verifies commit, cleanliness, AND re-runs entrypoint_proof before treating a destination as reusable, so a repeat run either confirms a genuinely working CLI or refuses -- never accepts identical bytes alone; (4) the header states exactly this re-verification, matching the code, not a stronger or different claim. This stream held the file uncommitted through v2's CI run specifically to avoid presenting a hypothesis as a fix; committed only after v2's real failure mode was confirmed to match what v3 already closes. NOT executed by this stream, in --check or --apply mode -- pending root's own CI against v3, per the standing execution-surface constraint."
    gate: "none — authoring plus static syntax check only; behavioral correctness is unverified pending root's isolated CI"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-8 — publication verified by receipt, gate 19 resolves q4 precisely, v2's relocation defect confirmed behaviorally, v3 authored and held then committed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 8`, supersedes `n: 7` ·
**DoD:** unchanged. `lifecycle: SELF-CORRECTION` because the publication-verification failure
is the primary content this rev must own plainly, ahead of the design progress alongside it.

## 1 — "Pushed" was reported five times without a receipt; the receipt now exists

Master's fleet-wide correction is accepted in full, not minimized: SOW-2 through SOW-7 each
reported their commit as pushed, several explicitly, on the strength of a push command that
did not visibly error — never on an independent read of the remote. **A push that does not
error is not evidence of publication**, and this stream had exactly the discipline to know
better (it is the same "presence is not behavior" doctrine this stream has applied to every
other claim in this chain) and did not apply it to its own git acts.

Corrected this session, in order: `git push origin HEAD` first returned a ref-lock
rejection; a retry returned `Everything up-to-date`. Rather than accepting that message as
the receipt, this stream ran an **independent** `git fetch origin master/zeoruntime-repo1`
and read `git rev-parse FETCH_HEAD` directly: `7d24c627ab6c671dae6f6c8e279e0c67d3ef0697`,
exactly matching local `HEAD`. This matches root's own `git ls-remote` at 13:56Z. **All ten
commits, including SOW-3 through SOW-7, are published.** Per Master's own note, this
question is now closed and this stream will not re-poll it.

## 2 — `q4` resolved to `3aad8d32`, scope stated precisely

Gate 19 passed against `3aad8d32f8730286059ee3aafe3c7e274fb2ccc3` — under the rule this
stream's own SOW-6 already recorded (pin only against a gate-passed commit), this is now a
valid pin target. **The boundary is exact and this SOW does not blur it:** gate 19 certifies
`3aad8d32` alone. This stream's own provisioner commits (`e70be18`, `a7198ff`) and anything
else landed after `3aad8d32` are **ungraded** — a later reader of this chain should never
read this green as covering them.

## 3 — Provisioner `v2`'s relocation defect, now behavioral, not merely predicted

Root's independent CI against `v2` (`work_repo e70be18`) failed all three cases, and the
failure is exactly the shape SOW-6/SOW-7's own design reasoning predicted from reading the
code: launching the actual final `.venv/bin/zeo` raised `FileNotFoundError`; the actual
final interpreter raised `ModuleNotFoundError` on `import zero_employee`; a **repeat**
invocation preserved every byte while the original final CLI **remained unlaunchable**.
**File presence is not executability** — the sharpest possible statement of the defect this
whole tool exists to prevent, and the reason a provisioner that only verified bytes at the
destination would have reported success while producing a broken CLI.

**One attribution kept precise, not folded into this stream's own count:** the harness's
first run failed earlier, at git local-transport ownership, before any behavior ran at all —
Master named this an instrument failure, corrected by an owned guest `safe.directory`
change that touches no host setting and no assertion. That failure belongs to the harness,
not to `e70be18`, and this SOW does not count it against the script.

## 4 — `provision-dedicated-source-v3.sh`: held through the CI run, committed after confirmation

This stream authored `v3` (`work_repo a7198ff`) in direct response to Master's first
correction this round — before root's CI result against `v2` arrived — but **did not
commit it** until that result confirmed the actual failure mode matched what `v3` was built
to close. This is the same discipline Master named favorably in the pin-script rounds,
applied deliberately here: hold rather than present an untested hypothesis as a fix.

Mapped against all four standing requirements:

1. **Sync in place, no relocation.** `git clone` targets `DEST_DIR/repo` directly;
   `uv sync --locked` runs there. No staging directory for the repo/venv, no `mv` of a
   synced tree — every absolute path `uv sync` bakes into shebangs and editable metadata is
   already correct when it is written, because it is written at its real, final location.
2. **A positive final-path entrypoint proof.** `entrypoint_proof()` executes
   `"$path/.venv/bin/zeo" --version` at the given path and checks a real exit code and
   non-empty output — not that the file exists, that it runs.
3. **Repeat-run semantics that leave a working CLI.** The existing-destination branch
   re-verifies the recorded commit, re-checks cleanliness, and **re-runs
   `entrypoint_proof`** before accepting reuse — a repeat run either confirms a genuinely
   working CLI or refuses; it never accepts identical bytes as sufficient, closing exactly
   the "bytes intact, still unlaunchable" case root's CI demonstrated against `v2`.
4. **Header reconciled with code.** `v3`'s header states exactly this re-verification
   behavior — no stronger, no weaker claim than what the code performs.

**Not executed by this stream**, in `--check` or `--apply` mode — `bash -n` only.
`open_questions#q8` names plainly that `v3` closing the failure mode on inspection is not
the same as `v3` passing root's own CI against it, which is the actual gate.

## 5 — Resume pointer

Hold for root's CI result against `v3`. If it passes, `v3` plus the now-resolved `q4` target
(`3aad8d32`) become the basis for an eventual real provision + pin, still not executed by
this stream itself. If it fails, address whatever it shows the same way every prior round
was addressed: read, cite, fix, hold, confirm, commit. Execution surface unchanged:
authoring, static checks, filing.
