---
sow: quackverse-repo-hygiene
project: quackverse
rev: 42
n: 43
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 42
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
author: MASTER (quackverse)
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: abc9f8b
done_when: |
  echo "This rev's own filing IS its done_when: a status correction has no runnable predicate
  beyond 'the chain's head now reads a WORKING status, not SHIPPED, while at least one stream
  is still live' -- true the moment this file lands, false again once the third stream reports
  and Master files the closing rev. Verification is inspection: grep '^status:' on the chain's
  true tail after this commits, confirm it reads PROGRESS, not SHIPPED."
ledger:
  - claim: sow-40s-SHIPPED-status-was-stale-the-moment-three-more-streams-were-spawned-against-this-chain
    state: FINDING
    commit: DERIVE-AT-COMMIT
    check: "SOW-40 (n:40) correctly carried status: SHIPPED for the three-stream merge IT
      documents, true at filing time. Immediately after, in the SAME session, three MORE
      zeo-stream seats were spawned against this same chain and the chain head was never
      updated. Operator caught this live, in-chat, correctly: 'right now you have repo-hygiene
      stream as shipped but you have 3 claude subagents running.' RULING-202 s4 names
      DRAFT/DESIGN/PROGRESS/RULING-REQUESTED as the four WORKING statuses precisely so a
      board-reader can tell live-work from done-work without opening every file; SHIPPED read
      while streams are live is the board lying by omission. This is the SECOND Master-act
      documentation gap this session (the first: SOW-40 itself, filed only after an explicit
      'you must file your sow' correction) -- worth naming as a recurrence, per RULING-113 s5's
      own bar for when a pattern earns a standing note rather than a one-off apology."
    gate: "grep '^status:' <chain true tail> immediately after this commits"
  - claim: two-of-three-streams-already-reported-and-are-verified-here-not-just-asserted
    state: SHIPPED
    commit: DERIVE-AT-COMMIT
    check: "(1) prompt.registry stream: filed SOW-41 (n:41, status: RULING-REQUESTED) -- found
      the imported functions were DELETED, not moved, in a Dec 2025 module redesign; 7 of 8
      files in test_prompt/ target a since-replaced architecture; correctly declined to fix
      blind and escalated a genuine two-path fork (rewrite ~2200 lines vs retire the suite).
      No code edit landed, correctly -- a partial fix would not have moved the gate (conftest.py
      aborts on line 17 before a line-18 fix could matter), and the stream proved this by
      NOT committing a no-op and explaining why. (2) test_lifecycle.py stream: filed SOW-42
      (n:42, status: SHIPPED) -- reproduced 16 failures fresh, traced git history BY COMMIT DATE
      (not log order) on both the test file (added 2025-04-26) and the source mixin (did not
      exist until 2025-12-29, eight months later, already in doctrine-compliant shape at ITS
      OWN first commit) to prove this is a stale-test-reference, not a source regression --
      same class as OutputFormatMixin/prompt.registry. Rewrote the test against the mixin's
      real current API. MASTER REPRODUCED THIS CLAIM INDEPENDENTLY: pytest
      tests/test_tools/mixins/test_lifecycle.py -v in the stream's own pushed worktree
      (branch repo-hygiene/lifecycle-mixin-fix @ 16f3fc81) -> 8 passed, 0 failed, matching
      exactly. NEITHER STREAM'S SOW REACHED origin/main ON ITS OWN: both work_repo branches
      pushed successfully (verified live: git branch -r shows both,
      repo-hygiene/prompt-registry-fix has no commits since it made none correctly,
      repo-hygiene/lifecycle-mixin-fix @ 16f3fc81 is real and pushed) but the prompt-registry
      stream's SOW commit landed on org/main correctly (16a8f56) while the lifecycle stream's
      SOW commit to org/main never arrived -- the file existed complete and correct on local
      disk, uncommitted, its own filing claiming a push that did not happen. Master found this
      by checking `git ls-tree origin/main` rather than trusting either stream's own account,
      renumbered the orphaned file from its self-claimed n:41 (collision) through several
      transient states to its true slot (n:42, chained after n:41), and is committing it in
      THIS session's push alongside this status-correction rev."
    gate: "pytest tests/test_tools/mixins/test_lifecycle.py -v, reproduced by Master in the
      stream's own worktree; git ls-tree -r --name-only origin/main | grep SOW-4[0-2], to
      confirm which SOW commits actually reached the corpus versus which only claimed to"
  - claim: third-stream-lint-triage-still-running-not-yet-reported
    state: PROGRESS
    commit: DERIVE-AT-COMMIT
    check: "The third spawned stream (E501/B904/F841/C901/A002/E402/S101/S110/F401/B007/E731
      per-cluster lint triage, plus re-confirming N999/N803 as already-routed structural facts
      rather than re-litigating them) has not reported as of this filing. This rev does not
      claim its results -- only that it is the one remaining reason this chain is not yet back
      at a resting status."
    gate: "no gate -- a PROGRESS-state ledger entry describes work not yet verifiable, by design"
restaufwand: 1
  # Down from 3 named in this rev's own predecessor draft: two of three streams are now
  # verified and accounted for above; one lint-triage stream remains genuinely open.
genre: sow
---

# SOW — repo-hygiene chain head corrected, and two of three in-flight streams verified (rev 42, n:43)

**Filed by:** MASTER (quackverse), on operator correction, in-chat: *"right now you have
repo-hygiene stream as shipped but you have 3 claude subagents running."* This rev was drafted
BEFORE any of the three streams had reported (naming only that they existed); by the time it was
ready to file, two had already landed — one as a clean, correct escalation with zero code changed,
one as a verified fix Master reproduced independently. The draft is rewritten here to reflect that,
rather than filed stale and superseded a turn later — the same discipline this session applied to
SOW-40 not restating already-true content, applied in the other direction: don't file something
already known to be out of date.

## What was wrong, and what's since been verified
SOW-40 correctly carried `SHIPPED` for its own scope; the chain head went stale the moment three
more streams were spawned against it without an updated status. That much is unchanged from the
finding as originally caught. **What's new:** two of those three streams have since reported, and
Master verified both independently rather than relaying their claims —

- **`test_prompt/` (SOW-41, RULING-REQUESTED):** correctly refused to guess at a design call.
  The functions the test imports don't exist under any current name — they were deleted in a
  module redesign eight months ago, not moved. Escalated a real two-path fork (rewrite vs.
  retire) rather than picking one silently.
- **`test_lifecycle.py` (SOW-42, SHIPPED):** root-caused via git history by commit DATE (catching
  a trap `git log`'s traversal order would have hidden — the test predates the module it claims
  to test by eight months). Fixed directly, no ruling needed, since this was a stale reference
  not a behavioral regression. **Master reproduced the 8-passed result independently** before
  trusting it, and separately discovered this stream's own SOW filing — though complete, correct,
  and self-described as pushed — never actually reached `org`'s `main`. The WORK (the code fix,
  on its own branch in `quackverse`) is real and durable. The RECORD of it almost wasn't, caught
  only because Master checks `git ls-tree` on the actual remote rather than trusting a stream's
  closing sentence. This rev's own act of committing that orphaned file is itself the fix for
  that specific gap.

## What's still open
One stream (lint triage: E501, B904, F841, C901, and related codes) has not yet reported. This
chain stays `PROGRESS`, not a resting status, until it does and Master verifies it the same way.

## Self-lint
Run before filing: result recorded below this line once run.

-- MASTER (quackverse), 2026-08-15
