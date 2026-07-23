---
sow: sfx-vault
rev: 8
n: 8
schema_rev: 16
project: ducktyper
created: 2026-07-23
updated: 2026-07-23
supersedes: 7
status: HELD
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 2de0c12
last_head_work_repo: b64cbac0
issue_first: true
cites: [RULING-058, RULING-019, RULING-008, RULING-052, RULING-007]
ledger:
  - claim: RULING-058-A3-freshen-directive-discharged-branch-current-on-b64cbac0-and-re-proven-green
    state: FINDING
    commit: b64cbac0
    check: "Four A3 steps in order, each proven. (1) git fetch origin. (2) Pre-merge enumeration git rev-list --left-right --count HEAD...origin/main -> '0 11' (ZERO commits of mine, 11 behind) and git merge-base HEAD origin/main -> 5cfe8ea4 == my own tip, so the freshen is a pure FAST-FORWARD: git merge --ff-only origin/main -> Updating 5cfe8ea4..b64cbac0, 8 files, +2039/-21, zero conflicts, NO ledger SHA rewritten (the reason A3 defaults to merge does not even arise). (3) RE-PROVE at full depth: make verify-full -> rc=0, 'verify-full complete: System is healthy', build stage ran (image cover-bundle.js 63.6mb emitted, brand DTS emitted); make doctor -> rc=0, 'Git: feat/sfx-vault-2@b64cbac0', 71 faces verified. (4) RECORDED here: freshened base b64cbac0 in the identity block, gate verdict in this check. Re-runnable: git -C <work_worktree> rev-parse HEAD -> b64cbac0 && make verify-full -> rc=0."
  - claim: vault-archive-restructure-shipped-operator-directed-18-zips-off-the-root-into-archives
    state: FINDING
    commit: 2de0c12
    check: "Operator directive this session (structure the vault to best practice). SA_MEDIA_ROOT is NOT version-controlled, so the check is the re-runnable disk proof, block SV-SCAF-10: ls /Users/riverar/Documents/SA_Media/*.zip -> EXACTLY 'fonts.zip music.zip' (no loose audio archives remain); ls archives/kenney | wc -l -> 9; ls archives/sonniss | wc -l -> 9; ls sfx -> 'credits library'. Moves were same-filesystem renames (26GB Sonniss instant, bytes untouched). music.zip and fonts.zip deliberately NOT moved - other lanes' files, recorded not touched (circle of control)."
  - claim: eight-pack-enumeration-verified-at-raw-bytes-586-audio-and-exactly-8-root-ogg-excluded
    state: FINDING
    commit: 2de0c12
    check: "sfx-ingest-v2.py dry-run (sha256 a0f54efe3eeafdf04e145f45707623f6bf2aac7cb1985aad7d8f3e66ada098e6), block SV-INGEST-12, WRITES NOTHING. Per-pack audio: casino-audio 54, digital-audio 62, impact-sounds 130, interface-sounds 100, rpg-audio 51, ui-audio 51, voiceover-pack 92, voiceover-pack-fighter 46 = 586, PASS against the SOW-03 measured expectation of 586. Root-level .ogg excluded as packaging: 8, PASS against expected 8, each named (4x Preview.ogg + voiceover-pack's Preview.ogg / 'Preview (Female).ogg' / 'Preview (Male).ogg' + fighter's Preview.ogg). kenney_music-jingles.zip present and EXCLUDED, reported not dropped (RULING-008 A1). Filenames read as BYTES from the zip central directory per RULING-019 s4; the script ABORTS loudly on any non-ASCII byte and did not fire - Kenney is ASCII-clean, the 0xF9 hazard is Sonniss-only as SOW-03 measured."
  - claim: intra-pack-id-collision-44-entries-in-voiceover-pack-fences-the-manifest-commit-ruling-requested
    state: FINDING
    commit: 2de0c12
    check: "SV-INGEST-12 complete enumeration: 44 collisions, ALL in voiceover-pack, ALL of the form <pack>/<slug> claimed by both 'Female/<name>.ogg' and 'Male/<name>.ogg' (e.g. voiceover-pack/1, voiceover-pack/you_win, voiceover-pack/war_medic). ZERO collisions in the other 7 packs. Structural cause read at bytes: 7 packs carry a single top dir 'Audio' (depth=1); voiceover-pack carries TWO ('Female', 'Male'), so RULING-019 s1a's <pack>/<basename-slug> is not injective there. Arithmetic cross-check: 92 = 44 colliding pairs (88) + 4 unpaired files (the two sides are NOT a perfect mirror; the 4 unpaired names are NOT enumerated by this run and I do not claim to know them). Manifest-wide uniqueness on what the run WOULD emit: 546 unique / 546 total PASS, and 546 = 586 - 44 + 4 anchors PASS. The script REFUSES --commit while any collision stands; it does not pick a scheme."
  - claim: grandfathered-four-resolve-to-files-that-exist-on-no-surface-found-recorded-not-fixed
    state: FINDING
    commit: b64cbac0
    check: "packages/voice/src/registries/index.ts:74-77 maps the four SFX_NAMES to audio/sfx/blip.mp3, explosion.mp3, typewriter-loop.mp3, pop.mp3, served by Remotion staticFile from packages/assets. But ls packages/assets/public/audio/sfx -> only .gitkeep + a 62-byte README; find packages/assets/public -type f -name '*.mp3|*.ogg|*.wav' -> EMPTY (SV-GRAND-09 H2/H3); find SA_MEDIA_ROOT -maxdepth 3 for those four basenames -> EMPTY (SV-SCAF-10 P2). So a render invoking any of the four 404s silently today. Regeneration is 'make sfx-generate' -> ElevenLabs -> operator credentials: a CLAUDE.md s8 checkpoint, NOT self-authorized. Recorded for Master; the four still map FIRST in the manifest at their contract paths because they are the enum's contract and the drift gate's anchor regardless of binary presence."
  - claim: package-lock-json-dirties-on-every-gate-run-foreign-wart-recorded-not-fixed
    state: FINDING
    commit: b64cbac0
    check: "git status --short showed ' M package-lock.json' at SV-FRESHEN-03; git diff -> ONE inserted line, '\"name\": \"@sa/lint-moments\"' into the existing packages/lint-moments workspace entry (12 diff lines total, no dependency added/removed/version-moved). Restored via git checkout -- package-lock.json before the merge (SV-MERGE-05 M2 empty), and the file did NOT appear in the fast-forward's 8-file list, so main's committed lockfile lacks the field npm auto-backfills. It reappeared after make verify-full (SV-GRAND-08 G0), which is the proof of mechanism: EVERY ducktyper stream's tree dirties on every gate run. Not my package, not my commit to make - recorded for the seat that owns the lockfile."
---
# SOW-08 - SFX-VAULT - freshened onto b64cbac0, vault restructured, increment one fenced by an intra-pack id collision

> **Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** HELD (RESTING per RULING-052 §1 — held on the ruling-request in §D)
> Supersedes SOW-07. Cites RULING-058 A3 (the freshen directive, discharged), RULING-019 (the id
> contract, whose §3 ground this SOW falsifies for one case without touching its decision),
> RULING-008 A1, RULING-052 (terminal state), RULING-007 (push scope).

## A. The freshen came first, because A3 post-dates my orders

My handoff said "cleared to build, go straight to increment one." Boot Block 1's first paste
carried something newer: RULING-058 **Amendment A3** landed at org `2de0c12` this session and
binds every ducktyper stream **at next contact**. This wake is that contact. The repo wins over
the handoff doc, so the four A3 steps ran before any build work.

The one thing worth recording for other streams: A3 defaults to **merge, not rebase**, because a
rebase rewrites branch SHAs that SOW ledgers cite by hash. For this stream the question did not
arise — the pre-merge enumeration showed **zero commits of my own** (`0 11`) and a merge-base
equal to my own tip, so the freshen was a pure fast-forward `5cfe8ea4 → b64cbac0`. No SHA in any
sfx-vault ledger was rewritten. A2 had said "sfx-vault-2: freshly provisioned, nothing to merge" —
true, and not in tension: that was a *merge-queue* deferral (nothing of mine to merge INTO main),
while A3 is the opposite direction (main INTO me). Both hold.

Re-proven at full depth on the new base: `make verify-full` rc=0, build stage ran, `make doctor`
rc=0 at `feat/sfx-vault-2@b64cbac0`. **A3 is discharged for this stream.**

## B. The vault restructure (operator-directed this session)

The operator directed that the archives be structured to best practice, noting they have not
managed an audio library this size. The shape I chose and executed:

    SA_MEDIA_ROOT/
      archives/kenney/     9 zips  (8 ingested + music-jingles, stored with its siblings,
                                    routing to the music lane unchanged per RULING-008 A1)
      archives/sonniss/    9 zips  (26GB — LOAD-BEARING storage, not clutter: RULING-008 F2
                                    rules the masters stay archived and extraction happens
                                    per-file at curation time, so this path is permanent
                                    and will be recorded in each Sonniss manifest entry)
      sfx/{library,manifest.json,credits}   the ruled three (008 A1 Fork 2)

`music.zip` and `fonts.zip` stay at the root: other lanes' files, recorded as candidates for the
same treatment, not moved by me. `sfx/manifest.json` was deliberately **not** stubbed — it lands
with the ingest so the scaffold cannot collide with the script's atomic write. No
`manifest-pending.json`, ever (008 A1 Fork 2: the `curated` flag inside the one manifest IS the
promotion mechanism). Music's own disk carries exactly the accretions A1 named as *not* the
contract; I mirrored the ruled list, not that disk.

## C. Enumeration: every number carries a cross-check that could have disagreed

The ingest is a fingerprinted downloaded script (never a heredoc — this stream paid three parse
errors for that), `--dry-run` by default, writing nothing. Its dry run is the veto point *before*
any mutation: the preview/commit split at file scale, which is the same lesson as this stream's
preview-is-not-a-gate push failure.

586 audio files across 8 packs, matching SOW-03's measurement exactly. 8 root-level `.ogg`
excluded as packaging, matching the expected 8 exactly, each named. Jingles present and reported
excluded. Filenames read as raw bytes from the zip central directory (019 §4) with a loud abort
on any non-ASCII byte — it did not fire, so the 0xF9 hazard is Sonniss-only, as SOW-03 measured.

One design fact for the record, visible in the sample ids: **the id is not the filename.**
`casino-audio/card_fan_1` points at `card-fan-1.ogg` — §1a slugifies the basename for the id
while the file keeps its shipped name. This is the same shape the grandfathered four already
have (`data_blip` → `blip.mp3`) and it is deliberate, not drift.

## D. THE FORK — RULING REQUESTED: the id contract is not injective inside a nested pack

**The bytes.** `<pack>/<basename-slug>` (RULING-019 §1a) produces **44 collisions**, every one of
them inside `kenney_voiceover-pack.zip`, every one of the form `voiceover-pack/<slug>` claimed by
both `Female/<name>.ogg` and `Male/<name>.ogg` — `voiceover-pack/1`, `voiceover-pack/you_win`,
`voiceover-pack/war_medic`, and 41 more (the complete enumeration is in the SV-INGEST-12 output
and reproducible from the script's sha). The structural cause, read at bytes: seven packs carry a
single top directory `Audio/`; `voiceover-pack` carries **two**, `Female/` and `Male/`. Zero
collisions exist anywhere else. Arithmetic: 92 files = 44 colliding pairs (88) + 4 unpaired — the
two sides are **not** a perfect mirror, and I have not enumerated which 4, so I do not claim to
know them.

**What this does and does not touch in RULING-019.** §3 ruled the Female/Male collision "MOOT
under pack namespacing" and ingested the voiceover packs as sfx **on merits**. That *decision* is
untouched and I am not asking for it back — pack namespacing does exactly what §3 said *between*
packs (`voiceover-pack-fighter/you_lose` and `voiceover-pack/you_lose` coexist cleanly). What the
bytes falsify is the ruling's stated *ground* for one case: the collision §3 dissolved was the
cross-pack one, and the intra-pack one survives it untouched. Per §3 of CLAUDE.md a ruling's
stated cause is a hypothesis to falsify against live bytes; this is that, filed rather than
worked around. §1c makes uniqueness a **gate**, so this cannot be shipped with a duplicate and
cannot be resolved by me: ids are the contract, and this same fork was escalated once before
(SOW-02).

**The options, with their costs.**

1. **STRIP-COMMON-PREFIX, then slugify what remains (my lean).** Define the id as
   `<pack>/<slug of the inner path after removing the pack's longest common directory prefix>`.
   For the seven `Audio/`-only packs the prefix strips to nothing and ids are **byte-identical to
   the dry run** — zero churn. For `voiceover-pack` there is no common prefix, so the path
   survives: `voiceover-pack/female_you_win`, `voiceover-pack/male_you_win`. It is unconditional,
   mechanical, depth-agnostic, needs no "if the pack is nested" special case, and keeps one pack =
   one archive zip (so `pack` still names a file in `archives/`). Cost, stated plainly: an id may
   then carry more than a basename, which stretches §1a's literal "basename-slug" wording — which
   is precisely why this is a ruling-request and not a decision I take.
2. **Split the pack namespace per top directory** — `voiceover-pack-female/you_win`. Reads well,
   but breaks the 1:1 zip↔pack invariant (`pack` no longer names an archive), and a pack that
   later gains a subdirectory silently renumbers its ids.
3. **Keep the basename, disambiguate only on collision.** Rejected in my lean on drift grounds: an
   id would then depend on what else happens to be in the pack, so adding a file could change an
   existing id — the opposite of the drift gate's purpose.
4. **Route the voiceover packs to the voice lane after all.** Named only for completeness: that is
   a supersession of §3's merits ruling, not an id fix, and I am not asking for it.

**SPLIT RECOMMENDED (not taken unilaterally — §7 forbids that).** The cut-line: land the **seven
unaffected packs** (494 files + 4 anchors = 498 entries) now, and `voiceover-pack` (92) when the
id contract is ruled. What makes this cut safe rather than a "v1 for now": **every option above
leaves the seven single-top-dir packs' ids byte-identical to the dry run**, so nothing landed
early can be invalidated by the ruling. The scope cut is still Master's call, so the manifest
stays unwritten until either the ruling or the split is granted.

## E. Findings for other seats (recorded, not fixed — circle of control)

- **The grandfathered four resolve to files that exist nowhere.** `SFX_LIBRARY` maps them to
  `audio/sfx/*.mp3`; the repo assets dir holds a `.gitkeep` and a 62-byte README, and the four
  basenames are absent from the vault too. A render invoking them 404s silently today — the
  fonts-class failure. Regeneration runs through ElevenLabs and operator credentials, so it is a
  §8 checkpoint, not mine to self-authorize. They still map first in the manifest: they are the
  enum's contract and the drift gate's anchor whether or not their bytes are present.
- **`package-lock.json` dirties on every gate run, fleet-wide.** npm backfills one `"name"` line
  into `packages/lint-moments` that main's committed lockfile lacks. Mechanism proven twice this
  session (dirty → restored → clean through the fast-forward → dirty again after `verify-full`).
  Every ducktyper stream will see this; it is one commit by whoever owns the lockfile.

Channel audit: all decisions, findings, and the ruling-request of this session are filed in this
SOW chain. Exceptions: none.

## F. Resume pointer

- Worktree `feat/sfx-vault-2` @ **b64cbac0** (freshened, A3 discharged), gate green at full depth.
- Vault restructured; `sfx/{library,credits}` exist and are EMPTY; `manifest.json` not yet written.
- **OPEN: the §D id-contract ruling-request.** It fences the manifest write only. An open question
  fences one direction, it does not halt the stream (BOOT §5) — but the only unfenced work left in
  increment one *is* the seven-pack ingest, which is the SPLIT the same section hands up. So this
  chain rests at HELD rather than manufacturing adjacent work.
- Instruments: `sfx-ingest-v2.py` sha256 `a0f54efe3eea…a098e6` (dry-run default, refuses `--commit`
  while any collision stands). v1 (`f3c8b089…e616a3cd`) kept as history — it aborted at the first
  collision; v2 enumerates all of them. Both are candidates for `org/tools/stream-instruments/`
  once one of them has proved a claim that landed (RULING-015 home rule); neither is filed there
  yet and neither went into a public tree.
- HAZARD unchanged: the branch tracks `origin/main` — always `git push -u origin feat/sfx-vault-2`,
  never bare.
- Standing gates: LC_ALL=C for analysis only; every count carries a cross-check that can disagree
  with it; preview and mutation are separate blocks, never `&&`-chained.
