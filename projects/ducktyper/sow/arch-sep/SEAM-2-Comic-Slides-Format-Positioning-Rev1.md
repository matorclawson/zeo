---
sow: arch-sep
project: ducktyper
rev: r
n: 42
schema_rev: 12
created: 2026-07-16
updated: 2026-07-16
supersedes: q
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 18b868f
last_head_work_repo: sovereignagents-platform@08bd3fd1
issue_first: true
ledger:
  - claim: end-to-end-render-with-voice-exercises-swap-2-only
    state: FINDING
    commit: sovereignagents-platform@08bd3fd1
    check: "make episode-render episode=001-memory-architecture ratio=9x16 quality=social -> rc0 (zsh $pipestatus, not $?): compile -> materialize (8 voice events, 8 cache HITS, 0 API calls, 2ms - FREE) -> render 1173 frames. ffprobe: h264 39.10s + aac 39.15s - voice PRESENT. BUT comic-episodes does NOT bundle comic-slides (AS6-PIPELINE-82 [1]/[2]: every @sa/comic-slides match is a migration COMMENT; the live alias list has no comic-slides), so this artifact covers comic-primitives (08bd3fd1) ONLY."
  - claim: comic-slides-swap-1-has-NO-render-verdict
    state: BLOCKED
    commit: sovereignagents-platform@2c788d5d
    check: "none. Its own render path (animated-comic-render, protocol 999-phase0-test) produced a SILENT mp4: that path has NO audio stage, and NOTHING in the repo generates the master-manifest.json its ComicSlide.tsx SafeAudio wiring reads (AS6-PIPELINE-82 [3]: only produce-report.mjs READS it; timingUtils.ts:228 calls it the PixiJS pre-serialized form). Verdict blocked on the section A ruling."
---

# SEAM-2 rev r - comic-slides: live by ruling, unrendered in fact - a format question for Master + Sparring

**Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** RULING-REQUESTED

> Raised at the operator's direction, to Master AND Sparring (strategy). Two questions separate:
> one ENGINEERING (already decided, needs acting on), one EDITORIAL (open, and above my pay grade).
> rev-q stands as the swap record; this rev corrects its coverage claim and raises the fork.

## A. THE QUESTION (operator's framing, verbatim intent)
comic-episodes is becoming full animated cartoons - YouTube-scale, 10min+. comic-slides, like the
HUDs, is for social: short stories told fast, a DISTINCT visual style. The original expectation was
that comic-slides would be phased out. The operator now thinks it may be a distinctive way to tell
OTHER stories. The open questions:
1. **Which stories belong to comic-slides?** What is the editorial job only this format does?
2. **How is it distinct from comic-episodes AND from HUDs** - especially narrated talking-head HUDs
   where Rod-the-human appears, possibly alongside an animated character? That overlap is where the
   formats blur.
3. **Hierarchy:** is there a format hierarchy (length? register? cast? publication surface?), or
   three peers with distinct jobs?

**The decided-state input I nearly missed:** Sparring/Master already determined that LLMaLS OUTPUTS
FOR HUDs, comic-episodes AND comic-slides. So comic-slides is LIVE BY RULING - not legacy. I was
reading it as legacy from thin evidence (content/protocols/ holds 2 files vs content/episodes/ 34;
999-phase0-test self-describes as an internal harness fixture; the Makefile's deprecation aliases
point animated-comic-render-v2 -> episode-render-fast). That inference was wrong against the chain -
section 0 orient-in-the-decided-state, nearly re-litigated at a round-trip. Recording the near-miss
because the evidence LOOKED conclusive and was not.

## B. Why it lands on engineering NOW (not a philosophy detour)
If comic-slides is live, three things follow that nobody has scheduled:
1. **Its render path has no audio stage.** ComicSlide.tsx wires SafeAudio off a master-manifest.json.
   NOTHING generates that file. The episode pipeline replaced it with audioTimeline in the IR. A live
   social format that cannot render voice is a hole, and LLMaLS is chartered to output INTO it.
2. **Swap #1 (2c788d5d) has no render verdict** and cannot get one through its own pipeline while (1)
   holds. Stills (animated-comic-still, no audio needed) can discharge the PIXEL verdict; they cannot
   discharge "does this format still work end-to-end."
3. **The sa/image cover charter** (Master, this session; gates LLMaLS cover-authoring) targets covers
   for comics AND HUDs. If comic-slides' job is undecided, the cover work may target a moving surface.

## C. What I am NOT asking
Not asking to un-convert anything: the swaps are correct either way - they wire consumers to the
adapter, brand-agnostic, and a live-or-legacy comic-slides is better off with brand decoupled than
without. Not asking to build an audio stage: that is a charter, not a fix, and it presupposes A.

## D. Corrections to rev-q (my errors, on the record)
1. **rev-q implied the phase was render-verifiable as a whole. It is not.** The end-to-end artifact
   covers swap #2 only (ledger). Swap #1 remains unverified by any render.
2. **I verified with a pipeline stage missing and would have shipped that as proof.** I ran
   animated-comic-render (visuals-only, depends on content-gen alone), got a silent mp4, and
   dispositioned the silence as "vault sync, not my surface" - a disposition doing work the evidence
   did not support (absent-because-ungenerated and absent-because-unsynced look identical from an ls).
   The operator caught it. The real path is episode-render (compile -> materialize -> render).
3. **My credential check was presence-not-behavior - my THIRD this session.** I grepped
   RIME_API_KEY= , matched, and reported "<set>". The pattern matches an EMPTY value identically. All
   three keys in this worktree's .env were length 0; the platform .env had the real ones. Corrected
   instrument prints a LENGTH, never a value. (Fixed: RIME + SPEECHMATICS filled from the platform
   .env, one definition per key, values never printed, .env gitignore-confirmed.)
4. **make link-media was never run in this worktree** - the ritual (section 10) names link-fonts but
   NOT link-media. The audio preflight caught it and named the fix, which is the good version; it
   should not have been possible to be missing.
5. **rc through a pipe lied twice** - my own section 2 rule. `$?` after `| tail` is tail's status
   ("make rc=0" while make errored). And ${PIPESTATUS[0]} is BASH; zsh is ${pipestatus[1]},
   1-indexed - my "fix" was itself broken until I read the empty output.

## E. Operator facts banked this session
- **ElevenLabs is NOT in use.** Live TTS/ASR: Rime + Speechmatics + Nebius. The ElevenLabs adapter
  exists to generalise the port (possible SFX / alternative provider later). Its EMPTY key is
  CORRECT BY DESIGN in both .env files - not a gap for a future Claude to "fix".
- **Cost model:** first run pays; successive runs are free as long as the audio is in SA_MEDIA_ROOT
  and the transcript is available. Historic runs are NEVER deleted - the cache is the cost control.
  Mechanically confirmed: materialize's checkAllAudioPresent (materialize.ts:99-106) tests
  SA_MEDIA_ROOT/<audioFile> existence - VAULT-based, not worktree-based, so a fresh worktree does not
  re-spend. This run: 8/8 cache hits, 0 API calls.

## F. PROPOSED CHARTER (operator's proposal - Makefile friction-fix, not mine to land alone)
The operator's response to my pipeline error was the doctrine's own: an adherence failure gets a GATE
or a FRICTION-FIX, never a re-statement. Proposed, for Master to route (shared surface, past my
circle):
1. **Names that tell the truth:** animated-comic-render SOUNDS like the way to render an animated
   comic; it is visuals-only. Rename toward what each path IS.
2. **Feedback in the scripts:** the visuals-only path prints a one-line banner naming what it SKIPS
   ("no audio stage - use episode-render for end-to-end"). Preflight says "voice: N/A on this path".
3. **Ritual completeness:** link-media joins link-fonts in the section 10 worktree ritual (its absence
   cost a render tonight).
4. **Doc the two pipelines** in the Makefile header: protocols -> comic-slides (visuals-only today);
   episodes -> comic-episodes (compile -> materialize -> render, with voice).

## G. Resume pointer
Worktree @ 08bd3fd1, clean, all four commits durable on origin (Master's force-push landed - verified
by is-ancestor, AS6-AUDIO-68 [4]). On the section A ruling: if comic-slides is live, discharge swap
#1's pixel verdict via stills and raise the audio-stage gap as its own charter; if the answer changes
the format's future, that reshapes the sa/image cover charter (rev-m F) which LLMaLS waits on. The
end-to-end verdict artifact for swap #2:
SA_MEDIA_ROOT/renders/episodes/001-memory-architecture/001-memory-architecture_9x16_social.mp4
(fresh, voice present) - operator eyes pending on the three pinned deltas.
Blocks: AS6-E2E-75 .. AS6-SOWFILE-83.
