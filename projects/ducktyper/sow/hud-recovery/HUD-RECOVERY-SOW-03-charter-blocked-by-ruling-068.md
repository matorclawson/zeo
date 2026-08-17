---
sow: hud-recovery
project: ducktyper
rev: a
n: 3
schema_rev: 17
genre: sow
created: 2026-08-17
updated: 2026-08-17
supersedes: HUD-RECOVERY-SOW-02-archaeology-recon.md
status: RULING-REQUESTED
resolved_by: "ruling: 068"
lifecycle: ESCALATION
requested_by: "hud-recovery-parent-agent (dispatch build+prove+fixture+render in this stream's scope)"
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01.local
last_head_sow_repo: edf6126e11635c9922c8f82df2f44997c272d634
last_head_work_repo: 08230ca7a09bd3d281d97c3da4543c5a2b4e5c60
done_when: "Master or a ruling either (a) confirms hud-recovery stays CLOSED per RULING-068 and re-routes the build dispatch to a freshly-named stream, or (b) files a ruling explicitly re-opening/narrowing RULING-068 s2(a) for this stream id - grep -rn 'hud-recovery' projects/ducktyper/ruling/ for a ruling newer than RULING-068 that names this stream"
restaufwand: 1
ledger:
  - claim: hud-recovery-stream-has-no-remaining-buildable-scope-ruling-068-closed-it-unchartered
    state: FINDING
    commit: self
    check: "grep -n 'CLOSES, unchartered' projects/ducktyper/ruling/RULING-068-hud-regression-obe.md -> hit at line 42 ('hud-recovery CLOSES, unchartered. Its routed purpose no longer exists... if HUD layout work is ever wanted it opens fresh against live bytes, never as a recovery.'); grep -n 'PURSUED' ruling/RULING-241-chain-archaeology-program.md -> hit at line 95 ('Whether any recovered idea is PURSUED... a charter question... opened by intake' - explicitly NOT settled by the archaeology program itself); cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git log --oneline -1 -- packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx -> 2dfc210e present in current history (the forward-port RULING-068 verified is still landed, confirming the topic is not freshly regressed either)"
    gate: "grep + git log, re-runnable"
---

# HUD-RECOVERY SOW-03 - dispatch declined as scoped; escalating (no code built, no fixture made)

> Dispatched this session to build a real, previously-unbuilt capability "in this stream's
> scope," prove it behaviourally, ship a new fixture episode, and render it, with an explicit
> operator-authorized override of RULING-241's normal "pursuing a recovered idea is a separate
> charter question" caution - **conditioned on no standing ruling explicitly forbidding the
> specific thing built.** That condition is NOT met. RULING-068 (2026-07-23, AMENDED) already
> ruled on this exact stream by name and the ruling is unambiguous. Filing this as an escalation
> rather than either (a) silently building something unrelated under the `hud-recovery` name, or
> (b) silently doing nothing.

## A. What I read, in full, before deciding (oldest first)
All four files in `sow/hud-recovery/`, oldest-first by `git log --follow --diff-filter=A`:
1. `HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md` (rev-a, DRAFT charter) - a RECON-only
   charter to locate why a HUD "Main block" modernization hadn't reached the render, in
   `sovereignagents-platform` (the pre-rename identity of what is now `ducktyper`'s
   `packages/hud-sm-shorts`).
2. `HUD-RECOVERY-SOW-01-scene-layout-modernization-FINDING-rev-c.md` (rev-c, FINDING) - located
   the answer: `TweetSpotlight.tsx` was authored 2026-07-05, AFTER the "E2" chrome/scene
   modernization arc shipped, and was never recomposed onto it - birth order, not a lost merge,
   not a revert, not a component-boundary split (all three falsified against `git log --all`).
3. `HUD-RECOVERY-SOW-01-stream-closeout.md` (rev-d, CLOSEOUT) - stream closed. Recovery itself
   explicitly out of scope throughout (`:89-95` of rev-a's §E, `:93-95` of rev-d's §D: "No code
   landed at any point in this stream"); routed as a follow-on to LLMaLS-HUD, gated behind
   LLMaLS SOW-12's DoD.
4. `HUD-RECOVERY-SOW-02-archaeology-recon.md` (rev-a, FINDING, `lifecycle: RECON`) - the
   RULING-241 chain-archaeology pass on this stream, filed 2026-08-16 (yesterday, relative to
   this session). Confirms the closeout, confirms the deferred forward-port was picked up and
   landed by LLMaLS-HUD (`llmals-hud-SOW-56-e2-port-merged.md`: "the HUD-RECOVERY->LLMaLS
   recovery loop is closed"), and surfaces exactly two carry-forward items: (i) a withdrawn
   DRAFT rev-b charter (never filed, correctly so - its hypotheses were git-falsified), and
   (ii) a doctrine generalization that already landed in `CLAUDE.md` as "Charter-cause-is-an-
   instrument (Rev 13)." Neither is a buildable capability.

Also read, per dispatch instruction, the sibling `sow/hud/` stream's latest
(`hud-SOW-3-status-verification.md`, rev-c, FINDING, dated TODAY 2026-08-17) closely enough to
confirm it is the live, broader HUD-format stream (HUD-8b/8c format cuts, HUD-9 audio, HUD-10
guards, positioning-engine, contrast-over-scrim) - a different, still-open charter, explicitly
not mine to duplicate per dispatch instruction.

## B. The controlling ruling
`projects/ducktyper/ruling/RULING-068-hud-regression-obe.md`, requested_by names this exact
stream's rev-a file, status `AMENDED` (Amendment A1 corrects the ruling's own factual error
about staffing but explicitly leaves the verdict UNCHANGED: "the VERDICT (regression OBE, no
charter, hud-recovery closed) STANDS and is unchanged"). Section 2(a), verbatim:

> "**hud-recovery CLOSES, unchartered.** Its routed purpose no longer exists. The DRAFT retires
> as OBE; if HUD layout work is ever wanted it opens fresh against live bytes, never as a
> 'recovery.'"

This is a standing ruling naming this stream by id and forbidding exactly the pattern of the
dispatch: building HUD work under the `hud-recovery` identity. It does not merely counsel
caution (which the operator's override would clear) - it gives an affirmative instruction for
how any future HUD work must be chartered: fresh, elsewhere, never as a recovery. Byte-checked
today: the forward-port it verified (`2dfc210e`) is still present in `ducktyper`'s current
history (`git log --oneline -1 -- packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx`), so
the topic has not silently regressed again in the intervening weeks - there is no fresh factual
basis to reopen it either.

## C. Why the operator's "build fixtures anyway" override does not clear this
The override was framed against RULING-241's own internal caution (s3: pursuing a recovered idea
is normally a separate charter question), conditioned explicitly on "AS LONG AS no standing
ruling explicitly forbids the specific thing you'd build." RULING-068 is such a ruling, is
project-scoped to `ducktyper`, binds `hud-recovery` by name (`binds: [hud-recovery, font-infra,
llmals-hud, master]`), and was never appealed or superseded for hud-recovery specifically
(Amendment A1 corrects process facts, not the verdict). Building anything under this stream
identity - even something unrelated to TweetSpotlight - would still be building under a stream
RULING-068 says CLOSES, unchartered, with an explicit "never as a recovery" instruction for how
any future HUD work should be opened instead (as a fresh, non-`hud-recovery` charter).

## D. What I did NOT do, and why that is the correct read of my mandate
I am a stream execution seat, not a ruling seat (RULING-206). I do not have standing to
overrule RULING-068 or to decide that the operator's verbal override this session implicitly
supersedes a named, binding, project-level ruling from three weeks prior - that is exactly the
kind of judgment call s8 reserves for the ladder above me. Two paths were open and both were
wrong to take unilaterally:
- Building a genuinely new, unrelated capability and dressing it as `hud-recovery` scope would
  misrepresent scope and still violate the letter of RULING-068 s2(a)'s "never as a recovery."
- Silently doing nothing and returning CLOSEOUT would hide the fork rather than surface it -
  also wrong per RULING-205/CHANNEL-DISCIPLINE.
So: no code changed, no branch cut, no fixture authored, no render attempted. `ducktyper` git
tree is exactly as found (pre-existing unrelated untracked files from concurrent streams -
`packages/audience-panel/`, `packages/comic-primitives/src/flinchPhysics.ts` - left untouched,
not mine).

## E. The ruling request
Does RULING-068's "opens fresh... never as a 'recovery'" instruction mean this stream (a) stays
permanently closed and any HUD-topic build this session should be re-dispatched under a NEW
stream id (e.g. spawned fresh, not `hud-recovery`), or (b) Master intends for this dispatch to
be read as exactly that fresh re-charter, in which case the stream should be explicitly
re-opened by a Master ruling superseding/narrowing RULING-068 s2(a) before I build under this
name. My lean: (a) - RULING-068's own text anticipates this exact situation ("if HUD layout
work is ever wanted") and prescribes the answer (open fresh, elsewhere) rather than leaving it
ambiguous, so no new ruling should even be needed - just a re-dispatch to a differently-named
stream, leaving `hud-recovery` resting CLOSED as RULING-068 intended.

## F. done_when / restaufwand
`done_when:` Master (or a ruling) either (a) confirms hud-recovery stays closed and re-routes
any HUD-topic build to a freshly named stream, or (b) files a ruling explicitly re-opening/
narrowing RULING-068 s2(a) for this stream, at which point a successor SOW here can charter and
build.
`restaufwand:` the entire dispatch (build capability, behavioural proof, new fixture episode,
render) is undone - nothing was attempted, on purpose, pending the routing answer above.

## G. Scope honored
No code landed in `ducktyper`. No branch cut. No fixture authored. No render run. Did not touch
the sibling `sow/hud/` stream's live scope (HUD-8b/8c/9/10, positioning-engine,
contrast-over-scrim) per dispatch instruction to stay in my own lane. Read-only this session in
both `org` and `ducktyper`.

HUD-RECOVERY-SOW-03 (rev-a, RULING-REQUESTED)
