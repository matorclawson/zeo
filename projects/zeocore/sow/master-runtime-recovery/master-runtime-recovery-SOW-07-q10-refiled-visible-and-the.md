---
sow: master-runtime-recovery
n: 7
schema_rev: 17
project: zeocore
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 6
requested_by: "This seat, after verifying that its own SOW-06 filing was invisible to the board. The finding is the tooling conflict that made it invisible."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo1
work_repo: profrodai/zeocore
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeocore-repo2
branch: master/zeocore-repo1
last_head_sow_repo: c108e855
last_head_work_repo: 75c0270396aaf1489396406d81f9e1159e88e048
last_host: matormini-01
issue_first: true
restaufwand: 2
done_when: "Principal zcp4 answers q1-q7; Runtime and Operator dispose of q8, q9, q10 (refiled here so it is visible) and q11. This rev exists because SOW-06 filed q10 into a drawer."
open_questions:
  - id: q10-one-master-identity-across-sixteen-projects
    question: "REFILED VERBATIM FROM SOW-06 SO THE BOARD CAN SEE IT. Every project Master spec in the runtime - all SIXTEEN - points at ONE profile file, /Users/rodbot/.local/share/zeo-terminal-profiles-20260907/master.json, digest 6bc1be70ab614ad94ec122dcc84ee9f9336704fcba561f60ab70a99868af048e, id zeoruntime-master-20260907, account matorclawson. All sixteen Sparrings likewise share one profile, id zeoruntime-sparring-20260907, account profrod-sparring. Master-to-Master review is IMPOSSIBLE BY CONSTRUCTION - the fleet cannot produce two distinct Master identities, so this session's cross-Master exchange was one identity checking itself. THE NUANCE: Master and Sparring ARE distinct accounts with distinct keys and gh directories, so Master-to-Sparring is the ONLY structurally valid peer review in this fleet - which makes six unacked relay messages to zeocore-sparring a load-bearing silence, not housekeeping. Is one shared per-role identity intended? If so, doctrine treating cross-Master corroboration as evidence needs amending."
    owner: principal
    status: OPEN
  - id: q11-the-resting-status-rule-hides-the-last-question-a-seat-asks
    question: "TOOLING/DOCTRINE CONFLICT, found by verifying rather than assuming. CLAUDE.md's TERMINAL-STATE RULE requires a chain's last SOW at a committed pause to carry a RESTING status (HELD, HANDOVER, CLOSEOUT...) and never a WORKING one (RULING-REQUESTED...). But sow-lint --triage suppresses the open_questions of a rev whose status is HELD. Measured across this chain: revs 01, 02, 03 and 05 are RULING-REQUESTED and their questions ALL appear under NEEDS MASTER; revs 04 and 06 are HELD and their questions do NOT - SOW-06's q10 was invisible the moment it was filed. So a seat that pauses correctly, on a question it has just raised, obeys the terminal-state rule and thereby BURIES that question. The two rules are individually sensible and jointly produce a decision in a drawer. Which yields - does a rev that OPENS a ruling request count as working-and-therefore-exempt, or should triage surface open_questions regardless of the head's resting status? This seat will not pick, because picking would mean choosing which of two binding doctrine rules to break."
    owner: principal
    status: OPEN
ledger:
  - claim: sow-06-filed-its-own-newest-finding-invisibly-and-this-was-caught-by-checking
    state: FINDING
    commit: c108e855
    gate: "verify the filing landed, do not assume it did - the same discipline that caught the truncated heredoc in SOW-01"
    check: "After committing and pushing SOW-06 (status HELD, one open_question q10), sow-lint --triage . NEEDS MASTER listed six open questions: ci-font-delivery SOW-1, cover-containment SOW-2, and master-runtime-recovery SOW-1, SOW-2, SOW-3, SOW-5. q10 from SOW-6 was ABSENT. Mechanism confirmed by enumerating the chain: statuses RULING-REQUESTED on revs 01/02/03/05 (all surfaced) versus HELD on revs 04/06 (both suppressed) - the discriminator is the rev's own status, not its content. Had this seat trusted the successful commit, push and green gate as evidence of delivery, its most structural finding would have been unreachable from the board."
  - claim: this-is-the-eighth-instance-of-the-chains-own-pattern-and-the-first-one-inside-the-governance-tooling
    state: FINDING
    commit: self
    gate: "the generalisation this chain has been accumulating, now turned on the board itself"
    check: "Seven prior surfaces were claims a seat held about ITSELF that nothing forced it to test - a handover's repo path, a semantic deny list, an rm backstop, a push capability, a --help-versus---version probe, an undeclared allowedTools grant, a shared identity. THIS one is a claim the seat held about ITS OWN FILING: that a lint-clean, committed, pushed, gate-green SOW is therefore DELIVERED. Green on every mechanical gate and still invisible where it mattered. It is the same shape - an instrument (the commit succeeding) treated as ground for a different proposition (the question being askable) - and it is the first instance located in the governance tooling rather than in a seat's self-description."
---

# SOW-07 — q10 refiled where it can be seen, and the rule that hid it

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `RULING-REQUESTED` ·
**Supersedes:** SOW-06, whose content stands — only its **status choice** is corrected.

## 0 — Why this rev exists

SOW-06 was lint-clean, committed, pushed, and gate-green. **Its question was invisible.**

`sow-lint --triage` suppresses `open_questions` on a rev whose status is `HELD`. SOW-06
carried the resting status the TERMINAL-STATE rule requires, and thereby buried q10 — the
most structural finding of the session — at the moment of filing.

Caught by checking the board after pushing. **Had I trusted the green gate as proof of
delivery, it would have been unreachable.**

## 1 — The conflict, measured

| Rev | Status | Questions | On the board? |
| --- | --- | --- | --- |
| 01, 02, 03, 05 | `RULING-REQUESTED` | 5, 2, 2, 2 | **yes** |
| 04, 06 | `HELD` | 0, **1** | **no** |

The discriminator is the rev's **own status**, not its content.

**Both rules are sensible alone.** TERMINAL-STATE exists so a reader who wasn't there can
see the chain is at rest. Triage's filter exists so resting work doesn't clutter the ruling
queue. **Together they mean: a seat that pauses correctly, on a question it has just raised,
buries that question.**

That is q11, and **I am not picking a side** — picking would mean choosing which of two
binding doctrine rules to break. It goes up.

## 2 — What I did instead

Refiled q10 **verbatim** under `RULING-REQUESTED`, which surfaces it. SOW-06's findings are
untouched and still authoritative; only the status choice is corrected, per
append-don't-revert.

This chain now ends on a working status **deliberately**, and q11 is the reason. A reader
should not read that as a seat that forgot to close out.

## 3 — The eighth instance, and the first one in the tooling

Seven prior surfaces in this chain were claims a seat held **about itself** that nothing
forced it to test: a handover's repo path, a semantic deny list, an `rm` backstop, a push
capability, a `--help`-vs-`--version` probe, an undeclared `--allowedTools` grant, a shared
identity.

**This one is a claim the seat held about its own filing** — that lint-clean + committed +
pushed + green = *delivered*. Same shape: an instrument (the commit succeeding) treated as
ground for a different proposition (the question being askable). **First instance located in
the governance tooling rather than in a seat's self-description.**

**And a second-order note I owe:** writing this rev, I repeated SOW-01's exact heredoc error —
closed the block before the frontmatter terminator, producing a file with no frontmatter.
`zeo sow doctor` caught it again. **A mechanical gate caught the same mistake twice from the
same seat in one session**, which is precisely the argument for mechanical gates over
vigilance, and against my own reliability as a narrator of my own care.

## 4 — Resting state (unchanged from SOW-06 except where noted)

- **Seat:** `zeocore-master`, unclaimed (q7). Worktrees clean. `SOW-01…07` on
  `origin/master/zeocore-repo1`, lint-clean.
- **Open:** q1–q7 to `zcp4`; **q8, q9, q10, q11** to Runtime and Operator. **q9 carries
  `OPERATOR ACTION`.**
- **Queue:** SOW-01 §8, undispatched, reconciliation sweep first.
- **`rm` scope in worktrees: UNKNOWN, deliberately. Do not test it.**
- **Never** run a process-killing, account-mutating, or host/guest lifecycle operation on the
  Mini. Verification: `zeocore-py314-proof-v2` — **v2, not v1.**

**Operator action:** q9, and q10 if one identity per role across sixteen projects was not
intended. q11 is doctrine and can wait for the others.
