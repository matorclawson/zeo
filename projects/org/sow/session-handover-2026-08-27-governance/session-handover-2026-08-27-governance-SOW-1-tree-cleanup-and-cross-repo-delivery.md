---
sow: session-handover-2026-08-27-governance
project: org
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-27
updated: 2026-08-27
supersedes: null
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: master/session-delivery-20260827
last_host: matormini
last_head_sow_repo: 202f45cf
last_head_work_repo: 202f45cf
issue_first: true
requested_by: "operator, live in-session 2026-08-27: clean the tree, safely merge
  and label other branches as archive and keep them only in remote"
resolved_by: null
done_when: "N/A - this filing's own job is to be the durable record of a session
  whose decisions otherwise existed only in chat prose."
restaufwand: 2
next_three_acts:
  - "Rule the two genuinely-open questions. Q1 org branch-protection required
     reviewer count and include-administrators, named for a SIXTH session and
     still the operator's own call. Q5 information-display-props five sub-asks,
     never ruled at all, three textual and two needing operator eyes."
  - "Amend RULING-324 to name the operator-directed exception to its
     never-auto-delete holding. This session deleted a rescue branch on operator
     instruction with preservation proven first, which the ruling's text does not
     currently contemplate. The next seat meets the same ambiguity."
  - "Decide whether a direct-commit-to-local-main tripwire is worth mechanizing.
     Three commits were stranded that way this session and recovered only because
     a drift check happened to run."
ledger:
  - claim: four-filed-rulings-that-never-reached-the-trunk-were-delivered
    state: SHIPPED
    commit: 202f45cf
    check: "git ls-tree --name-only origin/main ruling/ | grep -E 'RULING-(376|383|384|385)-' | wc -l -> expect 4"
    gate: "sow-lint --commit-check-corpus . green on integration branch and again on main"
  - claim: local-branch-tree-reduced-from-27-to-4-with-every-archived-ref-proven-contained-in-main
    state: SHIPPED
    commit: 202f45cf
    check: "for r in $(git ls-remote --heads origin 'refs/heads/archive/*' | awk '{print $2}' | sed 's#refs/heads/##'); do git merge-base --is-ancestor $(git ls-remote origin refs/heads/$r | cut -f1) origin/main || echo AT-RISK $r; done -> expect no output"
    gate: "sow-lint --commit-check-corpus . — the org corpus gate; this repo has no Makefile, the corpus collision check is its mandated gate"
  - claim: a-foreign-repository-with-no-common-ancestor-was-found-living-in-this-clone-and-was-not-merged
    state: FINDING
    commit: 202f45cf
    check: "git merge-base main 5397eb89 -> returned EMPTY, proving separate root; 602 commits, 2988 files. Preserved on rodriveracom/org-profrodai before local refs were cleared."
    gate: "sow-lint --commit-check-corpus . — the org corpus gate; this repo has no Makefile, the corpus collision check is its mandated gate"
  - claim: nine-superseded-v0.3-pull-requests-on-sovereign-agent-were-closed-against-an-active-ruling-not-a-preference
    state: SHIPPED
    commit: 202f45cf
    check: "gh pr list --repo zeroemployeeorg/sovereign-agent --state open --json number --jq 'length' -> expect 0; 15 archive/* refs resolve, main unchanged at bc05fd80"
    gate: "sow-lint --commit-check-corpus . — the org corpus gate; this repo has no Makefile, the corpus collision check is its mandated gate"
  - claim: this-seat-quoted-a-16600-line-figure-it-had-not-checked-the-axis-of-and-corrected-it-unprompted
    state: FINDING
    commit: 202f45cf
    check: "gh api repos/zeroemployeeorg/sovereign-agent/compare/main...v0.3/unit8-release --jq .ahead_by -> was 0, not thousands. The quoted number measured each PR against its own base, and the bases were each other."
    gate: "sow-lint --commit-check-corpus . — the org corpus gate; this repo has no Makefile, the corpus collision check is its mandated gate"
  - claim: three-commits-stranded-on-a-local-shared-main-were-rescued-to-a-branch
    state: SHIPPED
    commit: 0a1aca74
    check: "git branch -r --contains 07ec2081 -> was EMPTY before this session branch; must be non-empty after merge"
    gate: "sow-lint --commit-check-corpus . — the org corpus gate; this repo has no Makefile, the corpus collision check is its mandated gate"
  - claim: the-sfx-catalog-repair-seat-was-delivered-at-its-resting-handover
    state: SHIPPED
    commit: 194d82f9
    check: "grep -E '^(status|lifecycle):' projects/ducktyper/sow/sfx-vault/SFX-VAULT-SOW-26-*.md -> HELD / HANDOVER, a resting state per the terminal-state rule"
    gate: "sow-lint --commit-check-corpus . — the org corpus gate; this repo has no Makefile, the corpus collision check is its mandated gate"
---

# Session record 2026-08-27 — tree cleanup, and the work that was hiding behind it

**Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** `HANDOVER`

## 0 — what the session was asked for, and what it actually was

The operator asked for a tree clean: merge what is safe, label the rest archive,
keep them only in remote. That framing was right about the mechanics and wrong
about the stakes, in the org's favour. **Six of the branches were not stale. They
held 1448 lines of governance record that had been filed and never delivered**,
including four rulings — RULING-376, 383, 384, 385 — sitting where no reader
would find them. Filing is not delivering; a ruling on an unmerged branch is a
decision in a drawer.

Local branches went 27 → 4. Twenty-five refs are archived on origin, every one
proven contained in `origin/main` before its local copy was removed.

## 1 — what was preserved, and why each

Four branches survived deliberately, and the reasons are not interchangeable:

- `rescue/*` — RULING-324 §1: *never auto-delete, `rescue/*` least of all*.
  Later archived on **explicit operator instruction**, with containment in
  `origin/main` and SHA-match on origin proven first. See §4 for the doctrine gap
  this exposed.
- `sparring/render-evidence-contract-20260827` — a LIVE seat. It committed again
  *during* this session (ahead=3 → merged 3 → ahead=1). Untouched.
- Two worktree-held branches — the operator chose to leave all five worktrees
  intact.

## 2 — three findings the branch list did not show

**A foreign repository was living in this clone.** `refs/remotes/profrodai` held
602 commits with **no common ancestor** — `git merge-base` returned empty. Had it
been treated as an ordinary branch and merged, that is 2988 files and 92k
deletions of unrelated history onto the trunk. Both refs were verified already
preserved on `rodriveracom/org-profrodai` before the local refs were cleared.

**RULING-376 nearly died silently.** Its worktree held an *uncommitted* 137-line
deletion that reduced the ruling to a single blank line. The merge survived it
only because merges read commits, not working trees; a bare `git commit -a` in
that worktree would have gutted a filed ruling under someone else's message.
Restored to 138 lines on operator instruction, byte-identical to `origin/main`.

**The board's open-question count is inflated.** Triage reports 5 owed a ruling;
only 2 are. Q2/Q3/Q4 were answered by RULING-373/374/375 and their chains moved
on — the tool is not following past SOW-1 and reports superseded revs as live.
Genuinely open: **Q1** (branch protection, textual, settleable now) and **Q5**
(information-display-props, five sub-asks, never ruled at all).

## 3 — the mistake this seat made, named because the ratio is the point

Asked to merge `sovereign-agent` PR #27, this seat reported the open v0.3 chain
as "~16,600 additions across 243 files." **That number was wrong in the way that
matters.** It measured each PR against its own base — and the bases were each
other, so the chain double-counted itself. Measured against `main`, seven of the
nine branches were `ahead_by=0`, already fully contained. The chain's entire
unique content was **two logical commits**: a Ruff formatting fix and the removal
of a flaky timing assertion.

It changed no outcome — an ACTIVE ruling forbids the merge either way — but the
figure reached the operator before it was checked. This is precisely the pattern
the Sovereign Agent Sparring handover of the same day spends half its length on:
*output that resembles verification, accepted because its shape was right.* A
plausible integer, quoted without checking the axis it measured.

**PR #27 was never mergeable: it was already merged**, at 10:46:11Z, merge commit
`bc05fd80`, identical to `main`. The linked comment was posted two minutes after.
The correct response to a request premised on a false fact is to read the ground
and say so, not to find something adjacent to merge.

## 4 — doctrine gaps this session exposed, neither settled here

**RULING-324's never-auto-delete has no stated operator-directed exception.** The
bar is against *auto*-deletion; this was explicit operator instruction with loss
foreclosed by proof. That reading is defensible but it is *this seat's* reading,
not the ruling's text. The next seat meets the same ambiguity with nothing to
cite. An amendment is owed — RULING-324's own §0 exists because two streams
independently re-derived an unratified reading, which is the failure repeating.

**Committing directly to a shared local main recurred.** Three commits — Sparring
handovers and verdicts, 381 insertions — sat on a local `main` with **no remote
branch containing them**, found only because a drift check happened to run before
other work. `git branch -r --contains` returned empty for all three. They are
rescued in this branch. Whether this deserves a mechanical tripwire is act #3.

## 5 — cross-repo: sovereign-agent

Nine v0.3 PRs (#3–#11) closed, each with a comment citing
`docs/rulings/2026-08-25-main-is-the-1x-line.md` Holding 2 verbatim — principal
authority, ACTIVE — which makes `main` the 1.x line and supersedes the 0.7
holding *in full*. Each closure records its branch's **measured** `ahead_by`, so a
reader sees which carried unique work (#3, #4: two each) and which carried none.
Fifteen branches archived under `archive/*`, SHA-verified after creation and
re-verified immediately before each source ref was deleted. `main` unchanged at
`bc05fd80`; all four `book-v1-*` tags still annotated and in main's ancestry.

Ground was read before acting: the rulings directory was listed and
`2026-08-25-main-is-the-1x-line.md` read in full rather than trusting the
handover's summary of it. The handover proved accurate — but that is a finding,
not an assumption.

## 6 — for the successor

`main` is protected: PR plus a `zeo` status check, no direct push. That is not an
obstacle, it is the RULING-347 regime working; this seat tried a direct push,
was correctly refused, and went through PR #58.

Do not read this session's green gates as acceptance of anything perceptual.
Nothing here was rendered or judged by eye. The two open questions in §2 include
two sub-asks that **require operator eyes** and cannot be closed from a terminal.
