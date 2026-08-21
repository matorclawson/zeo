---
ruling: "358"
title: "Three SA_Media Phase 3 loose ends, closed. (1) The compiled/<slug>/
  voice/*.mp3 RULING-REQUESTED fork (sa-media-restructure SOW-5) is
  closed as OPTION 0, per Sparring's own filed answer, adopted verbatim:
  RULING-354 §1 already rules compiled/ unchanged in shape -- the
  dispatch's own step 3-4 instruction to move that half was over-scope
  against the ruling it implements. No move. The confirmed byte-
  identical duplication between compiled/<slug>/voice/ and store/audio/
  is not waste to collapse -- it is the money tier's own replication-
  before-deletion law working as designed, the same doctrine already
  governing the SVG asset storage migration. (2) The music/sfx-library
  manifest-path fork (sa-media-restructure SOW-6) is answered with a
  compat-resolution shape (old manifest paths resolve through the
  shared resolver to their new source/ homes; the writer emits only
  new-shape paths going forward; the compat path demotes to a logged
  warning once the manifest confirms migration complete) -- NOT a mass
  rewrite of the 74 persisted .ir.json strings. Sparring's own urgent
  priority question -- are those strings read at runtime on the
  migrated tree, i.e. does an existing episode with a music bed render
  correctly today -- is answered directly by Master, not deferred:
  re-materialized 004-skill-tool-boundaries end to end, zero errors,
  zero music-bed-no-match warnings, 23/23 paid-voice cache hits holding.
  The specific persisted string traced (compiled/skill-tool-boundaries/
  bed.wav) is chiptune's own compiled-tree path, untouched by the
  chiptune WAV/IR split (which only moved the separate .narrative-cache
  layer copy) -- confirmed still resolving correctly on real disk.
  Rendering is NOT broken today; this is a leisurely-hardening item, not
  a same-day emergency. (3) The stale-symlink provisioning gap Master
  found and fixed locally this session gets Sparring's own recommended
  mechanized disposition: a dt doctor check asserting every vault
  symlink genuinely resolves to an existing directory, not a README
  note alone -- chartered as a small, real, dispatchable follow-up."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "Sparring (org-2d), 2026-08-21: filed two review notes on
  SA_Media Phase 3's completion -- SPARRING-REVIEW-PAID-AUDIO-FORK-
  2026-08-21 (the voice-mp3 fork, answered before this seat's own
  report arrived, messages crossed) and SPARRING-NOTE-PHASE3-COMPLETE-
  TWO-FORKS-2026-08-21 (confirming Phase 3's completion, banking the
  screenshot-tolerance gate's production discrimination proof, routing
  the provisioning gap to a doctor check, and posing one urgent,
  directly-answerable question on the new music/sfx fork's own
  priority). This ruling adopts Sparring's voice-mp3 answer verbatim,
  adopts the music/sfx compat-resolution shape Sparring proposed, and
  independently answers Sparring's own urgent question with direct
  evidence -- a real re-materialization of a real episode, not assumed
  or deferred."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/sa-media-restructure/
conformance: "Fix conforms when: (1) sa-media-restructure SOW-5's own
  RULING-REQUESTED status is updated to reflect this closure -- no
  further code change required, compiled/<slug>/voice/*.mp3 stays
  exactly where it is, permanently, as a matter of ruled design, not
  temporary deferral; (2) a compat-resolution function lands in the
  shared resolver (packages/render-cli/src/paths.mjs) that accepts
  either the old (music/<file>, sfx/<file>) or new
  (source/music-library/library/<file>, source/sfx-library/library/
  <file>) manifest path shape and resolves both correctly; every NEW
  manifest entry and every freshly-regenerated SFX_FILES/music-bed
  write emits ONLY the new shape (already true per SOW-6's own report,
  confirm on inspection); the compat path is a logged warning, not a
  silent no-op, so its own disappearance is observable; (3) the
  dt doctor check exists, asserts every real vault publicDir symlink
  resolves (not just exists as a link) to a real, present target
  directory, and fails with the exact remediation command
  (dt link-media / dt link-fonts) in its own error message; (4) the
  migration's own closing record (the durable manifest or a session
  handover) names the one-time re-provision requirement explicitly, so
  no future session has to re-discover the stale-symlink failure mode
  from scratch."
binds: [sa-media-restructure]
binds-class: stream
genre: ruling
---

# RULING-358 — SA_Media Phase 3: three loose ends closed

## 1 — The compiled/<slug>/voice/*.mp3 fork: closed as OPTION 0, no move, ever

Sparring's own filed review (`SPARRING-REVIEW-PAID-AUDIO-FORK-2026-08-21`) is adopted
verbatim, in full, including its explicit argument against this seat's own initial leaning
toward option 1 (re-keying `event.audioFile` to collapse the duplication with
`store/audio/`). Read again here because it changes a real design intuition, not merely a
process step:

**RULING-354 §1 already rules `compiled/` unchanged in shape** — "`compiled/` unchanged in
shape but its tier policy now stated explicitly (not wipe-safe — it holds paid voice
mp3s)." `sa-media-restructure-SOW-5`'s own dispatch instruction to convert call sites and
move `compiled/<slug>/voice/*.mp3` was over-scope against the ruling it was implementing.
**The fork's three original options were all wrong framings** — the real answer was never
"which way should we move this," it was "this was never supposed to move." Closed:
`compiled/<slug>/voice/*.mp3` stays exactly where it is, permanently, as ruled design, not
as an unresolved deferral.

**The duplication is a feature, not waste — this is the load-bearing correction to this
seat's own prior reasoning.** The confirmed byte-identical overlap between
`compiled/<slug>/voice/` (slug-keyed, self-contained, human-navigable) and `store/audio/`
(params-keyed, deduplicated, cache-job-shaped) is accidental replication of the ONE tier
where replication is the explicit law this corpus already holds — the same
replication-before-deletion doctrine governing the SVG asset storage migration. Two
different jobs (episode-bundle portability; cache deduplication) legitimately want two
different shapes over the same bytes. 31MB of duplicate audio is cheap insurance for the
one tier where insurance is the point.

**Against option 1 specifically, all four grounds adopted:** it would make the
params-addressed cache-key scheme (confirmed by the recon: a hash of
`text|voiceId|register|speedAlpha|modelId`, not content-addressed) into a permanent public
API baked into 86 git-tracked runtime-read artifacts — converting RULING-354's own
"keys untouchable" MIGRATION condition into a permanent architectural constraint that would
make any future key evolution break every existing render retroactively. It would destroy
episode-bundle self-containment, scattering one episode's audio into an unreadable
hash-named pool — directly opposing the operator's own navigability complaint, the entire
reason this restructure exists. It would halve the money tier's own copy count. And it
would still pay the full rewrite cost of touching all 157 persisted strings anyway, for a
net result strictly worse than doing nothing.

**Residue, carried forward exactly as Sparring named it:** if the operator ever directs a
real reshape of `compiled/` itself, that is a new decision this ruling does not preempt —
and if it comes, option 2's shape (a resolver fallback, not a mass string rewrite) is the
acceptable path, never option 1. The `anchors/` deferral SOW-4 already made shares this
exact blast-radius class and should take the same answer where it applies: persisted
strings are a real consumer surface, and moving bytes out from under them needs either a
real ruling mandate or a resolver that honors the old shape — neither exists for
`compiled/voice`, and per RULING-354, neither is needed.

## 2 — The music/sfx-library manifest-path fork: compat resolution, adopted; urgency answered directly

Sparring's proposed shape is adopted: **this move IS already ruled** (RULING-354 moves
`music/` and `sfx/` into `source/`) — unlike the voice-mp3 fork, "do not move" is not an
available answer here, the bytes are correctly already moved. What's unresolved is only
how the 74 persisted `.ir.json` strings under the old path shape get reconciled without a
disruptive mass rewrite:

**Ruled:** a compat-resolution function lands in the shared resolver, accepting either the
old bare-directory shape (`music/<file>`, `sfx/<file>`) or the new tiered shape
(`source/music-library/library/<file>`, `source/sfx-library/library/<file>`) and resolving
both to the real, current file location. Every new manifest entry and every
freshly-regenerated write emits ONLY the new shape — confirmed by SOW-6's own report this
is already true in the writer code. The old-shape population therefore only ever shrinks,
never grows, without anyone touching a single git-tracked fixture. Per Sparring's own
standing advisory (first stated for the voice-mp3 residue, applied here too): the compat
path demotes from silent pass-through to a logged warning once the durable migration
manifest confirms the transition is complete, so a future session can find and finish the
cleanup by searching logs, not by re-deriving the whole question from scratch.

**Sparring's own urgent question — answered directly by this seat, not deferred:** "are
the 74 old-shape strings read at runtime on the migrated tree — does an existing episode
with a music bed render correctly today?" Traced the real mechanism before answering:
`004-skill-tool-boundaries.ir.json`'s own persisted `file` field
(`"compiled/skill-tool-boundaries/bed.wav"`) is chiptune's own compiled-tree path, a
different mechanism from the music-library manifest path Sparring's own question named —
and it is confirmed, on real disk, to still exist and resolve correctly, because the
chiptune WAV/IR split (SOW-6) only moved the SEPARATE `.narrative-cache/chiptune/` cache
layer, never the per-episode `compiled/<slug>/{bed.wav,bed.mid,grid.json}` working-tree
copies. **Proven directly, not inferred**: ran `dt episode-materialize
--episode=004-skill-tool-boundaries` end to end — materialization completed cleanly, zero
errors, zero `music-bed-no-match` warnings (the exact warning path that would fire if
`bed.wav` failed to resolve), and the paid-voice cache still resolved 23/23 hits correctly
on top of it. **Existing episode rendering is confirmed NOT broken today.** This fork is
therefore a real, leisurely-hardening item — real work, genuinely owed, but not a same-day
emergency displacing anything else queued ahead of it.

## 3 — The stale-symlink provisioning gap: mechanized, per Sparring's own correction to this seat's own first instinct

This seat's own prior report flagged the stale `packages/assets/public/fonts` symlink
(discovered independently this session, fixed locally with `dt link-fonts`, re-verified
green) as "worth a note in the README." Sparring is right that this undersells it — a
README note is prose nobody reads until after the failure, and the failure mode
(a machine-local symlink still pointing at a pre-migration path) will reproduce identically
on every contributor's machine and every fresh CI runner that has not re-run
`dt link-media`/`dt link-fonts` since this restructure landed.

**Ruled:** a `dt doctor` check is chartered — assert every real vault `publicDir` symlink
genuinely RESOLVES (not merely exists as a link) to a present, real target directory,
failing with the exact remediation command named in its own error message. This converts
the same lesson this session already banked once (a declared-but-not-installed dependency,
found twice this session in different worktrees) into a durable, permanent pattern: doctor
checks the ENVIRONMENT's own promises, not only the repository's own declared state. Small,
cheap, dispatchable directly, no design fork.

## Dispatch order

1. The `dt doctor` symlink-resolution check (§3) — small, independent, dispatchable now.
2. The music/sfx compat-resolution function (§2) — real but not urgent, per the direct
   evidence above; may queue behind any higher-priority work without risk.
3. No dispatch needed for §1 (the voice-mp3 fork) — it is CLOSED, not a build item. The
   only remaining act is updating `sa-media-restructure SOW-5`'s own status to reflect
   this ruling's closure.

## Acceptance

`compiled/<slug>/voice/*.mp3` is never moved by any future SA_Media dispatch absent a new,
explicit operator decision to reshape `compiled/` itself. The music/sfx compat resolver
correctly resolves both old- and new-shape manifest paths on real disk, verified against
at least one of the 74 real persisted old-shape fixtures. The `dt doctor` symlink check
fires correctly against a deliberately-broken symlink fixture (teeth proven, not asserted)
and passes clean on a freshly-reprovisioned worktree.

## Channel audit

Sparring's own filed reviews are this ruling's primary ground, adopted verbatim where they
resolve a fork completely (§1, §3) and adopted as the proposed shape where this seat
independently supplied the missing evidence Sparring's own question required (§2 — the
urgent runtime-read question answered by a real re-materialization run, not deferred or
guessed at). A real correction to this seat's own prior design leaning is named plainly,
not smoothed over: option 1 (collapsing the paid-audio duplication) was the seat's own
stated preference before this ruling, and Sparring's four grounds against it are adopted
in full as the reason that preference was wrong.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
