---
sow: rasa-episode
project: ducktyper
rev: f
n: 6
schema_rev: 17
incarnation: 92abe61b
created: 2026-08-21
updated: 2026-08-21
supersedes: e
requested_by: "rasa-episode#5 (Master directive: run the position-vs-content diagnostic probe -- reorder the brief so a different beat sits at position 0, keep Mator's rewritten line's wording exactly as-is but move it later; retry once; report the verdict rather than building any suggester-internals fix)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 64bd94fa72ddc1ae80d56d0ac234ae04170894ea
last_head_work_repo: 7836d043
issue_first: true
done_when: "either (a) a suggester-side fix for the positional first-item behavior lands and dt brief-derive --brief=004-skill-tool-boundaries --target=episode succeeds against the CURRENT (reordered) or a further-reordered brief, or (b) Master rules to accept the reorder as a permanent structural fix and this stream proceeds through freeze -> compile -> materialize -> render -> midpoints"
restaufwand: 5
abweichung: DISCOVERED-WORK
ledger:
  - claim: position-0-reordered-mators-original-wording-preserved-moved-to-position-1
    state: SHIPPED
    commit: "ducktyper@7836d043"
    check: "content/briefs/004-skill-tool-boundaries.md: inserted a new, short, self-contained Quackster line ('This is going to be one of those days.' -- fits his S3 voice rules: short, one sentence, deadpan, ends on the period, no exclamation) ahead of Mator's opening beat. Mator's line -- already twice-failed at position 0 in SOW-2/SOW-4, with its punctuation already simplified in SOW-5 -- is UNCHANGED in wording, now at beat index 1. Checked narrative coherence before committing: the original ordering had Quackster's 'Every skill. Including the one that just does password resets.' immediately reacting to Mator's line, which still holds (Quackster's reaction beat is still immediately after Mator's line, just both shifted one position later) -- confirmed by reading the full beat sequence after the edit, not just diffing the insertion. dt content-lint clean"
    gate: "dt content-lint (automated); manual narrative-coherence re-read (no automated check for beat-sequence sense)"
  - claim: position-vs-content-probe-result-error-followed-position-not-content
    state: BLOCKED
    commit: "ducktyper@7836d043"
    check: "one retry against the reordered brief: 'beat 0: spokenText is not a verbatim span of the writer's paragraph' -- but beat 0 is now the NEW Quackster line ('This is going to be one of those days.'), confirmed by reading the brief's beat sequence directly (segmentStory's paragraphs are 0-indexed in narration order, matching the error's own beat-N convention already established in every prior SOW's reading of this same validator). Mator's original opening line, sitting untouched at beat index 1 in this attempt, was NOT implicated -- no error referenced beat 1. This is Master's own first branch outcome from the pre-stated decision tree: 'If the error now hits whatever beat is NEW at position 0 (regardless of which beat that is): confirms a positional/first-item model behavior, not content-specific.' git status confirmed clean immediately after (no partial episode file, consistent with all 14 attempts across every rev of this stream)"
    gate: "none -- this IS the diagnostic result Master asked for, reported per Master's own instruction to escalate rather than build a suggester-side fix"
---

# SOW -- rasa-episode Rev F -- position-vs-content probe result: POSITIONAL, not content-specific

## What happened this rev

Master's own read of `suggest.ts` found no beat-0 special-casing in the code (uniform
system-prompt instructions across all beats), narrowing the live hypotheses to (a) a
genuine, documented LLM tendency toward light paraphrasing on the first item of a
numbered list, or (b) something about Mator's specific opening beat's narrative shape
surviving the punctuation rewrite. Master authorized a clean diagnostic: reorder the
brief so a *different* beat sits at position 0, while keeping Mator's already-twice-
failed, already-punctuation-simplified line's wording completely unchanged, just moved
later in the sequence. One retry, report the verdict either way.

## The reorder

Inserted a new, short, self-contained Quackster line ahead of Mator's opening beat:

```
BEFORE (beat 0): Mator's line ("Look. My new skill can pull any customer's account
                  balance...")

AFTER  (beat 0): Quackster: "This is going to be one of those days."
       (beat 1): Mator's line, UNCHANGED wording, now one position later
```

Checked narrative coherence before committing, not just mechanically moved text:
Quackster's existing reaction line ("Every skill. Including the one that just does
password resets.") still directly follows Mator's line in sequence -- both simply
shifted one beat later together, so the joke's logic is intact. The new opening line
was written to fit Quackster's own voice canon (short, one sentence, deadpan, period,
no exclamation mark) rather than as a throwaway probe line. `dt content-lint` clean.

## The result -- clean, unambiguous verdict

One retry: `beat 0: spokenText is not a verbatim span of the writer's paragraph`.

Critically, **beat 0 is now the new Quackster line**, not Mator's. Mator's original
line -- the one that failed at position 0 twice before (SOW-2's attempt 8, SOW-4's
attempt 11) and survived a punctuation rewrite that still didn't fix it (SOW-5) -- sat
untouched at beat index 1 in this attempt and was **not** implicated in this failure.
The error moved with the position, not with the content.

This is Master's own first branch outcome, stated in advance: *"If the error now hits
whatever beat is NEW at position 0 (regardless of which beat that is): confirms a
positional/first-item model behavior, not content-specific... worth a real fix in the
suggester... which would then be real suggester-internals work, escalate that finding
to me rather than build it yourself."*

`git status` confirmed clean immediately after -- no partial episode file. This is the
14th attempt across all six revs of this stream; zero have produced a written episode
file.

## Verdict, stated plainly

**Positional, not content-specific.** Two independent pieces of evidence now converge
on this: Master's own code read (no beat-0 special-casing exists in `suggest.ts` or its
prompt construction) rules out a code-level targeting of position 0, and this rev's
controlled swap (new content at position 0 fails, old content moved off position 0
does not fail) rules out Mator's line's content as the cause. What's left is a real,
generically-documented LLM behavior -- reduced care/more paraphrasing on the first item
of a numbered list -- manifesting through this suggester's specific prompt shape
(`maskedUser()`'s `[beat N]` numbering, `suggest.ts` line 388-390).

Per Master's explicit instruction, this stream is reporting the finding rather than
attempting a suggester-side fix (a stronger system-prompt reminder specifically for
beat 0, or a retry-with-stricter-reminder loop) -- that is real suggester-internals
work outside this stream's charter, same boundary this stream already respected for the
Nebius provider fix (SOW-3/SOW-4).

## Running tally across all six revs (14 attempts total)

| # | Rev | Endpoint | What's at position 0 | Result |
|---|-----|----------|----------------------|--------|
| 1-4 | A | studio (wrong) | Mator's original line | 3x `fetch failed`, 1x register error |
| 5-8 | B | studio (wrong) | Mator's line (6→7 rewritten) | 2x `fetch failed`, 1x register error, 1x verbatim-span (1st) |
| 9-10 | C | studio (wrong) | Mator's line (rewritten) | 1x register error, 1x `fetch failed` |
| 11 | D | tokenfactory (fixed) | Mator's line (rewritten) | verbatim-span (2nd) |
| 12 | E | tokenfactory | Mator's line (punctuation-simplified) | verbatim-span (3rd, same beat despite fix) |
| 13 | F | tokenfactory | **Quackster's NEW line** (Mator's moved to beat 1) | verbatim-span (4th) -- **but now on the NEW beat 0, not Mator's line** |

Every verbatim-span failure across the entire stream (4 of them) has landed on
whatever occupied position 0 at the time. Zero have landed on any other beat index in
14 total attempts.

## What this stream is NOT doing

Per Master's explicit framing, not attempting to fix the suggester's prompt
construction or validator myself (e.g. adding a stronger position-0-specific
instruction, or a targeted retry-on-beat-0-failure loop) -- that is suggester-internals
work Master asked to have escalated, not built here. Also not attempting a further
reorder-and-pray on my own initiative; the diagnostic question Master asked has a clean
answer now, and further reordering wouldn't add information Master doesn't already
have from this result.

## Discipline ledger (Rev F)

- Verified the reorder preserved narrative coherence (Quackster's reaction line still
  follows Mator's line in sequence) before committing, rather than just mechanically
  satisfying "move it to a different position."
- Wrote the new probe-position line to genuinely fit Quackster's voice canon rather
  than as disposable placeholder text, since it's now a real part of the brief
  regardless of the diagnostic's outcome.
- Read the error's beat index against the actual post-reorder beat sequence (not
  assumed) to confirm which line was actually implicated -- the whole diagnostic's
  value depends on this attribution being right, so verified it directly rather than
  inferring it from the error message's shape alone.
- Confirmed `git status` clean immediately after, maintaining the same no-partial-
  artifact verification discipline as every prior attempt.

## What is NOT done -- restaufwand: 5

1. A suggester-side fix for the positional first-item behavior (Master's call, not
   this stream's -- explicitly out of charter here).
2. A successful `dt brief-derive` run.
3. Freeze the resulting episode by committing.
4. Full compile/materialize/render pipeline (real render, never `-fast`).
5. Operator-eyes MP4 + midpoints verification.

## Resume pointer

Standing by. Two paths Master named in the prior rev's authorization, now resolved to
one relevant path given this rev's clean verdict:

```bash
# If Master rules the suggester needs a real fix (stronger beat-0 prompt instruction,
# or a retry-on-beat-0-failure loop) -- that fix lands in packages/narrative-author/
# src/suggest.ts (or its caller), analogous to the dedicated Nebius provider-fix
# stream. Once it merges:
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git fetch origin && git rebase origin/main
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode

# If Master instead judges the reorder itself is an acceptable enough structural
# workaround to just retry from here (a stronger opening beat has a good chance of
# clearing this specific validator on ordinary model variance, per Master's own third
# named branch -- "if everything passes clean with the reorder... proceed through the
# full pipeline immediately"), a further bounded retry against the CURRENT reordered
# brief (no rebase needed, already on origin/stream/rasa-episode) is the next act:
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
npx dt brief-derive --brief=004-skill-tool-boundaries --target=episode
```

## Channel audit

All decisions across all six revs are filed in this SOW chain. No side-channel
decisions this rev.
