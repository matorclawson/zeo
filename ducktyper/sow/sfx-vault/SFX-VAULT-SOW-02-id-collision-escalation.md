---
sow: sfx-vault
rev: 2
n: 2
schema_rev: 13
project: sfx-vault
created: 2026-07-16
updated: 2026-07-16
supersedes: 1
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault
branch: feat/sfx-vault
last_host: ENG-UK-0006
last_head_sow_repo: dcb4b00
last_head_work_repo: c029265f
issue_first: true
ledger:
  - claim: THE-RULED-ID-SCHEME-HAS-A-RESIDUAL-COLLISION-44-IDS-COLLIDE-AFTER-NAMESPACING-ALL-INSIDE-ONE-PACK
    state: FINDING
    commit: c029265f
    check: "bash /tmp/sfx-recon-kenney-v2.sh (sha 3914d62756acd3132784f653a0d5b15556e01945d0878b06d7d2ab6e53c8164d) §2b → total in-scope .ogg 594, distinct <pack>/<basename> ids 550, RESIDUAL COLLISIONS AFTER NAMESPACE 44. Field-based (awk -F'|' '{print $2\"/\"$1}' | sort | uniq -d), not substring. All 44 are voiceover-pack/* — the pack collides with ITSELF."
  - claim: root-cause-voiceover-pack-is-the-only-pack-with-two-content-dirs-female-and-male
    state: FINDING
    commit: c029265f
    check: "v2 §1 → every pack's top-level dirs: 7 packs = 'Audio' (single); voiceover-pack = 'Female Male' (two). Female/1.ogg and Male/1.ogg both reduce to basename '1' ⇒ id voiceover-pack/1 twice. An intra-pack collision is unreachable by a per-pack namespace, by construction."
  - claim: routing-both-voiceover-packs-out-drops-residual-collisions-to-zero
    state: FINDING
    commit: c029265f
    check: "v2 §2b residual list enumerated: all 44 entries match ^voiceover-pack/ ; voiceover-pack-fighter has a single Audio/ dir (v2 §1) and contributes 0 residuals. Excluding both voiceover packs ⇒ 6 packs, ogg 55+63+130+100+52+52=452 minus 4 root Previews = 448 sounds, residual 0 — the ruled scheme works as written."
  - claim: preview-ogg-is-root-level-packaging-not-content-and-the-exclusion-rule-is-mechanical
    state: FINDING
    commit: c029265f
    check: "v2 §1 → Preview.ogg at pack ROOT in 6/8 packs (impact-sounds and interface-sounds ship none); voiceover-pack ships THREE root previews (Preview.ogg, Preview (Female).ogg, Preview (Male).ogg). v2 §5 → all in-scope .ogg 594; under a content dir 586. Rule 'root-level .ogg = packaging, exclude' drops exactly 8, needs no judgement."
  - claim: all-eight-packs-ship-their-own-license-bytes-all-cc0-in-TWO-formats
    state: FINDING
    commit: c029265f
    check: "v2 §3 → 8/8 packs yield License.txt via unzip -p, each with a distinct sha256 (e.g. ui-audio 4f88ab3c…, casino-audio 3d9c53ac…); all 8 carry lic-url http://creativecommons.org/publicdomain/zero/1.0/. FORMAT SPLIT: impact-sounds + interface-sounds say 'Created/distributed by Kenney'; the other 6 say 'by Kenney Vleugels (Kenney.nl)' + an explicit 'License (Creative Commons Zero, CC0)' line that the first two lack. No pack needs an escalation for ambiguous provenance; the PARSER must handle both shapes."
  - claim: NO-PER-PACK-SOURCEURL-EXISTS-IN-ANY-SHIPPED-BYTE
    state: FINDING
    commit: c029265f
    check: "v2 §4 → every URL in ui-audio License.txt: creativecommons.org/publicdomain/zero/1.0/, support.kenney.nl, request.kenney.nl. Every .url shortcut across all 8 packs: http://www.kenney.nl/ and https://www.patreon.com/kenney/ — vendor-level, identical for every pack. A per-pack URL (kenney.nl/assets/<pack>) is NOT in the bytes; I know the pattern from memory and RULING-008 F2 bans sourcing it from there."
  - claim: SELF-CORRECTION-my-collision-attribution-map-had-a-substring-grep-bug
    state: FINDING
    commit: c029265f
    check: "v2 §2 printed '1 -> casino-audio casino-audio …' because grep -F \"$b|\" substring-matches switch1|ui-audio|… for b='1'. The MAP is unreliable for short names. The COUNTS are not: §2's 45 uses cut -d'|' -f1 | uniq -d and §2b uses awk field extraction — both field-based. Every number in this SOW rests on the field-based reads, not the broken map."
---

# SOW-02 — SFX-VAULT · the ruled id scheme collides with itself; one question resolves it

> **Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** `RULING-REQUESTED`
> Increment one halted before the first `mkdir`. Recon (read-only, 2 batches, both
> fingerprint-gated) found that `<pack>/<name>` — ruled in AMENDMENT 1 Fork 1 — produces **44
> duplicate ids**. The cause is one pack. A single routing question may resolve the whole thing
> without touching the ruling.

## A. The finding

AMENDMENT 1 ruled: *"New library ids are `<pack>/<name>` (`ui/click`, `interface/click`) —
mechanical, explicit, collision-proof by construction."* The premise was verified — **45
basenames collide across the 8 in-scope packs**, so the namespace is defending real ground, not
a hypothetical. But applied to the bytes it leaves **44 residual collisions**, and every one is
`voiceover-pack` colliding with **itself**:

| | count |
|---|---|
| in-scope `.ogg` entries | 594 |
| distinct `<pack>/<basename>` ids | 550 |
| **residual collisions after namespacing** | **44** |

**Root cause:** 7 packs ship a single content dir (`Audio/`). `voiceover-pack` ships **two** —
`Female/` and `Male/`. `Female/1.ogg` and `Male/1.ogg` both reduce to basename `1`, hence id
`voiceover-pack/1`, twice. A per-pack namespace cannot separate two files *inside* one pack;
that is a structural limit of the scheme, not a tuning parameter. Written literally, the
manifest would carry 44 duplicate ids and the SSOT would be self-contradictory at birth.

## B. The question that may dissolve it (my lean)

AMENDMENT 1's own reasoning for `kenney_music-jingles`: *"jingles are music-pipeline material;
silently ingesting them as sfx puts licensed content in the wrong pipeline, silently dropping
them loses it — routing is the third option and the right one."*

**`kenney_voiceover-pack` and `kenney_voiceover-pack-fighter` are voice lines,** not sound
effects: `war_medic`, `war_fire_in_the_hole`, `you_win`, `congratulations`, `mission_failed`,
spoken numbers 1–10 — recorded by a **female and a male performer**, which is exactly why the
pack is split by speaker and exactly what causes the collision. The org has a voice lane
(RULING-011, VOICE-CAST). The same logic that routed jingles to music routes these to voice.

**My lean: route both voiceover packs OUT of sfx ingest, as recorded observations for the voice
lane.** Consequences, deliberately:

- **Residual collisions → 0.** `<pack>/<name>` then works *exactly as ruled*, unamended.
- Increment one ingests **6 packs / 448 sounds** (`casino-audio` 55, `digital-audio` 63,
  `impact-sounds` 130, `interface-sounds` 100, `rpg-audio` 52, `ui-audio` 52 = 452, minus 4
  root-level `Preview.ogg`).
- The 146 voiceover sounds stay licensed, indexed by this SOW, and reachable by whoever owns
  voice — lost to nobody.

**If Master rules the voiceover packs STAY in sfx,** the id scheme needs an amendment and I do
not choose it. The narrowest mechanical option I can see: *the id is `<pack>/<path under pack
root, minus extension>`, slugified, with a **single** top-level content dir collapsed as
packaging and **multiple** dirs retained as semantic* → `ui-audio/click1` but
`voiceover-pack/female/1` and `voiceover-pack/male/1`. It is mechanical and falsifiable. It is
also a contract authored episodes inherit forever, so it is Master's call, not mine (§7).

## C. Two more forks, smaller

### C1 — `sourceUrl` has no byte-grounded per-pack value
RULING-008 F2: *"License + sourceUrl are populated AT INGEST from the bytes each pack ships …
never from memory."* The bytes ship **no per-pack URL**. Everything available is vendor-level
and identical across all 8 packs: `http://www.kenney.nl/` (from each pack's own
`Visit Kenney.url` / `Kenney.url`) and `https://www.patreon.com/kenney/`.

- **My lean: `sourceUrl: "http://www.kenney.nl/"`,** read from each pack's own `.url` file — it
  *is* a shipped byte and it *is* the pack's own declared source, merely not pack-specific.
  Recorded verbatim, including the `http://` the bytes actually carry (not silently upgraded to
  https). The alternative is `null` + a dated note, which discards a real fact. I lean vendor-URL
  over null; I flag it because "from the bytes" was written expecting a specific URL to exist.
- The filename differs per pack (`Visit Kenney.url` vs `Kenney.url`) — the parser globs
  `*Kenney.url`.

### C2 — `license` string normalization
All 8 packs carry the CC0 1.0 URL. Six say `License (Creative Commons Zero, CC0)`; two
(`impact-sounds`, `interface-sounds`) omit that line and say only `Created/distributed by
Kenney`. **My lean: `license: "CC0-1.0"`** (SPDX, matching music's `CC-BY 4.0` convention) with
`licenseUrl` carrying the verbatim `http://creativecommons.org/publicdomain/zero/1.0/` from the
pack's bytes — so the normalized value is always one dereference from its source. Flagged
because normalization is a small step away from memory, and the two-format split is exactly
where a lazy parser would silently mislabel a pack.

## D. What is ready to build the moment Fork 4 is ruled

- Layout `sfx/{library,manifest.json,credits}` (AMENDMENT 1 Fork 2), `raw/` as ephemeral
  staging, **no** `manifest-pending.json` — `curated: true` is the promotion mechanism.
- Exclusion rule, mechanical: **root-level `.ogg` is packaging** (drops exactly 8: six
  `Preview.ogg`, plus `Preview (Female).ogg` and `Preview (Male).ogg`).
- All content is `.ogg`; zero wav/mp3; **zero non-ASCII paths** in Kenney (Sonniss remains the
  known hazard). Slugify still applies — it is a no-op here, which is the cheapest possible
  proof it is correctly wired.
- Manifest entry shape, mirroring music's read shape: `id`, `file` (vault-relative), `pack`,
  `title`, `tags[]`, `durationSec` (ffprobe — FFmpeg 8.0.1 present per `make doctor`), `credit`,
  `sourceUrl`, `license`, `licenseUrl`, `uses`, `curated: false`.
- The four legacy ids (`data_blip`, `explosion`, `typewriter`, `pop`) stay flat and
  byte-unchanged, and are the drift gate's anchor (AMENDMENT 1, adopting SOW-01's proposal).

## E. Discipline ledger

1. **My collision map was wrong and my counts were not.** `grep -F "$b|"` substring-matched
   (`b="1"` hit `switch1|ui-audio|…`), so v2 §2's attribution is unreliable for short names.
   §2's total and §2b's residual analysis are field-based (`cut -f1`, `awk -F'|'`) and stand.
   Every number here rests on the field-based reads. **Fifth instrument error this session, one
   family: my probes are consistently sloppier than my reasoning.** The pattern is that I write
   a *convenience* matcher for a *precision* question.
2. **The check that caught the real finding was the adversarial one.** v2 §2b existed only to
   ask "does the ruling actually work?" — a section written to falsify Master's decision rather
   than implement it. It fired. Had I written the ingest against the ruling's letter, 44
   duplicate ids would have entered the SSOT and surfaced at increment two's drift gate, or
   worse, silently as a last-wins overwrite.
3. **Held the fence on `sourceUrl`.** I know the `kenney.nl/assets/<pack>` pattern well enough
   to type it. It is not in the bytes. It is not going in the manifest (C1).

**Channel audit:** all findings, leans, and ruling-requests from this session are filed in the
SOW chain (SOW-01 `dcb4b00`, this SOW). Exceptions: none.

## F. Resume pointer

- **Blocked on Fork 4** (§B): route the two voiceover packs to the voice lane, or amend the id
  scheme. 6-pack ingest is otherwise ready to write.
- Recon artifacts, both read-only and fingerprint-gated, re-runnable:
  `/tmp/sfx-recon-kenney-v1.sh` (sha `d4e348a9ec7e1b27c0439b588b8369d321b0acf09c9fc28d892fb427d4b978fe`),
  `/tmp/sfx-recon-kenney-v2.sh` (sha `3914d62756acd3132784f653a0d5b15556e01945d0878b06d7d2ab6e53c8164d`).
  Logs: `/tmp/sfx-kenney-inventory.log`, `/tmp/sfx-kenney-inv2.log`.
- Worktree `feat/sfx-vault` @ `c029265f`, gate green, **nothing built yet — zero code written.**
  Branch tracks `origin/main`: always `git push -u origin feat/sfx-vault`, never bare.
- `project: sfx-vault` added this rev, clearing SOW-01's `[project-backfill]` lint WARN. SOW-01
  is NOT retro-edited — it was published under sha `e6cd60b4…` and adjudicated at those bytes.
