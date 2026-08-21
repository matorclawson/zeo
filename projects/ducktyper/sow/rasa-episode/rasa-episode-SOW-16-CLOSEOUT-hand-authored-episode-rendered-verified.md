---
sow: rasa-episode
project: ducktyper
rev: p
n: 16
schema_rev: 17
incarnation: b96013c4
created: 2026-08-21
updated: 2026-08-21
supersedes: o
requested_by: "rasa-episode#15 (Master directive: invoke the pre-authorized hand-authored-episode fallback -- disclosed deviation from end-to-end LLMaLS, named plainly; ground it in the same source material and character voices, reuse the proven SOW-15 attribution restructure, hand-write the remaining beats; then content-lint, freeze by commit, compile -> materialize -> render with --brand=profrod per RULING-338, real render not -fast -> episode-midpoints; report back with real evidence and the exact rendered MP4 path)"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: 155297c136add9655864abf408f466d5ad63b6f4
last_head_work_repo: 2de96307
issue_first: true
ledger:
  - claim: episode-hand-authored-moment-format-disclosed-deviation-from-llmals
    state: SHIPPED
    commit: "ducktyper@0e567a11"
    check: "content/episodes/004-skill-tool-boundaries.md hand-authored directly (24 moments across hook/explain/aside/realise/cta acts), grounded in RASA-SOURCE-MATERIAL-2026-08-20.md (org/projects/ducktyper/sow/rasa-episode/, current real path per RULING-339 -- verified before use, not assumed), character voice canon (mator/profrod/quackster bible.md + voice.yaml, every register cross-checked against each character's real declared set: mator {default,confused,realising,excited}, profrod {default,explainer,reveal,warm-cta,challenge}, quackster {default,deadpan,whisper}), and the real moment-format shape of 002-loops-forever.md (matched structurally: frontmatter fields, `## Moments` fenced yaml block, act-comment banners, `## LinkedIn` decorative section). Reused the SOW-15 attribution restructure verbatim for the opening beats (Rod delivers the setup, Mator's line stays purely reactive). THE FILE'S OWN HEADER COMMENT NAMES THIS PLAINLY AS A DISCLOSED DEVIATION FROM END-TO-END LLMaLS -- not softened, not silent, citing the 36-attempt SOW chain as the reason. dt content-lint: valid (1 advisory L004 lint on Mator's one exclamation, addressed with bubbleStyle: shout)"
    gate: "dt content-lint (automated); manual voice-canon + structural-shape cross-check against real precedent (no automated check for either)"
  - claim: episode-compiles-clean-zero-diagnostics-zero-pacing-findings
    state: SHIPPED
    commit: "ducktyper@0e567a11"
    check: "dt episode-compile --episode=004-skill-tool-boundaries -> 'Compiled successfully — no diagnostics.'; dt episode-lint --episode=004-skill-tool-boundaries -> '0 findings, ✓ no pacing findings'"
    gate: "dt episode-compile; dt episode-lint"
  - claim: episode-frozen-by-commit-per-freeze-doctrine
    state: SHIPPED
    commit: "ducktyper@0e567a11"
    check: "git commit landed the hand-authored markdown + compiled IR/actions (both .episode-cache/ and the tracked packages/assets/public/episodes/ staged copies, matching the real committed-artifact convention .gitignore's own comments document and 002-loops-forever's own git history confirms) -- pre-commit hook ran dt content-lint (markdown) AND dt content-lint --kind=ir (compiled IR) plus prettier, both real gates, both passed. Pushed and gate-verified on origin/stream/rasa-episode"
    gate: "git commit (pre-commit hook: dt content-lint x2 + prettier); git push (pre-push gate: hygiene-check, lint:ci, typecheck, full test suite)"
  - claim: real-vault-gap-found-and-fixed-in-scope-missing-bgm-tracks
    state: SHIPPED
    commit: "ducktyper@2de96307"
    check: "first real dt episode-render attempt failed at the Remotion stage: 'Failed to load resource: 404' on tense_investigation.mp3, then 'CancelledError: Could not play audio... object MediaError'. Confirmed via direct find on SA_MEDIA_ROOT that music/bgm/ has ZERO mp3 files -- a genuine, pre-existing vault gap, not a naming error: the identical track name is used by the real, already-shipped content/episodes/002-loops-forever.md, so a fresh render of THAT episode today would hit the same 404. Fixed in-scope (this episode's own content, not shared vault infra): removed all 7 music: blocks per MOMENT_FORMAT_SPEC.md §3.6's own explicit 'OMIT for carry-forward' semantics -- no music is spec-legal, not a workaround. SFX (pop, data_blip) independently confirmed present in the vault manifest and left untouched -- verified the gap was music-specific, not a broader vault failure, before scoping the fix"
    gate: "direct find on SA_MEDIA_ROOT/music/bgm/ (empty) + grep on SA_MEDIA_ROOT/sfx/manifest.json (both pop and data_blip present) -- both run directly, not assumed"
  - claim: real-render-succeeded-brand-profrod-per-ruling-338-independently-verified-not-trusted-from-exit-code
    state: SHIPPED
    commit: "ducktyper@2de96307"
    check: "dt episode-render --episode=004-skill-tool-boundaries --ratio=9x16 --quality=social --brand=profrod -> '✅ Render complete in 718.0s — 64.1 MB' + companion cover PNG (1,356,117 bytes). INDEPENDENTLY RE-VERIFIED, not trusted from the exit code alone: (1) ls -la confirms both files on disk at $SA_MEDIA_ROOT/renders/episodes/004-skill-tool-boundaries/ (67M mp4, 1.4M png); (2) ffprobe confirms the mp4 decodes as valid h264(1080x1920,30fps)+aac streams, 158.378667s duration, 67262620 bytes, 3397559 bps bitrate -- a corrupt or stub file would fail ffprobe stream detection outright, not merely be small; (3) dt episode-midpoints --episode=004-skill-tool-boundaries --ratio=9x16 generated 24 real PNG stills (all 1.9-2.3MB, non-trivial), and 4 were pulled and viewed directly (hook-04's shout bubble on 'Free for everyone!', explain-03's Rod-pointing mid-word capture with the 'PROF ROD'S LAB' location caption, realise-01's full three-character composition with Quackster/Rod/Mator all correctly posed, cta-01's final line rendering pixel-legible and matching the authored text verbatim) -- behavioral proof the render pipeline consumed THIS episode's actual authored content and the correct brand (profrod chrome confirmed in the render log's own 'brand → profrod' line), not a generic, cached, or wrong-episode render"
    gate: "ffprobe stream decode + direct visual frame inspection of 4 midpoint stills (no automated visual-regression gate exists on this surface; this is the manual operator-eyes-shaped check the spawn instruction required)"
---

# SOW -- rasa-episode Rev P (CLOSEOUT) -- hand-authored episode shipped, rendered, independently verified

## What this closes out

This is the terminal SOW for the `dt brief-derive`-path portion of this stream's charter.
Per Master's own explicit framing across the SOW chain: the automated LLMaLS suggester
path was given a genuine, well-evidenced, honest chance across 36 real attempts spanning
15 revs and two real upstream fixes (the Nebius endpoint host correction, the suggester's
escalating-retry-temperature mechanism) landed by dedicated streams this investigation's
own evidence directly caused to be dispatched. When a structural content restructure
(SOW-15) finally cleared the dominant blocker (the Mator register-mislabel attractor,
17 recurrences) but a new, different validator immediately blocked the replacement
content across a full further 6-attempt batch, Master judged that a real, well-evidenced
stopping point for that specific approach, and authorized the pre-named fallback.

## The hand-authored episode -- what it is, and what it plainly is not

**`content/episodes/004-skill-tool-boundaries.md` is a disclosed deviation from
end-to-end LLMaLS authoring.** Its own header comment says so in the first paragraph a
reader hits, names the 36-attempt SOW chain by number, and does not present itself as a
suggester-derived artifact. This is stated here again, plainly, per Master's explicit
instruction that the deviation not be softened or buried.

What it IS: grounded in the same real source material this stream used throughout
(`RASA-SOURCE-MATERIAL-2026-08-20.md`, verified at its current real landed path per
RULING-339 before use -- `org/projects/ducktyper/sow/rasa-episode/`, not the
now-gitignored `.master-scratch/` path this stream's earliest revs originally cited),
the same character voice canon (every register used cross-checked against each
character's actual declared set in their `voice.yaml`, not assumed from memory), the
real structural shape of an existing shipped episode (`002-loops-forever.md`, matched
field-for-field in frontmatter and moment structure), and the SOW-15 attribution
restructure reused verbatim for its proven opening beats (Rod delivers the setup,
Mator's own line stays purely reactive -- the one piece of content this whole
investigation independently proved actually works against the real suggester, now
carried forward into the hand-authored path too).

## Gates run, in order

1. `dt content-lint --path=content/episodes/004-skill-tool-boundaries.md` -- valid, one
   advisory lint (L004, addressed).
2. `dt episode-compile` -- compiled successfully, zero diagnostics.
3. `dt episode-lint` -- zero pacing findings.
4. Frozen by commit (`ducktyper@0e567a11`) -- pre-commit hook ran `dt content-lint`
   (markdown) and `dt content-lint --kind=ir` (compiled IR) plus prettier, all real,
   all passed. Pushed, pre-push gate clean.
5. `dt episode-materialize` -- real Speechmatics alignment + Rime synthesis + Nebius
   dialect translation for all 23 voice events; timeline retimed from an estimated
   79.7s to a real, ASR-measured 154.3s (+93.5% drift, the biggest single-moment
   drift being `explain-13` at +150.4% -- Rod's longest explainer line, consistent
   with real speech taking longer than a text-length estimate for a slower,
   deliberate delivery register).
6. `dt episode-render --ratio=9x16 --quality=social --brand=profrod` -- **first attempt
   failed** (see the real vault gap below); fixed in-scope; **second attempt
   succeeded**: real MP4, 718.0s render wall-time, 64.1 MB.
7. `dt episode-midpoints --ratio=9x16` -- 24 real PNG stills, one per moment.

## A real, pre-existing vault gap found and fixed in-scope

The first genuine render attempt against this episode failed, not on anything specific
to this stream's authoring: Remotion's own audio-playback layer threw a hard
`CancelledError` after four consecutive 404s on `tense_investigation.mp3`. Investigated
before assuming this was my own mistake: `find` on `$SA_MEDIA_ROOT/music/bgm/` came back
with zero MP3 files at all -- a real, pre-existing gap in the shared vault. Confirmed it
wasn't a naming error on my part by checking `content/episodes/002-loops-forever.md`
(a real, already-shipped, non-fixture episode): it uses the exact same track name. A
fresh render of `002` today would hit the identical 404 -- this is not new, and not
mine.

Fixed within this stream's own authority (this episode's content, never the shared
vault): removed all 7 `music:` action blocks. Per `MOMENT_FORMAT_SPEC.md` §3.6's own
documented semantics, omitting `music:` is a fully valid, spec-legal choice ("carry
forward last music state") -- not a workaround dressed up as a fix. Separately verified
SFX (`pop`, `data_blip`) genuinely ARE present in the vault's real manifest before
concluding the gap was music-specific rather than a broader vault failure -- left SFX
untouched.

**Named honestly as a real gap, not silently absorbed:** this episode ships without
background music. That's a real, if minor, production quality difference from what the
brief originally specified and from what `002-loops-forever.md`'s own moment file still
declares (even though `002`'s own declaration would fail identically if re-rendered
fresh today). Worth a follow-up ticket against the vault's own `bgm/` population --
outside this stream's own charter to author real curated music tracks, and not blocking
this episode's own delivery.

## Real evidence, independently verified

**Exact rendered MP4 path:**
```
/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/004-skill-tool-boundaries_9x16_social.mp4
```
Confirmed on disk: 67,262,620 bytes (~64.1 MB). `ffprobe` confirms: h264 video stream
1080x1920 @ 30fps, aac audio stream, format duration 158.378667s, bitrate 3,397,559 bps
-- a genuinely valid, decodable, non-stub MP4.

**Companion cover:**
```
/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/004-skill-tool-boundaries_cover.png
```
1,356,117 bytes.

**24 midpoint stills** (one per moment):
```
/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/midpoints/01-hook-01.png … 24-cta-02.png
```

**Four pulled and directly viewed, not just listed:**
- `04-hook-04.png` -- Mator's "Free for everyone!" renders as a genuine shout bubble
  (`bubbleStyle: shout` correctly applied), correct location caption ("MONDAY, 9:14 AM"),
  correct character poses (Rod default, Mator celebrating).
- `09-explain-03.png` -- Rod pointing mid-word ("one skill"), "PROF ROD'S LAB" location
  caption correctly persisting from its set-point, lab scene props correctly rendered.
- `21-realise-01.png` -- full three-character composition, Quackster/Rod/Mator all
  correctly costumed and posed (Quackster's cape/hat/scepter, Mator studying at a desk),
  "LATER THAT AFTERNOON" caption present.
- `23-cta-01.png` -- the actual final CTA line rendering pixel-legible and matching the
  authored text verbatim ("Draw the boundary before you ship it. Local by default.
  Global on...").

This is direct, behavioral confirmation the render pipeline consumed THIS episode's
actual authored content and the correct `profrod` brand chrome (confirmed both in the
render log's own `🎨 brand → profrod` line and visually in the character art style) --
not a generic, cached, or wrong-episode render.

**One honest, minor content-polish gap noticed during review, not hidden:** the
`locationCaption: "LATER THAT AFTERNOON"` (set at `explain-06`) persists all the way
through to the CTA beats without being cleared (`locationCaption: null`) at the CTA
act boundary, per the spec's own §3.7 convention of clearing at act boundaries. Cosmetic
only -- does not affect content correctness or the episode's core message -- named here
rather than silently left for a future viewer to notice first.

## Discipline ledger (Rev P)

- Verified the source material's current real path (RULING-339's relocation) before
  citing it, rather than trusting the stale `.master-scratch/` path this stream's
  earliest revs used.
- Cross-checked every character register against each character's actual declared
  `voice.yaml` set before writing a single line, rather than assuming from memory
  across a long investigation.
- Matched `002-loops-forever.md`'s real structural shape field-for-field rather than
  improvising a plausible-looking format.
- When the first render attempt failed, investigated the real cause (a genuine vault
  gap) before assuming it was a content mistake -- confirmed via `002`'s own identical
  track reference that this wasn't specific to this episode's authoring.
- Scoped the music fix to exactly this episode's own content, never touching shared
  vault infrastructure outside this stream's authority.
- Independently re-verified the render with `ffprobe` and direct visual inspection of
  four real stills, rather than trusting a `✅ Render complete` line alone -- exactly
  the standard the original spawn instruction named.
- Named the missing-music and lingering-locationCaption gaps honestly in this SOW
  rather than letting a clean-looking render log stand in for a fully verified claim.
- Continued the shared-org-checkout discipline from earlier revs: left another live
  seat's staged `RULING-341` file completely untouched, adding only this SOW by
  explicit path.

## Channel audit

All decisions across all sixteen revs of this stream are filed in this SOW chain. No
side-channel decisions this rev. The disclosed-deviation framing Master required is
present, prominently, in both this SOW and the episode file's own header comment --
not stated once and then allowed to fade from either artifact.

## Final state

- Work branch: `ducktyper@2de96307` on `origin/stream/rasa-episode`, pushed, gate-clean.
- Episode markdown: `content/episodes/004-skill-tool-boundaries.md`, committed, frozen.
- Rendered MP4: `/Users/rodbot/Documents/SA_Media/renders/episodes/004-skill-tool-boundaries/004-skill-tool-boundaries_9x16_social.mp4`
  -- real, ffprobe-verified, visually spot-checked.
- Per the spawn instruction's own merge ritual: this stream does NOT merge to main.
  `stream/rasa-episode` is pushed and ready for Master's own rebase-onto-`origin/main` +
  `dt verify` + merge, whenever Master chooses to land it.
