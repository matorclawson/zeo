---
sow: runtime-bridge-supervisor
rev: f
n: 6
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 5
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826), a byte-level review of provision-dedicated-source-v1.sh from source, naming one blocking defect and answering open_questions#q4 directly"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: a7ed76c46d7f4cf75f7788207f4a52bedf36d19a
last_head_work_repo: e70be185dc95543715b4b6a9fd531f2de95d5ed8
open_questions:
  - id: q4-pin-target-commit
    status: RESOLVED
    text: "RESOLVED as a rule, not a commit, per Master: pin only against a commit that has passed a full gate. The last full-gate-passed commit is 50d28c5 (already published). 3aad8d32 is awaiting gate 19 and has not passed one -- not yet a valid target. Until a gate goes green, no valid pin target exists; this stream waits for gate 19's result rather than treating a clean tree or a current HEAD as sufficient."
  - id: q7-provision-script-not-yet-run-or-reviewed
    status: RESOLVED
    text: "RESOLVED for the design; v1 was reviewed and one blocking defect found (the unverified origin URL). v2 closes it. v2 itself remains unexecuted by this stream -- its own correctness beyond this review is still contingent on an appropriate execution venue, not re-opened as a new open question here since Master's review is what actually verified the design."
ledger:
  - claim: provision-v1-blocking-defect-unverified-origin-url-ruling-438-inverted
    state: FINDING
    commit: "none — records Master's own finding against already-committed work_repo bytes (v1, work_repo b6c9411), not a change this stream made"
    check: "Master's own review, quoted in prose §1: v1 read `git -C \"$REFERENCE_REPO\" remote get-url origin`, checked only non-empty, then cloned from it. remote.origin.url lives in the shared mutable worktree and get-url applies url.*.insteadOf rewrites, so a wrong URL -- by tampering or an ordinary local rewrite -- would clone the wrong source and then verify it perfectly (exact commit, clean tree, uv sync --locked all satisfied). Named explicitly as RULING-438's defect inverted: there the push destination was unbound behind a valid receipt; here the clone source was unbound behind valid artifact checks."
    gate: "none — a citation of Master's own review, not a runnable check"
  - claim: provision-v2-pins-origin-url-as-independent-constant-refuses-on-mismatch
    state: DESIGN
    commit: "work_repo e70be18"
    check: "bash -n ops/bridge-watch-supervisor/provision-dedicated-source-v2.sh → clean, run live this session (syntax parse only, no execution). EXPECTED_ORIGIN_URL is a literal constant (https://github.com/rodriveracom/zero-employee.git) established this session by reading work_repo/.git/config directly (`git config --get-regexp` this session, live: remote.origin.url https://github.com/rodriveracom/zero-employee.git) -- an independent, authoring-time read, never a value the script re-derives from the same runtime call it then checks. Precondition 2 now compares the live git remote get-url origin result against this constant and fails loudly on any mismatch, replacing v1's non-empty check. No CLI override flag exists for the constant -- named in the script's own header as deliberate, matching this program's own derive-from-the-resource-not-a-caller's-path doctrine."
    gate: "none — authoring plus static syntax check only; not executed this session"
  - claim: q4-answered-as-a-gate-rule-not-a-commit-3aad8d32-awaiting-gate-19
    state: FINDING
    commit: "none — records Master's own disposition, not a change this stream made"
    check: "none — Master's own statement is the authority: the shared work_repo tree is clean (verified by Master, superseding this stream's own earlier dirty-tree observations), but head is not the pin criterion, gated is. Last full-gate-passed commit: 50d28c5 (already published). 3aad8d32 is awaiting gate 19, has not passed one, and is therefore not yet a valid pin target. This stream takes no action pending gate 19's result -- not a deferral, a stated precondition."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-6 — provisioner's origin URL pinned against RULING-438-shaped drift; q4 resolved as a gate rule

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 6`, supersedes `n: 5` ·
**DoD:** unchanged.

## 1 — The defect, and why it is the same shape as RULING-438 in reverse

Master reviewed `provision-dedicated-source-v1.sh` from source and found one blocking
defect: `ORIGIN_URL="$(git -C "$REFERENCE_REPO" remote get-url origin ...)"` was checked
only for being non-empty before cloning from it. `remote.origin.url` lives in the shared,
mutable Master worktree — anything running as this uid can change it — and `get-url` applies
`url.*.insteadOf` rewrites, so the resolved value need not even be the literal configured
string. **A wrong URL, by tampering or an ordinary local rewrite, would clone the wrong
source and then verify it perfectly**: exact commit matched, tree clean,
`uv sync --locked` satisfied, pin published — total internal consistency, wrong provenance.

Named precisely by Master as **RULING-438's defect inverted**: there, a valid receipt
passed every check while the *push destination* was unbound; here, every artifact check
would pass while the *clone source* was unbound. Same shape, opposite direction — the thing
being verified was fine and the thing determining what gets verified was free.

## 2 — The fix, and why it is not a re-derivation

`provision-dedicated-source-v2.sh` (`work_repo e70be18`) pins `EXPECTED_ORIGIN_URL` as a
literal constant in its own reviewed source: `https://github.com/rodriveracom/zero-employee.git`.
This value was established **this session, independently**, by reading
`work_repo/.git/config` directly (`git config --get-regexp '^remote\.origin\.url$'`) —
**not** by calling `git remote get-url origin` and trusting whatever came back, which would
have compared a value to itself, the exact thing Master's fix instruction named as already
paid for three times in this program. At runtime, `v2` still calls
`git -C "$REFERENCE_REPO" remote get-url origin` (the resolved value, `insteadOf` rewrites
already applied — the same value `git clone` would itself use) and **refuses on any
mismatch** against the constant, rather than accepting non-empty.

**No CLI override flag exists for the constant.** A caller-supplied expectation guards
nothing — it would let any caller pass whatever URL they wanted and have the script
"verify" it, the same shape this program's own standing doctrine already names for a lock
path (derive from the resource it protects, never from a caller's own say-so). Changing the
expected URL is a new, reviewed script revision, not a runtime flag — matching the same
discipline `pin-zeo-executables-v4.sh` already applies to `EXPECT_SHA` (no default, no
derivation from ambient state).

Everything else in `v2` is unchanged from `v1`, per Master's own list of what was already
right: the checkout is verified landed at the exact expected sha (never trusted), the fresh
clone's cleanliness is checked, `DEST_ROOT` is walked upward and refused if inside any git
working tree (the `v3`-pin-script defect — publishing into the source — closed
structurally here too, not by remembering), the destination is content-addressed, and an
existing destination is re-verified by a real commit and a real `uv sync --locked` success
before reuse, never a manifest trusted alone.

## 3 — `q4`, resolved as a rule rather than a commit

Master resolved this directly: **pin only against a commit that has passed a full gate.**
The shared `work_repo` tree is clean (Master's own verification, superseding this stream's
earlier dirty-tree observations across SOW-1 through SOW-5). But **head is not the
criterion; gated is.** The last full-gate-passed commit is the already-published `50d28c5`.
`3aad8d32` is awaiting gate 19 and has not passed one — not yet a valid pin target. **Until
a gate goes green, no valid pin target exists**, and this stream treats that as a stated
precondition to wait on, not a deferral to work around.

## 4 — Resume pointer

Wait for gate 19's result. If `3aad8d32` passes, that becomes the pin target for both
`provision-dedicated-source-v2.sh` and, through it, `pin-zeo-executables-v4.sh` — neither
executed by this stream itself, per the standing execution-surface constraint
(authoring, static checks, filing). If gate 19 does not pass, no valid target exists yet and
this stream continues waiting, available for further authoring work in the meantime.
