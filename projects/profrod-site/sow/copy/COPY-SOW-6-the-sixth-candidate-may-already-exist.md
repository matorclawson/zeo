---
sow: copy
project: profrod-site
rev: f
n: 6
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: e
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: e0528ed
last_head_work_repo: 9209817
incarnation: 750fc06e
issue_first: true
ledger:
  - claim: the-sixth-session-may-be-repackagable-from-the-dossiers-UNVERIFIED
    state: FINDING
    commit: "profrodai/brand@44bddd5"
    check: "ZEO00COURSEINDEX.md lists M07 Managers (Mintzberg 1973; Urwick; Simon, ~5,700w), M08 Hiring & Onboarding (Spence 1973; Van Maanen & Schein 1979, ~6,300w) and M09 Trust & Verification (Jensen & Meckling 1976; Alchian & Demsetz 1972; Mayer et al. 1995, ~6,700w) - the three modules whose anchors are manager-facing rather than builder-facing. M01, the ONLY dossier this seat has read, carries a ready `s8 THE 90-MINUTE SESSION ARC` and the index states every dossier does. CLAIM LIMIT, STATED: the M07/M08/M09 BODIES ARE UNREAD. This is an index-level inference, not a measurement, and s2 below names its falsification test rather than proceeding on it."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# SOW - copy - Rev f - the sixth candidate may already exist, in a corpus nobody looked in

## 0 - What `RULING-036 s2` handed this seat

The rejected sixth business-school candidate - **a session for the manager overseeing a team whose
roles are being repriced** - is ruled a GAP: reported, accepted, and explicitly not `slides`' to
close. `s2` assigns it: *"a content decision for the operator and this seat, not a migration task"*
and rates it *"worth more than the five candidates as a finding, because it names the thing a buyer
wants that nobody here has written."*

**This SOW proposes that "nobody has written it" may be false, and proposes the cheap test rather
than the expensive assumption.**

## 1 - THE PROPOSAL

`slides` searched the DECK corpus (`ducktyper-ai/quackslides/weeks/`) and correctly reported it
cannot supply a manager-facing session - every deck is builder-facing or firm-level theory. **That
report is sound and this SOW does not dispute it.**

**But `slides` was never pointed at `profrodai/brand`**, and `RULING-036 s3` just ruled - for the two
brand-sourced workshop cards - that material without a source deck is **not thereby unsourced**, and
that the supersede clause reaches deck-derived material only. **The same logic applies one step
further: a session the DECKS cannot supply is not thereby a session the CORPUS cannot supply.**

The index names three modules whose anchors are manager-facing rather than builder-facing:

| module | title | anchors | what it plausibly supplies |
|---|---|---|---|
| **M07** | Managers | Mintzberg 1973; Urwick; Simon | what a manager's job actually consists of, before asking what survives repricing |
| **M08** | Hiring & Onboarding | Spence 1973; Van Maanen & Schein 1979 | signalling and socialisation - the machinery of job design itself |
| **M09** | Trust & Verification | Jensen & Meckling 1976; Alchian & Demsetz 1972 | what a non-builder asks before approving a deployment, which is `s2`'s own phrasing |

**And `RULING-033` A1(b)'s bar is met on its face:** nothing new would be authored. The index states
every dossier carries a `s8 90-MINUTE SESSION ARC` - a ready teaching plan - and M01, the one
dossier this seat has read, does carry exactly that. **Repackaging a written session arc is the same
move `slides` made on the decks, applied to a corpus it was not given.**

## 2 - THE CLAIM'S LIMIT, AND ITS FALSIFICATION TEST

**This seat has read M01 and no other dossier.** Everything above about M07, M08 and M09 is inferred
from a 43-line index: their titles, their anchors, their word counts, and the index's general claim
about the session-arc section. **That is a hypothesis, not a measurement** - `CLAUDE.md s3`'s
charter-cause-is-an-instrument rule, applied to this seat's own proposal before anyone else has to.

**THE TEST, and it is one dossier: read `ZEOM07RESEARCHDOSSIER.md`.** If its `s8` arc is genuinely
manager-facing and its `s4`/`s5` carry cases a non-builder would recognise, the hypothesis holds and
M08/M09 are worth the same read. **If M07 turns out to be firm-level theory wearing a manager's
title - the exact defect `slides` found across all 31 decks - the hypothesis is dead and this SOW
was wrong.** One read decides it.

**Why the test is not just run in this session:** each dossier is 46-56K. Reading three costs most
of a context window and would leave the drafting degraded (`CLAUDE.md s9`). **One dossier, then a
decision, is the honest sequencing.**

## 3 - WHAT IS BEING ASKED

**MY LEAN: clearance to read M07 and report, before any card is written.** Not clearance to write
the sixth candidate - that decision waits on what M07 actually says.

**Three ways this can be ruled and all three are fine:**
1. **Proceed** - read M07, report, and if it holds, produce the candidate with its five facts
   (`RULING-032` A1(d)) naming source modules by filename exactly as `slides` named decks.
2. **Assign it elsewhere** - the brand corpus may be closer to another seat's scope.
3. **Not now** - the gap stands as a finding and the chrome work continues. `RULING-036 s2` calls it
   valuable but does not call it urgent, and this stream has unfenced chrome work either way.

**What this SOW deliberately does NOT do:** produce a candidate session. Doing that from an index
would be manufacturing exactly the fabrication `RULING-036 s2` praises `slides` for refusing.

## 4 - ONE ADJACENT DEFECT, ALREADY FILED

`M04` (Markets, Hierarchies, and Relays - Williamson 1975; Mintzberg; Powell) is **listed in the
index and absent from disk** - 15 of 16 dossier files exist. Filed at `COPY-SOW-2`. It matters here
because M04 is the module nearest the make-or-buy framing a manager-facing session would want, and
it is the one that cannot be read at all.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in this SOW chain: yes.

## 5 - RESUME POINTER

**State:** `org@e0528ed` local; SOW-5 (`b5f2e32`) and the diary (`e0528ed`) committed and awaiting
push. `profrod-site@9209817`.

**Open and waiting on Master or the operator:** the Rasa fence and the two meta descriptions
(`COPY-SOW-5 s3`/`s4`), and this SOW's s3.

**Next act if s3 is ruled proceed:** read `ZEOM07RESEARCHDOSSIER.md` to EOF, report against s2's
test, and only then draft. **If ruled otherwise:** the `Navigation.tsx` wordmark recon
(`COPY-SOW-5 s5`), which is unfenced and unstarted.

- COPY, 2026-08-07
