---
sow: music-sidecar
project: ducktyper
rev: 1
n: 1
schema_rev: 17
created: 2026-08-03
updated: 2026-08-03
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: TBD-AT-PROVISION
branch: TBD-AT-PROVISION
last_host: ENG-UK-0006
last_head_sow_repo: ae5c11f
last_head_work_repo: 61bcffff
issue_first: true
cites: [RULING-082, RULING-096, RULING-105, RULING-107, RULING-208]
ledger:
  - claim: THE-CHARTER-OPENS-WITH-THE-GAP-ALREADY-MEASURED-95-TRACKS-ON-DISK-AND-6-REACHABLE
    state: FINDING
    commit: ducktyper@61bcffff
    check: "DT-MUSIC-SIZE-521 / DT-MUSIC-BYTES-522, read off the vault: `find $SA_MEDIA_ROOT/music -type f -name '*.mp3' -o ...` = 95 files (89 in raw/, 6 in library/). `manifest-pending.json` = 71 entries carrying moods/intensity/reasoning, generated 2026-05-13. `BGM_LIBRARY` at packages/voice/src/registries/index.ts:44 = 15 hand-written keys pointing at `audio/bgm/*.mp3`, a SYNTHESIZED tree, not the vault. NOTHING IS MISSING FROM DISK - this is wiring, not acquisition."
---

# CHARTER — MUSIC-SIDECAR · the library is measured, not labelled

> Opened under `ducktyper/RULING-107` (operator authority). **Read 107 to EOF before your first
> block** — this charter assigns; the ruling decides. ASCII-only.

## 1 — YOUR JOB
Build `music-sidecar.generated.json` so the operator can **drop copyright-free tracks into the vault
and use them immediately, with no labelling step.** Today 95 tracks exist and 6 are reachable.

## 2 — THE PATTERN YOU ARE COPYING, AND WHY IT WORKED
`SFX-VAULT` (SOW-12 through SOW-22) went from 12 hand-written ids to **590 measured entries with a
drift gate**. Read `RULING-096` and `SFX-VAULT SOW-17` before designing: the two lessons that cost
them the most are yours for free.

- **v1's single `audible_in_isolation` flag PASSED `typewriter`** (peak -0.8 dB, inaudible at 20ms).
  Level and duration are independent failure modes; one word answered neither.
- **A fourth flag was built, measured at 88% spill, and DROPPED** rather than tuned — it named a
  conclusion the measurement only suggested. **`mood` is that flag for music** (`RULING-107` §4).

## 3 — RECON FIRST, AND §7.2 CAN FALSIFY THE DESIGN
`RULING-107` §7 lists four. **The second is load-bearing:** the sfx sidecar is drift-gateable
*because* ffmpeg `volumedetect` returns byte-identical values on repeat runs. **Run each extractor
TWICE on the same file and diff.** If `tempoBpm` or `key` wobble, they are HINT fields, not gated
ones — and the gate covers only what is deterministic.

Also: match the 71 pending entries to the 95 files **by hash, not filename** (the manifest is three
months old), and read `BgmBundle` — the wired keys carry rhythm/melody stems, so a vault track is
one file where a bundle may be three. That seam decides whether the sidecar FEEDS `BGM_LIBRARY` or
REPLACES it.

## 4 — THE DoD
1. `make music-sidecar` + `make music-sidecar-check`, beside the sfx targets, **not in `make
   verify`** (`RULING-107` §6, and `RULING-096`'s stated reason).
2. The generated artifact is **COMMITTED**, so a fresh clone with no vault still builds.
3. Attribution **preserved, not re-derived** — `artist`, `credit`, `packId` cannot come from bytes.
4. **THE PERCEPTUAL HALF:** one selection made by query alone, on a track carrying NO mood field,
   rendered and judged by the operator's ear. `check: "none — operator ear verdict"`. That is the
   proof the labelling step was removable.

## 5 — WHAT IS NOT YOURS
The extractor library choice is yours to measure and pick. NOT yours: the licence-compliance
workflow for acquisition, retiring the 15 synthesized tracks, and the mood vocabulary at
`packages/music/src/types.ts:5` — **do not extend it**; `RULING-107` shrinks its role, and it is
cluster E of Sparring's sync census.

## 6 — ONE THING THAT IS A DEFECT, NOT A FEATURE
`RULING-105` §5: the music-bed rotation cursor (`@sa/music` `pickTrack`/`recordUse`) **writes into
the compiled IR**, moving its sha on fields unrelated to content — breaking the byte-identity
provenance `RULING-082` and `RULING-099` rest on. **Selection queries the sidecar and writes nothing
into a compiled record.** If rotation state must persist, it lives beside the sidecar.

## 7 — PROVISIONING
No worktree yet. Boot Block 1 first (`CLAUDE.md` §1) — you do not know a worktree exists until BOOT
proves it. Cut from trunk at `61bcffff`.

**Trunk state, measured 2026-08-03:** typecheck 0 · `@sa/core` lint 0 · **one pre-existing foreign
test red** (`facing.test.ts > resolveFacing`, identical at `9a064d04`, `ecc01e31` and `61bcffff` —
it predates tonight's work entirely). **`make verify` could not be run to completion in the relay
environment** (three interrupts at three stages); the stages run individually. Expect that.

**Channel audit owed at your closeout.**

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
