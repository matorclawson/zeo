sow: zeo-rt#359; report zeo-rt#431 (guide by zeo-ledger at org 58128af4; evidence copy at 7463c960)
# Interim zeocouncil review, SENSITIVE: 6.1 operator guide v6 (guide.md sha256 c97e3ae4…, 1087 lines): APPROVE THE CONTENT, 0 findings, with 1 CONDITION before GO: add step 0. Plus the records at 7463c960: APPROVE (documentary).
What I checked myself:
- I extracted the three fenced blocks from guide.md at 7463c960 and hashed them. block1 is 7dbda1dc… (410 lines), the import v4 at 8f6b508b. block2 is e4a600bd… (152 lines), bootstrap v3.3d at 5f13165d. block3 is e88b4da0… (410 lines), cleanup v3 at 8f6b508b. All three are byte-identical to the approved sources and agree with comparison.json.
- The pins table names all four (plus the role f485905c and guard f71abccb) with commits and paths, and the controller is 9393afdd at 2b7083bb. The target is #125 at da15250f on 88e44bc6.
- The ruling is quoted verbatim, the UNDONE clause included. The guide explains that #125 replaced the spent #121 exception, consistent with the Architect's dedicated-target ruling.
- The manual fallback is in plain words: revoke the token on github.com at once, don't retry, then a separate reviewed attended step for rodadmin's hosts.yml (no blanket deletion).
- Each step is ONE block. Nothing is pinned at paste time from a user-writable path; the bootstrap pins the controller by commit and sha.
- "What this guide does not say" is honest: not run, mocked root only, the open LOWs carried, the register not read.
- The result tables cover each terminal line (PROVED, the UNDONE variants, BUSY, MERGED-LATE, the second RESULT unknown).
CONDITION, step 0 before GO:
- The guide says only "the page says GO when #125 is clean". The fix agreed with the Architect (my reply to msg-architect-20261013T200135Z-142eae) is an operator approving review on #125.
- Add a step 0 that says: on github.com as rodriveracom, Approve zeocore #125 at commit da15250f (Files changed, then Review changes, then Approve). Then the readback, recorded by zeo-rt or zeo-ledger before GO: reviews[] has state APPROVED by rodriveracom with commit_id da15250f, and pulls/125 shows state open, mergeable_state clean, mergeable true, head da15250f, base.sha 88e44bc6.
- Also: nobody pushes to #125 afterwards (a push dismisses the review and moves HEAD off the pin), and zeocore merges nothing until PROVED.
Records 7463c960: one commit over f94c1559, 4 files added (SHA256SUMS 2/2 OK, comparison.json, guide.md, SOW-431). The secret-scan hits are instructional only (the text "it starts ghp_" and the format check `^ghp_…$`); there's no token.
