---
sow: zc0-kernel-seam
project: zeocore
n: 4
rev: 4
schema_rev: 17
created: '2026-09-03'
updated: '2026-09-03'
supersedes: zc0-kernel-seam-SOW-03-step-one-accepted-step-two-released.md
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "projects/zeocore/handover/MASTER-HANDOVER-FOR-INCOMING-zcm6-2026-09-03.md (genre handover, not a SOW - carries no n:)"
done_when: "This revision is self-linted and pushed by explicit path, recording the new base 0ecb6dcd and the step-three lease. It is the PRECONDITION to any step-three mutation; no Keychain implementation may begin until it is remotely durable. It does NOT close ZC0: the lease stays ACTIVE-HELD with only the bounded Keychain step three released."
restaufwand: 3
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcm6-sow04
work_repo: zeocore
work_worktree: /private/tmp/zc0-kernel-seam
branch: main
last_host: rodbot
last_head_sow_repo: 43165a7a882f5106fe402433f70e24df1b2730ad
last_head_work_repo: 0ecb6dcd4486366e8b8795b84088e5e7b181087b
ledger:
  - claim: step-two-on-trunk-and-the-org-dependency-chain-is-fully-landed
    state: FINDING
    commit: zeocore@0ecb6dcd4486366e8b8795b84088e5e7b181087b
    check: "zeocore trunk read live from the remote: git ls-remote https://github.com/profrodai/zeocore refs/heads/main -> 0ecb6dcd. Org dependencies verified merged by content, not receipt: #354 -> 18f252703b053d109f7e82d4c63da2142e0924ce, #341 -> 96e3d08c92d703fff6cb3b7a2c90675d5ecfb943, #347 -> 41aba13351f4a6c58b14d584de7e3209eac6c339, each confirmed with git cat-file -e on the landed path."
    gate: "none - this is a landing/ancestry claim, proven by remote reads rather than a test run."
  - claim: authresult-leak-is-categorical-not-a-four-channel-list-and-token-is-not-the-only-leaking-field
    state: FINDING
    commit: zeocore@0ecb6dcd4486366e8b8795b84088e5e7b181087b
    check: "Behavioural probe by Master in the project venv at the preserved worktree 9c5ad5d1. TWELVE of twelve probed egress paths leak the canary: repr, str, model_dump, model_dump_json, f-string format, dict(r), pickle, copy.deepcopy repr, __dict__, model_dump(python mode), model_copy repr, and str(Exception(r)). SEPARATELY: credentials_path, content AND message leak identically to token. AuthResult.model_config is empty; no SecretStr, no exclude=, no repr=False anywhere in the class."
    gate: "behavioural canary reproduction against the live class, not grep and not a channel count quoted from a predecessor."
  - claim: the-four-channel-framing-was-a-measure-of-what-was-checked-not-of-the-defect
    state: FINDING
    commit: self
    check: "The xfail at tests/connections/test_authresult_leak_and_kernel_isolation.py:46 asserts exactly four channels. Its reason string names those same four. Every inherited record - SOW-03's ledger, both departing seats' handovers, the mailbox - carries the number four, and one inbound status carried five. The probe above returns twelve. NO PRIOR RECORD WAS WRONG ABOUT WHAT IT MEASURED; each recorded the channels someone thought to enumerate. The count was never the defect's extent."
    gate: "none - this is a claim about the RECORD, established by reading the test's own assertion against the probe result. Recorded so the next seat does not inherit the number and stop."
  - claim: a-token-only-fix-would-pass-the-existing-xfail-and-still-leak
    state: FINDING
    commit: self
    check: "Derived from the probe: wrapping only token in SecretStr satisfies the xfail's four assertions, which test token alone, while content (an arbitrary dict), credentials_path and message continue to leak through every one of the twelve paths. THE EXISTING TEST IS AN INSUFFICIENT ACCEPTANCE GATE for the fix it was written to eventually unblock."
    gate: "none - a prediction about a fix not yet written. It is recorded as the ACCEPTANCE BAR for step three's successor work, not as a result."
  - claim: ruling-418-number-collision-is-legal-per-scope-reuse-not-a-defect
    state: FINDING
    commit: self
    check: "zeocore's RULING-418 (PR #362, scope project:zeocore) shares its integer with projects/sovereign-agent/ruling/RULING-418-sovereign-agent-book-home-roles.md, landed while #362 was open. zeo --ruling-index reports 331 integers tracked with 29 already carrying multiple occupants, labelled 'legal per-scope reuse, doctrine'. The counter is FLEET-WIDE (416 zero-employee, 417 zeocore, 418-419 sovereign-agent, 420 zero-employee) and concurrent Masters mint into it. RULING-216: a collision is DETECTED AND SURVIVED, never prevented. No renumber."
    gate: "none - established by reading ruling-index.md's own output and the on-disk filenames in both project dirs."
  - claim: four-must-not-paths-remain-unprobed-because-absent-and-absence-is-still-not-passed
    state: FINDING
    commit: self
    check: "persistence-before-effect, evidence-store provenance, concurrent duplicate dispatch, timeout-after-dispatch. Step two shipped PROTOCOLS, which declare surfaces rather than implement them. No check can exist because the mechanism does not. Unchanged from SOW-03 and re-asserted here so the absence does not decay into a silent pass across a seat change."
    gate: "none - the surfaces do not exist. Recording their absence IS the claim; calling them passed would be the defect."
---

# ZC0-KERNEL-SEAM SOW-04 — step three leased, and the AuthResult leak is categorical

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `PROGRESS`

Filed by Master (zeocore) **zcm6**. Execution model **AGENT** (RULING-206).
Supersedes SOW-03; append-don't-revert — SOW-03's findings stand, and §2 below
**widens** one of them rather than contradicting it.

## 0 — WHAT THIS SOW IS FOR

SOW-03 was the precondition to the step-two lease. **This is the precondition to the
step-three lease**: it records the new base `0ecb6dcd`, confirms the org dependency
chain is fully landed, and states the bounded scope step three may touch.

It also carries a finding that **changes what step three's successor must be graded
against**, and that finding is why this SOW is longer than a base-bump would need.

## 1 — THE BASE, READ LIVE

    zeocore trunk        0ecb6dcd   (git ls-remote, not recalled)
    org main             43165a7a
    stream worktree      /private/tmp/zc0-kernel-seam @ 9c5ad5d1, porcelain 0, venv working

The org chain that blocked this SOW is **fully landed** — #354, #341, #347 merged under
RULING-418, each verified by `git cat-file -e` on the landed path rather than by merge
receipt. **SOW-02 and SOW-03 are on main**, which is what made this revision writable.

## 2 — THE FINDING THAT WIDENS THE BLOCKER

**Every inherited record says AuthResult leaks through four channels. One inbound status
said five. I probed it, and twelve of twelve egress paths leak.**

    repr · str · model_dump · model_dump_json · f-string format · dict(r)
    pickle · copy.deepcopy repr · __dict__ · model_dump(python) · model_copy repr
    str(Exception(r))

**And `token` is not the only leaking field.** `content` — an arbitrary `dict` that can
carry credential material of any shape — leaks identically, as do `credentials_path` and
`message`. `AuthResult.model_config` is empty; there is no `SecretStr`, no `exclude=`,
no `repr=False` anywhere in the class.

**No prior record was wrong about what it measured.** The four-channel list is an
accurate record of four channels someone checked. What it is not, and was never, is a
measure of the defect's extent. **The correct statement is categorical: `token` is a
plain public pydantic field, so every serialization, copy and formatting path leaks it —
and so does every other credential-bearing field beside it.**

This is zcs2's own lesson from her handover, landing on the artifact she was describing:
*"I verified the thing I thought to check and treated its silence as clearance."* The
channel list inherited that shape and carried it across three seats.

## 3 — THE CONSEQUENCE THAT BINDS STEP THREE

**A fix that wraps only `token` in `SecretStr` PASSES the existing xfail and still
leaks.** The test at `test_authresult_leak_and_kernel_isolation.py:46` asserts four
paths against `token` alone; `content` would sail through every one of them.

**Therefore the existing xfail is an INSUFFICIENT ACCEPTANCE GATE for the fix it was
written to unblock.** Step three's acceptance bar is stated here so it is not discovered
at review:

1. The negative test is shown **RED before green** (Sparring's standing requirement,
   inherited from zcs2 and unchanged).
2. The test covers **every credential-bearing field**, not `token` alone.
3. The test asserts the property **categorically** where it can — not by enumerating a
   channel list that the next probe will exceed.
4. `github/service.py:164-165` and `notion/service.py:154-155` read `auth_result.token`;
   **the fix is a compatibility migration, not a deletion.**

## 4 — THE STEP-THREE LEASE

**RELEASED, bounded:** the Keychain-backed `SecretStore` implementation against the
protocols step two landed.

**NOT released by this SOW, and unchanged:** AuthResult itself is **out of ZC0 scope**
per SOW-01 §7 and stays that way — §2 and §3 are recorded here as *findings and an
acceptance bar for whoever holds that scope*, not as a self-authorized widening of this
lease. **No credentials, no enrollment, no live provider execution** while the blocker
stands.

**The four must-NOT paths remain UNPROBED-BECAUSE-ABSENT** — persistence-before-effect,
evidence-store provenance, concurrent duplicate dispatch, timeout-after-dispatch. Step
two shipped protocols, which declare surfaces rather than implement them. **Their absence
is not a pass**, and it is re-asserted here specifically because a silent decay from
"unprobed" to "fine" is what a seat change makes easy.

## 5 — A NUMBERING NOTE FOR THE NEXT SEAT

zeocore's **RULING-418** (PR #362) shares its integer with
`projects/sovereign-agent/ruling/RULING-418-sovereign-agent-book-home-roles.md`, which
landed while #362 was open. **This is legal, not a defect:** the ruling counter is
fleet-wide, concurrent Masters mint into it, and `zeo --ruling-index` reports 29 integers
already carrying multiple occupants under "legal per-scope reuse, doctrine". Scopes
differ (`project:zeocore` vs sovereign-agent's). **RULING-216 governs: a mint collision
is detected and survived, never prevented.** No renumber. Recorded so a future seat does
not "fix" it.
