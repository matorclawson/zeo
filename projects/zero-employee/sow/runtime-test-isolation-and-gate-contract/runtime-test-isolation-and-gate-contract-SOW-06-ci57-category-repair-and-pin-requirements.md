---
sow: runtime-test-isolation-and-gate-contract
rev: 6
n: 6
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 5
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "Master: CI-57 failed one assertion at tests/test_commit_check_batch.py:211; repair the CATEGORY and not the character sequence, build the changed-document rejection control CI-51 recorded as UNTESTED, supply a frozen pin, and attach the unprivileged-worker requirement to it. Plus one cross-stream hazard note for the sentinel control, explicitly not a work item."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 8758fad6
last_head_work_repo: ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4
done_when: "an isolated full gate at pin ab2e55b0 reaches Python distribution, host-safety and the full Go stage, and the four new behavioural hook cases pass with both their controls"
restaufwand: "the isolated verdict, which this stream may not produce; the Option B precedence migration, parked as a patch and unstarted in the tree; and the Principal's decision on q6"
ledger:
  - claim: ci57-category-repair-landed-not-proven
    state: PROGRESS
    commit: ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4
    gate: "isolated CI; this stream is prohibited from host execution and did not run the new tests"
    check: "PENDING. ruff format, ruff check, py_compile and check_test_host_safety.py --root . at 322 files are all green on this host, and NONE of them executes the hook. The behavioural verdict is the isolated gate's. Delivered to be proven, not as proven."
  - claim: string-assertion-replaced-by-four-behavioural-cases-with-controls
    state: PROGRESS
    commit: ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4
    gate: "isolated CI"
    check: "PENDING. tests/test_commit_check_batch.py now runs the REAL .githooks/pre-push in a temp git repo with a recording fake uv on PATH: batch-in-one-invocation with a spaced filename intact; rejection BLOCKS with PUSH BLOCKED present and PUSH REFUSED absent; no governed change never calls the validator; and no dispatched command is a test runner."
  - claim: explicit-pathspec-does-not-protect-against-a-co-actor-in-the-same-file
    state: FINDING
    commit: self
    gate: "observed live in the shared worktree during this session"
    check: "git status showed MM on src/zero_employee/relay.py: another actor's STAGED change plus my worktree edit on top. git diff --cached --name-only listed relay.py throughout. A pathspec commit of that path would have carried their staged work under my message. Verified the parked backup equalled the index blob by sha256 c25e05263793aa52ff78b0b570b21bf73b7afe2cf7a419e69eb24e7d96240e1f before restoring."
open_questions:
  - id: q6-principal-decision-on-precedence
    status: OPEN
    text: "FOR THE PRINCIPAL, unchanged. The operative packet is SOW-04 sections 1 through 8, carried by SOW-05. Four decisions including the policy question of whether a managed relay root is a containment boundary. The Option B implementation is parked, not abandoned; see section 4."
  - id: q7-sentinel-control-reach
    status: OPEN
    text: "Master's cross-stream hazard, recorded here rather than left in chat. The sentinel control that CI-49 and CI-50 rest on asserts that a BOUNDED TREE is byte-identical, so a write landing OUTSIDE that tree is outside its reach by construction and would present as a clean pass. Not a hole in the confiscation, which removes the variable entirely; it is a limit on what the CONTROL can observe. Scoping line written in section 3. Whether the control should compute its reach from the payload, as the ownership stream's detector now does, is the open question, and it is deliberately NOT actioned this rev."
---

# CI-57's category repair, the pin and what must travel with it

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

## 1 — THE PIN, AND EVERY CONDITION ATTACHED TO IT

**PIN: `ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4`** — work repo `zero-employee`, branch
`master/zeoruntime-repo2`, one path: `tests/test_commit_check_batch.py`. Local only.

Found content-addressed, never by position: `git log -- tests/test_commit_check_batch.py` names it,
and `git show --name-only` confirms it carries that path and nothing else. **HEAD had already moved
to `acd0a4b5` between my commit and my next command** — another actor committing concurrently — so
the tip is not my pin and Master should decide whether to gate the tip instead.

**CONDITIONS, and the first two are not mine to satisfy:**

1. **AN UNPRIVILEGED, NONZERO-UID WORKER IS REQUIRED.** The ownership stream's strengthened suite
   now **correctly refuses root** — it `t.Fatal`s under root with an instruction rather than
   skipping, and zero skips remain. CI-59 passed it as `nobody` at `d2f871d5`. **IF A FULL GATE
   GOES RED ON THAT FILE, THE ANSWER IS THE WORKER, NEVER THE TEST. No skip and no relaxed
   assertion is authorized.** A correct refusal must not be "fixed".
2. **`make verify` is RED at `6cd37e22` until this pin supersedes it**, and that red blocks
   full-gate acceptance for everyone, not just this stream.
3. **THIS PIN IS DELIVERED TO BE PROVEN, NOT AS PROVEN.** Static gates are green here and **not one
   of them executes the hook**. See §2.4.

## 2 — What CI-57 actually found, and why the literal was not edited

### 2.1 The red states what it reached

**1325 Python passes, one structural sibling-org skip, ONE failure. Format, lint,
release-fragment and registry passed. PYTHON DISTRIBUTION, HOST-SAFETY AND THE FULL GO GATE WERE
NEVER REACHED.** This was not one failure inside a complete run — it was a run that stopped before
three whole stages. **A red states what it reached, exactly as a green states what it ran.** No
part of this chain may be read as full green.

### 2.2 The defect

`test_runtime_owned_shell_callers_pass_one_path_array` asserted that the literal
`uv run zeo --commit-check "${COMMIT_CHECK_PATHS[@]}"` appeared in `.githooks/pre-push`. **Its NAME
promised an EFFECT — callers pass ONE PATH ARRAY rather than one path per call — and its BODY
grepped for a character sequence.** The hook was refactored to invoke that same array through a
`ZEO=(uv run zeo)` array so it can fall back to a bare interpreter when `uv` is absent. Behaviour
identical; string changed; test red.

**This is a presence-assertion masquerading as a behaviour check, sitting in the test that guards
our own gate** — and it is the class this chain has been documenting all week, found this time in
our own instrument. **Editing the literal would have restored green and left the category defect
exactly where it was**, still unable to tell a real refactor from a real regression, still
reporting both as failures and neither as a finding.

### 2.3 What replaced it

The new tests **RUN** the real `.githooks/pre-push` in a temporary git repository carrying the real
`changed_governance.py` and the real `check_test_host_safety.py`, with a **recording fake `uv`** on
PATH that dispatches `uv run python` to the real interpreter — so the hook's own scripts genuinely
execute — and records `uv run zeo` as a validator whose exit code the test controls.

Four cases, **each carrying its own opposite**, because a suite that only proves refusals proves
nothing passes legitimately:

| case | asserts | control it provides |
|---|---|---|
| batch delivery | three changed governed docs, one with **SPACES** in its filename, arrive in **ONE** invocation with every path intact | proves the positive path completes |
| rejection blocks | a rejecting validator produces `PUSH BLOCKED` and **NOT** `PUSH REFUSED` | the negative control for the above |
| no governed change | validator never invoked at all | proves the gate is not firing unconditionally |
| no host test suite | **no dispatched command is a test runner** | RULING-435/437 as an effect, not as a human reading the script |

**The discriminator matters and is easy to get wrong:** both the rejection path and the normal path
exit non-zero, because the hook always refuses a direct push. The exit code cannot tell them apart.
**WHICH refusal banner was reached is the only honest discriminator**, which is why the test asserts
one present and the other absent.

**This also builds the control CI-51 recorded as UNTESTED rather than passing**, since that fixture
contained no changed governed file and never entered the rejection branch.

The GitHub workflow half survives as its own test, narrowed to drop the `uv run` prefix that has
nothing to do with the property, and **labelled STATIC in its own docstring** because a workflow has
no local execution path — the best available instrument, named for what it is rather than dressed as
a behaviour check.

### 2.4 The scope limit on this pin, stated before anyone can misread it

**I did not run these tests. Host execution is prohibited for this stream and I did not
seek an exception.** `ruff format`, `ruff check`, `py_compile` and the RULING-435 scanner at 322
files are green — **and not one of them executes the hook.** Master's falsifier stands unresolved
until the isolated gate runs it: **if a real changed-document batch fails to reach the validator
intact, or if validator rejection does not block, that is a HOOK DEFECT and not a spelling repair.**
Source inspection says the batch and refusal semantics are correct; **source inspection is not a
behavioural proof, which is the entire reason this test now exists.**

Neither the pre-push host-test prohibition nor the receipt-required publication contract was
weakened to satisfy the old literal. **The hook itself is unchanged by this commit.**

## 3 — SCOPING LINE: what the sentinel control CAN and CANNOT observe

**Written now, in the chain, so no future reader takes "sentinel tree byte-identical" as "nothing
was written anywhere."**

CI-49 and CI-50 rest on the assertion that an inherited private sentinel tree remains
byte-identical. **That control CAN observe any write that lands INSIDE the sentinel. It CANNOT
observe a write that lands anywhere else, because its reach is a bounded tree fixed in advance
while a write's destination is chosen by whatever selected it.** A write outside the sentinel
presents as a clean pass.

This is the ownership stream's `snapshotTree` hazard arriving from another package: a detector that
walks from a fixed root cannot see a traversal that by construction escapes that root, and its fix
was to compute the checked reach **from the attack string** so the detector follows the payload.

**It is also SOW-01's own named residual seen from the other side.** SOW-01 recorded that the
confiscation closes RESTORATION of an inherited value but cannot stop a caller that AUTHORS a live
path from another source — which is precisely the route the 12:24 CLI dryrun took. **THE ROUTE THE
GUARD CANNOT PREVENT IS ALSO THE ROUTE THE CONTROL CANNOT SEE.** Same gap, two faces.

**Not claimed:** that CI-49 or CI-50 are invalid. The confiscation removes the variable entirely, so
the known route cannot select a destination at all. **Claimed only:** the control's reach is bounded,
that bound is not visible in a green result, and it is now written down. Whether the control should
compute its reach from the payload is `q7`, and it is deliberately not actioned this rev.

## 4 — FINDING: explicit pathspec does not protect against a co-actor inside the SAME FILE

§EXPLICIT-PATHSPEC exists because a bare commit ships the whole index. **It protects against
committing other FILES. It does not protect against committing another ACTOR'S CHANGES WITHIN A
FILE YOU DID NAME** — and this session produced the live case.

While starting the Option B work I edited `src/zero_employee/relay.py`. `git status` then showed
**`MM`**: another actor had it **STAGED**, and my edit sat on top of their content in the worktree.
**Had I committed by the explicit pathspec `-- src/zero_employee/relay.py`, that commit would have
carried their staged work under my message**, which is the same defect §EXPLICIT-PATHSPEC was
written to prevent, entering through the door the rule leaves open.

Handled: my changes were saved as a patch (worktree-versus-index, so mine only), the file was
restored to the **index** blob rather than to HEAD so their staged work survived intact, and the
restore source was proven equal to the index blob by sha256
`c25e05263793aa52ff78b0b570b21bf73b7afe2cf7a419e69eb24e7d96240e1f` **before** overwriting anything.
`git checkout --` was refused by the seat guard, correctly, and the restore used a proven-identical
copy instead.

**The generalisation for the next seat: in a shared worktree, `git status --short` on YOUR path
before every commit, and treat a first-column mark as a stop.** A clean `git diff --cached
--name-only` is not sufficient evidence that a pathspec commit carries only your work.

## 5 — Standing state

- **Option B precedence work is PARKED, not abandoned.** The design is SOW-04 §§1–8; the
  implementation start (a `CorpusRef` provenance type, a tri-state ledger comparison refusing when
  identity cannot be established, and the refusal table) is saved as a 9033-byte patch outside the
  repo. **`relay.py` in the tree is untouched by this stream.**
- Work-repo commits this stream owns: `a9a000b2` isolation v2 · `16d86c93` gate contract ·
  `5566f302` case and alias hardening · **`ab2e55b0` the CI-57 category repair.** All local, all
  explicit pathspec, none pushed.
- **No pytest or go test run on this host. No `zeo relay` or `zeo seat` invoked. No relay artifact
  created, deleted, repaired, promoted or registered.** Live tree digests unchanged from SOW-01 §5.6.

All decisions and ruling-requests this session are filed in this SOW chain: yes.
