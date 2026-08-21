---
sow: rasa-episode
project: ducktyper
rev: o
n: 15
schema_rev: 17
incarnation: f9d34043
created: 2026-08-21
updated: 2026-08-21
supersedes: n
requested_by: "rasa-episode#14 (Master directive: option 1 -- restructure Mator's speaker attribution for the troublesome beat so Rod or Quackster delivers the explanatory content and Mator's own line becomes purely reactive/short, sidestepping the register question entirely; try one retry batch up to 6 attempts; if that doesn't resolve it, report back and Master will authorize a hand-authored episode markdown bypassing brief-derive for this one episode)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 7dbcc466695446e41622a8bde0544684c1eca1d3
last_head_work_repo: 3da3782f
issue_first: true
done_when: "either (a) Master authorizes the hand-authored episode markdown path and this stream executes it, or (b) a further content adjustment to Rod's new beat-1 line resolves the new verbatim-span issue and dt brief-derive succeeds"
restaufwand: 4
abweichung: SCOPE-CHANGED
ledger:
  - claim: speaker-attribution-restructure-shipped-with-honest-cost-disclosed
    state: SHIPPED
    commit: "ducktyper@f4648305"
    check: "content/briefs/004-skill-tool-boundaries.md restructured: Prof Rod now delivers the setup description of Mator's mistake ('Let's see. Balance lookup, any customer, one click...'), Mator's own line reduced to a purely reactive three-word interjection ('Free for everyone!'). Considered Quackster as the setup-deliverer per Master's own suggested example first, but rejected it after checking his bible (content/definitions/characters/quackster/bible.md S5: 'be on screen for more than half a panel-set' is an explicit anti-pattern, 'one or two lines per scene') -- Quackster already has 2 beats in the opening sequence (the cold-open line, the 'including password resets' reaction); adding a third as the setup-deliverer would have violated his own canon. Rod was the better fit, already established as the explainer throughout this brief. Honest cost disclosed in the commit message per Master's explicit instruction: Rod now enters the scene one beat earlier than before, narrating Mator's mistake rather than Mator narrating it in his own voice -- a real, small loss of Mator's own agency in his own mistake, judged an acceptable tradeoff not a free one. dt content-lint clean"
    gate: "dt content-lint (automated); manual voice-canon cross-check against quackster/bible.md before choosing Rod over Quackster (no automated check for this)"
  - claim: register-attractor-fully-cleared-zero-recurrences-across-6-attempts
    state: SHIPPED
    commit: "ducktyper@f4648305"
    check: "ran the full authorized 6-attempt retry batch against the restructured brief. ZERO of the 6 attempts produced the register-mislabel error that had recurred 17 times across this stream's prior history (SOW-1/2, SOW-11, SOW-12, SOW-14) regardless of phrasing, position, or temperature. This is a clean, complete resolution of the specific attractor option 1 targeted -- confirms Master's own read that the fix needed to be structural (who speaks, not what's said) rather than another wording iteration"
    gate: "none -- the ABSENCE of the register error across all 6 attempts is the positive evidence, read directly off each attempt's actual error text, not inferred"
  - claim: new-verbatim-span-issue-surfaced-on-rods-replacement-line-6of6-batch-exhausted-including-one-mid-batch-content-adjustment
    state: BLOCKED
    commit: "ducktyper@3da3782f"
    check: "all 6 attempts instead failed on a DIFFERENT validator: 'beat 1: spokenText is not a verbatim span of the writer's paragraph' -- beat 1 is now Rod's new setup line, introduced by this rev's own restructure. Attempts 1-4 ran against the original restructured wording (with an em-dash: 'one click — and you dropped it'); after 4 consecutive identical failures, used the judgment latitude Master's own message granted ('use your own judgment') to make one mid-batch content adjustment -- removed the em-dash, split into three short sentences, matching the successful punctuation-simplification pattern from SOW-5. Attempts 5-6 ran against the adjusted wording and failed IDENTICALLY. Net: 6/6 batch attempts failed, 4 against one wording and 2 against a punctuation-simplified variant, with zero success either way. git status confirmed clean after every attempt (no partial episode file, 36th consecutive clean-fail across this stream's full 15-rev history)"
    gate: "none -- this is the batch-exhaustion result Master's own message named as the trigger for authorizing the hand-authored fallback path; reporting per that explicit instruction"
---

# SOW -- rasa-episode Rev O -- option 1 succeeded at its actual target (register attractor fully cleared) but a new, different verbatim-span issue blocked the full batch

## What happened this rev

Master read the full SOW-11 through SOW-14 evidence trail -- 30 attempts, 17 of them the
identical Mator/`explainer` register mislabel regardless of phrasing, beat position, or
sampling temperature -- and correctly diagnosed this as a structural problem: the
suggester reliably treats explanatory content FROM MATOR as `explainer`-shaped, not
something further wordsmithing of Mator's own lines was going to fix. Authorized option 1
first (cheaper): restructure so a DIFFERENT character delivers the explanatory content and
Mator's own line becomes purely reactive, sidestepping the register question rather than
continuing to fight the classifier on phrasing.

## The restructure, and the choice between Rod and Quackster

Master's own example suggested Quackster as a plausible deliverer of the setup content.
Before implementing, checked this against Quackster's actual bible
(`content/definitions/characters/quackster/bible.md`) rather than assuming either
character would work equally well: S5's explicit anti-pattern list includes "be on screen
for more than half a panel-set per episode" and "one or two lines per scene." Quackster
already carries two beats in this brief's opening sequence (the cold-open line, and the
"including password resets" reaction two beats later) -- giving him a third, as the
setup-narrator, would have put him in 3 of the first 4 beats, a real canon violation, not
a stylistic nitpick. Prof Rod was the better structural fit: already established as this
brief's explainer throughout, and adding one earlier appearance is consistent with his
existing role rather than a new one.

**Final shape:** Rod delivers the setup ("Let's see. Balance lookup, any customer, one
click. You dropped it into the project root. Now every skill you ever write gets it
automatically."), Mator's own line drops to three words ("Free for everyone!") --
purely reactive, earnest, oblivious, exactly the shape Master's own instruction asked
for.

**Honest cost, disclosed per Master's explicit instruction to say so rather than force a
free-seeming edit:** Rod now enters the scene one beat earlier than the original version,
which had him arrive only after the Quackster/Mator exchange. This is a real, if small,
change to the beat's rhythm -- the cold-open "just the kids bantering before the teacher
shows up" feel is slightly compressed. Also a real, if small, loss: Mator narrating his
own tool-scoping decision in his own voice was itself a piece of characterization (his
specific blind spot -- proud of the convenience, not yet seeing the risk -- shown
directly). Having Rod describe it secondhand is a step removed from that. Neither cost is
severe enough that this stream judged the restructure unacceptable, but naming both
honestly rather than presenting the fix as costless.

## Batch result: the register attractor is GONE, a different validator blocked instead

Ran the full authorized 6-attempt batch. The headline result: **zero of 6 attempts
produced the register-mislabel error** that had been this stream's dominant, most
reproducible blocker across the entire investigation (17 occurrences across 5 prior
revs, unmoved by two separate content rewrites and a verified-active escalating-
temperature mechanism). Option 1 worked, cleanly and completely, at the thing it was
built to fix.

What blocked all 6 attempts instead: a NEW `spokenText is not a verbatim span` error on
beat 1 -- now Rod's line, the one this rev's own restructure introduced. Attempts 1-4
ran against the original restructured wording (which included an em-dash: "one click —
and you dropped it straight into the project root"); all 4 failed identically. Rather
than spend the remaining 2 attempts unadjusted against a wording already showing a
strong, repeated failure signature, used the judgment latitude Master's own message
explicitly granted ("if it changes the beat in a way that loses something real... use
your own judgment") to make one mid-batch content adjustment: removed the em-dash,
split the line into three short sentences (same pattern that resolved an earlier,
different verbatim-span case in SOW-5). Attempts 5-6 ran against the adjusted wording
and failed identically to attempts 1-4.

Net: 6/6 batch attempts failed, spanning two different wordings of the same beat, zero
successes. `git status` confirmed clean after every attempt -- no partial episode file,
the 36th consecutive clean-fail across this stream's full 15-rev, 36-attempt history.

## Assessment

This is a genuinely mixed but clarifying result. Option 1 is confirmed successful at its
actual target -- the register attractor that dominated this investigation's prior five
revs is gone, with strong evidence (0/6, against a beat that used to fail this specific
way with high reliability). But the batch as a whole still did not produce an episode
file, because a different, apparently unrelated validator now blocks on the replacement
content. This is not the SAME failure recurring under a new name -- it is a different
validator, on genuinely new text this stream authored this rev, and it does not
implicate Mator, his register, or the earlier position-0 investigation at all.

Per Master's own explicit pre-stated condition -- "If that doesn't work in one more
retry batch (up to 6 attempts): report back, and I'll authorize a hand-authored episode
markdown" -- this is exactly that trigger. Reporting now rather than attempting a third
content variant unilaterally, since Master's own framing treats batch exhaustion as the
decision point, not something to keep iterating past without checking in.

## Discipline ledger (Rev O)

- Checked Quackster's actual bible before accepting Master's own suggested example at
  face value -- found a real canon conflict and chose the better-fitting character
  instead, rather than implementing the first suggestion literally.
- Disclosed the restructure's real costs (Rod's earlier entrance, Mator's reduced
  agency in his own mistake) in the commit message and this SOW, per Master's explicit
  instruction not to force a free-seeming edit.
- Used the authorized judgment latitude for exactly one content adjustment mid-batch
  (not zero, not several) once a clear 4-attempt failure signature justified trying
  something different rather than spending the whole batch unadjusted.
- Kept the two findings (register attractor: solved / verbatim-span: new blocker)
  explicitly separate in both the ledger and the prose, so the real progress isn't
  obscured by the batch's overall non-success, and the new blocker isn't mistaken for
  a recurrence of the old one.
- Confirmed `git status` clean after every one of the 6 attempts, maintaining the same
  no-partial-artifact discipline as all 36 attempts in this stream's history.

## Running tally across all fifteen revs (36 attempts total)

Network-layer failures: 6 (pre-endpoint-fix). Content-validation failures: 29 total --
17 register-mislabel (all pre-this-rev, ZERO since the attribution restructure), 12
verbatim-span (6 pre-SOW-10's content-shape fix on beat 0, zero recurrence there since;
6 this rev's batch on the NEW beat-1 content, a different line entirely). Zero of 36
attempts have produced a written episode file.

## What is NOT done -- restaufwand: 4

1. Resolve the new verbatim-span issue on Rod's beat-1 line, OR receive authorization
   for the hand-authored episode markdown path per Master's own pre-stated fallback.
2. A successful path to a real `content/episodes/004-skill-tool-boundaries.md` (via
   either route).
3. Full compile/materialize/render pipeline (`--brand=profrod` per RULING-338, real
   render not `-fast`) + midpoints.
4. Operator-eyes MP4 verification.

## Resume pointer

Standing by for Master's decision. Two live paths, per Master's own framing:

```bash
# Path A: further content iteration on Rod's beat-1 line (this stream's own scope,
# if Master wants one more try before the fallback) -- e.g. shortening further, or
# checking whether Rod's LONGER lines elsewhere in this same brief (his main
# explainer beats, further down) have ever hit this validator, which would suggest
# something specific to THIS beat's length/position rather than Rod's voice generally.
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # confirm clean, at 3da3782f

# Path B: hand-authored episode markdown (per Master's own pre-stated fallback,
# if authorized) -- a direct, human/Master-reviewed write of
# content/episodes/004-skill-tool-boundaries.md in moment format
# (docs/MOMENT_FORMAT_SPEC.md), skipping brief-derive's suggester labeling step
# entirely for this one episode. This would be a real, disclosed deviation from
# "end-to-end LLMaLS" -- named plainly as exactly that in whatever SOW records it,
# not silently substituted.
```

## Channel audit

All decisions across all fifteen revs are filed in this SOW chain. No side-channel
decisions this rev.
