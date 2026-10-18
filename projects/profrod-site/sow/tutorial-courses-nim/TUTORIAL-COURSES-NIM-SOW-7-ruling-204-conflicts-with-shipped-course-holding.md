---
sow: tutorial-courses-nim
project: profrod-site
rev: a
n: 7
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 6
status: RULING-REQUESTED
lifecycle: ESCALATION
binds: [tutorial-courses-nim]
requested_by: "spawn message, this session, citing RULING-204 as this rev's binding charter"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 03fa5007a859f1d9eb6494c45b40bef036773613
last_head_work_repo: e272652f0530eb6626b104aeb5948c1a993abd06
issue_first: true
restaufwand: 3
done_when: "Master/operator reconciles RULING-204 against RULING-067+Amendment-A1 explicitly — either (a) RULING-204 is withdrawn/corrected/re-filed with full awareness of Amendment A1 and the already-shipped course, and this stream is told to stand down, or (b) a new ruling explicitly re-affirms the cut over the amendment, weighing the destruction of already-shipped, operator-approved, lint-clean, render-checked content, and directs this stream to execute the renumber-and-cut. Until one of those lands, this stream takes no destructive action against the live course."
ledger:
  - claim: spawn-premise-checked-against-live-chain-found-six-revs-stale
    state: FINDING
    commit: "n/a — a verification act, no repo write"
    check: "This session's spawn message described the chain as ending at SOW-1 (RULING-REQUESTED, unanswered) with only lessons 02/03 drafted. sow-lint --locate and --inbox, run first per standing doctrine, show the actual chain has 6 revs: SOW-1 (map proposal) -> SOW-2 (lessons 02/03 drafted) -> SOW-3 (RULING-067 acknowledged: 5 lessons, 01 folded, 05-06 HELD; lesson-04 currency recon) -> SOW-4 (course at ceiling, HELD pending receipt) -> SOW-5 (a claimed 'RULING-067 Amendment A1' could not be found on disk at that time; correctly held, escalated) -> SOW-6 (CLOSEOUT: Amendment A1 verified on disk this time, hold lifted at the operator's own direct in-session instruction, lessons 05-06 drafted and shipped, course complete at 5 lessons: 02-06). The spawn message's premise (SOW-1 is latest, needs renumbering work) does not match disk. Per this stream's own standing rule and CLAUDE.md s3 ('the repo wins, unread is UNKNOWN'), proceeded from disk state, not the spawn message's stale description."
    gate: "sow-lint --locate tutorial-courses-nim + sow-lint --inbox tutorial-courses-nim, run first this session per standing boot order; direct Read of all 6 prior SOW revs in full"
  - claim: ruling-204-conflicts-directly-with-ruling-067-amendment-a1-verified-by-timestamp-and-bytes
    state: FINDING
    commit: "n/a — a conflict finding, no repo write"
    check: "Read RULING-067 (including Amendment A1) and RULING-204 in full, this session, off live disk. RULING-067's Amendment A1 (landed commit d692d6f, 2026-08-20 10:01:40) records the operator's own direct in-session instruction lifting the hold on lessons 05-06 ('I want all courses finished' / 'yes, ship them now, fact-only, honestly flagged' — branch 3 of the original ruling's own s(B)). SOW-6 executed this, shipping lessons 05-06 and closing the stream at CLOSEOUT with a verified 5-lesson course. RULING-204 (landed commit 03fa500, 2026-08-20 16:54:04 -- six hours fifty-two minutes LATER) rules the opposite outcome for the SAME fork: lessons 05-06 CUT entirely, course scoped to 3 rewritten lessons plus a folded intro. RULING-204's own bytes never mention RULING-067, never mention Amendment A1, never mention SOW-3 through SOW-6, and its own s0 ('why this sat open') and s4 ('does not touch lessons 02/03 as already drafted') read as though SOW-1/SOW-2 were still the current state of the stream -- a premise six revisions and one operator-directed amendment out of date. grep -rl 'RULING-204' across the org corpus returns only RULING-204's own file and .claude/agents/zeo-master.md; RULING-204 does not appear in RULING-067's own file, and RULING-067/Amendment-A1 does not appear in RULING-204's file, in either direction."
    gate: "direct Read of both rulings' full current bytes, this session; git log --format='%H %ad %s' --date=iso on both ruling files confirming landing order; grep -rl 'RULING-204' and cross-grep for '067'/'Amendment' inside RULING-204's own text (empty)"
  - claim: masters-own-boot-doc-independently-corroborates-ruling-204-is-a-known-ghost-filing
    state: FINDING
    commit: "n/a — corroborating evidence read, no repo write"
    check: "Before concluding this was a stream-level misunderstanding rather than a genuine corpus defect, checked whether Master's own current boot doc had anything on record. org/.claude/agents/zeo-master.md line 26 states, in Master's own standing self-warned failure list: 'BEFORE YOU CITE A FILENAME: ls the directory and READ THE OUTPUT. 18 ghosts measured, five filed by this seat, one AFTER ruling on it (RULING-204).' This independently corroborates, from Master's own doctrine (not this stream's inference alone), that RULING-204 is already a recorded instance of the ghost-citation failure class -- a ruling filed against a stale read of the directory/chain state. This matches exactly what this rev's own conflict-finding shows: RULING-204 was filed without seeing SOW-3 through SOW-6 or Amendment A1."
    check_2: "This is read as corroborating evidence for why this stream holds rather than executes RULING-204, not as this stream unilaterally overturning a Master ruling -- the actual reconciliation (withdraw/correct RULING-204, or explicitly re-affirm it over the amendment with reasoning) is Master's or the operator's act, named in done_when above, not this stream's to perform."
    gate: "direct Read of org/.claude/agents/zeo-master.md line 26, this session"
  - claim: live-course-state-independently-re-verified-this-session-not-trusted-from-sow-6s-own-prose
    state: FINDING
    commit: "n/a — verification only, no repo write this rev"
    check: "Per this stream's own standing discipline (verify by reading bytes/running tools, not by trusting a prior rev's report), re-ran every check fresh rather than citing SOW-6's numbers. content/courses/nvidia-nim-in-production/ on live disk (git status clean, HEAD e272652, well past SOW-6's own landing commit -- the sibling langgraph stream and other work have landed on top since): 7 files -- _course.md, lessons/00 (Week 0, added later per RULING-072, commit a272684), 02, 03, 04, 05, 06. node scripts/content-lint/index.mjs --json run fresh this session on all 7: _course.md ok:true 67/40 (frontmatter pack); lesson 00 ok:true 89/55; lesson 02 ok:true 95/55; lesson 03 ok:true 94/55; lesson 04 ok:true 93/55; lesson 05 ok:true 91/55; lesson 06 ok:true 89/55. Every lesson clears this program's 89 floor (RULING-065 s6). npx astro check --minimumSeverity error: 0 errors across 433 files. make render-check ROUTE=/courses/nvidia-nim-in-production/lesson/02-chat-completion-and-the-openai-compatible-client: HTTP 200, real render confirmed (title tag present, chrome markers present). This is a genuinely live, currently-passing, currently-shipped course as of this session -- not a stale claim from SOW-6."
    gate: "node scripts/content-lint/index.mjs <file> --json for all 7 course files, this session; npx astro check --minimumSeverity error, this session; make render-check ROUTE=..., this session, real dev server started and stopped by the check"
---

# TUTORIAL-COURSES-NIM SOW-7 — RULING-204 conflicts with an already-shipped course; holding, escalating

**Created:** 2026-08-20 · **Status:** `RULING-REQUESTED` · **Supersedes:** SOW-6 (`rev a`).

Cites: `RULING-067-nvidia-nim-course-map-approved-lessons-05-06-held.md` **as amended by Amendment
A1** (the operator's own direct instruction, landed commit `d692d6f`, 10:01:40) ·
`RULING-204-nvidia-nim-course-scoped-to-hosted-api-lesson-1-folded-to-intro.md` (landed commit
`03fa500`, 16:54:04, six hours fifty-two minutes after the amendment, never citing it) ·
`TUTORIAL-COURSES-NIM-SOW-6-lessons-05-06-shipped-course-complete.md` (this rev's immediate
predecessor, `CLOSEOUT`, whose shipped state this rev re-verified rather than trusted) ·
`org/.claude/agents/zeo-master.md` line 26 (Master's own boot doc, independently corroborating
RULING-204 as a recorded ghost-citation instance).

## WHAT THIS SESSION'S SPAWN MESSAGE ASSUMED, AND WHAT DISK ACTUALLY SHOWS

The spawn message for this session described this stream as sitting at SOW-1 (`RULING-REQUESTED`,
unanswered, two open forks), with only lessons 02/03 drafted, and instructed a renumbering-and-cut
job against `RULING-204` as the binding charter for this rev. Per this stream's own first-act
doctrine (`sow-lint --locate` / `--inbox`, run before anything else), the actual chain has moved
six revisions past that point: `RULING-067` already ruled both of SOW-1's forks (5 lessons, 01
folded, 05-06 HELD) at 2026-08-20; `SOW-5` correctly held against an earlier claimed amendment it
could not verify on disk; `SOW-6` later verified `Amendment A1` genuinely on disk, confirmed it
was the operator's own direct in-session instruction lifting the hold, shipped lessons 05-06, and
closed the stream at `CLOSEOUT` with a 5-lesson course. Per `CLAUDE.md` s3 ("the repo wins, unread
is UNKNOWN, never guessed"), this rev proceeded from what disk actually shows, not the spawn
message's description of it.

## THE CONFLICT: TWO ACTIVE-STATUS RULINGS, SAME FORK, OPPOSITE OUTCOMES, NO CROSS-CITATION

`RULING-067`'s `Amendment A1` records the operator's own words ("I want all courses finished" /
"yes, ship them now, fact-only, honestly flagged") lifting the hold on lessons 05-06 — a real,
verified, operator-authored instruction, landed six hours before `RULING-204`. `SOW-6` executed it:
lessons 05-06 exist on disk today, lint-clean at 91/100 and 89/100, both above this program's 89
floor, both carrying the amendment's own required anti-smoothing disclosure.

`RULING-204`, landed later the same day, rules the opposite outcome for the identical fork:
lessons 05-06 cut entirely, not held, not shipped — a 3-lesson course plus a folded intro. Its own
text never mentions `RULING-067`, never mentions `Amendment A1`, and never mentions `SOW-3`
through `SOW-6`. Its own s0 and s4 read as though `SOW-1`/`SOW-2` were still the stream's current
state — language that only makes sense against a directory listing six revisions and one
operator-directed amendment stale.

This is independently corroborated, not just this stream's own inference: `org/.claude/agents/
zeo-master.md` line 26, Master's own current boot doc, names `RULING-204` directly as one of "18
ghosts measured, five filed by this seat, one AFTER ruling on it (`RULING-204`)" — Master's own
standing record that this ruling was filed against a stale read of the corpus.

## WHY THIS STREAM IS HOLDING RATHER THAN EXECUTING RULING-204

Executing `RULING-204` as instructed means deleting `lessons/05-self-hosting-a-nim-container.md`
and `lessons/06-production-deployment-cost-and-gpu-sizing.md` — content that is not a draft or a
proposal but a **shipped, live, render-checked, lint-clean-above-floor artifact**, produced at the
operator's own direct instruction six hours earlier. That is an irreversible, content-destroying
act (`content`, once published and iterated on by a subsequent currency-review commit, is not
cheaply reversible the way a held SOW is — the same reasoning `SOW-5` already applied to a
lesser-stakes version of this exact situation). Per this stream's own standing discipline (`SOW-5`'s
precedent: when a derived instruction disagrees with the instrument built to check it — here, the
live corpus and Master's own ghost-citation record — suspect the instruction, not the instrument,
and ask why before acting), and per doctrine's own three-checkpoint ladder (a design fork this
stream, a Master, and Sparring could not settle between them belongs at the operator, not decided
unilaterally by a stream executing a spawn message) — this is exactly that kind of fork. I am not
choosing between the two rulings myself. I am reporting the conflict, with every fact needed to
resolve it, and holding the destructive half of the instruction.

**What I did not do because of this hold:** did not delete or move `lessons/05-*` or `lessons/06-
*`; did not renumber any file; did not rewrite `_course.md`; did not touch `tmp/tutorials/nvidia-
nim-indepth-tutorial/page.mdx`. No content-destroying or content-renaming action was taken this
rev.

## WHAT THIS REV DID DO: RE-VERIFY THE LIVE STATE FRESH, NOT TRUST SOW-6'S OWN NUMBERS

Per this stream's standing discipline, ran every check live this session rather than citing SOW-6's
prose. Full current state, all files `ok: true`:

| File | Score | Floor | Status |
|---|---|---|---|
| `_course.md` | 67/100 | 40 (frontmatter pack) | `ok: true` |
| `lessons/00-week-0-the-model-name-you-just-copied-is-already-wrong.md` | 89/100 | 55 | `ok: true` |
| `lessons/02-chat-completion-and-the-openai-compatible-client.md` | 95/100 | 55 | `ok: true` |
| `lessons/03-embeddings-and-reranking-for-retrieval.md` | 94/100 | 55 | `ok: true` |
| `lessons/04-multimodal-generation-image-vision-video.md` | 93/100 | 55 | `ok: true` |
| `lessons/05-self-hosting-a-nim-container.md` | 91/100 | 55 | `ok: true` |
| `lessons/06-production-deployment-cost-and-gpu-sizing.md` | 89/100 | 55 | `ok: true` |

`npx astro check --minimumSeverity error`: 0 errors, 433 files. `make render-check
ROUTE=/courses/nvidia-nim-in-production/lesson/02-chat-completion-and-the-openai-compatible-client`:
HTTP 200, real render confirmed, title tag and chrome markers present, dev server started and
stopped cleanly by the check itself.

Also newly visible this rev, not present at SOW-6's own closeout: `lessons/00-week-0-*.md`, a
Week 0 motivator lesson, landed later (commit `a272684`) under `RULING-072`'s standing program-wide
rule — meaning the Week 0 requirement my spawn message asked me to consider is **already done**,
by a different actor, after SOW-6 closed. Confirmed `isPreview` gating and floor-clearing score
(89/100) fresh this session rather than assumed.

## WHAT WOULD UNBLOCK THIS

Any one of, named per this stream's own `SOW-5` precedent for a concrete unblock condition:

1. `RULING-204` is corrected, amended, or withdrawn with explicit awareness of `Amendment A1` and
   the shipped state — e.g. re-affirming the cut with the destruction of already-shipped content
   named and weighed, not silently implied by a stale directory read — and this stream is told
   plainly which of the two outcomes stands.
2. Master or the operator, via the SOW/ruling channel (not chat alone, per this stream's own
   standing citation-verification discipline), confirms `RULING-204` is intended to override
   `Amendment A1` knowing what that costs, and directs this stream to execute the cut.
3. `RULING-204` is superseded and `RULING-067`+`Amendment A1`'s shipped 5-lesson course stands as
   final, and this stream is told to stand down with nothing further to do (matching `SOW-6`'s own
   closeout, undisturbed).

Until one of those lands, `restaufwand` is 3: the renumbering task, the lesson-03/multimodal
currency re-check, and the Week 0 confirmation named in my spawn message are all real potential
acts, but every one of them is downstream of knowing which course shape is actually being built
toward — a 3-lesson cut course or the already-shipped 5(+1)-lesson course — so none can be
performed honestly right now without risking rework or, worse, destroying real shipped work on a
premise that may itself be the stale one.

## WHAT THIS REV DOES NOT DO

Does not delete, rename, or renumber any lesson file. Does not rewrite `_course.md`. Does not
touch `tmp/tutorials/nvidia-nim-indepth-tutorial/page.mdx`. Does not perform the lesson-03
(former-04) multimodal currency re-check my spawn message asked for, since that lesson already
exists, shipped, at `lessons/04-multimodal-generation-image-vision-video.md`, scoring 93/100 —
redoing its currency recon under a renumbered identity that may not survive this conflict's
resolution would be premature work, not diligence. Does not choose between `RULING-067`+`Amendment
A1` and `RULING-204` on its own authority — that choice is precisely the kind of fork this stream
escalates rather than guesses on.

## RESUME POINTER

The moment this rev's `done_when` is satisfied (Master/operator names which ruling stands), the
next act is mechanical and already scoped: either (a) stand down, nothing further owed, matching
`SOW-6`'s own closeout, or (b) execute the renumber-and-cut exactly as `RULING-204` s5 already
specifies (renumber 02→01, 03→02, re-verify/re-author lesson 03 formerly-04's multimodal currency,
delete lessons 05-06, collapse `_course.md` to the shape `RULING-204` s3 describes, re-run the full
lint/render-check/astro-check gate, and only then remove `tmp/tutorials/nvidia-nim-indepth-
tutorial/page.mdx` as its own distinct commit per `RULING-065` s3).

## CHANNEL AUDIT

The spawn-message-vs-disk discrepancy, the full conflict between the two rulings with exact
timestamps and commit hashes, Master's own corroborating ghost-citation record, and the freshly
re-verified live course state are all recorded here in full — nothing left only in chat.

— `tutorial-courses-nim` stream, 2026-08-20.
