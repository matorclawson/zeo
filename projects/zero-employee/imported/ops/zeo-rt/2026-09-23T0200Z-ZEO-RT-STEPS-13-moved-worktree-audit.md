---
import_source: "ops branch of rodriveracom/org-zeroemployeeorg, commit 8aa6bab1ccf803c6d7aef779ca36183935ff6898, path ops/zeo-runtime/log/2026-09-23T0200Z-ZEO-RT-STEPS-13-moved-worktree-audit.md"
source_sha256: a35b1e274e46163c1121d248d6b4128004ffcd20152def68b42a1e95a737055c
source_bytes: 5883
class: report
stream: zeo-rt
imported_by: zeo-ledger
imported_at: 2026-09-24
authority: "elders review r1 of 2026-09-24, D6 (org#734 comment 5804950267)"
body: "verbatim below the closing --- line; the sha256 of those bytes equals source_sha256"
---
# ZEO-RT-STEPS-13 — moved worktrees and sovereign-agent stashes: contents and owners

**Block:** `ZEO-RT-STEPS-13` · **Written:** 2026-09-23T02:00Z · **Status:** report only; nothing committed, dropped, or changed · **Rules:** R-22, R-25

Containment method: each file's blob id was checked with
`git log --branches --remotes --tags --find-object=<blob>`, which excludes `refs/stash`, so a
stash can't count as its own proof. "On no ref" means no branch, remote branch, or tag has
those exact bytes. Every commit in these checkouts is authored by the shared seat identity
`Mator Clawson`, so owners below come from branch names and file contents, not authorship.

## Correction to STEPS-10

STEPS-10's stash table has four rows (2 + 1 + 1). **There are three stashes.** The row for
`sovereign-agent-resources-worktrees/principal-zcp3-release-0100-20260909` is the same stash
`bdfb584` as its parent repo's (a worktree shares `refs/stash`; `--git-common-dir` resolves to
`sovereign-agent-resources/.git`). STEPS-10's prose and HANDOFF.md already said "three".
STEPS-10 also listed `principal-zeo-app-emdash-recon` as owner "unknown"; see §1.

## 1. `org-worktrees/principal-zeo-app-emdash-recon-20260907`

**Owner: the zeo-app principal stream** (branch `principal/zeo-app/emdash-recon-20260907`,
content is native Operator signing, Money fixtures, and continuity). Branch is level with its
remote, so nothing is unpushed. "7 dirty" means 7 untracked entries: 6 files and 1 directory. All
were written 2026-09-10 between 12:13 and 13:03 local.

| entry | what | on a ref? |
|---|---|---|
| `tools/stream-instruments/zeo-operator-signed-release-v13.py`, `-v14.py` | DMG sign/notarize instrument | no; **superseded** by `-v15.py`, committed on this branch in `392aa11b` 15:14 the same day |
| `tools/stream-instruments/zeo-operator-runtime-release-v3.py`, `-v4.py` | runtime sign/notarize instrument | no; **superseded** by `-v5.py` on this branch |
| `tools/stream-instruments/zeo-money-native-fixture-d-v1.go`, `-v2.go` | Fixture D load/overflow seeding ("candidate against zero-employee@b5b2491") | **no, and no successor anywhere** |
| `projects/zero-employee/evidence/internal-operations-2026-09-10/continuity-timing-v1/` | 20 files, ~750 KB: `REVIEW.md` ("HELD for unlocked native acceptance": an off-window Reconnect control on signed build13), screenshots, AX readbacks, gate and build logs | no, apart from 3 files whose bytes also appear in `db6453f5`/`ede42349`; the review itself is on no ref |

The Fixture D instruments and the continuity-timing review are the only unique content here.

## 2. `org-worktrees/principal-zeoapp-vendors-20260911`

**Owner: the zeoapp Master**, drafted by its `vendor_recon` helper. The file says "Root owns
filing and commit; implementation ownership remains with Master."

- **Untracked:** `projects/zero-employee/evidence/staffing-execution-20260911/ACCEPTED-DEMAND-ADAPTER-DESIGN-REV-1.md`
  (26,362 B, 2026-09-11 19:02, status FINDING). On no ref.
- **3 local-only commits**, on no remote branch or tag and not on `origin/main` (`git cherry`: all `+`):
  `1145f122` PRODUCTION-AUTHORITY-ADAPTER-DESIGN-REV-1 (106 lines), `b4d01570`
  COMMITTED-WORK-ADAPTER-DESIGN-REV-1 (169), `916353ab` integrate-scoped-foundations-and-commission (40).
- The remote branch itself is already merged into `origin/main`; the local branch is 82 behind.
  Those three commits and the untracked file are the only copies anywhere.

## 3. Stash `7fb4f12` — `sovereign-agent`

2026-08-29, "WIP on unit-9/status-accepted-and-a-u9-2", base `cbeeca6` (on `main`).
**Owner: sovereign-agent's unit-9 stream.** It has no tracked changes, only one untracked
file: `.unit9/SCOPE-DESCENT.md`, 180 lines, **on no ref**.

## 4. Stash `c6db1ce` — `sovereign-agent`

2026-08-25, "zeo-seat-config-and-settings-strip preserved by Master 2026-08-25".
**Owner: sovereign-agent's Master.**

- Tracked: `.claude/settings.json`, 2 lines added and 52 removed. The stripped version is **on no ref**.
- Untracked: `.agents/profiles/zeo-master.md`, `zeo-sparring.md`, `zeo-stream.md` are
  byte-identical to `b4ccac5` on `main`, so they're preserved. `.agents/config.json` (5 lines) is **on no ref**.

## 5. Stash `bdfb584` — `sovereign-agent-resources`

2026-09-09, "Release 0100 prepared resources before merged Supabase reconciliation", on
`principal/zcp3/release-0100-20260909`. **Owner: the zcp3 release stream.**

- Tracked, 21 files: 10 have their exact bytes on `origin/main` or a pushed branch (`0fa16ac`,
  `209f99f`, `39379b3`). **11 are on no ref:** `README.md`, `examples/sovereign-agent-live-demo/README.md`,
  `zeocore-examples/apps/{data_cleaning,doc_to_bluesky,metrics_tracker}` READMEs and two
  `pyproject.toml`, the `zeocore-notion-governed-upsert` and `zeocore-supabase-bounded-data`
  READMEs, and `tutorials/capability-authoring/README.md`.
- Untracked, 17 files: 14 on `origin/main` via `0fa16ac`. **3 on no ref:**
  `examples/zeocore-0100/{README.md,pyproject.toml,uv.lock}`.
- `0fa16ac` ("Migrate the full catalog to Zeocore 0.10.0") landed on `origin/main` after
  this stash was made, so the 11+3 unmatched files are probably earlier drafts of what shipped.
  "Probably" is as far as blob matching can go; the owner should diff before dropping.

## Summary for owners

| where | owner | unique content at risk |
|---|---|---|
| emdash-recon | zeo-app principal | Fixture D v1/v2; continuity-timing-v1 review and evidence |
| zeoapp-vendors | zeoapp Master | 1 untracked design doc + 3 unpushed design commits (only copies) |
| `7fb4f12` | sovereign-agent unit-9 | `.unit9/SCOPE-DESCENT.md` |
| `c6db1ce` | sovereign-agent Master | settings strip; `.agents/config.json` |
| `bdfb584` | zcp3 release | 14 files, likely superseded by `0fa16ac`; owner to confirm |

None is ZEO-RT's. Nothing was committed, pushed, stashed, dropped, or checked out.
