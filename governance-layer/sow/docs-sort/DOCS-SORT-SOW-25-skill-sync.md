---
sow: docs-sort
project: governance-layer
rev: 25
created: 2026-07-11
updated: 2026-07-11
supersedes: 24
status: SHIPPED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: 56c3006
last_head_work_repo: ddf4a8ce
issue_first: true
ledger:
  - claim: skill-synced-to-rev9-rev10
    state: SHIPPED
    commit: sovereignagents-platform@ddf4a8ce
    check: "DS2-SKILL-DOGFOOD-09 (dogfood-skill-sowlint-v1.sh) against sow-lint v0 @974fce4: a SOW conformant to the synced format (SHIPPED w/ behavioral check + Rev-9 FINDING keystone-checked + HELD/commit:none) accepted rc 0; an empty-check SHIPPED rejected rc 1 with the keystone message. Behavioral BOTH directions — accepts the valid shape, rejects the banned SEAM shape — not a presence check."
---

# DOCS-SORT · SOW-25 · Skill sync to Rev 9 + Rev 10 (SELF-CORRECTION)

**Created:** 2026-07-11 · **Last-updated:** 2026-07-11 · **Status:** `SHIPPED` (skill synced, dogfood-verified, committed to platform `ddf4a8ce`; unpushed — push is Master's)

> **The correction, named plainly (not a footnote).** DOCS-SORT-1 landed constitution Rev 8, Rev 9, and Rev 10, but left the artifact it authored — the SOW-authoring skill in the platform repo — teaching the pre-Rev-9 format. The handover (SOW-24) flagged this as its own first unfinished item. SOW-25 closes that debt: the skill now teaches the landed doctrine, and the fix is proven by running it through the linter, not by asserting the words are present.

## What shipped
`docs/authoring/sow-authoring-SKILL.md` in `sovereignagents-platform`, committed `ddf4a8ce` (unpushed). Four landed-doctrine folds, plus supporting edits, applied by targeted anchored patch (`sync-skill-rev9-rev10-v1.sh`, DS2-SKILL-EDIT-07) — every untouched line preserved verbatim; +15 / -2:
- **Rev 9 · `FINDING` state** — added to the status enum, given its own explanation bullet (keystone-checked like SHIPPED, but its commit is the recon's record not a code-landing), and a task-table row (`status: FINDING`, `lifecycle: RECON`).
- **Rev 9 · behavior-not-presence rule** — the middle-ground ban: a runnable check that proves something real but narrower than the claim (`import x`, `python -c`, `ls`, `test -f` proving presence while the claim asserts behavior) is rejected. A fourth worked example, *FAILS THE SPIRIT*, shows the presence-behind-behavior shape concretely.
- **Rev 9 · optional `gate:` field** — documented: `check:` names what was run, `gate:` names the contract it satisfied; absent, `make verify` assumed.
- **Rev 10 · sustainability frame** — a note on `issue_first`: the governing metric is sustainable cadence, so per-issue-manual-time reduction is on the critical path.
- **Before-you-file checklist** — extended to `SHIPPED`/`FINDING` and to require the behavior-not-presence check.

Nothing from the unlanded Rev-11 sustainability *guard* was folded — canonical is Rev 10; Sparring's guard is §OWED #3, a later lane. Pre-folding an unlanded rule is the Rev 4/5 falsified-fix failure.

## The check (why it is behavioral, not presence)
The claim asserts the skill teaches a *conformant, enforced* format. Proof (DS2-SKILL-DOGFOOD-09): a SOW modeled on the synced rules — SHIPPED with a behavioral check, a Rev-9 `FINDING` entry, a `HELD` entry with `commit: none` — was **accepted rc 0**; an **empty-check SHIPPED** was **rejected rc 1** with the keystone message. Accepts-the-valid + rejects-the-banned is behavioral both directions. A presence check ("the file contains the word FINDING") would have proven nothing about whether the taught format actually passes — the exact anti-pattern this sync adds to the skill.

## Discipline ledger (what the gates caught this session)
- **§15 tripwire caught a moved HEAD.** The handover recorded HEAD `1494b38`; on boot the sows repo had already advanced under other streams (origin `70ef102`, local `56c3006`). Verifying origin before trusting the recorded SHA is why I authored onto a real base, not a stale one.
- **Divergence recon caught two foreign unpushed commits.** Local sows main sits 2 ahead of origin — `b779f89` (llmals-hud SOW-01) and `56c3006` (quackverse Track-A Rev 11) — both other streams', tree clean, origin a strict ancestor. Not mine to push; surfaced to Master below.
- **A false collision dissolved by reading bytes.** Track-A's commit subject said "supersede Rev 10", which read like a constitution Rev 11 colliding with my §OWED #3. `git show --stat` proved it touched only `quackverse/track-a/` SOW files; canonical CLAUDE.md is untouched at Rev 10. Charter intact — reading the diff, not the subject line, settled it.
- **Surgical staging.** Platform staged by explicit path only; sows likewise. No `add -A` in a shared multi-stream tree.

## Carry-forward / open to Master
1. **Push clearance** for platform `ddf4a8ce` (the skill sync) — commit is local, push is yours.
2. **Two unpushed foreign commits on sows main** (`b779f89`, `56c3006`) — durability heads-up (SOW-13 class); Track-A itself noted its `last_head_sow_repo` is unpushed. Push is operator/Master's.
3. **Schema-evolution ruling requested — see SOW-26** (RULING-REQUESTED / ESCALATION): required `n:` counter with disk-filename enforcement (folds into the planned v1 filename check); required `schema_rev:` for era-aware linting + mechanical STALE-SCHEMA flagging; reject a standalone `filename:` field; version-header the skill itself. Raised by the operator; my lean is in SOW-26 for the gate.
4. **Three Track-A doctrine-drift candidates** banked for a future CLAUDE.md Rev 11 (pending a paid-failure trigger + byte-review): §SOW-COMMIT (a stream commits its own SOWs immediately), §SHARED-MAIN (find your commit by path not position on a busy trunk), §COMMIT-MSG-HAZARD (flat commit messages — parens/arrows/`!` trip zsh). Carried in SOW-26.
5. **Open question for the linter:** does sow-lint v0 tolerate the new optional `gate:` key? Omitted from this SOW's ledger to avoid risking the filing on an untested field; verify in v1 work.

## Resume pointer
Cursor DS-25 (skill sync SHIPPED). Platform skill at `ddf4a8ce` (unpushed). Canonical CLAUDE.md Rev 10. sow-lint v0 `974fce4`. §OWED #1 DONE. **Next:** SOW-26 escalation (schema evolution + open-to-Master items), then the §OWED queue resumes at #2 (board build, HELD on Master) / #3 (Rev 11 sustainability guard, mine to author on Master's gate). This SOW's own landing sha is reported by DS2-SOW25-FILE-11's commit output.

DS2-SOW25-FILE-11
