---
sow: sfx-vault
rev: 3
n: 3
schema_rev: 13
project: sfx-vault
created: 2026-07-16
updated: 2026-07-16
supersedes: 2
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault
branch: feat/sfx-vault
last_host: ENG-UK-0006
last_head_sow_repo: 06a0edf
last_head_work_repo: c029265f
issue_first: true
ledger:
  - claim: SELF-CORRECTION-SOW-02-ASKED-A-QUESTION-SHAPED-BY-ONE-PACKS-ACCIDENT-THE-ID-IS-A-CROSS-LIBRARY-CONTRACT
    state: FINDING
    commit: c029265f
    check: "SOW-02 (06a0edf) Fork 4 asked how to resolve voiceover-pack's Female/Male collision — an id-scheme question scoped to 8 small packs, raised BEFORE reading 22G of Sonniss that the same scheme must serve. Operator's correction 2026-07-16. SOW-02's FINDINGS stand (they are byte facts); its FRAMING is superseded by this rev."
  - claim: THE-ID-LENGTH-FORK-QUANTIFIED-DERIVED-IDS-ARE-READABLE-AT-KENNEY-SCALE-AND-UNUSABLE-AT-SONNISS-SCALE
    state: FINDING
    commit: c029265f
    check: "bash /tmp/sfx-recon-xlib-v1.sh (sha e563ab02c6992075fc6ec142086e332c6001f98174135a8398862fd0d47708ac) §5 → KENNEY <pack>/<basename>: 586 ids, len min=14 median=26 max=44 (longest: voiceover-pack-fighter/choose_your_character). SONNISS <group>/<basename>: 609 ids, len min=37 median=96 max=185 (longest: 'Sonik Sound Library - Spatial Rain & Thunders/RAINMetl_Rain, Water Gurgling and Spraying in Gutter during Rainstorm, Distant Thunder Rumble_KS_Spatial Rain & Thunders-Surround_KSL_KS010'). AMENDMENT 1 rejected a renaming layer because a derived id IS readable — measured on Kenney, never tested on Sonniss."
  - claim: music-manifest-ALREADY-assigns-an-authored-id-distinct-from-the-file-path-the-precedent-exists-in-repo
    state: FINDING
    commit: c029265f
    check: "sed -n '1,25p' /Users/riverar/Documents/SA_Media/music/manifest.json → {\"id\": \"battle-theme-i\", \"file\": \"music/library/01. Battle Theme I (full).mp3\"}. The id is NOT derived from the filename; it is a slugified meaning-token, and the file is a location. RULING-008 orders the voice.yaml/music pattern applied to sound — this IS that pattern, shipped, in the repo, today."
  - claim: F2-PER-PART-FILELIST-PREMISE-FALSIFIED-BUT-THE-MECHANISM-SURVIVES-ONE-BUNDLE-WIDE-FILE-SHIPPED-NINE-TIMES
    state: FINDING
    commit: c029265f
    check: "bash /tmp/sfx-recon-xlib-v1.sh §3 → all 9 parts ship sha 1803c429333eed47, size 117834, name 'Game Audio GDC Bundle 2024 (Part 8) Filelist.xlsx' — byte-identical. bash /tmp/sfx-probe-filelist-v1.sh (sha 3b46a1cb31421201a525a0ff0e86c04fccb7b66ab500c0d4e1f155c7a174f410) §2 → all 10 probed publishers present in xl/sharedStrings.xml (Dramatic Cat/part1, InMotionAudio/part2, Pole Position/part3, Sculptunes/part7, Sonic Bat/part8, BluezoneCorp, Bryan Gold, Sonik Sound Library, Bolt, Eiravaein Works — each count 1). ONE bundle-wide filelist; the '(Part 8)' name lies; F2 is executable from one file, not nine."
  - claim: THE-FILELIST-CARRIES-A-PER-LIBRARY-URL-COLUMN-SO-SONNISS-SOURCEURL-IS-BYTE-GROUNDED
    state: FINDING
    commit: c029265f
    check: "sfx-probe-filelist-v1.sh §3 → sharedStrings headers: FILENAME | LIBRARY NAME | SUPPLIER | URL; first data row: guitar_ac_fx_006.wav | Ac Guitar FX | 3maze | https://sonniss.com/sound-effects/ac-guitar-fx/. SUPPLIER and LIBRARY NAME are SEPARATE fields — the dir name 'Dramatic Cat - SVD Dragunov' only approximates them. Resolves SOW-02 C1 for Sonniss from the bytes; Kenney still has no per-pack URL in any shipped byte."
  - claim: ENCODING-NEITHER-LOCALE-IS-SAFE-RAW-BYTE-0xF9-IN-FILENAMES-C-IS-LOSSY-UTF8-BREAKS-TEXT-TOOLS
    state: FINDING
    commit: c029265f
    check: "sfx-probe-filelist-v1.sh §4 → same zip, both locales: 219 entries each, 3 lines DIFFER. LC_ALL=C renders '7.62+?54R' (0 '#U' escapes — unzip SUBSTITUTES '?', so the name cannot be used to extract). LC_ALL=en_US.UTF-8 preserves 3 raw non-ASCII bytes; hexdump of the differing run → F9, a single byte, invalid UTF-8. Consequence measured: the UTF-8-locale grep silently skipped 24 .wav lines (585 vs the true 609). Ingest MUST read raw filename bytes (python zipfile), not either tool rendering."
  - claim: sonniss-is-609-wav-in-182-groups-not-the-uncurated-thousands
    state: FINDING
    commit: c029265f
    check: "sfx-probe-filelist-v1.sh §5 asserts the sum: total entries 818 = 182 dir + 609 .wav + 27 metadata (9 xlsx + 9 txt + 9 pdf). 22G / 609 ⇒ ~36MB per file: these are large multichannel masters (7.1.4 Atmos stems, long ambiences), not a large COUNT. Kenney 586 + Sonniss 609 = 1195 sounds total. RULING-008 F3's 'the uncurated thousands remain searchable library' overstates the corpus by ~an order of magnitude."
  - claim: ucs-covers-only-54-percent-of-sonniss-so-it-is-a-tag-vocabulary-not-a-naming-scheme
    state: FINDING
    commit: c029265f
    check: "sfx-recon-xlib-v1.sh §2 (corrected pattern ^[A-Z]{2,4}[A-Za-z]{0,10}_ — CamelCase CatIDs) → 328/609 = 54% carry a UCS CatID; 149 distinct CatIDs (AMBBird, GUNShotg, WATRFlow, VEHCar, OBJCont…). My earlier ^[A-Z]{3,6}[_-] found 17 and was wrong: it cannot match VEHFarm_. UCS answers TAGS (F2), it does not answer IDS."
  - claim: SELF-CORRECTION-my-585-count-was-wrong-and-I-asserted-that-instrument-sound-while-diagnosing-its-twin
    state: FINDING
    commit: c029265f
    check: "sonniss-v1 §8 reported 585 audio basenames under the shell's UTF-8 locale; xlib-v1 §1 under LC_ALL=C reports 609, and probe §5's sum (182+609+27=818) confirms 609. I told the operator '[8] is reliable (grep-based, byte-level)' in the same message where I diagnosed §2's locale death — a locale bug I had already found, trusted anyway, one section over. Seventh instrument error; every one is the same family."
---

# SOW-03 — SFX-VAULT · the id is a cross-library contract; SOW-02 asked it too small

> **Created:** 2026-07-16 · **Last-updated:** 2026-07-16 · **Status:** `RULING-REQUESTED`
> **Supersedes SOW-02** (`06a0edf`), which is NOT retracted — its findings are byte facts and
> stand. Its *framing* is what this rev corrects. Still zero code written; still nothing
> ingested. Three read-only recon batches, all fingerprint-gated and re-runnable.

## A. The self-correction

SOW-02 escalated a fork it framed as *"how do I resolve voiceover-pack's Female/Male
collision?"* — an **id-scheme** question, which is a **cross-library contract**, raised after
reading 8 packs totalling 8.8MB and before reading 22G of Sonniss that the same contract must
serve. The operator named it: *"you are now over optimizing for the specific situation of
kenney, and also what if we add new libraries and sounds?"* Correct, and the recon that
followed proved it in one number: Sonniss's median id is **96 characters** where Kenney's is
**26**.

A second, worse defect in SOW-02, which I record because it is the more instructive one: my
lean ("route the voiceover packs to voice") was argued from three bullets, and one of them was
*"residual collisions → 0."* That is a **content-classification decision argued from a
convenience benefit to me**. The classification case may well be right on its merits — voice
lines are voice-lane material — but coupling it to my own unblocking is the shape of a stream
reasoning toward the answer that lets it start work. It should be re-argued on merits alone, or
not at all.

## B. The fork, quantified (this is the ruling I need)

An id is the authoring vocabulary: once an episode says `sfx: { name: "X" }`, X is load-bearing
forever, and the fail-closed enum makes changing it expensive **by design**. So the id rule must
serve Kenney, Sonniss, and library N+1 — chosen once, on evidence.

| library | ids | min | **median** | max |
|---|---|---|---|---|
| Kenney `<pack>/<name>` | 586 | 14 | **26** | 44 |
| Sonniss `<group>/<name>` | 609 | 37 | **96** | 185 |

AMENDMENT 1 Fork 1: *"A curation-time renaming layer was considered and REJECTED: it gives one
sound two names, the exact two-sources-of-truth trap."* That reasoning is sound **where a
derived id is readable** — true at 26 characters. At 96 it is a URL, not a vocabulary; at 185
(`Sonik Sound Library - Spatial Rain & Thunders/RAINMetl_Rain, Water Gurgling and Spraying in
Gutter during Rainstorm, Distant Thunder Rumble_KS_Spatial Rain & Thunders-Surround_KSL_KS010`)
no operator types it into an episode. The premise is library-specific and Sonniss falsifies it.

**The precedent that reframes this — the repo already does the rejected thing, and RULING-008
orders us to copy it.** `music/manifest.json`:

```json
{ "id": "battle-theme-i", "file": "music/library/01. Battle Theme I (full).mp3" }
```

`battle-theme-i` is **not** derived from that filename. It is an authored meaning-token; the
`file` is a *location*. RULING-008 F3 says the manifest is SSOT and orders "the voice.yaml
pattern applied to sound" — and the shipped music manifest **is** that pattern. This suggests
AMENDMENT 1 and the music precedent disagree, and one of them should give.

**My lean (offered, not taken):** an authored id + a `file` location is **not** a renaming
layer. A renaming layer is an id→id map: two names for one sound, both nameable. An authored id
gives each sound exactly **one** name; the path is where its bytes live, which is not a name any
more than a byte offset is. This is what music does, it is collision-proof under a manifest-
uniqueness lint rather than by construction, and it is the only shape I can see that survives
Sonniss and library N+1.

**The cost I will not hide:** 1195 sounds cannot each get a hand-authored id. So either the
manifest holds only the CURATED set (and the library stays searchable via its own index — for
Sonniss, literally the filelist, see §C), or entries carry a mechanical id until curation
assigns the authoring token. The first is cleaner and mirrors music (6 curated tracks; a larger
`library/`). Both are Master's call, not mine — this is exactly the contract §7 forbids me to
settle by shipping a "v1 for now."

## C. What the Sonniss bytes changed (findings, not asks)

- **F2's mechanism survives its falsified premise.** There is no per-part filelist. There is
  **one** bundle-wide file, byte-identical (sha `1803c429…`, 117834 bytes) in all nine parts,
  misnamed `(Part 8)`. All ten probed publishers are indexed. F2 works — from one file.
- **The filelist is richer than the ruling assumed**: `FILENAME | LIBRARY NAME | SUPPLIER | URL`,
  with a **per-library URL** (`https://sonniss.com/sound-effects/ac-guitar-fx/`). SOW-02's C1
  sourceUrl fork is **resolved for Sonniss from the bytes**. Kenney still has no per-pack URL in
  any shipped byte, so the two libraries answer `sourceUrl` differently — both honestly.
- **UCS is a tag vocabulary, not a naming scheme**: 328/609 (54%) carry a CatID; 149 distinct.
  It feeds F2's tags well and answers nothing about ids.
- **Encoding: neither locale is safe.** Raw byte `0xF9` lives in filenames. `LC_ALL=C` makes
  `unzip` substitute `?` (lossy — that name cannot extract). UTF-8 preserves the byte but makes
  grep/sed skip the line *silently* (this cost me 24 files). The ingest must read raw filename
  bytes via python `zipfile`, and slugify **from those bytes** with a declared source encoding —
  which is what RULING-008's slugify mandate is actually protecting against.
- **Corpus reality: 1195 sounds** (Kenney 586 + Sonniss 609), not "the uncurated thousands."
  22G is ~36MB/file of multichannel masters, not a large count.

## D. Discipline ledger — seven instrument errors, one family

Every one is the same mistake wearing a different hat: **I write a convenience matcher for a
precision question, then trust its output.**

1. `.env` dedup — falsified the ritual's stated cause before acting. *(caught, no cost)*
2. `link-fonts` — read the target's echo text as a path spec; probed paths that never existed;
   labeled them "BROKEN." *(cost: 2 blocks)*
3. `head -20` on a 31-entry vault — hid every `s`–`z` entry, i.e. all nine Sonniss zips.
4. Invented a Kenney "singular→plural" fork from a misread; `du -ch` = 8.8M matched the ruling.
5. `grep -F "$b|"` substring-matched `switch1|…` for `b="1"` — the collision map was garbage.
6. `^[A-Z]{3,6}[_-]` cannot match a CamelCase UCS CatID (`VEHFarm_`) — found 17/609, truth 328.
   **Written one message after I named this exact pattern in SOW-02's ledger.**
7. Told the operator "585, and §8 is reliable (byte-level)" while, in the same message,
   diagnosing the locale bug that was corrupting §8. True count: 609.

**Naming the pattern did not stop it (5 → 6 → 7 all post-date the naming).** Per Rev 13's
meta-finding, an adherence failure gets a gate or a friction-fix, never a re-statement. The two
gates adopted, both mechanical:
- **`export LC_ALL=C` at the top of every recon script**, always. Byte-wise tools cannot die on
  an invalid sequence *or* silently skip a line. (Its own cost, now known: unzip goes lossy
  under C — so LC_ALL=C is for ANALYSIS, and extraction reads raw bytes.)
- **Every count gets a cross-check that can disagree with it.** `818 = 182 + 609 + 27` is what
  finally made 609 trustworthy — a sum that would have refused to balance if anything hid. A
  count with no independent check is an assertion.

What actually worked, and is worth keeping: **the adversarial section.** `xlib §2b` existed only
to ask whether Master's ruling *worked* rather than to implement it, and it fired. Implementing
Fork 1 faithfully would have put 44 duplicate ids into the SSOT on day one.

**Channel audit:** all findings, leans, and ruling-requests are in the SOW chain (SOW-01
`dcb4b00`, SOW-02 `06a0edf`, this rev). Exceptions: none.

## E. Resume pointer

- **Blocked on the id ruling (§B).** Everything else for increment one is designed and ready:
  layout `sfx/{library,manifest.json,credits}`, `raw/` ephemeral, no `manifest-pending.json`,
  root-level `.ogg` excluded as packaging (drops exactly 8), license from each pack's own bytes
  (all 8 Kenney packs CC0, two text formats), Sonniss `sourceUrl` from the filelist's URL column.
- Recon artifacts, read-only, fingerprint-gated, re-runnable:
  `sfx-recon-kenney-v1.sh` `d4e348a9…` · `-v2.sh` `3914d627…` · `sfx-recon-sonniss-v1.sh`
  `75e1189d…` (**superseded: locale-poisoned, keep for the diff**) · `sfx-recon-xlib-v1.sh`
  `e563ab02…` · `sfx-probe-filelist-v1.sh` `3b46a1cb…`
- Worktree `feat/sfx-vault` @ `c029265f`, gate green, **zero code written.** The branch tracks
  `origin/main` — always `git push -u origin feat/sfx-vault`, never bare.
