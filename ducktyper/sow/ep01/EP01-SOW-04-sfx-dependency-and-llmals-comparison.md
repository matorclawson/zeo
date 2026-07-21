---
project: ducktyper
sow: ep01
rev: d
n: 4
schema_rev: 14
created: 2026-07-21
updated: 2026-07-21
supersedes: c
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-ep01
branch: feat/ep01
last_host: ENG-UK-0006
last_head_sow_repo: bdd9cc4
last_head_work_repo: bebbe598
issue_first: true
ledger:
  - claim: why-meetings-compiles-clean
    state: SHIPPED
    commit: bebbe598
    check: "make episode-compile episode=why-meetings -> 0 warnings, 1 non-blocking lint (L006, deferred to render by operator)"
---

# SOW — EP 01 · Rev d — render-blocked on a cross-stream asset dependency; two scope items for Master

> **Created:** 2026-07-21 · **Last-updated:** 2026-07-21 · **Status:** RULING-REQUESTED
> Supersedes rev-c. The golden episode is authored, compiles clean, and renders ~40% of frames
> before blocking on audio assets that another stream owns. This SOW does NOT claim success —
> success requires an END-TO-END render, which is fenced on a dependency. It raises that
> dependency to Master, hands the owning stream concrete needs, and surfaces a reframed goal the
> operator named in-session (the LLMaLS comparison). Two questions for Master, both below.

## 0. STATUS, STATED HONESTLY: authored + compiling, NOT done
- **SHIPPED (ledger):** `why-meetings.md` compiles clean (`bebbe598`), five beats conforming to the
  ratified directive (`SPARRING-DIRECTIVE-EP01-GOLDEN-EPISODE.md`), all 22 voice clips synthesize,
  `frontier-02` code-narration generates via stage 05.4.
- **NOT SHIPPED:** end-to-end render. The render reached frame 2916/7289 (~40%) then 404'd on a
  missing SFX asset. We cannot claim EP 01 done until it renders start to finish. This is fenced,
  not failed — the fence is a cross-stream asset dependency, below.

## 1. QUESTION 1 FOR MASTER — the SFX cross-stream dependency (sequencing)
**The finding (operator-confirmed):** episodes historically carried NO sfx. The schema SUPPORTS
sfx (`SFX_NAMES` enum: data_blip, explosion, typewriter, pop), but the ASSET LIBRARY does not exist
yet — a separate stream, **sfx-vault** (board: RULING-REQUESTED, SELF-CORRECTION, rev 3), is building
it. So a moment authoring `sfx: [{name: data_blip}]` compiles (the enum is valid) but 404s at render
(the .mp3 does not exist in the vault). This is presence-vs-behavior at the ASSET layer: the enum
value is present, the asset's behavior (a playable file) is absent.

**What I did:** cut the one `sfx` (data_blip on disrupt-02) from EP 01 — it was coverage-driven, not
story-driven (Mator's line needs no blip), and the directive says a feature must earn its beat or be
cut. EP 01 ships SFX-less for now, consistent with every prior episode.

**The ask:** Master sequences the ep01 ↔ sfx-vault dependency. Options I see (Master rules): (a) EP 01
ships SFX-less now, SFX added in a later rev once the library lands; (b) EP 01 waits on sfx-vault
(NOT my lean — it fences the golden episode on another stream); (c) a coverage carve-out. My lean: (a).

## 2. NEEDS HANDED TO sfx-vault (the diary/coordination half — concrete, so the work is useful)
From authoring EP 01 against the SFX seam, what the golden episode (and the template) will want from
the SFX library, so sfx-vault builds to a real consumer:
- **The 4 enum names need real assets:** `data_blip`, `explosion`, `typewriter`, `pop` — at minimum
  these, since the schema already promises them and an episode can author them today and 404 at render.
- **The render treats "optional" sfx as a HARD 404, not a skip.** The preflight WARNS "nice-to-have,
  render proceeds silent" but Remotion then hard-fails on the missing file mid-render (frame 2916).
  So "optional" is not actually optional at render time — either the asset must exist, or the render
  path must truly skip a missing optional sfx. This is a real bug at the seam sfx-vault owns or borders.
- **Asset resolution is worktree-fragile:** `packages/assets/public/audio/sfx/` exists in the bundle
  tree but the vault has no `audio/sfx/`; 002 references data_blip and renders, so there IS a working
  resolution path I could not locate from ep01's side. sfx-vault should document the canonical asset
  path + the link target (`make link-media` did not scaffold a working `audio/sfx/`).

## 3. QUESTION 2 FOR MASTER — the LLMaLS comparison mandate (reframed goal, operator-named)
**The operator named the actual north star in-session:** the goal is that ALL episodes generate through
**LLMaLS from a BRIEF ALONE** (no moments markdown). EP 01 hand-authored via moments is a
STATE-OF-THE-ART EXAMPLE that LLMaLS currently lacks. So EP 01 has a deliverable I did not carry in
rev-c: **render EP 01 TWICE —**
1. **the moments-markdown version** (this SOW's `why-meetings.md`), and
2. **a pure-brief LLMaLS version** — generated only from the producer note / brief I was originally
   given, WITHOUT the moments markdown —
**then COMPARE the two** to learn how to improve LLMaLS. The moments version is the reference; the gap
between it and the LLMaLS output is the signal.

**Why this needs Master:** it crosses into the **llmals** stream's scope (board: llmals-hud, and the
LLMaLS pipeline). It is a real scope expansion of ep01 (a second render path + a comparison artifact),
and the comparison's home (ep01? llmals? a joint recon?) is Master's to sequence. My lean: ep01 owns
producing BOTH renders of THIS episode (I have the brief and the moments), and the comparison/learnings
land as a joint artifact llmals consumes. But I do not self-authorize crossing into llmals — I raise it.

## 4. THE MUSIC FILENAME FIX (recorded, small, mine)
The render also flagged missing music `Silent Forest.mp3` (hook-01, human-04, auto-picked by
`mood: contemplative`). Operator correction: the real asset is **`04 - Silent Forest.mp3`** (numeric
prefix), not `Silent Forest.mp3` — my mental model of the name was wrong. The `mood`-auto-pick resolves
to a real track; the name mismatch is the issue. Fix at the next authoring rev once render path is
unblocked (either correct the reference or confirm the auto-pick resolves the prefixed name).

## 5. PAID LESSONS THIS SESSION (for the diary — learnings/, owed at close)
1. clean working tree ≠ committed (confirm a path by `git log -- <path>`, not tree state) — cost 6 blocks.
2. case-insensitive FS masks a case-mismatched path; `git add` no-ops rc=0 on the wrong case.
3. escalate at diagnostic block 3, not block 8 (the §3 analysis-paralysis guard should have fired).
4. `npm ci` rc=0 ≠ complete install (a partial install returned 0; `rm -rf node_modules && npm ci` cured it).
5. **`present_files` is the relay — "I wrote it" ≠ "you have it."** Claimed a deliverable I never presented;
   the operator caught it. Same root as #1: read the ground, not my own intent.
6. **Verify what a make target COSTS/SKIPS before running it.** Claimed `episode-render-fast` was
   no-TTS-spend; it ran 21 Rime calls AND skips the 05.4 code-narrate stage a code-narrated episode needs.
   A causal claim about a paid operation, made from a target name instead of its recipe bytes.
7. **The enum is not the asset.** A schema-valid value (sfx name) can author and compile while its
   backing asset does not exist — presence-vs-behavior at the asset layer, only exposed at render.

## Channel audit
All findings, the two Master questions, the sfx-vault needs, and the paid lessons are filed HERE in the
SOW chain — none in chat. The `.ir.json` tracking ruling-request (operator raised) is a SEPARATE
forthcoming SOW, deferred by operator to after the episode; noted so it is not lost.

## Resume pointer
Blocked on Master's two rulings (§1 sfx sequencing, §3 LLMaLS comparison scope). Meanwhile ep01 can:
finish the moments-render end-to-end IF the music-name fix (§4) + a truly-skip-optional-sfx path clears
the render (the SFX is already cut, so the immediate blocker may be gone — a re-render tests it). The
episode source is durable at `bebbe598` on `origin/feat/ep01`. Also owed: the seven paid lessons to
learnings/, and the deferred `.ir.json` ruling-request SOW.
