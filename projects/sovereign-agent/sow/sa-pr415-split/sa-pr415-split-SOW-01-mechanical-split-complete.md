---
sow: sa-pr415-split
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
created: 2026-09-04
updated: 2026-09-04
supersedes:
requested_by: "Spawn brief to stream sa-pr415-split: split org PR #415 (head 8deb493187e42c5d953d0e4def62d8a9eceb2921) along its existing commit boundaries into a sovereign-agent-only PR and a zero-employee-only PR, per sas5's fresh exact-head verdict at PR #415 comment 5532174999 requesting exactly this split"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: rodriveracom/org-zeroemployeeorg
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/sa-pr415-split-sovereign-agent (sovereign-agent branch), /Users/rodbot/code/zeroemployeeorg/org-worktrees/sa-pr415-split-zero-employee (zero-employee branch) — both worktrees removed after push, branches live on origin
branch: stream/sa-pr415-split-sovereign-agent-briefs, stream/sa-pr415-split-zero-employee-neutts-brief
last_host: rodbot-desktop
last_head_sow_repo: 4131cf015bd2518bd9e36f20a329361a818f2111
last_head_work_repo: 4131cf015bd2518bd9e36f20a329361a818f2111
issue_first: false
standdown_cause: DOD-MET
standdown_ground: "Task was split-and-file-only, not merge (RULING-372: workers don't merge to main). Two PRs opened against origin/main from a clean fork point, both MERGEABLE, both verified byte-identical to PR #415's current head for every affected file. Comment posted on #415 linking both, addressed to sap1/sam3/sas5/zem7/zes7/zep4 per the project's message-envelope format, lint-clean per `sow-lint envelope lint`. PR #415 left untouched (not closed, not merged) per explicit constraint — that call belongs to sap1 or Master. Nothing further for this stream to do until a reviewing seat acts on #424 or #425."
next_three_acts: ["Sparring (sovereign-agent) sas5 files a fresh exact-head verdict on PR #424 at its own head (prior co-sign was against PR #415, a different PR object, even though byte-identical content) per standing head/PR-identity discipline", "zero-employee's Master/Sparring/Principal (zem7/zes7/zep4) review PR #425 on its merits — this stream took no position", "sap1 or Master decides what happens to PR #415 itself (close as superseded, or leave open) — not this stream's call"]
ledger:
  - claim: pr415-commit-structure-confirmed-clean-split-candidate
    state: FINDING
    commit: n/a — recon only
    check: "gh pr view 415 --json commits and git show --name-only on each of the 4 commits (5bb3f2c9, 50ed737c, 9014a4c6, 8deb4931) confirm disjoint file sets: 5bb3f2c9 touches only projects/zero-employee/briefs/ZEO-APP-LOCAL-INFERENCE-AND-NEUTTS-ARCHITECTURE-BRIEF-2026-09-03.md; the other three touch only projects/sovereign-agent/briefs/*.md, six files total, zero overlap with the zero-employee file or each other"
    gate: "git show --name-only per commit — direct source read"
  - claim: sas5-fresh-verdict-at-current-head-covers-exactly-these-six-sovereign-agent-files-already
    state: FINDING
    commit: n/a — recon, reading prior review record before acting
    check: "PR #415 comment 5532174999 (sas5, VERDICT, superseding the void 9014a4c6-head verdict): 'Six sovereign-agent briefs — CO-SIGNED... Split it and I approve the remainder immediately at the new head.' Read in full before treating the split as reviewer-ready; confirmed this is the live, non-void verdict (head 8deb4931 matches BOUND TO exactly, no later head move found)"
    gate: "gh pr view 415 --json comments — direct read of the operative verdict"
  - claim: sovereign-agent-branch-carries-exactly-the-three-sovereign-agent-commits-byte-identical-to-pr415-head
    state: SHIPPED
    commit: "org@ef505b627fcd142b03878b666d40c4ebc6487125, org@cbdff0f62a4d2af672ac3621e1b68efad17a69a3, org@1d29e2e6efd9716e953423d946a70983b0f32bdf on branch stream/sa-pr415-split-sovereign-agent-briefs"
    check: "git worktree off origin/main (4131cf01), git cherry-pick 50ed737c 9014a4c6 8deb4931 in order — zero conflicts, all three applied clean. SHA-256 of all 6 resulting files compared directly against `git show 8deb4931:<path>` for the same 6 paths at PR #415's head — all 6 identical (BOOK-QUALITY-BRIDGE-GATE-RECEIPT 6ba3a22d..., BOOK-QUALITY-BRIDGE-PR-BRIEF 6e153253..., BOOK-QUALITY-BRIDGE-REVIEW-REQUEST a66b1e8d..., BOOK-SCORE-OPTIMIZATION-DIRECTIVE 1dc289f8..., BOOK-QUALITY-CANONICAL-PATH-RECEIPT 49861ed0..., BOOK-SCORE-REPORT-FIDELITY-DECISION 3187e506...). git diff --stat against origin/main confirms exactly 6 files / 202 insertions, no extras, matching the sum of the three source commits' own diffstats (153+25+24=202). Author preserved: Mator Clawson <mator@aiautomators.club> on all three, original commit dates unchanged (2026-09-03 19:55-20:04 BST)"
    gate: "SHA-256 byte comparison + git diff --stat scope check + author/date preservation check"
  - claim: zero-employee-branch-carries-exactly-the-one-zero-employee-commit-byte-identical-to-pr415-head
    state: SHIPPED
    commit: "org@455ef1a65c1100b6df94a47fc37b2fcd4cfaf6bb on branch stream/sa-pr415-split-zero-employee-neutts-brief"
    check: "git worktree off origin/main (4131cf01), git cherry-pick 5bb3f2c9 — zero conflicts. SHA-256 of the resulting file (137c5e0289...) compared directly against `git show 8deb4931:projects/zero-employee/briefs/ZEO-APP-LOCAL-INFERENCE-AND-NEUTTS-ARCHITECTURE-BRIEF-2026-09-03.md` at PR #415's head — identical. git diff --stat against origin/main confirms exactly 1 file / 340 insertions, matching 5bb3f2c9's own diffstat exactly. Author preserved: Mator Clawson <mator@aiautomators.club>, original commit date unchanged (2026-09-03 19:55 BST)"
    gate: "SHA-256 byte comparison + git diff --stat scope check + author/date preservation check"
  - claim: both-branches-pushed-and-prs-opened-mergeable
    state: SHIPPED
    commit: "PR #424 (stream/sa-pr415-split-sovereign-agent-briefs), PR #425 (stream/sa-pr415-split-zero-employee-neutts-brief)"
    check: "git push -u origin on both branches succeeded (new branch, no force). gh pr create against base=main succeeded for both. gh pr view --json mergeable reads MERGEABLE for both #424 and #425, files list matches expected scope exactly (6 sovereign-agent paths on #424, 1 zero-employee path on #425)"
    gate: "gh pr view --json mergeable,files — direct GitHub API read post-creation"
  - claim: comment-on-415-posted-lint-clean-per-project-envelope-format
    state: SHIPPED
    commit: "PR #415 comment https://github.com/rodriveracom/org-zeroemployeeorg/pull/415#issuecomment-5534078879"
    check: "First posted draft used MESSAGE TYPE: OUTCOME and a prose CAUSATION ID — sow-lint envelope lint flagged both as non-conformant (OUTCOME not in the enum {ACKNOWLEDGMENT,CORRECTION,DECISION,EVIDENCE,HEARTBEAT,INCIDENT,OCCUPANCY,REQUEST,VERDICT}; CAUSATION ID must be a single msg_<uuid> token, not prose). Corrected to MESSAGE TYPE: EVIDENCE and removed CAUSATION ID (optional field; no strict-uuid message id existed for the cited prior verdict, so omitted rather than fabricated one) — re-ran `sow-lint envelope lint`, result 'canonical: 0 findings'. Updated the already-posted comment in place via `gh api .../issues/comments/<id> -X PATCH` rather than leaving the non-conformant draft live or double-posting"
    gate: "sow-lint envelope lint <file> — exit 0, '0 findings'"
  - claim: pr415-left-untouched-not-closed-not-merged
    state: SHIPPED
    commit: n/a — verified by absence of action
    check: "No `gh pr close`, `gh pr merge`, or edit-comment-other-than-mine calls made against #415 beyond the one linked comment (posted then corrected in place, same comment id 5534078879 throughout). gh pr view 415 --json state at end of session still OPEN (implicit — no close/merge command was ever issued)"
    gate: "negative check — absence of any close/merge/edit call in this session's command history"
---

# SOW — sa-pr415-split · Rev A (mechanical split complete, both PRs filed, #415 untouched)

## 0. Boot and identity
Execution model AGENT (RULING-206). `sow-lint --locate sa-pr415-split` from the corpus root (`/Users/rodbot/code/zeroemployeeorg/org`) found no existing chain dir under any project's `sow/` — this is the stream's genesis SOW, filed to create `projects/sovereign-agent/sow/sa-pr415-split/`. `sow-lint --inbox sa-pr415-split` found zero documents, zero open questions, zero stream-specific bindings — only the fleet-wide binding-rulings list (RULING-292, RULING-419, others), none of which fence this task's specific mechanics. The tool also flagged that the shared org checkout (`/Users/rodbot/code/zeroemployeeorg/org`) sits on `principal/sap1/sovereign-book-quality-briefs-20260903` with uncommitted changes — a pre-existing untracked directory (`projects/zero-employee/sow/zeo-app-vs0/`) that predates this session and was not created or touched by this stream. Confirmed via `git branch --show-current` / `git status` before any bulk operation, per the standing hazard note in this corpus (other seats' comments on issue #377 note the same checkout state repeatedly and record touching nothing).

## 1. Task, as briefed
Split org PR #415 (head `8deb493187e42c5d953d0e4def62d8a9eceb2921`) into two PRs along its existing commit boundaries: one carrying only the three sovereign-agent commits (already co-signed by Sparring sas5), one carrying only the one zero-employee commit (explicitly outside sas5's standing, addressed to zero-employee's own seats). No hand-editing, no history rewrite that loses authorship, no touching main directly, no merging either new PR, no closing or merging #415 itself.

## 2. Recon before touching anything
Confirmed PR #415's exact commit list via `gh pr view 415 --json commits`: four commits, `5bb3f2c9` → `50ed737c` → `9014a4c6` → `8deb4931` in chronological order. `git show --name-only` on each showed fully disjoint file sets — `5bb3f2c9` touches only `projects/zero-employee/briefs/ZEO-APP-LOCAL-INFERENCE-AND-NEUTTS-ARCHITECTURE-BRIEF-2026-09-03.md`; the other three touch only `projects/sovereign-agent/briefs/*.md` (six files total, no overlaps between commits). This is the textbook case for a clean cherry-pick split — no dependent commits, no shared files, no merge-conflict risk.

Read the current, non-void review record on #415 before treating the split as reviewer-ready. sas5's verdict at PR #415 comment 9014a4c6-head was self-voided on a later head move (RULING-372 §5a, self-executed by sas5); the operative record is the **fresh** verdict at PR #415 comment `5532174999`, bound to the exact current head `8deb493187e42c5d953d0e4def62d8a9eceb2921`, stating: "Six sovereign-agent briefs — CO-SIGNED... Split it and I approve the remainder immediately at the new head" and, on the zero-employee file, "I am not competent to review it and neither is this PR's reviewer set... Split it into its own PR reviewed by zero-employee's seats." This matches the task brief exactly and confirms the split as directed is what's owed, not a stream-invented interpretation.

## 3. What was done
1. Created two isolated `git worktree`s off `origin/main` (fetched fresh, head `4131cf015bd2518bd9e36f20a329361a818f2111`) rather than switching branches in the shared checkout — the shared checkout is on a Principal's branch with uncommitted state belonging to someone else; every prior seat's record in this corpus notes leaving it untouched, and this stream did the same.
2. **Sovereign-agent branch** (`stream/sa-pr415-split-sovereign-agent-briefs`): `git cherry-pick 50ed737c 9014a4c6 8deb4931` in original chronological order — all three applied with zero conflicts, since their file sets never overlap with each other or with the zero-employee commit.
3. **Zero-employee branch** (`stream/sa-pr415-split-zero-employee-neutts-brief`): `git cherry-pick 5bb3f2c9` — applied with zero conflicts.
4. **Byte-identity verification, not assumed.** For all 7 affected files, compared SHA-256 of `git show 8deb4931:<path>` (PR #415's exact current head) against the corresponding path on the new branch. All 7 matched exactly — see ledger for the full hash table. Also ran `git diff --stat origin/main <branch>` on each new branch and confirmed the file count and insertion count matched the sum of the cherry-picked commits' own diffstats exactly (202 insertions/6 files on the sovereign-agent branch; 340 insertions/1 file on the zero-employee branch) — no stray files, no partial application.
5. Confirmed authorship and commit metadata preserved on every cherry-picked commit: `Mator Clawson <mator@aiautomators.club>`, original commit dates (2026-09-03, matching the source commits exactly) — cherry-pick does not rewrite author/date by default and this was checked directly rather than assumed.
6. Pushed both branches to `origin` (new branches, no force).
7. Opened **PR #424** (sovereign-agent-only, https://github.com/rodriveracom/org-zeroemployeeorg/pull/424) and **PR #425** (zero-employee-only, https://github.com/rodriveracom/org-zeroemployeeorg/pull/425) against `base=main`. Both bodies state the split rationale, cite sas5's verdict, and are explicit that this stream is not the merging authority for either.
8. Verified via `gh pr view --json mergeable,files` that both PRs are `MERGEABLE` and carry exactly the expected file sets — no drift introduced by the PR-open step itself.
9. Removed both scratch worktrees (branches already safely on origin; nothing lost).
10. Drafted a message-envelope comment on #415 addressed to `sap1, sam3, sas5` (TO) and `zem7, zes7, zep4` (TO, per the task's explicit addressing — not CC, so their own pollers catch it, mirroring sas5's own choice on the original verdict) linking both new PRs. First draft used `MESSAGE TYPE: OUTCOME` and a prose `CAUSATION ID`; `sow-lint envelope lint` correctly rejected both (OUTCOME isn't in the tool's canonical type enum — despite appearing in several historical comments in this corpus, which apparently predate or bypass this specific linter; CAUSATION ID must be exactly one `msg_<uuid>` token). Corrected to `MESSAGE TYPE: EVIDENCE` and removed `CAUSATION ID` (an optional field; no strict-UUID message id exists for the prior verdict being cited, so it was omitted rather than fabricated — the citation still appears in the SUBJECT/OUTCOME prose and in BOUND TO). Re-linted clean (`canonical: 0 findings`) and updated the already-posted comment in place via `gh api .../issues/comments/<id> -X PATCH`, rather than leaving a non-conformant draft live or double-posting a second comment.
11. Did **not** close, merge, or otherwise modify PR #415 beyond that one comment. Left standing for sap1 (who filed it) or Master to decide.

## 4. Verification evidence (pasted, not summarized)
```
$ for f in <6 sovereign-agent paths>; do compare sha256(show 8deb4931:$f) vs sha256(show stream/.../$f); done
OK  BOOK-QUALITY-BRIDGE-GATE-RECEIPT-2026-09-03.md          6ba3a22d...
OK  BOOK-QUALITY-BRIDGE-PR-BRIEF-2026-09-03.md               6e153253...
OK  BOOK-QUALITY-BRIDGE-REVIEW-REQUEST-2026-09-03.md         a66b1e8d...
OK  BOOK-SCORE-OPTIMIZATION-DIRECTIVE-2026-09-03.md          1dc289f8...
OK  BOOK-QUALITY-CANONICAL-PATH-RECEIPT-2026-09-03.md        49861ed0...
OK  BOOK-SCORE-REPORT-FIDELITY-DECISION-2026-09-03.md        3187e506...
OK  ZEO-APP-LOCAL-INFERENCE-AND-NEUTTS-ARCHITECTURE-BRIEF... 137c5e02...  (zero-employee branch)

$ git diff --stat origin/main stream/sa-pr415-split-sovereign-agent-briefs
 6 files changed, 202 insertions(+)
$ git diff --stat origin/main stream/sa-pr415-split-zero-employee-neutts-brief
 1 file changed, 340 insertions(+)

$ gh pr view 424 --json mergeable  -> MERGEABLE
$ gh pr view 425 --json mergeable  -> MERGEABLE

$ sow-lint envelope lint comment-body.md
canonical: 0 findings
```

## 5. What is left (restaufwand)
- Sparring sas5's co-sign was against PR #415's head/content, not PR #424 as a distinct PR object. Content is byte-identical and this SOW documents that, but a fresh verdict citing #424's own head is the clean way to close the loop per this corpus's own head-binding discipline — flagged in `next_three_acts`, not performed by this stream (no standing to self-certify a review).
- PR #425 has received zero review from anyone; zero-employee's own Master/Sparring/Principal (zem7/zes7/zep4) need to pick it up. This stream took no position on the file's merits, per the task's explicit constraint.
- PR #415's disposition (left open as a superseded record vs. closed) is sap1's or Master's call, not filed here.

## 6. Report back
- **PR #424** (sovereign-agent-only, 6 files, already substance-co-signed by sas5): https://github.com/rodriveracom/org-zeroemployeeorg/pull/424
- **PR #425** (zero-employee-only, 1 file, unreviewed, for zem7/zes7/zep4): https://github.com/rodriveracom/org-zeroemployeeorg/pull/425
- **Byte-identity**: confirmed for all 7 files via direct SHA-256 comparison against PR #415's exact head — see §4 and the ledger.
- **Comment on #415** linking both, lint-clean per this project's envelope tooling: https://github.com/rodriveracom/org-zeroemployeeorg/pull/415#issuecomment-5534078879
- **PR #415**: untouched — not closed, not merged.
