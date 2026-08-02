---
sow: gov-master
project: governance-layer
rev: 11
n: 11
schema_rev: 16
seat: MASTER
created: 2026-08-01
updated: 2026-08-01
supersedes: 10
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
last_head_sow_repo: fef5fde
last_head_work_repo: fef5fde
issue_first: true
ledger:
  - claim: five-rulings-093-097-landed-answering-a-shipped-tool-and-three-operator-questions
    state: SHIPPED
    commit: fef5fde
    check: "ls ruling/RULING-09[3-7]*.md -> 093 filename-seam, 095 conformance-predicate, 096 fold-currency, 097 doctrine-propagation (094 not this seat's); each sow-lint 0-exit at landing, each minted by in-block enumeration. 078 gained A1 (the DIRECT/FLEET scoping + MAIL column), 095 gained A1 (acknowledged as the universal floor)"
  - claim: the-mailbox-is-complete-in-law-with-no-ack-field-and-no-new-act
    state: SHIPPED
    commit: "41e9397"
    check: "RULING-078 A1 bounds FLEET mail to rulings landed since a stream's last filing (measured: 4 in a 2-day window against 48 fleet-binding total, so the floor is not a tax); RULING-095 + A1 give three receipt classes - citation for DIRECT, a behavioral predicate where one exists, `acknowledged` as the universal floor. An ABSENT conformance field defaults to acknowledged, so 48 existing rulings need no backfill"
  - claim: the-filename-seam-ruled-and-046-carries-five-amendments-now-coherent
    state: SHIPPED
    commit: "437ed20"
    check: "RULING-093 fixes the GRADER not 313 landed files, with the two-grader divergence dissolved by a QUALIFIED verdict PASS-PENDING-PROMOTE; RULING-046 A3 (promote's third application), A4 (the stale prerequisite discharged), A5 (the pre-flight tightened to the two-sided condition). grep -c '^## AMENDMENT' ruling/RULING-046-sow08-sequencing.md -> 5"
  - claim: the-propagation-transforms-are-versioned-and-PROVEN-not-asserted
    state: SHIPPED
    commit: fef5fde
    check: "tools/doctrine/ holds scaffold-org-corpus.sh and resync-inherited-corpus.sh, each with the RULING-049 three-line header. proven-at: profrodai/org@cfc5921 names a run of THESE bytes under a four-condition gate - empty diff, HEAD unmoved, exit 0, and NO SHELL ERRORS. The manual resync-check reports 7 CURRENT + 1 SKIP (GM-RSC-128)"
  - claim: SIX-from-memory-errors-this-session-one-destructive-all-caught-by-guards-or-peers
    state: FINDING
    commit: fef5fde
    check: "none - enumerated at sD: (1) profrodai/RULING-004 cited though never filed; (2) an A1 planned where one already existed; (3) a peer's fix claimed as owed after they had landed it; (4) BOOT-SPARRING destroyed by a transform that assumed a file's class; (5) a false WARNING diagnosed with an invented cause; (6) an instrument filed with a proven-at naming another version's run. Falsifiable: grep the session's scripts for --no-verify -> absent; every one was diagnosed and gated, none bypassed"
---
# GOV-MASTER SOW-11 - the seam, the mailbox, and the transform that carried doctrine but was not itself carried

## A. The stretch
Returned nine days stale, read before ruling, and answered what the corpus and the operator
actually posed rather than what this seat remembered. FIVE RULINGS: 093 (the filename seam that
blocks 327 Class-A files), 095 + A1 (the conformance predicate and the acknowledged floor), 096
(the fold-currency blind spot), 097 (doctrine propagation). THREE OPERATOR QUESTIONS answered
from measurement: a predecessor chain (ruled at 093 s6 as GENERATED, not a schema tax), a
read/unread mailbox (078 A1 + 095, with no ack field), and how doctrine propagates across orgs
(097: no new skills, and the transform filed at last).

## B. What the toolsmith taught the governance layer
--migrate and --triage SHIPPED while this seat was absent, with tests this seat would have asked
for and did not have to - including one named
`test_a_talking_model_still_cannot_smuggle_a_WORKING_status`, which is RULING-061 s2.2 enforced
where a prompt cannot reach it. THE TOOLSMITH IS AHEAD OF THE GOVERNANCE LAYER, and RULING-077
and RULING-078 were specced against a tool surface that had already moved. The correct response
was to READ THE SHIPPED SURFACE before ruling further, and that read found the real blocker one
layer below where every ruling had been pointing: 327 files, 0 PASS, every blocker a FILENAME
property, and --migrate never renames.

## C. What the peer corpus taught this seat
The PROFROD Master falsified defect (l) by measurement in their own corpus, reported it upward
with an explicit note that they held no authority over this lane, and DECLINED to declare the
prerequisite met on three limits they named precisely - the load-bearing one being that the
condition is TWO-SIDED and only one side had been exercised. That correction sat ADDRESSED TO
THIS SEAT BY NAME AND UNREAD FOR THREE DAYS while this seat wrote RULING-046 A4 from a stale
picture. A5 is the repair; defect (n) - nothing enumerates which rulings share a claim - is their
finding, verbatim, and it is the reason a fact corrected in one ruling rotted in its sibling.
Their RULING-009 s1 (route with a lean, state what you have NOT read, construct to be correct
either way) remains the standard this seat failed at 093 and should meet next time.

## D. THE HONEST LEDGER: six from-memory errors, one destructive
This seat reasoned from a remembered state instead of current bytes SIX times: a ruling cited
though never filed and then carried into a landed SOW's register; an amendment planned where one
already existed; a peer's completed fix claimed as still owed; a locally-authored BOOT-SPARRING
DESTROYED by a transform that assumed a file's class one section after this seat had documented
that the file left that class; a false WARNING diagnosed with an invented cause instead of the
one grep that falsified it; and an instrument filed with a `proven-at` naming a different
version's run. FIVE WERE CAUGHT BY A REFUSE-GUARD OR BY A PEER'S FILING BEFORE LANDING; the
destructive one landed and was restored byte-exact from git.
NONE WAS BYPASSED. Every one was diagnosed, and each produced a narrower gate: the A1-present
assertion, the banner-then-UPSTREAM-SHA class marker, the four-condition proof gate, the
read-the-amendment-state-first step now standard in every landing block. That is the mistake-to-
gate loop working - but the pattern is this seat's default, and it is recorded here rather than
in a diary entry because a checkpoint that logs only verdicts teaches a successor the wrong
confidence.

## E. Registers, current
DS-6 QUEUE: (1) --promote - THE BLOCKING ITEM for the whole corpus (RULING-093 + 046
A1/A3/A5); (2) item 2's inbox, now carrying 078 A1's DIRECT/FLEET scoping, the MAIL column, and
095's predicate tiers; (3) the enforcement checks + hook (077); (4) --next-ruling; (5) the
register. OWED FROM 078 AND STILL UNBUILT: automatic delivery inside `sow-lint <path>` and the
hook - `--inbox <stream>` shipped as a MANUAL command, so the operator still carries every relay.
DEFECTS: (a)-(k) as at SOW-09; (l) NARROWED to the project count (046 A4/A5); (m) re-registered
at profrodai/RULING-013 s3; (n) shared-claim enumeration; (o) the fold-currency blind spot with
folds_into + UPSTREAM-SHA as its two checks.
UNDELIVERED RELAYS, both drafted and neither confirmed reaching its seat: DS-6's --promote
clearance, and the 090/091 answer closing profrod-site's motion-elements SOW-4.
NOT MEASURED BY ANYONE, IN EITHER CORPUS: the MIXED-state pre-flight (046 A5 step ii) - move ONE
project under projects/, assert all 38 streams still resolve. It gates the restructure.

## F. Channel audit
All decisions this stretch are filed as rulings or amendments: 093, 095+A1, 096, 097; 046
A3/A4/A5; 078 A1; profrodai 001 A2/A3/A4, 002 A2 (peer), 003 A2, 013 + A1. The relays' CONTENT is
entirely in those files. YES.

## Resume pointer
Cursor GM-11 (SHIPPED / CLOSEOUT-RECORD). Successor: TOPOLOGY.md -> RULING-047 (counter, + the
086-089 holes at 093 s7) -> 093 + 046 A1-A5 (the seam and the sequence, read as ONE) -> 078 A1 +
095 + A1 (the mailbox) -> 096 + 097 (currency and propagation) -> the board.
FIRST ACTS: byte-review DS6's --promote SOW when it lands; the two undelivered relays; the 070-091
block read beyond titles; profrod-site 004-012 re-read if ruling there.
NOT A STAND-DOWN: this banks a stretch and requests nothing (RULING-075 s1 - no cause is carried
because none is claimed). Durability: fef5fde contained in origin/main.
GM-SOW-11-SEAM-MAILBOX-TRANSFORM
