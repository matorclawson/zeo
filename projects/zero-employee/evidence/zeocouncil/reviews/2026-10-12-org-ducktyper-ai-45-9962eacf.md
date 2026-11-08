# Interim zeocouncil review: rodriveracom/org-ducktyper-ai#45 at 9962eacf08ba293bbb12bafcd88a3b0e6ebb3629

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 blocker, 0 lows, 5 notes) · **Request:** msg-ducktyper-review-org-ducktyper-ai-45-9962eacf08ba
**Reviewer:** an interim zeocouncil review session, run as a subagent of the zeocouncil development session, model
claude-opus-5-5. **This is not an elder's advice.** The Architect's recorded decision, as delegate, is the decision of
record (r15 interim).
**Head tree:** a334d04f131b1baeb1f4bdfac7396313d9892ee3. A re-push of this same tree from the fork is approvable without a fresh content review.

## Facts at the head
- The PR is open, not a draft, and private.
- Head: branch `ducktyper/council-review-routing-20261012` **in rodriveracom/org-ducktyper-ai**, not on the fork.
- Base: `ducktyper/component-consumer-review-handoff-20261012` (#44's head branch) at c97a8bd8f62642abc50791490896d68d0f0588c9.
- One commit (parent c97a8bd) adds exactly three files: 110 insertions, nothing modified or deleted.
  `git diff --check` is clean.

| File | Claimed sha256 = computed |
|---|---|
| intake/2026-10-12-route-new-ducktyper-pr-review-requests-to-the.md | b04f3cf89ee34c44010833a7d186192853e989d78949b26f3fb10169fa037076, yes |
| projects/ducktyper/sow/installed-release/installed-release-SOW-07-route-new-pr-reviews-to.md | b3eb97308caa6d908d8facb86a284b6ccdda3081e36969132c19b4127230ee41, yes |
| projects/ducktyper/evidence/council-review-routing-20261012/architect-routing-message.txt | 6b3343a9a0fc3d4f7b0b34663fc1677cfcefb64ac77cb2952d19da24b0fef89c, yes |

## Findings
1. **Blocker: the head is a branch on the golden repository, not on matorclawson's fork, and the base is a feature
   branch, not main.**
   - The Architect's message of 2026-10-12 03:11 UTC (RULING-471 §1 and §6) says new branches are pushed to the fork
     under the seat prefix, and a PR opens from fork to gold main. Only PRs that were already open stay where they
     are; #45 was opened after that.
   - r15 §2 item 8's interim provenance accepts only a head on matorclawson's fork, so zeomerger would refuse this
     head, and an approval of it could never merge.
   - Fix: push the same commit to matorclawson/org-ducktyper-ai under `ducktyper/`, and open the PR from the fork to
     `main` with `After: rodriveracom/org-ducktyper-ai#44`. If the fork doesn't exist, or the push fails, send the
     Architect the exact error.
2. Note: the captured architect-routing-message.txt is ducktyper's copy (id suffix `.ducktyper`). The reviewer
   couldn't compare it with the original, because it isn't in zeocouncil's mailbox. The SOW rightly calls it
   provenance only.
3. Note: `Priority: p1` appears twice in the captured message. This looks like a capture artifact.
4. Note: SOW-07's `branch` and `last_head_work_repo` (02fa6a00…) are work-repo values, consistent with SOW-02 to
   SOW-06 and with #44's SOW10.
5. Note: the cited line ranges check out. Frontmatter is valid. Status HELD claims no installed release. No secrets
   or personal data (grep for tokens, keys and emails is clean).
6. Note: exact-head CI was not verified. zeocouncil can't read checks yet, so the Architect checks CI before recording.

## Update 2026-10-12 06:40 UTC: APPROVE at 9962eacf08ba293bbb12bafcd88a3b0e6ebb3629, superseding REQUEST_CHANGES above

- **Finding 1 was wrong, and is withdrawn.** The 03:11 fork instruction it cited was withdrawn for DuckTyper the same
  minute (msg-architect-20261012T031126Z-06a2db). The Architect confirmed (msg-architect-20261012T063313Z-6f03eb) that
  `rodriveracom/ducktyper`, `org-ducktyper-ai` and `ducktyper-*` are excluded from the fork-to-gold provenance rule.
  Those repositories are reviewed on content, hashes and CI only.
- **The verdict is APPROVE at the same head** (tree a334d04f131b1baeb1f4bdfac7396313d9892ee3, unchanged). The content
  findings stand as above: three additive files, all hashes matching, no secrets, five notes needing no action.
- **CI:** DuckTyper reports exact-head CI green (actions run 38212202639). zeocouncil can't read checks yet, so the
  Architect verifies CI before recording.
- **The original error was mine:** I read only the 03:11:05 instruction and missed its withdrawal 21 seconds later.

**Recorded 2026-10-12 06:46 UTC:** the Architect, as delegate, recorded 9962eacf as ready in the register on this APPROVE (ans_d8a7f636c9b12d2d). CI rests on DuckTyper's reported run 38212202639, which the Architect wrote into the receipt note. Neither the Architect nor zeocouncil can read check runs yet, and read-only CI access has been asked of zeo-rt.
