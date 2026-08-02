---
sow: arch-sep
project: ducktyper
doc: SEAM-2-Swap2-Pixel-Verdict-FAIL-Rev1
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
status: FINDING
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
issue_first: true
ledger:
  - claim: swap-2-pixel-verdict-FAIL-two-unpinned-deltas
    state: FINDING
    commit: sovereignagents-platform@08bd3fd1
    check: "none — operator eye-verdict on 001-memory-architecture_9x16_social.mp4, 2026-07-16, verbatim: the episode did not pass, it was different, the font was different, and Quackster's captioning disappears too fast vs the others. Perceptual ground; no automated check exists or is claimed."
---

# Swap #2 pixel verdict: FAIL — two UNPINNED deltas. Merge round BLOCKED.

**Created:** 2026-07-16 · **Status:** FINDING (operator verdict, filed by Master the turn it was given)

## The verdict, verbatim ground
The operator graded the end-to-end artifact
(`$SA_MEDIA_ROOT/renders/episodes/001-memory-architecture/001-memory-architecture_9x16_social.mp4`)
against the RULING-006 frame — correct with exactly the three pinned deltas and nothing else:
**"did not pass, as it was different, the font was different, also Quackster's captioning
disappears too fast vs the others."**
Neither delta is in the pinned set (captionBg golden→cream, captionText 12→15%, metrics hue
220→224). An unpinned visible delta fails the verdict by definition. **The ARCH-SEP merge
round is BLOCKED until both are attributed and dispositioned.** SB's build gate moves back
accordingly.

## Defect 1 — THE FONT. Hypotheses, Occam-ordered, all `[INFERRED]` until grounded:
- **H1 (environment, check FIRST):** the rendering worktree lacked `make link-fonts` — §10's
  own warning: fonts are vault symlinks; an unlinked worktree renders SILENTLY with fallback
  faces. rev-r §D.4 already caught link-MEDIA missing in this worktree; link-FONTS state was
  never asserted. If H1 holds, the code is innocent, the render is invalid, and a re-render
  after linking gets a fresh verdict. Grounding: `make doctor` faces check in the seam-2
  worktree (block below).
- **H2 (the byte-identity claim was wrong):** the dialogue-font canonicalisation asserted
  fonts["animated-comic"] and fonts.display held byte-identical values. The delta probe that
  supported the swap "lied twice before it told the truth" (rev-q §E.6, the stream's own
  words). A/A: baseline render (swap stashed) in the SAME environment, same episode — if the
  font matches baseline, H2 falls; if baseline differs from the historic renders too, H1 rises.
- **H3 (E.7 territory):** comic-episodes' CaptionsDispatcher carries the fail-open
  `fonts["animated-comic"] ?? fonts.display` idiom; if the barrel key vanished in the swap,
  those sites silently switched resolution paths. Same A/A as H2 discriminates.

## Defect 2 — QUACKSTER'S CAPTION TIMING (disappears too fast vs the others).
A token swap does not touch timing, so swap-causation is UNLIKELY but unproven `[INFERRED]`.
A/A: baseline render, same episode, compare Quackster caption durations — SB's motion-cert
contact sheets (org-standard, RULING-009 §2) sample caption presence across time for the
price of one attachment per moment; use it. If the timing defect exists at baseline it is
PRE-EXISTING: the verdict on the SWAP un-fails for this defect, and the timing bug routes to
its own owner (captions/editorial lane) rather than blocking the merge. If it appears only
with the swap, ARCH-SEP owns it.

## Consequence for Charter ARCH-SEP-7 (re-sequenced by this record)
**Unit 0 (NEW, FIRST): verdict diagnosis** — H1 check, then the A/A baseline render, then
attribution of both defects with evidence classes; re-render and re-request the operator's
eyes only when the environment is proven font-complete. Units 1-3 (E.7, cover conversion,
friction batch) follow unchanged. The stills verdict for swap #1 ALSO waits for the H1 answer
— a stills render from a font-broken worktree would burn a second operator verdict on the
same invalid environment.

## Closed alongside (the manifest mtime): `[INFERRED, grounding named]`
The operator did not touch music/manifest.json at 01:46. Candidate cause: the end-to-end
render's materialize stage invokes pickTrack (materialize.ts:352, BYTES-READ by sfx-vault);
if it also invokes recordUse (music's usage writer), the render itself wrote the manifest.
Grounding, one grep: `grep -n 'recordUse' packages/episode-materializer/src/materialize.ts`.
If it hits, mystery closed — mechanical, benign; SFX-VAULT's rider (a) reads the manifest
fresh before writing. If it misses, the unexplained-actor flag re-opens.
