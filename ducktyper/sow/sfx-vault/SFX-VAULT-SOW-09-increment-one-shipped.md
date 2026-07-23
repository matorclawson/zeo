---
sow: sfx-vault
rev: 9
n: 9
schema_rev: 16
project: ducktyper
created: 2026-07-23
updated: 2026-07-23
supersedes: 8
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 09074bb
last_head_work_repo: b64cbac0
issue_first: true
resume_cost: 4
next_three_acts:
  - "Operator ear-check: play candidates for the four anchors from the 586 (RULING-074 §4) — propose a shortlist per anchor, operator picks, no self-grading of a perceptual verdict."
  - "Rewrite the four anchor entries in sfx/manifest.json to their chosen vault files (curated:true, real provenance), re-run the manifest audit, record the new manifest sha256."
  - "Increment two proper: @sa/sfx loader + resolve-by-id, the manifest-uniqueness lint (019 §1c) and the F3 enum drift check landing in ONE gated commit as a shared-contract change (RULING-008 A1)."
cites: [RULING-074, RULING-019, RULING-008, RULING-058, RULING-075, RULING-052]
ledger:
  - claim: increment-one-SHIPPED-586-kenney-sounds-ingested-under-the-RULING-074-id-form-one-manifest-590-entries
    state: SHIPPED
    commit: b64cbac0
    check: "sfx-ingest-v3.py --commit (sha256 37935f0361baac58e8aef0b9ab80c49c090b1e74a37162bbcd2e236ad9945e86), blocks SV-COMMIT-19/SV-STATE-20/SV-AUDIT-21. INDEPENDENT audit, manifest re-opened cold and every entry resolved against disk: entries 590, unique ids 590 (019 §1c holds), UNRESOLVED_FILES 0 of 586 (every file: value is a real file on disk - Level-4 resolution, not a presence grep), anchors occupy positions 1-4, curated true 4 / false 586, durationSec present on all 586 (ffprobe, zero abstentions), license CC0-1.0 on all 586 read from each pack's own License.txt, 8 credits files written. Disk cross-check: find sfx/library -type f | wc -l -> 586 with per-pack counts matching the dry-run table row for row (casino 54, digital 62, impact 130, interface 100, rpg 51, ui 51, voiceover-pack 92, fighter 46). SA_MEDIA_ROOT is NOT version-controlled, so the drift anchor is a CONTENT hash, not a git SHA: sfx/manifest.json sha256 5e6c7f81f33fc4d07e6dc3b47ea8e12633fe8bb101803765eeac0bda8f0a76ff, library 6.7M. Re-runnable end to end: the script is idempotent (deterministic overwrite + atomic tmp/rename) and its dry-run reproduces every count."
  - claim: the-ruled-id-form-is-injective-on-the-exact-case-that-fenced-the-stream-proven-on-disk
    state: SHIPPED
    commit: b64cbac0
    check: "RULING-074 §1's form implemented as strip-longest-common-DIRECTORY-prefix-then-slugify, with a unit test of the rule itself against both real shapes BEFORE the run: 7-pack shape strips 'Audio' and yields card_fan_1 (byte-identical to the pre-ruling dry run - 074's zero-churn claim verified, not assumed); voiceover-pack strips nothing and yields female_you_win / male_you_win, matching 074 §1's own worked example. Proven on disk after the run: voiceover-pack/female_you_win -> sfx/library/voiceover-pack/Female/you_win.ogg (10736 bytes) and voiceover-pack/male_you_win -> Male/you_win.ogg (9533 bytes) - two DIFFERENT sounds, both present, neither overwriting the other. Collisions under the ruled form: 0 (was 44). The extraction path mirrors the same stripped path, and v3 carries a DISK-PATH collision guard that would abort before any overwrite."
  - claim: RULING-074-received-and-implemented-as-ruled-not-as-leaned
    state: FINDING
    commit: 09074bb
    check: "Read ducktyper/ruling/RULING-074-sfx-id-contract-sharpened.md to EOF (94 lines, status ACTIVE, landing_commit self, scope stream:sfx-vault, requested_by names SFX-VAULT-SOW-08 by EXACT PATH - the loop closes). §1 adopts option 1 and REJECTS 2/3 on the grounds this stream submitted; §2 amends RULING-019 §1a's id FORM while leaving its §3 merits decision standing (019 -> AMENDED, body unedited); §3 DISSOLVES the SPLIT RECOMMENDED rather than granting it, so all 586 landed in ONE ingest and no entry is provisional - 590 entries as §3 predicts. This SOW citing 074 IS the receipt."
  - claim: SOW-08-and-its-diary-were-rescued-from-untracked-at-4ac39d9-authorship-cited-as-074-7-asks
    state: FINDING
    commit: 4ac39d9
    check: "git log --oneline -1 -- ducktyper/sow/sfx-vault/SFX-VAULT-SOW-08-intra-pack-id-collision-escalation.md -> 4ac39d9 'landing sfx vault sow 08 and its diary entry for durability ... the stream cites its own authorship at next contact'. Byte-identity verified BEFORE accepting the rescue: git show HEAD:<path> | shasum -a 256 == worktree sha == 66378c44baf10e16a1ba8f084d897aad5970d55a9c79cfde2041113fd2f38f8a, the sha this stream delivered - the rescue captured my exact bytes, nothing mid-write. AUTHORSHIP CITED HERE: SFX-VAULT-SOW-08 and ducktyper/learnings/sfx-vault/2026-07-23-sfx-vault.md are this stream's work, landed by another seat's commit."
  - claim: the-four-anchors-still-resolve-to-bytes-that-exist-nowhere-carried-forward-to-increment-two
    state: FINDING
    commit: b64cbac0
    check: "Unchanged from SOW-08 and deliberately so: the four entries hold their SFX_LIBRARY contract paths (audio/sfx/blip.mp3 etc), which resolve to no file in packages/assets/public or the vault - the audit's UNRESOLVED count of 0 covers the 586 pack entries only, by construction (x['pack'] filter), and this claim is the honest statement of what that number does NOT cover. RULING-074 §4 rules the fix: curate four of the now-landed 586 on the operator's ear, NOT make sfx-generate - which removes the §8 credentials checkpoint entirely. Sequenced as increment two, per §4."
---
# SOW-09 - SFX-VAULT - increment one SHIPPED: 586 sounds indexed under the ruled id form

> **Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** SHIPPED (RESTING per RULING-052 §1)
> Supersedes SOW-08, whose fork RULING-074 answered. Citing 074 is the receipt (074 §7).

## A. What shipped

`SA_MEDIA_ROOT/sfx/` now holds the ruled three: a `library/` of **586 Kenney sounds** across 8
packs, one `manifest.json` of **590 entries** (586 + the 4 anchors, all pack entries
`curated: false`), and a `credits/` of 8 `License.txt` files copied from each pack's own bytes.
Every entry carries a real ffprobe duration and a CC0 license read at ingest, never from memory.

The verification that matters is not the script's own green line. The manifest was re-opened cold
by a separate audit that recounted uniqueness itself and **resolved all 586 `file` values against
the disk — zero unresolved**. That is the §6 Level-4 trace applied at manifest scale: the entries
are not merely present, they point at bytes that exist.

## B. The ruled form, proved on the case that fenced the stream

RULING-074 §1 sharpened the id to *strip the pack's longest common directory prefix, then
slugify*. Two properties were verified rather than trusted:

- **Zero churn, as §1 promises.** The seven single-top-dir packs strip `Audio/` to nothing and
  their ids came out byte-identical to the pre-ruling dry run — checked by unit-testing the rule
  itself against both real shapes *before* running it against 586 files.
- **Injective where it wasn't.** `voiceover-pack/female_you_win` → `Female/you_win.ogg` (10736 B)
  and `voiceover-pack/male_you_win` → `Male/you_win.ogg` (9533 B): two different sounds, both on
  disk. Collisions went 44 → 0. Under the old form one of that pair would have silently
  overwritten the other and the manifest would have looked fine.

One defect worth recording because it was nearly invisible: v3's first draft still carried v2's
line resetting the destination path back to the basename form *after* the collision check passed.
It would have re-created the disk-overwrite the ruling exists to prevent, while the id table
looked correct. Caught by reading the diff rather than trusting that a targeted edit was
complete — and the reason v3 also carries an explicit disk-path collision guard.

## C. RULING-075 compliance, and the honest limits of it

075 landed mid-session. This filing is not a handover, so §1's `standdown_cause` fields do not
attach; but §4's cheap-resumption fields are worth paying voluntarily:

- **`resume_cost: 4`.** This incarnation spent four blocks before producing new state: boot
  (SV-BOOT-01), the ordered reads (SV-READ-02), the freshen preview (SV-FRESHEN-03), and the
  dirty-tree inspection (SV-DIRTY-04); block five performed the freshen. Counted honestly rather
  than flatteringly — the dirty-tree block was a real cost caused by the lockfile wart 074 §5
  has now fixed at the trunk.
- **`incarnation:` is NOT supplied.** 075 §3 says the tool computes it and `sow-lint
  --incarnation` is chartered to DS-6, unbuilt as of this filing. Inventing an id would be the
  remembered-rule class the ruling itself warns about. Stated, not silently omitted.
- **`next_three_acts:`** is in the frontmatter as literal runnable acts, per §4.

## D. Carry-forward

1. **The four anchors** (`data_blip`, `explosion`, `typewriter`, `pop`) still resolve to files
   that exist nowhere. 074 §4 rules the fix and it is now cheap: the library holds 586 candidates,
   four of which can satisfy them on the operator's ear. That is increment two's first act and it
   is a §8 perceptual checkpoint — the stream proposes, the operator decides, no self-grading.
2. **A schema observation for the governance seat, not a request.** The keystone binds a claim to
   a `commit:`, which assumes the deliverable lives in git. Increment one's deliverable lives in
   `SA_MEDIA_ROOT`, which is not version-controlled, so this SOW's SHIPPED claims bind to the
   work-repo state they were produced against and carry a **content hash** (`manifest.json`
   sha256) as the real drift anchor. It worked, and the check is re-runnable — but a vault-resident
   deliverable has no native binding in the schema, and the sfx and music lanes both produce them.
3. **Instrument label drift, minor:** all three script versions print a banner reading
   `SFX INGEST v1`. The sha256 is the true identity and each header is correct, but the banner
   could mislead a reader of paste history. Fixed in any v4; recorded here so it is not silently
   inherited.
4. **v1/v2/v3 are candidates for `org/tools/stream-instruments/`** (RULING-015 home rule). v3 has
   now proved a claim that landed, so it qualifies; it is not filed there yet and nothing went
   into a public tree.

Channel audit: all decisions, findings, and receipts this session are filed in this SOW chain.
Exceptions: none.

## E. Resume pointer

- Worktree `feat/sfx-vault-2` @ **b64cbac0**, gate green at full depth (RULING-058 A3 discharged
  in SOW-08). Nothing of this stream's is uncommitted in the work repo — increment one's output is
  vault-resident by design.
- `SA_MEDIA_ROOT/sfx/` populated; manifest sha256 `5e6c7f81f33fc4d07e6dc3b47ea8e12633fe8bb101803765eeac0bda8f0a76ff`
  is the drift anchor — if it changes and no SOW says why, something wrote to the manifest
  out-of-band.
- `archives/{kenney,sonniss}/` hold all 18 source zips. Sonniss (26GB, 9 bundles) is increment
  THREE's input and stays archived per RULING-008 F2 — extraction happens per-file at curation.
- **NOTHING OPEN.** RULING-074 answered the only fence and is cited here.
- Next three acts: see frontmatter.
- HAZARD unchanged: the branch tracks `origin/main` — always `git push -u origin feat/sfx-vault-2`,
  never bare. And a filing left untracked in the shared org checkout will be rescued by another
  seat (it was, at 4ac39d9): commit your own SOW in the same block that places it.

*The library is real only when an author names a sound and the render proves it played. 586 names
now exist and every one of them resolves to bytes. That is increment one. It is not the DoD.*
