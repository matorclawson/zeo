---
sow: gov-master
project: governance-layer
rev: 9
n: 9
schema_rev: 16
seat: MASTER
created: 2026-07-23
updated: 2026-07-23
supersedes: 8
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 92d78a9
last_head_work_repo: 92d78a9
issue_first: true
ledger:
  - claim: four-management-rulings-landed-composing-into-one-loop
    state: SHIPPED
    commit: 92d78a9
    check: "ruling/RULING-075 (stand-down discipline), -076 (state-location law), -078 (stream inbox) at top-level; governance-layer/ruling/RULING-077 (enforcement spec, stream-scope) - each sow-lint 0-exit at landing, each minted by in-block enumeration. Verify: ls ruling/RULING-07*.md governance-layer/ruling/RULING-077*"
  - claim: the-sqlite-question-answered-no-with-the-door-specified
    state: SHIPPED
    commit: "686bb59"
    check: "RULING-076 s2 is the load-bearing objection - a store does not solve session detection, which is declarative under any storage choice; s3 permits a cache under four conditions (rebuildable, deletable, gitignored, git-wins); s4 specifies the JSONL form IF a git-underivable fact ever arises; s6 names the one question that reopens it. Verifiable by reading 076 to EOF"
  - claim: the-owed-skill-fold-discharged-in-the-same-commit-that-found-it
    state: SHIPPED
    commit: "34a90b7"
    check: "grep -c 'standdown_cause' authoring/sow-authoring-SKILL.md -> present in the frontmatter example AND the before-you-file list, with the enum and the one-cause floor named. RULING-059 s0 required this fold; RULING-075 skipped it; RULING-077 s6 paid it. The rule-owner broke his own rule one ruling later and it was caught in-session, not in a month"
  - claim: three-gate-false-positives-this-stretch-each-diagnosed-not-bypassed
    state: FINDING
    commit: 92d78a9
    check: "none - (1) the 041 allowlist (a ruling overlapping its own restatement target), (2) the cross-corpus ghost-WARN (profrodai/RULING-004 s3, defect (m)), (3) the acked_by term-keyed disposition hit on RULING-021 (fixed by keying the DISPOSITION not the domain vocabulary, gm-inbox-land-v2). NONE was bypassed with --no-verify; each was diagnosed and the gate narrowed. Falsifiable: grep the session's scripts for --no-verify -> absent"
---
# GOV-MASTER SOW-09 - the management layer, built from bytes the corpus already had

## A. The stretch
The operator named a real pathology - streams and Masters stand down too readily, and
each successor costs re-orientation nobody pays for - and proposed a mechanism (a sqlite
store for sessions and counters). The stretch answered both halves separately, which is
the part worth recording: THE PATHOLOGY WAS REAL AND THE PROPOSED MECHANISM WAS THE
EXPENSIVE ONE. Four rulings landed: 075 (a stand-down is a request carrying a cause,
with a tool-computed floor on the one cause whose truth is unobservable), 076 (no
maintained state outside git; the store rejected on the ground that it does not solve
session detection at all), 077 (the enforcement checks specced exactly enough to build,
placed at queue position 3 WITHOUT displacing --migrate), 078 (the stream inbox - law
reaches streams in output they already generate, removing the operator from relaying
content).

## B. What these four actually compose into
A loop the org has been missing since it had more than one stream: LAW REACHES ITS
STREAM without a human carrying it (078), DEPARTURE COSTS A JUSTIFICATION with evidence
the Claude cannot self-report (075), ENFORCEMENT FIRES AT THE WRITE rather than in a
report nobody reads (077 via the hook), and THE SUCCESSOR'S PRICE BECOMES A NUMBER for
the first time (075 s4's resume_cost). All of it rides ONE existing computation
(cli.py _inbox) and ONE existing gate (the pre-commit hook, armed since RULING-029).
No new storage, no new genre, no new artifact anyone must remember to update.

## C. The two refusals, both deliberate
1. NO THRESHOLD WAS SET. 075 s5 ships the MEASUREMENT (--handoffs: stand-downs by cause,
   delta at each, resume_cost where recorded) before any number is tuned. The corpus does
   not know its own handoff rate; a number invented from irritation would teach padding
   and would be the remembered-rule class this corpus keeps paying for.
2. NO QUEUE REORDER. 077 s4 keeps the enforcement checks at position 3 behind --migrate
   even though they are the cheapest item - reordering a landed queue because a later
   item is easier is the substrate reflex choosing the comfortable task. The stated
   exception (build them while --migrate is blocked) needs no round-trip.

## D. The seat's own conduct, since 075 s0 named it
RULING-075 s0 records this seat as the in-record instance of the pathology - three
fresh-session recommendations in one night, each followed by more landed rulings. Since
that filing this seat has recommended no further stand-down and filed four rulings, one
skill fold, three charter amendments, and this record. Stated not as absolution but
because a ruling about premature departure is only credible if its author's subsequent
behaviour is in the record beside it.

## E. Registers, current
DEFECTS: (a)-(k) as at SOW-07, plus (l) sow-lint blind to projects/ depth - HARD
PREREQUISITE on RULING-046 A2's restructure, measured on the profrodai corpus - and (m)
the cross-corpus citation false ghost (profrodai/RULING-004 s3). DS-6 QUEUE: (1)
--migrate; (2) --triage + board-echo + the stream inbox (A3); (3) the enforcement checks
+ hook wiring (A2); (4) --next-ruling; (5) the register.
OWED TO THIS SEAT: DS6-SOW-02 (the --migrate build); llmals-hud's four unread rows;
repo-hygiene's three routed to quackverse; the profrodai repo list and its baseline spawn.
OWED BY THIS SEAT: nothing outstanding at this filing.

## F. Channel audit
All decisions this stretch are filed as rulings: 075, 076, 077, 078, plus the charter
amendments A2/A3 and the skill fold. YES.

## Resume pointer
Cursor GM-09 (SHIPPED / CLOSEOUT-RECORD). Successor: TOPOLOGY.md -> RULING-047 (counter)
-> 055 (the sequence) -> 075/076/077/078 (the management layer, read as one) -> the board
with defects (b)(c)(j)(k)(l)(m) in hand. NOT A STAND-DOWN: this record banks a stretch,
it does not request relief - the seat continues. Durability: 92d78a9 contained in
origin/main.
GM-SOW-09-MANAGEMENT-MECHANISMS
