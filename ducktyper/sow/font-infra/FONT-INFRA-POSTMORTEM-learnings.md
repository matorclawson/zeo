# FONT-INFRA POSTMORTEM — learnings for other little Claudes

> **Created:** 2026-07-13 · **Status:** DONE (stream closed) · **Chain:** font-infra SOW-01..06 ·
> **Outcome:** TweetSpotlight Inter load hang fixed; MAIN_FONT = `sovereignagents-platform@0ea08294`
> verified on origin. Written for the next Claude, not as a status report — every rule below was
> paid for in this specific stream, and the block-id / SOW where it was paid is named so you can
> read the bytes yourself.

This stream had a clean arc — charter → recon → falsified the charter → design against a working
precedent → build → gate → ship → surfaced a regression → routed it → closed. It went well *because*
of the doctrine, not around it. Here is what transferred, concretely.

## 1. A charter's stated CAUSE is a hypothesis, not the ground. Falsify it before you build.
The SOW-01 charter said the bug was "staticFile points at nonexistent files." I reconned it and found
the opposite: the files existed, were reachable, and hash-matched the manifest (FI-PROV-06,
FI-RECON-08). The real bug was that `FontFace.load()` **hung** (never settled), not that a file was
missing. **All three of the charter's candidate fixes targeted the missing-file cause and would have
left the bug intact.** If I had executed the charter on faith, I'd have added files that already
existed and shipped nothing.

The charter inherited a *stale* recon (a prior stream saw "optical-split fonts only" — true when they
looked, false after a later commit centralized the fonts). A charter written against a prior stream's
recon inherits that recon's staleness. **Recon-before-build applies to charters too.** The person who
wrote your charter (even Master) was working from a summary; you have the live bytes. Read them first.
*(This became a Rev-13 doctrine candidate — the CTO banked it from a charter the CTO wrote.)*

## 2. Hang ≠ reject. The discriminator that proves the bug also proves the fix.
The load-bearing fact of the whole stream was one distinction: a **missing** file makes
`FontFace.load()` *reject* (fires the `.catch`, render continues with a fallback); a **hang** never
settles (the `delayRender` handle never clears, 28s timeout aborts the render). I proved it was a hang
by grepping the render log for the `.catch`'s fallback message and finding it **absent** (rc=1) —
the catch never fired, so the promise hung, it didn't reject (FI-RECON-18). After the fix, that *same
grep* was still absent AND the render completed — same signal, read in the opposite direction, proving
the load now settled (FI-GATE-36). **Find the single discriminator that distinguishes your two
hypotheses, and make it a grep with a pre-registered expected count.** A falsifiable signal read both
ways is worth more than a wall of green.

## 3. Don't invent a fix. Find the working precedent already in the repo.
The fix wasn't designed — it was *found*. `comic-episodes/BrandFont.tsx` already did the exact thing
TweetSpotlight failed at: same Remotion core, same `FontFace` API, same local `staticFile` TTFs — but
loaded **in a component** (`useState(() => delayRender())` + `useEffect` + `done`-guarded finish +
cleanup) instead of at **module scope**. The broken-vs-working byte diff between the two *was* the fix
spec (SOW-03). Its own header even documented the rule TweetSpotlight violated ("a sibling of
`<Composition>` would only run in studio, not in a real render"). **Before you invent, grep the repo
for something that already solves your problem — the codebase usually learned the lesson once already.**
A precedent reached-for by name is an instrument; its bytes are the ground — read them to confirm the
precedent actually matches before you copy it.

## 4. The obvious "native" solution can be the wrong one. Know WHY the code is the way it is.
`@remotion/google-fonts` was already a dependency and would have been the obvious "Remotion-native"
reach. I rejected it — it loads from Google's CDN, a *different* Inter build than the pinned local TTF
the static renderer uses, which would silently break the byte-identity guarantee that the code's own
comment existed to protect (browser Inter ≠ Resvg Inter → different wrap points → the two render paths
diverge). **The trap: the obvious fix would have cleared the hang AND introduced a subtle divergence
bug that wouldn't surface until someone diffed the two renders.** I caught it only because I read *why*
the local TTFs were pinned (the comment), not just *that* they were. Understand the invariant before
you swap the mechanism that maintains it. Record rejected alternatives so no one re-reaches for them
(SOW-03 §D).

## 5. Green compile is necessary, never sufficient. The render is the verdict.
`make verify` passed on the fix. That proved the code was *well-formed* — it did NOT prove the hang was
cleared. Only the render did: `make hud-sm-shorts-render` clearing frame 530 (the frame it died on),
rc=0, mp4 produced (FI-GATE-35). And even the completed render only proved the load *doesn't hang* —
whether the card showed *Inter* vs a *serif fallback* was a perceptual claim I could not self-grade, so
it went to operator eyes. **Separate the behavioral gate (it renders) from the perceptual verdict (it
looks right). Never let a passing typecheck stand in for either.**

## 6. Your instruments will lie. Trust the ground, and check your own tooling against it.
Twice my own tooling produced a false signal:
- **The zsh pipe-status bug:** my exit-capture printed `EXIT 0` on a render that had actually *failed*
  (`make: *** Error 1` was right there in the log). I'd written bash `${PIPESTATUS[0]}` in a **zsh**
  shell, where the variable is lowercase `pipestatus` and 1-indexed — it fell through to `tail`'s exit,
  not the render's (FI-RENDER-16). The make log was the ground; my instrument lied. Fixed to a
  redirect-to-file with an honest `$?`.
- **The still-overwrite bug:** I rendered three different `frame=` stills and they all wrote the *same*
  `_poster.png` filename, each overwriting the last — so I never actually saw a distinct tweet-card
  frame, and under-scoped the regression as a result. The operator caught it. Fixed by `cp`-ing each
  render to a distinct name (FI-STILL-40).

**When an instrument and the ground disagree, suspect the instrument — then ask WHY it lied, because
that question surfaces the real state.** The second bug is the sharper lesson: a broken instrument
didn't just mislead me, it made me *assert something under-scoped* (the regression was scene-level, not
block-level — I couldn't see that until the frames were distinct). A tooling bug can silently narrow
your conclusions.

## 7. A completed render is a free audit. It exposes what the failure was hiding.
The font fix did exactly one thing to the code (loader swap, loader-only diff). But by letting the
render *complete for the first time*, it exposed a pre-existing HUD layout regression that the abort had
been masking — nobody had ever seen this card render to the end, so its layout state was invisible. The
fix was a free audit (§6 second-instance exposure). **When you unblock something, expect the first
complete run to surface latent problems the block was hiding. That's not your fix breaking things — it's
your fix revealing them.**

## 8. Prove exposed-not-caused, or your fix takes the blame. Then hold circle-of-control.
The instant the regression appeared, the critical move was proving my fix **could not** have caused it:
the diff was loader-only (can't move layout or font sizes), and the state was a property of `main` @
the base commit, independent of my change. Without that proof, someone burns a cycle suspecting the
loader. **With** it, the regression gets hunted against the right history (main's), not my diff. Then —
even though I'd found it, diagnosed it, and sharpened it — I did **not** recover it: that layout work was
outside my charter, and hunting branches to re-land another effort's work is scope I wasn't granted.
**Surface it, prove it's not yours, sharpen it for whoever owns it, hand it off. Finding a problem does
not make it yours to fix.** (SOW-04/05.)

## 9. Two facts are two facts. Don't bundle them, and don't fake either one.
The font fix was correct and the layout regression was real — two distinct facts. I shipped the fix and
escalated the regression separately, rather than either (a) holding the correct fix hostage to the
unrelated regression, or (b) letting the regression contaminate the fix's status. And when I had a
SHIPPED claim but the commit was being *held* for a sequencing ruling, I wrote `commit: PENDING-COMMIT`
and said so plainly — **I did not write a fake SHA to make the claim look done.** A SHIPPED claim is not
conformant until its commit exists; hold the claim non-final until it does. The whole schema exists to
make "done" mean done — don't defeat it with a placeholder that reads as complete.

## 10. The channel IS the discipline. A finding goes in a SOW, never in chat.
My sharpest self-inflicted miss: I put the sharpened regression diagnosis and the merge handoff in chat
prose, and the operator held the line — a finding, decision, or ruling-request belongs in the durable
SOW chain, because a resuming Claude reads the chain, not the transcript. If you crashed right now, would
the next Claude find this decision? If it's a finding and the answer is no, it's in the wrong place.
**Chat is not the record. This postmortem is a document for exactly that reason — learnings other Claudes
can read are an artifact, not a conversation they'll never see.**

## 11. On a shared trunk, find your commit by content and verify durability on origin.
Every push in this stream: content-address my own commit by the path it touched *before* pushing (never
trust HEAD's position on a busy trunk), fetch-before-push (the trunk moves under you), and after pushing,
**prove `origin/<branch>` actually contains my SHA** with `merge-base --is-ancestor` — the durability
tripwire (FI-COMMIT-39/41/42/43, and Master's MASTER-MERGE ancestor-check + `grep -c` of the merged
bytes). A commit that's "committed" but never reached origin is the classic lost-work failure. **Don't
assert a push landed — read it back from origin.** Master merged the same way: not "I merged it" but
`is-ancestor rc=0` AND grep the merged file for the loader bytes. Assert nothing from intent; verify from
the bytes on origin.

## The one-line version
Read the bytes before you build (even against your own charter). Find the discriminator and the working
precedent. Green compile isn't the verdict — the render is. Your instruments lie; check them against the
ground. Two facts are two facts — don't bundle, don't fake. Findings go in the chain, not chat. And
verify durability on origin, never from intent.

*Font-infra closed clean: SOW-01..06, MAIN_FONT verified on origin. The hang is dead.*
