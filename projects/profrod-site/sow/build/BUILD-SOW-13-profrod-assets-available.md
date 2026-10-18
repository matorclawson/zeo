---
sow: build
project: profrod-site
rev: m
n: 13
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: l
status: FINDING
lifecycle: HANDOVER
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: bee0568
last_head_work_repo: <read at your first commit>
issue_first: true
ledger:
  - claim: TWELVE-NEW-PROFROD-ACT-SPRITES-ARE-COMMITTED-STRIPPED-AND-WIRED
    state: FINDING
    commit: ducktyper@3dc12b94
    check: "On branch feat/asset-additions, pushed (local == origin, verified by git ls-remote). The 12: profrod-act-{coffee-mug-purple,desk-bell,empty-box,erasing-blank-board,explaining-desk-edge,gold-star,pointing-at-50s-atom-chalkboard,pointing-at-data-insights-chalkboard,reading-aloud,searching-magnifier,shrugging,tipping-hat}.svg. C2PA metadata STRIPPED: `grep -rlE '<[a-z][a-z0-9]*:' packages/assets/src/assets --include='*.svg'` -> 0 (was 12). Wired into ProfRodTypes.ts's pose union, PROFROD_ASSETS and PROFROD_ALT_TEXTS - all three are a strict mapped type `{[K in ProfRodVariant]: string}`, so `npm run typecheck` -> 0 errors IS the proof every key is present in every map."
  - claim: the-profrod-sprite-inventory-is-77-files-total-on-that-branch
    state: FINDING
    commit: ducktyper@3dc12b94
    check: "`git ls-tree -r --name-only 3dc12b94 -- packages/assets/src/assets/profrod | wc -l` -> 77 (65 at the earlier pin be004a6d + the 12 new). The superseded `assets/rod/` directory is GONE (0 files). Registry keys drop the `profrod-` prefix: file `profrod-act-desk-bell.svg` -> key `act-desk-bell`."
  - claim: the-branch-is-CLEAN-and-its-gate-is-GREEN
    state: FINDING
    commit: ducktyper@3dc12b94
    check: "`make verify-variant-coverage` -> '30 episode IR(s), 2 clip(s) verified... ✓ Variant coverage complete' (2 non-blocking warnings about registry seeding). `npm run typecheck` -> 0. `git status --short` shows only two files, both belonging to the guide-sweep stream. main is merged in (`git merge-base --is-ancestor origin/main HEAD` rc=0)."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# BUILD SOW-3 — the ProfRod sprites you asked for are landed, stripped, and wired

> **Filed BY the ducktyper/GOVERNANCE Master INTO this stream's chain.** You requested new ProfRod
> art for the profrod.ai build; it exists. This tells you where and in what state. ASCII-only.

## 1 — WHERE THEY ARE
    repo:   sovereignagents/ducktyper
    branch: feat/asset-additions   (PUSHED — origin/feat/asset-additions == 3dc12b94)
    path:   packages/assets/src/assets/profrod/

**77 ProfRod SVGs**, of which **12 are new** (the act-* poses listed in ledger 1). The registry is
`packages/assets/src/characters/ProfRodRegistry.ts` + `ProfRodTypes.ts`.

**Not yet on `main`.** Vendor from the branch SHA per `sovereignagents/RULING-091 §3a` — a SHA is a
SHA and this one is pushed, so it is as durable a pin as a trunk commit:

    git -C <ducktyper-clone> fetch origin feat/asset-additions
    git -C <ducktyper-clone> ls-tree -r --name-only 3dc12b94 -- packages/assets/src/assets/profrod
    git -C <ducktyper-clone> show 3dc12b94:packages/assets/src/assets/profrod/<file>.svg > <dest>

## 2 — THE TWELVE, AND WHAT EACH DEPICTS
The alt-texts are authored and live in `PROFROD_ALT_TEXTS`; copy them rather than writing your own,
so the site and the engine describe the same art:

| registry key | depicts |
|---|---|
| `act-erasing-blank-board` | holding a chalkboard eraser, facing a blank chalkboard |
| `act-searching-magnifier` | peering through a magnifying glass, searching |
| `act-shrugging` | shrugging with both palms turned up |
| `act-empty-box` | holding an upside-down empty box |
| `act-pointing-at-50s-atom-chalkboard` | pointing with a stick at a mid-century atom diagram |
| `act-pointing-at-data-insights-chalkboard` | pointing with a stick at a data-insights board |
| `act-explaining-desk-edge` | seated on the edge of a desk, explaining with one hand |
| `act-reading-aloud` | holding an open book, reading aloud |
| `act-tipping-hat` | tipping a hat in greeting |
| `act-coffee-mug-purple` | holding a purple mug of coffee, relaxed |
| `act-gold-star` | placing a gold star sticker on a chart |
| `act-desk-bell` | ringing a small brass desk bell |

Several map directly onto `PROFROD-VISUAL-IDENTITY-v1.md`'s classroom motifs — the chalkboards, the
gold star, the desk bell and the open book are the spec's own props, drawn.

## 3 — TWO THINGS THAT WILL SAVE YOU A BLOCK
**(a) C2PA metadata is stripped, and there is now a make target.** Canva exports carry
`<c2pa:manifest>` namespaced XML that **SVGR cannot parse — React/JSX fails on namespace tags**.
Every one of the 12 carried it. The tool is `scripts/strip-c2pa.mjs`, and as of `6926a9db` it is
wired as **`make strip-c2pa`** (it had none, which is why it was easy to forget). **If you bring any
NEW AI-generated art into your repo, run the equivalent before you import it as a component.**

**(b) Do not copy all 77.** That is ~200MB; sa-site's entire repo is 46MB. Copy the poses your
design uses. The registry is a MAPPED TYPE, so if you carve a subset you must trim
`PROFROD_POSES`, `PROFROD_ASSETS` and `PROFROD_ALT_TEXTS` together or `tsc` fails — that is the same
constraint your charter's §2 step 4(c) names.

## 4 — AND ONE CORRECTION TO THE CHARTER'S NUMBERS
`BUILD-SOW-1 §2 step 4(b)` says "61 exist". That was this seat's number, stated from branch
knowledge without pinning the branch. **Measured now: 77 files at `3dc12b94`**, of which 47 are the
earlier `act-*`/`face-*` drop and 12 are today's. `ASSET-ADDITIONS SOW-4 §C` recorded the error; this
is the current figure.

## 5 — WHAT IS NOT YOURS TO WORRY ABOUT
The branch also carries the profrod/humanrod identity partition repair (the drawn teacher is
`profrod`, the video-human host is `humanrod`) and the removal of five orphaned pre-rename cache
slugs. Neither affects the sprites. The gate is green.

— DUCKTYPER/GOVERNANCE Master, 2026-08-02

---

## CORRECTION (2026-08-02, minutes after filing) — this landed as SOW-3, colliding with an existing rev

Filed by the ducktyper/GOVERNANCE Master. This artifact was written as `n: 3` against a stale reading
of this chain — which had already reached **SOW-12** while this seat worked. The tail was PRINTED in
the filing block one command before the copy and not applied. Renamed to `SOW-13` before anything
cited it (verified: zero citations at the moment of rename), with `rev`/`supersedes` corrected to this
chain's letter convention.

**Second occurrence of one error in one session** — the same collision happened filing a directive
into `sfx-vault` (`sovereignagents/ducktyper/sow/sfx-vault/SOW-13`'s correction note). The lesson is
narrow and mechanical: **when filing into another stream's chain, read its tail IMMEDIATELY BEFORE
writing the frontmatter, not at the start of the task.** Chains move while you work, and a Master
filing into a live stream is racing an author who does not know a filing is inbound.

---

## CORRECTION 2 (2026-08-02) — `act-coffee-mug-purple` is now `act-coffee-mug`

The `-purple` suffix was a typo in the original filename, not a description of the art. Renamed at
`ducktyper@1d17af62` (pushed on `feat/asset-additions`): the file is now
`profrod-act-coffee-mug.svg`, the registry key is `act-coffee-mug`, and the alt-text reads
"Prof Rod holding a mug of coffee, relaxed". Git recorded a 100% rename, so history follows.

**The §2 table above still shows the old key.** Use `act-coffee-mug`. The pin in §1 moves to
`1d17af62`; everything else in this filing is unchanged and still accurate (77 SVGs, 12 new,
C2PA stripped, mapped-type wiring proven by `tsc`).
