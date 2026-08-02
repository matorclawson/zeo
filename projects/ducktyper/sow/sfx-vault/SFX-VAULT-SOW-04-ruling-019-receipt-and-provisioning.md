---
sow: sfx-vault
rev: 4
n: 4
schema_rev: 14
project: ducktyper
created: 2026-07-21
updated: 2026-07-21
supersedes: 3
status: PROGRESS
lifecycle: DECISION-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 649d91b3
last_head_work_repo: 5cfe8ea4
issue_first: true
cites: [RULING-019, RULING-008]
ledger:
  - claim: RULING-019-RECEIPT-cross-library-id-fork-answered-this-SOW-closes-the-loop
    state: FINDING
    commit: 5cfe8ea4
    check: "Read org/ducktyper/ruling/RULING-019-cross-library-sfx-id-contract.md to EOF (72 lines, status ACTIVE, landing_commit self, no appended amendments). requested_by names SFX-VAULT-SOW-01/02/03 by exact path. Section 7 CLEARS increment one; this SOW citing 019 is the closing receipt per section 6."
  - claim: worktree-reprovisioned-org-topology-fresh-cut-from-live-main-not-the-merged-branch
    state: FINDING
    commit: 5cfe8ea4
    check: "git merge-base --is-ancestor c029265f origin/main -> rc=0 (old branch merged). New worktree feat/sfx-vault-2 cut from origin/main 5cfe8ea4. Retired branch + worktree left untouched (circle of control)."
  - claim: full-provisioning-ritual-green-on-restructured-repo-verified-on-ground
    state: FINDING
    commit: 5cfe8ea4
    check: ".env verbatim sha b564d7f3c38973e90f0a6a8a25b2c9e38d691fc325de8dc40d113be49ecaa1c3 identical both sides (RULING-008 Fork 3 still binding); npm ci rc=0 0-errors 873 modules; link-fonts 3/3 sites resolve 144 files each 0 broken symlinks; producers rc=0 5 prisma .d.ts + 21 brand DTS on disk; make verify-full rc=0 System-is-healthy real-TS-errors=0 no-unsafe=0; make doctor rc=0 Git:feat/sfx-vault-2@5cfe8ea4 71 faces verified."
  - claim: increment-one-ingest-plan-locked-to-ruling-019-section-1
    state: FINDING
    commit: 5cfe8ea4
    check: "Section C below maps each 019 clause to a step: 1a mechanical pack/basename-slug; 2 one manifest all curated:false; 3 voiceover packs IN as sfx; 4 raw-bytes slugify; 5 corpus 1195. No clause improvised; drift anchor is the 4 grandfathered ids."
---

# SOW-04 - SFX-VAULT - receipt for RULING-019, reprovisioned on org topology, increment one begins

> Created: 2026-07-21 - Last-updated: 2026-07-21 - Status: PROGRESS
> Supersedes SOW-03, whose fork RULING-019 answered. This is the receipt (019 section 6): the
> chain cites the ruling, the loop closes. The ruling predated my relay of the question by two
> days - the answer was on disk before I asked whether anyone saw it. Read to EOF, verified
> against its bytes, not the chat summary that pointed at it.

## A. What RULING-019 settled, and what I had wrong
SOW-03 section B argued 008-A1 Fork 1 and the shipped music manifest disagreed. RULING-019
section 0 shows the disagreement was mine: Fork 1 rejected an id-to-id renaming map (one sound,
two nameable names); the music shape (authored id + file location) is one name plus a storage
address, which the rejection never reached. My lean was adopted; my framing of it as a conflict
was corrected. The ruling reverses nothing. What Sonniss's bytes falsified was Fork 1's unstated
"derived ids are readable" premise (true at median 26, false at median 96), and 019 qualifies
exactly that.

## B. Provisioning, on the moved topology
The repo restructured between sessions (platform -> ducktyper; sows -> org/ducktyper/). Every
claim re-verified, not assumed to transfer: ritual make-targets survived, .env byte-identical
(same Fork-3 dual-config, same ruling applies), SA_MEDIA_ROOT and vault zips untouched, gate
green on a fresh worktree cut from live main. feat/sfx-vault is merged history; I cut
feat/sfx-vault-2 and left the old branch alone.

## C. Increment one - locked to RULING-019 section 1, building next
1. Create SA_MEDIA_ROOT/sfx/{library,manifest.json,credits} (008-A1 Fork 2 - ruled three; raw/
   ephemeral; no manifest-pending.json).
2. Ingest 6 Kenney sfx packs (casino, digital, impact, interface, rpg, ui) + 2 voiceover packs
   (019 section 3: IN as sfx, on merits). Jingles excluded -> music. Root-level .ogg excluded as
   packaging (drops exactly 8).
3. Mechanical ids pack/basename-slug for every entry (019 section 1a), curated:false. Read raw
   filename bytes, slugify from those bytes with a declared source encoding (019 section 4, binding).
4. manifest.json v1, all entries, mirroring music's shape: id, file, pack, tags[], durationSec
   (ffprobe), credit, sourceUrl (Kenney honestly absent per 019 section 2), license/licenseUrl
   from each pack's own License.txt (all CC0, two text formats), uses, curated:false.
5. The 4 grandfathered ids (data_blip, explosion, typewriter, pop) map first, flat and
   byte-unchanged - the drift gate's anchor.

@sa/sfx (loader + resolve-by-id, no picker) is increment two: the enum seam as a gated
shared-contract change, manifest-uniqueness lint (019 section 1c) + F3 drift check in one commit.
Sonniss index is increment three. Riders last.

## D. The two adopted gates are doctrine-candidates, not my invention
RULING-019 section 7 routed my two instrument gates (LC_ALL=C for analysis; every count carries a
cross-check that can disagree with it) to the CLAUDE.md round - Sparring's zero-growth bar, not a
content ruling's reach. They bind this stream regardless; the fleet is Sparring's call. My
seven-error ledger files as a learnings/ diary entry (019 section 7 + MASTER-SOW-04 section 1c).

Channel audit: all decisions in the SOW chain; this SOW cites RULING-019 to close the receipt.
Exceptions: none.

## E. Resume pointer
- Worktree feat/sfx-vault-2 @ 5cfe8ea4 (org topology), gate green, provisioning complete.
- HAZARD: branch tracks origin/main - always git push -u origin feat/sfx-vault-2.
- Identity org-era: sow_repo org (649d91b3), work_repo ducktyper. SOW-01/02/03 fields are true
  history under the old topology, unedited.
- Next act: the learnings/ diary entry, then the mkdir + 8-pack ingest (section C) against
  RULING-019 section 1.
