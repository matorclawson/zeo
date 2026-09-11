---
sow: runtime-test-isolation-and-gate-contract
rev: 9
n: 9
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 8
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master: git worktree add at the accepted base returned seatprofile.tool_arguments_refused, exit 1, attempted ONCE and not retried, not reformulated and not routed around, because creating a worktree is an effect and the rule is read find another read, effect stop. Escalated rather than worked around, with instruction to hold and not to start Option B in the shared worktree."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: dad783cc
last_head_work_repo: ab2e55b0aedd66ab0bb2aba5af1c35e77b4257b4
done_when: "a clean checkout of acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0 exists that this stream may edit; the implementation then proceeds there and needs nothing else"
restaufwand: "one clean checkout, which no seat in this chain is currently able to create. Nothing else is outstanding: the decision is closed, the base is verified, the conditions are settled and the parked patch is proven to apply."
ledger:
  - claim: option-b-is-blocked-on-a-mechanism-refusal-not-on-a-decision
    state: FINDING
    commit: self
    gate: "state record; BLOCKED is an external obstruction, distinct from the HELD this chain carried until now"
    check: "SOW-08 carried status HELD with done_when 'Master provisions a clean worktree at acd0a4b5'. That provisioning was attempted once and refused: git worktree add <path> acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0 returned zeo: seatprofile.tool_arguments_refused, exit 1. HELD is a chosen wait and this is not one."
  - claim: the-guard-refuses-by-argument-shape-and-not-by-effect-class
    state: FINDING
    commit: self
    gate: "ten observed refusals this session, most of them pure reads"
    check: "seatprofile.tool_arguments_refused was returned for git remote -v, git config core.hooksPath, git show --stat --oneline HEAD, git merge-base --is-ancestor, git branch -a --contains, git log --format --date=iso, git fetch, a git rev-list piped to grep, git checkout --, and git worktree add. The first six are READ-ONLY and mutate nothing. A refusal therefore carries NO information about whether the refused act was judged dangerous."
open_questions:
  - id: q8-worktree-provisioning-refused
    status: OPEN
    text: "BLOCKER, and it belongs to the operator, not to Master and not to this stream. A clean checkout of acd0a4b5 is required and git worktree add is refused by the seat profile. This stream will not attempt it, will not reformulate the arguments, and will not seek an alternate route, because a refused EFFECT is a stop and reshaping a command until a guard lets it through is the RULING-292 bypass pattern regardless of how good the reason is."
  - id: q7-sentinel-control-reach
    status: OPEN
    text: "Recorded, deliberately unactioned, unchanged. Whether the sentinel control should compute its reach from the payload rather than from a tree fixed in advance."
  - id: q6-principal-decision-on-precedence
    status: RESOLVED
    text: "RESOLVED. Principal DECISION msg_5854fa27-7ec7-41db-ba1f-fc8c52c41cdc, PR676 comment 5627408897, durable in operator-runtime-restoration SOW-98 at cc38fe5a23ea5010463ee126be6d7a1c8e6bbce9. Unchanged from SOW-08; restated here only so the tail of the chain is readable alone."
---

# Option B is blocked on a mechanism refusal, and that is a different state

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** BLOCKED

## 1 — WHY THIS IS A NEW REV RATHER THAN A REPLY

SOW-08 carried **`status: HELD`** and **`done_when: "Master provisions a clean worktree at
acd0a4b5"`**. That provisioning was attempted and **refused**. The schema is explicit that these are
not the same state: **`HELD` is a chosen wait on sequencing and is healthy; `BLOCKED` is an external
obstruction and needs attention.** Leaving the chain at HELD would describe a stream patiently
waiting its turn, when in fact the thing it is waiting for **cannot currently be produced by anyone
in this chain.**

This is the third time in this chain that the correction was *"the record says something that is no
longer true."* It is filed rather than replied because a blocker that lives only in a message is the
SOW-05 failure with a different subject.

## 2 — THE BLOCK, exactly

```
git worktree add <path> acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
-> zeo: seatprofile.tool_arguments_refused
-> exit 1
```

**Attempted ONCE. Not retried, not reformulated, not routed around.** Master's stated rule, which
this stream also holds: **read — find another read; effect — stop.** Creating a worktree is an
effect.

**That restraint is the thing to preserve from this rev.** The most natural next move was to try a
different argument order, a different subcommand, a clone instead, or a plain `cp -r`. Every one of
those is *"reshape the command until the guard lets it through,"* which is the RULING-292 bypass
pattern — and RULING-292 exists precisely because the bypass there also had a good reason behind it.
**A guard that can be talked around is not a guard, and the actor best placed to talk around it is
always the one who is certain they are right.**

## 3 — FINDING: the refusal carries NO information about danger

Worth recording because the obvious inference from *"the mechanism refused an effect"* is *"the
mechanism judged the effect dangerous,"* **and that inference is not supported.**

`seatprofile.tool_arguments_refused` was returned to this stream this session for:

| command | mutates anything? |
|---|---|
| `git remote -v` | no |
| `git config core.hooksPath` | no |
| `git show --stat --oneline HEAD` | no |
| `git merge-base --is-ancestor` | no |
| `git branch -a --contains` | no |
| `git log --format=... --date=iso` | no |
| `git rev-list ... \| grep` | no |
| `git fetch` | network read |
| `git checkout -- <path>` | **yes** |
| `git worktree add` (Master's) | **yes** |

**Six pure reads refused alongside two real effects.** The guard is keyed on argument SHAPE, not on
effect class, so a refusal tells you *this command form is not permitted* and tells you **nothing**
about whether the act was assessed and judged unsafe.

**The conclusion runs opposite to the tempting one.** Because the refusal carries no judgement, you
cannot conclude "it is actually fine, so I will find another spelling" — **you do not know what the
rule is, and a refusal you do not understand is the weakest possible basis for engineering around
it.** Same discipline as the empty-digest catch in SOW-08 §5: an instrument that will not answer is
not an instrument that answered yes.

**Practical consequence: this is an operator-layer unblock** — §8's credential-and-configuration
checkpoint, not a design fork and not something Master can rule his way through.

## 4 — WHAT IS NOT BLOCKED

So nobody re-opens settled ground while the blocker sits:

- **The decision is closed.** `q6` RESOLVED — `msg_5854fa27-7ec7-41db-ba1f-fc8c52c41cdc`, PR676
  comment `5627408897`, SOW-98 at `cc38fe5a`. The managed ledger **is** a containment boundary.
- **The base is verified** — `acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0`, and the parked patch was
  proven to apply to it by dry-run at rc=0, no fuzz, no offsets.
- **The conditions are settled** — provenance through the real public call chain, explicit-invalid
  refusal with no cwd fallback, filesystem-identity aliasing, Python and Go as ONE unit with no
  permissive window, seven cases with both controls.
- **The gate repair is proven** — CI-60 at `acd0a4b5`, receipt
  `088dd4326771bbc223d516f4f4271020c67b30fb7d173e97b0250da47d4d2cf5`.

**Exactly one thing is missing: a clean checkout this stream may edit.**

## 5 — WHY THIS STREAM WILL NOT PROCEED IN THE SHARED WORKTREE

Master's instruction, and independently this stream's own conclusion from SOW-06 §4.

**Option B's entire surface is `src/zero_employee/relay.py`, and that file carries a co-actor's
staged hunk right now.** Editing it in place would put my change on top of theirs in the worktree
again — the `MM` state — and the only way to commit it would be a pathspec commit of that path,
**which is precisely the move that would ship their staged work under my message.** The hole that
finding opened in §EXPLICIT-PATHSPEC is not closed by knowing about it; it is closed by not standing
in it.

**So the blocker is real and there is no safe local substitute.** Proceeding here would trade a
clean stop for a dirty start.

## 6 — Standing state, unchanged

- Work-repo commits this stream owns: `a9a000b2`, `16d86c93`, `5566f302`, `ab2e55b0`. All local, all
  explicit pathspec, none pushed.
- **`relay.py` untouched in tree by this stream. The co-actor's staged hunk and the untracked `zeo`
  are untouched. Option B parked as a 9033-byte patch outside the repo.**
- **Push freeze and every live hold unchanged. No native authority promotion is licensed by any code
  gate in this chain.**
- **No pytest or go test run on this host. No `zeo relay` or `zeo seat` invoked. No relay artifact
  created, deleted, repaired, promoted or registered.** Live tree digests unchanged from SOW-01 §5.6.

All decisions and ruling-requests this session are filed in this SOW chain: yes.
