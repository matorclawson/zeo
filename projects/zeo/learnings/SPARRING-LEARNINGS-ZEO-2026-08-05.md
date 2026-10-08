# SPARRING LEARNINGS — ZEO LANE, SESSION 2026-08-04/05

**Created:** 2026-08-05 · **Last-updated:** 2026-08-05 · **Status:** ACTIVE
**Genre:** learnings (teaches, binds nothing) · **Authority:** sparring · **Scope:** zeo
lane first; entries 1-3 are org-relevant and offered upstream for the next fold round.
Counts, not feelings. Every entry names its ground in the session's block ids or commits.

**1. The pathspec commit form survived live fire twice in one session — REINFORCE
as-is, no new prose owed.** At SP-ZEO-20 and SP-ZEO-21, a foreign staged file (another
seat's SOW, A-staged in this worktree) sat in the index; both commits shipped exactly
one file. This is the c591b46 class, defended by the fix that incident bought. Count:
2/2 defenses. Separately, the whole-index sweep class itself reached two confirmed
instances in adjacent commits (c591b46 carried foreign renames; e47fa3c carried the
directive) — the DS-6 pre-commit gate the Governance Master directed is the mechanized
answer; prose reminders are not.

**2. The lint gate caught the rule-carrier first — the gate's best possible
validation.** This seat filed its own SOW with schema_rev:17 against a Rev 16 corpus
and a missing project: field; sow-lint FAILED it and the commit hook REFUSED it
(SP-ZEO-19). The same gate then refused a second seat's SOW ([n-stream] filename
mismatch, SP-ZEO-23/24). Two seats, two refusals, zero bad records landed. The
schema_rev error traces to reading the sibling org's boot doc (Rev 17) over this org's
own (Rev 16) — cross-org seats must take canonical Rev from the corpus they FILE INTO,
not the one they booted from.

**3. Memory lost to the live read three more times — the class is universal, not a
git quirk.** (a) This seat asserted the directive's landing commit off --follow alone;
only the Governance Master's content-addressed --find-object read settled it — when a
path has moved, read by content. (b) This seat predicted a two-commit push set for
sovereignagents; the live enumeration said "Everything up-to-date" (SP-ZEO-27). (c) A
peer SOW's resume pointer claimed a pushed head that a fetch proved absent from origin
(SP-ZEO-22 [4]) — the SOW-13 class, caught by the durability tripwire working exactly
as designed. Teaching: every git-fact is derived by command at the moment of citing,
including facts about one's OWN just-completed acts.

**4. A seat must stand up its lane before filing into it.** This seat filed rulings
into top-level ruling/ for a day before the operator pointed at the missing
projects/zeo/ structure. The precedent (profrod-site) was one ls away the whole time.
Teaching for any seat opening a new program: the FIRST filing act is the lane
(learnings/ ruling/ sow/ + boundary README), copied from the sibling precedent, then
the artifacts. Fixed at 25b5997.

**5. Operator-taught rules this session, now standing on this seat:** (a) every
heredoc carries its block-id echo inside the same paste, directly after EOF — an
unaddressable block cannot be referenced when something goes wrong; (b) the do-vs-teach
boundary for zeo (org/ holds what tells someone what to DO; the content repo holds
what teaches) — written into projects/zeo/README.md so it outlives this transcript.

**6. The label-grep beat the label-shrug.** "D19" was unplaceable by both the operator
and this seat from memory; one grep showed it as the corpus's most-cited gate, already
half-cleared by RULING-017, with one owed condition this seat could newly discharge
(network access). Teaching: an unrecognized inherited label gets ONE grep before it is
discarded — the cost is a block, and the payoff this session was the namespace sweep,
the term's clearance completing, and the course keeping its name.

**7. Session integers, for the ledger the course will teach from:** artifacts filed
and durable: 6 (relay+closure, sweep record, session SOW, three-axes response+addendum,
Controlling charter, lane README) across 3 repos, ~14 commits, all pathspec-scoped,
all sha-gated where dropped, 0 bad records landed, 2 lint refusals honored, 1 deep
research run, 28 addressable blocks. Operator hand-relay remains the transport for
every one — the per-block operator cost is the number the org's own thesis says to
drive down, and this session is usable as its own receipt.

— Sparring (zeo lane) · 2026-08-05
