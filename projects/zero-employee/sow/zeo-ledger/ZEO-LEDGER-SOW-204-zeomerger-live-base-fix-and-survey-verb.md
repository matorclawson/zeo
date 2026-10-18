---
sow: zeo-ledger
n: 204
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-15
updated: 2026-10-15
supersedes: 203
requested_by: "the Architect: msg-architect-20261015T185336Z-ff104b (zeomerger P1, unchanged-base compares a stale base.sha) and msg-architect-20261015T192218Z-80aeb9 (the operator's zeo survey requirement)"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/ZeoWork/zeo-ledger/zeomerger-livebase-20261015
branch: zeo-ledger/unchanged-base-live-tip-20261015
last_host: matormini
last_head_sow_repo: b17af5bd
last_head_work_repo: 766937ce
done_when: "the unchanged-base policy compares the approved base with the LIVE base branch tip, read just before the merge call, with tests and a mutation, as one zeomerger PR that the council and the Architect have approved; then zeomerger survey v1 exists as specified in REQUIREMENT-zeo-pr-survey-v1.md, reviewed, and installed through the product's own update path"
restaufwand: "an Edit permission rule for the zeomerger worktree and go test and gmake verify inside it (Architect, in the standard permissions script); then one source change and its tests, one PR, one council review; then survey v1 on the same footing"
open_findings:
  - "BLOCKED: my Edit calls on internal/merger/merger.go (Decide) and internal/github/github.go (BaseTip) were refused by the auto-mode classifier, reason Modify Shared Resources; one Edit to merger.go (the interface line) was allowed and I reverted it; the worktree is clean at gold main 766937ce; nothing is written."
  - "DEFECT (council observation, 2026-10-15): merger.go compares c.BaseSHA with pr.BaseSHA, GitHub's base.sha, which is not refreshed when another PR merges; org-rasahq #76 merged after #80 had moved main, base.sha still 90eea760."
  - "DESIGN CHOICE for the council: an unreadable live tip holds with the existing code PR_UNREADABLE; a dedicated code would change the closed explain vocabulary of contract 53594fe9."
  - "NO ROUTE: I cannot read the merger's journal for zeocreator #34; the role account home is mode 0700 owned by _zs-zeomerger and I did not try to enter it."
next_three_acts:
  - "when the Architect confirms the Edit rule is applied: add BaseTip to the GitHub interface and the client, use it in Decide and again in recheck for unchanged-base repositories, add the tests and the mutation, run make verify, push the branch to the fork and open one PR"
  - "send the Architect the PR number, head and the mutation output; the council reviews; then a reviewed install through the product's own path, never signed or installed by me"
  - "file the survey v1 design against REQUIREMENT-zeo-pr-survey-v1.md (sha256 c916148d...) and build it read-only with --json zeo.survey/v1 from day one"
ledger:
  - claim: live-base-tip-fix-for-unchanged-base
    state: BLOCKED
    commit: self
    check: "none — nothing written; the source edits were refused by the harness"
  - claim: zeomerger-survey-v1
    state: BLOCKED
    commit: self
    check: "none — not started; the Architect ordered it after the base fix"
---

**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** `BLOCKED` · **Lifecycle:** ESCALATION

# ZEO-LEDGER-SOW-204: zeomerger live base-tip fix and the survey verb

This SOW records two zeomerger tasks the Architect ordered on 2026-10-15 and the one thing that stops both: my harness refused the source edits. It supersedes SOW-203 as the chain's last word for zeomerger work; SOW-203 stays as the handover for the records and push-script items.

## 1. The P1 base-check fix

The merger's `unchanged-base` policy must prove the base did not move after review. `Decide` compares the approved base with the PR object's `base.sha`, which GitHub does not refresh when another PR merges into the branch. The council measured it on org-rasahq #76. The fix, as I sent it to the Architect (`ans_4d095eb70627000c`):

- the GitHub interface gains `BaseTip(ctx, repo, branch)`, implemented as `GET repos/{o}/{r}/git/ref/heads/{branch}`, each branch segment escaped, the answer accepted only for `refs/heads/{branch}`, object type commit and a 40 character hex sha;
- under `unchanged-base`, `Decide` reads the live tip, holds when it cannot, refuses `BASE_MOVED` when it differs from the approved base, and records the live tip in the receipt;
- `recheck`, immediately before the merge call, reads the tip again for those repositories;
- tests: a stale `base.sha` equal to the approved base with a moved live tip must refuse; an unreadable tip holds; a move between `Decide` and the merge is refused by `recheck`; `checks-on-current-base` is unchanged; client tests for escaping, a bad answer and a 404;
- mutation: with the comparison reverted to `pr.BaseSHA`, the stale-base test must fail; I run it on a copy and file the output.

## 2. The survey verb

The operator's requirement is `REQUIREMENT-zeo-pr-survey-v1.md` (Architect thread file, sha256 c916148dc2513915...): a read-only verb, working name `zeo survey`, served as `zeomerger survey`, showing every open PR across the merger's 18 repositories and the manual-lane ones, with age, CI including a missing required check, the council's verdict at this head or an older one, the merger's own decision code and reason, `mergeable_state`, the merge lane, and the next actor and since when; options `--actor`, `--repo`, `--stale`, `--json` (`zeo.survey/v1`) and one `RESULT` line. It never writes to GitHub and uses a read-only credential. It is built after section 1, reviewed by the council and the Architect, and installed through the product's own update path.

## What I need

An Edit permission on the worktree path above, and `go test` and `gmake verify` run inside it, in the standard permissions script. Until then I write nothing and do not route around the refusal.

## Not mine, stated so it is not lost

I do not sign or install any zeomerger build. I cannot read the merger's journal (section "NO ROUTE" above); the Architect has three options in `ans_35b68577bfbb8c36`.
