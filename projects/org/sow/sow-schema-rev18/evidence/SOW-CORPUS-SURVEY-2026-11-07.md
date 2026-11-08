# SOW corpus survey, canonical main

Created 2026-11-07 · Last-updated 2026-11-07 · Status ACTIVE · Read-only. Companion to `SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md`, which holds the rules these counts are measured against.

**Sources**

- **Corpus.** `rodriveracom/org-zeroemployeeorg` main `6f118c749047e320c6ba003cafa2ba473c395728` (committed 2026-11-05T06:14:08Z). It was read from a fresh `git clone --depth 1 https://github.com/rodriveracom/org-zeroemployeeorg.git` into `/private/tmp/claude-501/-Volumes-AIPEMedia1-code-zeroemployeeorg-org-architect/1e21f164-7f8c-4805-a8ba-6aa570dfaabc/scratchpad/sowsurvey/org-zeroemployeeorg`. The clone is 2.0 GB and holds 12,828 `.md` files. `git status --short` was empty after every step, so nothing was written into the clone. No seat working folder was read.
- **Parser.** Every count that depends on frontmatter uses the zeoruntime parser itself, `internal/corpus.ParseFrontmatter` at `532d43af` (yaml.v3, duplicate keys are errors). The counts were produced by four small read-only Go programs compiled inside a `git archive 532d43af` copy, so the parser behaves exactly as `zeo lint` does. Their sources are at `/private/tmp/claude-501/-Volumes-AIPEMedia1-code-zeroemployeeorg-org-architect/1e21f164-7f8c-4805-a8ba-6aa570dfaabc/scratchpad/zr532/cmd/{sowsurvey,sowdups,sowfields,sowtails,sowvalidate}/main.go`, and their outputs are under `…/scratchpad/out/`.
- **zeo binary.** Built from `git archive 532d43af` with `GOPROXY=off GOFLAGS=-mod=mod go build -ldflags "-X main.productVersion=532d43af" ./cmd/zeo`, which needed nothing from the network. The binary is `…/scratchpad/bin/zeo532`, sha256 `d27268cfc2bd243c55507fee12478307135f57419b745e15564037427a28a94b`.

The variables used in the commands below:

```sh
R=/private/tmp/claude-501/-Volumes-AIPEMedia1-code-zeroemployeeorg-org-architect/1e21f164-7f8c-4805-a8ba-6aa570dfaabc/scratchpad/sowsurvey/org-zeroemployeeorg
B=/private/tmp/claude-501/-Volumes-AIPEMedia1-code-zeroemployeeorg-org-architect/1e21f164-7f8c-4805-a8ba-6aa570dfaabc/scratchpad/bin
```

**Population definition.** A "SOW file" here is a canonical-depth file `projects/<project>/sow/<stream>/<file>.md`, where the stream directory sits directly under `sow/`. That is the layout RULING-099 names and the one `zeo sow new` writes.

Files outside that depth are counted separately and not surveyed:
- 4 flat files directly in `projects/zeocouncil/sow/`;
- 382 files in subdirectories under a stream directory: 381 in `dt-animationstudio/sow/*/progress/`, and 1 in a nested `projects/…/sow/` copy inside `zero-employee/sow/emdash-hard-byte-recon/`.

`zeo lint` itself grades more than this population, because any schema-shaped `.md` outside `ruling/` and `learnings/` defaults to genre `sow` (reference §1.1).

---

## 1. Size

| measure | count | command |
|---|---|---|
| SOW files (canonical depth) | **4,792** | `cd $R && find projects -mindepth 4 -maxdepth 4 -path 'projects/*/sow/*/*' -type f -name '*.md' \| wc -l` |
| stream directories holding them | **508** | same, then `\| cut -d/ -f1-4 \| sort -u \| wc -l` |
| projects holding them | **34** of 36 `projects/*` dirs | same, then `\| cut -d/ -f2 \| sort -u \| wc -l`. `profrodai` has no `sow/`; `zeocouncil` has only flat files. |
| stream ids as zeo resolves them (declared `sow:`, else the dir name) | **513** | `$B/sowtails $R` (uses `corpus.StreamIndex`) |
| symlinks under `sow/` | 0 | `find projects -path '*/sow/*' -type l \| wc -l` |

## 2. Frontmatter presence and parse failures

Command: `$B/sowsurvey $R`. The first-line cross-check is `for f in projects/*/sow/*/*.md; do head -1 "$f" \| grep -qx -- '---' \|\| echo x; done \| wc -l`, which gives 364.

| outcome | files |
|---|---|
| parsed | **4,423** |
| no frontmatter (first line not `---`) | **364** |
| parse error | **5**, all duplicate YAML keys |

The five parse errors:
- `quackverse/sow/lint-ann-fs-core/quackverse-lint-ann-fs-core-SOW-01-fs-core-contracts-paths-cluster-shipped.md`: `issue_first` duplicated (line 31 and line 11)
- `quackverse/sow/quackverse-dogfooding/quackverse-dogfooding-SOW-02-scaffold-two-zeocore-apps.md`: `genre` duplicated (128 and 10)
- `quackverse/sow/zeocore-extraction/zeocore-extraction-SOW-01-extraction-rename-release-v0.1.0.md`: `genre` duplicated (242 and 9)
- `zero-employee/sow/archaeology/ARCHAEOLOGY-SOW-1-batch-1-proving-run.md`: `issue_first` duplicated (21 and 12)
- `zero-employee/sow/runtime-unattended-bridge/runtime-unattended-bridge-SOW-8-phase-b-attempt-2-sent-native-delivery-confirmed-receiver-ack-pending.md`: `gate` duplicated (38 and 37)

## 3. Distributions (over the 4,423 parsed files)

Command: `$B/sowsurvey $R`, sections "schema_rev values", "status …" and "lifecycle …".

### `schema_rev`

| value | 17 | 16 | absent | 12 | 14 | 13 | 11 | 15 |
|---|---|---|---|---|---|---|---|---|
| files | 3,947 | 181 | 106 | 73 | 50 | 44 | 17 | 5 |

All declared values are YAML integers. There are no 18s in this population; seven files elsewhere under `projects/` declare 18 and fail lint with `schema-ahead`.

### `status`, normalised as `corpus.NormalizeStatus` does

| status | files |
|---|---|
| HELD | 1,542 |
| FINDING | 676 |
| SHIPPED | 597 |
| PROGRESS | 364 |
| HANDOVER | 262 |
| DESIGN | 256 |
| RULING-REQUESTED | 241 |
| CLOSEOUT | 186 |
| BLOCKED | 92 |
| SUPERSEDED | 71 |
| `SUPERSEDED-BY <file>` | 20 (19 in the `runtime-seat-replacement` chain, 1 elsewhere) |
| DRAFT | 46 |
| ACTIVE | 23 |
| absent | 20 |
| DECIDED | 10 |
| OPEN | 9 |
| STALE | 3 |
| FILED | 2 |
| `CLOSED …` | 2 |
| VOIDED | 1 |

Outside the 13-value enum, ignoring the `SUPERSEDED*` prefix: ACTIVE, DECIDED, OPEN, FILED and CLOSED, 46 files in all. Most are charters or designs filed in `sow/` dirs and graded by their own genre.

### `lifecycle`

| lifecycle | files |
|---|---|
| DECISION-RECORD | 1,082 |
| HANDOVER | 761 |
| RECON | 698 |
| DESIGN-MEMO | 695 |
| CLOSEOUT-RECORD | 431 |
| SELF-CORRECTION | 321 |
| ESCALATION | 320 |
| absent | 76 |
| non-enum, 41 files | WORKING 9, CHARTER 7, WORK 5, RECON-RECORD 4, BUILD 3, CLOSEOUT 3, RESTING 2, BUILD-RECORD 1, DESIGN 1, EXECUTION 1, IMPLEMENTATION 1, NORMAL 1, WORK-RECORD 1 |

### `genre`

| genre | files |
|---|---|
| `sow` | 2,726 |
| absent | 1,642 |
| `charter` | 31 |
| `design` | 19 |
| `master-handover` | 2 |
| `session-record` | 2 |
| `sow-index` | 1 |

### `rev` YAML type

| type | files |
|---|---|
| string (letters such as `q`, or other text) | 1,590 |
| absent | 1,437 |
| int | 1,396 |

### Chain tails

Each stream's latest file was chosen exactly as `zeo locate` chooses it (`$B/sowtails $R`). Of 513 stream ids:

| tail state | streams |
|---|---|
| resting status | 456 |
| **working status** (DRAFT, DESIGN, PROGRESS or RULING-REQUESTED); the terminal-state rule is violated or work is in flight | **41** |
| ambiguous (id in two directories) | 6 |
| no integer `n` | 5 |
| ACTIVE, DECIDED or OPEN | 5 |

## 4. Duplicate references (same stream, same number, more than one file)

**Strict definition.** Among files whose names match `(?i)^(.+)-SOW-(\d+)-(.+)\.md$`, files are grouped by stream directory, lower-cased filename stream prefix, and the number as an integer (`01` equals `1`). Command: `$B/sowdups $R`. The full table is in the appendix.

- **106 groups, 443 files, 49 stream ids.**
- Group sizes: 2 files in 63 groups; 3 in 8; 4 in 6; 5 in 7; 6 in 7; 7 in 3; 8 in 2; 9 in 2; 10 in 2; 12 in 2; 17 in 2; 27 in 1; 32 in 1.
- **Is the frontmatter different?** In every group where the files have frontmatter, yes. Only 3 groups have identical parsed frontmatter, and those are 3 pairs in `zero-employee/sow/docs-sort` (n = 2, 3, 10) where **neither** file has frontmatter.
- **Is it a rev chain?** In 81 groups every file carries a distinct `rev`, which is the shared-`n` rev-chain shape that RULING-214 §3 calls correct and the lint does not flag. In 25 groups at least two files share a `rev` value, including both-empty. In 6 groups no file has `rev` at all.
- **The known example.** `projects/zeoapp/sow/zeoapp` has **9** `zeoapp-SOW-34-*` files at `6f118c74`, not six. They carry `rev` 1, 2, 3, 6, 7, 8, 14 and 15, and one has no frontmatter (`zeoapp-SOW-34-PR130-preactivation-C1-C6-20261029.md`). Their frontmatter differs: 22 keys differ between them, including `created`, `done_when`, `lifecycle` and the `last_head_*` keys.
- **Largest groups:**
  - `zero-employee/sow/zeo-rt` n=715: 32 files
  - `ducktyper/sow/editorial-recon` n=1: 27 files
  - `zeofetch/sow/zeofetch` n=1: 17 files
  - `pomar/sow/pomar` n=87: 17 files
  - `zero-employee/sow/zeo-rt` n=738: 12 files
  - `zeoagenda/sow/zeoagenda` n=1: 12 files
- **Looser definition.** Using frontmatter `n` where present, otherwise the filename number, and including files with non-canonical names in the same directory: 124 groups, 489 files, 54 stream directories (`$B/sowsurvey $R`, section "duplicate (stream dir, n) groups").
- **What zeo itself says** (`$B/zeo532 --commit-check-corpus --root "$R"`, exit **1**):
  - 7 ERROR `n-collision`. Five are in `zeocreator/sow/zeocreator`: SOW-25 ×2 and SOW-26 ×3. Two are `reserved-stub.md` files in `zero-employee/evidence/zeo-rt-ledger/`.
  - 62 WARN `n-collision-reconciled`
  - 42 WARN `n-collision-premigration`
  - 13 WARN `n-gap`
  - 4 ERROR `ruling-collision`: RULING-472 has two live claimants, `ruling/RULING-472-every-runnable-is-signed.md` and `projects/zero-employee/architect/decisions/VOID-never-filed-RULING-472-draft-delivery-first.md`, plus their pair.

  This target is part of the org's `make verify` (`Makefile:88`). Whether CI's pinned binary reports the same is unknown; see section 9.

## 5. Case variants

`$B/sowsurvey $R`, section "filename stream-prefix variants".

**Filename prefix by case within one stream directory.** 15 directories mix case:

| directory | prefixes |
|---|---|
| zero-employee/zeo-rt | ZEO-RT 291, zeo-rt 79 |
| zeobroadcastingstudio/zbs | ZBS 138, zbs 3 |
| pomar/pomar | POMAR 67, pomar 39 |
| zero-employee/docs-sort | DOCS-SORT 81, docs-sort 4 (+1 other) |
| zeocore/zeocore | ZEOCORE 32, zeocore 21 |
| **zeoapp/zeoapp** | **ZEOAPP 30, zeoapp 12** |
| zeocreator/zeocreator | ZEOCREATOR 23, zeocreator 8 |
| zero-employee/master | GOV-MASTER 22, gov-master 1 |
| zeomessenger/zeomessenger | ZEOMESSENGER 3, zeomessenger 17 |
| pomar/pomar-cc | POMAR-CC 39, pomar-cc 1 |
| ducktyper/master | MASTER 5, master 13 |
| ducktyper/llmals | LLMALS-HUD 17, llmals-hud 7 (+ llmals-ls 4) |
| ducktyper/asset-additions | ASSET-ADDITIONS 8, asset-additions 1 |
| ducktyper/screenwriter | SCREENWRITER 1, screenwriter 6 |
| ducktyper/covers | COVERS 1, covers 33 (+ covers-pose-vocab 3, covers-pose-vocab-build 1) |

Four more directories hold differently named, not case-variant, prefixes: `ducktyper/covers-palette`, `org/codex-multi-tool-adoption`, `zeocore/config-secrets-split` and `zero-employee/cold-start`.

**Further case and padding facts:**
- Only one duplicate group mixes case inside a single number: `zeobroadcastingstudio/sow/zbs` n=136 has `ZBS` ×1 and `zbs` ×3.
- **Declared `sow:` values differing only by case**, corpus-wide: `gov-master` (20) and `GOV-MASTER` (3). zeo's `StreamIndex` treats these as two stream ids.
- **Separator case:** `-SOW-` appears in 4,410 names and `-sow-` in 11.
- **Number padding:** across the 4,383 matching names, 1,253 numbers are zero-padded (for example `SOW-01` or `SOW-002`), 661 are unpadded single digits, and 2,469 are unpadded multi-digit numbers. The `zeo sow new` writer pads to two digits.
  - Command: `ls projects/*/sow/*/*.md | xargs -n1 basename | grep -oiE -- '-SOW-[0-9]+-' …`

## 6. Filename number versus `n:`

`$B/sowsurvey $R`, section "n: vs filename number".

- **Filename conformance:** 4,383 files match the lint's canonical pattern; **409 do not**.
- **`n:` absent** in 84 parsed files.
- **`n:` as YAML type:** int in 4,327 files, string in 12.
- **Integer mismatches between `n:` and the filename number: 0.**
- **7 files store `n` as a quoted string.** The lint passes them because `integer()` parses digit strings. `zeo`'s identity and latest-file logic ignores a string `n` and falls back to the filename.
  - `ducktyper/sow/guide-sweep/GUIDE-SWEEP-SOW-01…06-*.md`, six files with `n: "01"` … `"06"`
  - `ducktyper/sow/master/MASTER-SOW-05-ep01-minutes-measurement.md` (`n: "05"`)
- **Declared `sow:` versus directory name:**

  | relation | files |
  |---|---|
  | equal | 4,073 |
  | equal ignoring case | 0 |
  | different | 324 |
  | absent | 26 |

  "Different" is legal. Older layouts file project-prefixed stream ids in shorter directory names (`sow.go:740-741`).
- **Revision suffixes still in filenames:** 14 slugs end in `-Rev<digits>`, the pattern the lint rejects when `n` is declared. 55 slugs match the broader authoring revision-suffix pattern, for example `EDITORIAL-RECON-SOW-01-findings-rev-aa`.
  - Command: `grep -cE -- '-Rev[0-9]+$'` and `grep -ciE -- '(^|[-_])rev([-_][0-9a-z]+|[0-9]+[a-z]?|[a-z])$'` over the matching stems, saved at `…/scratchpad/out/stems.txt`.

## 7. Tasks in an explicit structure

`$B/sowsurvey $R` (section "task/plan structure"); `$B/sowfields $R` (sections "next_three_acts shape", "open_questions shape").

**Coverage, out of 4,792 SOW files:**

| | files |
|---|---|
| any of `ledger`, `next_three_acts` or `open_questions` (non-empty) | **3,273** |
| frontmatter but none of these | 1,150 |
| no frontmatter | 364 |
| unparseable | 5 |

Every file with `open_questions` also has a `ledger` or `next_three_acts`. No `tasks:`, `todo:`, `steps:` or `work_items:` key exists anywhere in the population.

**Field by field:**

| field | files | notes |
|---|---|---|
| `restaufwand` | 2,933 | |
| `ledger` | 2,907 | all are lists |
| `done_when` | 2,383 | |
| `next_three_acts` | 1,472 | 1,433 are lists of exactly 3; 21 are a plain string; 6 are null; 6 are empty lists; 6 have 1 item; 4 have 2; 2 have 4 |
| `open_questions` | 288 | 551 rows OPEN, 165 rows RESOLVED |
| `your_next` | 273 | a single string; no doctrine or code names it |
| `carry_forward` | 49 | |

**Ledger rows by `state`.** Only SHIPPED and FINDING rows are checked by zeo. The most common states are:

| state | rows |
|---|---|
| FINDING | 4,141 |
| SHIPPED | 3,966 |
| HELD | 354 |
| PROGRESS | 295 |
| DONE | 117 |
| VERIFIED | 104 |
| BLOCKED | 98 |
| DESIGN | 74 |
| DRAFT | 74 |
| PLANNED | 65 |
| PASSED | 48 |
| RULING-REQUESTED | 39 |
| empty | 38 |

About 70 more distinct values appear, mostly once each, including free sentences. Full list: `…/scratchpad/out/survey.txt`, section "ledger shape".

## 8. Fields used beyond the required set

The required set here is the 12 keys the write side requires (`sow.go:352`): `sow n schema_rev project status lifecycle created updated genre sow_repo work_repo requested_by`. Counts are files among the 4,423 parsed; there are **140 distinct keys** in all. Command: `$B/sowsurvey $R`, section "keys beyond the 12 authoring-required fields".

**Top 15 beyond the required set:**

| # | field | files | in doctrine | read by code |
|---|---|---|---|---|
| 1 | branch | 3,347 | §15 | no |
| 2 | issue_first | 3,265 | §14 | no |
| 3 | sow_worktree | 3,240 | §15 | no |
| 4 | work_worktree | 3,214 | §15 | no |
| 5 | supersedes | 3,204 | §14 | collision downgrade only |
| 6 | last_head_work_repo | 3,149 | §15 | no |
| 7 | last_host | 3,083 | §15 | no |
| 8 | last_head_sow_repo | 2,991 | §15 | no |
| 9 | rev | 2,986 | §14 | ordering and collision key |
| 10 | restaufwand | 2,935 | RULING-202 | required if working |
| 11 | ledger | 2,907 | §14 | SHIPPED/FINDING keystone |
| 12 | done_when | 2,383 | RULING-202 | required if working |
| 13 | next_three_acts | 1,478 | RULING-075/202 | analytics only |
| 14 | resolved_by | 641 | skill, RULING-020/214 | ruling receipts and board |
| 15 | incarnation | 530 | RULING-075 | no |

**Next ten:** standdown_cause 457, standdown_ground 454, seat 404, open_questions 288, binds 281, abweichung 278, your_next 273, predecessor 268, authority 262, open_findings 233.

**How often the 12 required keys are present:**

| key | files |
|---|---|
| project | 4,419 |
| created | 4,408 |
| status | 4,403 |
| sow | 4,397 |
| updated | 4,384 |
| lifecycle | 4,347 |
| n | 4,339 |
| work_repo | 4,337 |
| sow_repo | 4,328 |
| schema_rev | 4,317 |
| requested_by | 3,839 |
| genre | 2,781 |

**Values worth knowing** (`$B/sowfields $R`):

- **`sow_repo` has at least 14 spellings.**

  | value | files |
  |---|---|
  | `rodriveracom/org-zeroemployeeorg` | 2,188 |
  | `zeroemployeeorg/org` | 942 |
  | `sovereignagents/org` | 322 |
  | `profrodai/org` | 297 |
  | `sovereignagents-sows` | 225 |
  | `matorclawson/org-zeroemployeeorg` (a fork) | 161 |
  | `org` | 135 |
  | empty | 95 |
  | `example-org/org` (packaged placeholder) | 36 |
  | others | the rest |

- **`work_repo`** mixes `owner/repo`, bare names such as `ducktyper` and `quackverse`, and `same-as-sow_repo` (628 files).
- **`requested_by`**, using a classifier that approximates zeo's ruling-side parser:

  | form | files |
  |---|---|
  | free text | 2,448 |
  | operator form | 1,030 |
  | absent or empty | 592 |
  | `unknown…` | 185 |
  | path, optionally with a reason | 111 |
  | `<stream>#<n>` | 57 |

  The form RULING-214 prefers is the rarest. Nothing grades it on SOWs.
- **`supersedes`:**

  | shape | files |
  |---|---|
  | int | 1,727 |
  | absent | 1,219 |
  | filename string | 581 |
  | rev letter | 387 |
  | other string | 267 |
  | null | 209 |
  | numeric string | 33 |

  The code only understands the int form, and reads it as an `n` (reference §2.1).
- **Worktree paths** name at least six machine or home prefixes: `/Users/rodbot`, `/Volumes/AIPEMedia1`, `/Users/riverar`, `/private/tmp`, `/Volumes/ZeoWork`, `/Volumes/ZeoWorkCS` and others. They are machine-local and not portable.

## 9. zeo's own lint over the clone

Commands, run from `$R`:

```sh
$B/zeo532 lint --json projects
$B/zeo532 --commit-check-corpus --root "$(pwd -P)"
$B/sowvalidate $R
```

`sowvalidate` runs the write-side `authoring.ValidateSOW`, which is what `zeo doctor` adds on top of the lint.

**`zeo lint --json projects`** covers all 12,076 `.md` files under `projects/`, not just SOWs. It exits **1**.

| result | files |
|---|---|
| PASS | 4,799 |
| FAIL | 157 |
| SKIP | 7,120 (mostly no frontmatter, or a genre with no grader) |

It also raised 3 governance WARNs `skill-rev-missing`: governance docs without a "Teaches CLAUDE.md Rev N" header.

**The same lint, restricted to the 4,792 SOW files:** 4,289 PASS, **134 FAIL**, 369 SKIP.

Failing files by error code:

| ERROR code | files |
|---|---|
| `project-mismatch` only | 123: 122 in `zero-employee`, where files declare `project: governance-layer`, the directory's former name; 1 in zeocore, which declares `project: quackverse` |
| `n-collision` | 5 (zeocreator) |
| `yaml` | 5 (the duplicate-key files) |
| `n-stream` + `project-mismatch` | 1 (zero-employee `docs-sort-SOW-87-qv-relay-to-docs-sort.md`) |

WARN and HINT volume:

| code | count |
|---|---|
| `hint-missing-gate` | 2,523 |
| `requested_by-missing` | 535 (an ERROR under `--commit-check`) |
| `schema-stale` | 366 |
| `working-no-restaufwand` | 110 (an ERROR under `--commit-check`) |
| `working-no-done-when` | 109 (an ERROR under `--commit-check`) |
| `n-collision-reconciled` | 61 |
| `hint-noncanonical-name` | 45 |
| `schema-missing` | 45 |
| `hint-presence-check` | 39 |
| `n-missing` | 39 |
| `sow-repo-placeholder` | 36 |
| `lifecycle-enum` | 29 |
| `n-pattern-premigration` | 27 |
| `work-repo-placeholder` | 25 |
| `n-gap` | 12 |

Reading this: main carries known lint debt. The CI gate grades only changed files, minus the 71-line `.github/zeo-ci-known-debt-ruling366.txt`, so historic files are not re-graded.

**`zeo --commit-check-corpus`** exits 1, with 7 `n-collision` and 4 `ruling-collision` ERRORs (section 4).

**`zeo doctor`-equivalent (`ValidateSOW`) over the 4,792 SOW files:** **2,629 pass, 2,163 fail.** First failing reason per file:

| reason | files |
|---|---|
| missing `genre` | 1,527 |
| no frontmatter | 364 |
| missing `n` | 68 |
| missing `requested_by` | 42 |
| missing `schema_rev` | 35 |
| missing `lifecycle` | 32 |
| missing `sow` | 26 |
| missing `sow_repo` | 14 |
| `schema_rev` not 17/18 (with `genre: sow`) | 13 |
| missing `updated` | 9 |
| lifecycle invalid | 9 |
| `n` not a positive integer | 7 |
| missing `status` | 7 |
| missing `created` | 5 |
| YAML | 5 |

So nearly half the corpus would not pass the tool's own write-side schema, while passing or being skipped by the CI lint.

## 10. Could not determine

- **Whether CI's pinned zeo matches 532d43af.** The CI image runs `/opt/zeo-tools/zeo`, digest `88aef461…` in `.woodpecker/owned-corpus-governance-v7.yml:50`. Whether it was built from 532d43af, and whether main's last CI run was green or red, was not checked. All results above are from the 532d43af build.
- **Which non-SOW files in `sow/` dirs are intentional.** Charters, designs and session records sit in stream directories; whether each belongs there is a Master classification (RULING-093 §5), not a byte fact.
- **The ownership of the 382 `progress/` files** under dt-animationstudio stream directories, and whether they are meant to be SOWs. They were not surveyed.
- **Mixed-case filename prefixes.** Whether they were produced by different tools or written by hand is not knowable from the bytes alone. `git log` was not walked, because the clone is shallow.

---

## Appendix: all 106 strict duplicate groups

Columns: `stream dir | lower-cased filename stream | number | files | rev values ×count | parsed frontmatter identical | keys that differ (first 8)`. Output of `$B/sowdups $R`.

| dir | stream | n | files | revs | identical | differing keys |
|---|---|---|---|---|---|---|
| projects/dt-animationstudio/sow/dt-animated-comics | dt-animated-comics | 1 | 4 | (absent)x1 2x1 3x1 7x1 | false | done_when, lifecycle, requested_by, restaufwand, rev, sow_repo, status, supersedes, ...+2 |
| projects/dt-animationstudio/sow/dt-animationstudio | dt-animationstudio | 1 | 2 | (absent)x2 | false | created |
| projects/dt-library/sow/dt-library | dt-library | 1 | 2 | 7x1 8x1 | false | requested_by, rev, supersedes, your_next |
| projects/dt-media-vault/sow/dt-media-vault | dt-media-vault | 1 | 5 | 1x2 2x1 3x1 6x1 | false | last_head_work_repo, requested_by, rev, supersedes, updated, your_next |
| projects/ducktyper/sow/editorial-recon | editorial-recon | 1 | 27 | aax1 ax1 bx1 cx1 dx1 ex1 fx1 gx1 hx1 ix1 jx1 kx1 lx1 mx1 nx1 ox1 px1 qx1 rx1 sx1 tx1 ux1 vx1 wx1 xx1 yx1 zx1 | false | branch, created, done_when, freshen_base, freshen_gate, freshen_target, last_head_sow_repo, last_head_work_repo, ...+16 |
| projects/ducktyper/sow/font-infra | font-infra | 1 | 2 | ax2 | false | branch, created, last_head_sow_repo, last_head_work_repo, last_host, ledger, n, schema_rev, ...+7 |
| projects/ducktyper/sow/hud-recovery | hud-recovery | 1 | 3 | ax1 cx1 dx1 | false | branch, last_head_sow_repo, last_head_work_repo, ledger, lifecycle, rev, status, supersedes, ...+2 |
| projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract | llmals-shared-episode-world-bubble-contract | 16 | 2 | (absent)x2 | false | depends_on, done_when, requested_by, restaufwand |
| projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract | llmals-shared-episode-world-bubble-contract | 40 | 2 | (absent)x2 | false | branch, ledger, lifecycle, next_three_acts, requested_by, resolved_by, restaufwand, resume_cost, ...+5 |
| projects/ducktyper/sow/profrod-comic-prc | profrod-comic-prc | 2 | 2 | (absent)x1 (no-fm)x1 | false | created, done_when, genre, lifecycle, n, project, requested_by, restaufwand, ...+6 |
| projects/ducktyper/sow/profrod-comic-prc | profrod-comic-prc | 3 | 2 | (absent)x1 (no-fm)x1 | false | created, done_when, genre, lifecycle, n, project, requested_by, restaufwand, ...+6 |
| projects/ducktyper/sow/prop-variation-grammar | prop-variation-grammar | 2 | 2 | bx2 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, ledger, lifecycle, next_three_acts, ...+4 |
| projects/ducktyper/sow/prop-variation-grammar | prop-variation-grammar | 3 | 2 | cx2 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, ledger, lifecycle, next_three_acts, ...+4 |
| projects/ducktyper/sow/prop-variation-grammar | prop-variation-grammar | 4 | 2 | dx2 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, ledger, lifecycle, next_three_acts, ...+4 |
| projects/ducktyper/sow/prop-variation-grammar | prop-variation-grammar | 5 | 2 | ex2 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, ledger, lifecycle, next_three_acts, ...+4 |
| projects/ducktyper/sow/prop-variation-grammar | prop-variation-grammar | 6 | 2 | fx2 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, ledger, lifecycle, next_three_acts, ...+4 |
| projects/ducktyper/sow/prop-variation-grammar | prop-variation-grammar | 7 | 2 | gx2 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, requested_by, ...+3 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 10 | 2 | 1x1 2x1 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, lifecycle, ...+9 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 11 | 2 | 1x1 2x1 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, lifecycle, ...+9 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 12 | 2 | 1x1 2x1 | false | branch, done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, lifecycle, ...+8 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 13 | 2 | 1x1 2x1 | false | branch, created, done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, ...+10 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 14 | 2 | 1x1 2x1 | false | branch, created, done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, ...+11 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 15 | 2 | 1x1 2x1 | false | branch, created, done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, ...+11 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 7 | 2 | 1x1 2x1 | false | done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, lifecycle, next_three_acts, ...+10 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 8 | 2 | 2x2 | false | done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, next_three_acts, open_questions, ...+6 |
| projects/ducktyper/sow/rasa-hud | rasa-hud | 9 | 2 | 2x1 3x1 | false | done_when, incarnation, last_head_sow_repo, last_head_work_repo, last_host, ledger, lifecycle, next_three_acts, ...+10 |
| projects/ducktyper/sow/recraft-character-identity | recraft-character-identity | 2 | 3 | 2x3 | false | branch, done_when, last_head_work_repo, ledger, lifecycle, next_three_acts, requested_by, restaufwand, ...+5 |
| projects/ducktyper/sow/recraft-character-identity | recraft-character-identity | 3 | 2 | 3x2 | false | branch, done_when, last_head_work_repo, ledger, lifecycle, next_three_acts, requested_by, restaufwand, ...+5 |
| projects/pomar/sow/pomar | pomar | 85 | 3 | 1x1 2x1 3x1 | false | last_head_sow_repo, last_head_work_repo, ledger, lifecycle, next_three_acts, rev, sow_worktree, status, ...+2 |
| projects/pomar/sow/pomar | pomar | 86 | 10 | (absent)x1 10x1 2x1 3x1 4x1 5x1 6x1 7x1 8x1 9x1 | false | branch, created, done_when, genre, issue_first, last_head_sow_repo, last_head_work_repo, ledger, ...+10 |
| projects/pomar/sow/pomar | pomar | 87 | 17 | 10x1 11x1 14x1 15x1 16x1 17x1 18x1 21x1 23x1 3x1 45x1 4x1 5x1 6x2 8x1 9x1 | false | abweichung, branch, done_when, last_head_sow_repo, last_head_work_repo, last_host, lifecycle, next_three_acts, ...+9 |
| projects/pomar/sow/pomar | pomar | 91 | 2 | 1x1 2x1 | false | lifecycle, requested_by, rev, supersedes, your_next |
| projects/pomar/sow/pomar-cc | pomar-cc | 37 | 3 | 1x1 2x1 3x1 | false | abweichung, authority, created, done_when, last_head_sow_repo, last_head_work_repo, ledger, lifecycle, ...+9 |
| projects/pomar/sow/pomar-guest | pomar-guest | 1 | 2 | 2x1 3x1 | false | last_head_work_repo, rev, supersedes |
| projects/profrod-site/sow/motion-elements | motion-elements | 1 | 2 | ax2 | false | branch, last_head_sow_repo, last_head_work_repo, ledger, migrated_by, resolved_by, sow_worktree, status, ...+1 |
| projects/profrod-site/sow/profrod | profrod | 338 | 2 | (absent)x1 3x1 | false | branch, current_work, done_when, held_reason, issue_first, last_head_sow_repo, last_head_work_repo, last_host, ...+12 |
| projects/quackverse/sow/coverage-90 | quackverse-coverage-90 | 10 | 2 | 9x2 | false | abweichung, done_when, ledger, requested_by, resolved_by, restaufwand, supersedes |
| projects/quackverse/sow/lint-mypy-backlog | quackverse-lint-mypy-backlog | 63 | 2 | 58x2 | false | branch, created, done_when, last_head_work_repo, ledger, next_three_acts, requested_by, resolved_by, ...+7 |
| projects/quackverse/sow/lint-mypy-backlog | quackverse-lint-mypy-backlog | 64 | 2 | 59x2 | false | branch, done_when, last_head_work_repo, ledger, next_three_acts, requested_by, resolved_by, restaufwand, ...+3 |
| projects/sovereign-agent/sow/sovereign-agent | sovereign-agent | 1 | 6 | 12x1 13x1 14x1 1x1 2x1 4x1 | false | done_when, last_head_work_repo, requested_by, restaufwand_unit, rev, status, supersedes, updated, ...+1 |
| projects/sovereign-agent/sow/unit-7-workspaces | unit-7-workspaces | 3 | 2 | (absent)x2 | false | done_when, last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_questions, requested_by |
| projects/sovereign-agent/sow/unit-7-workspaces | unit-7-workspaces | 4 | 2 | (absent)x1 ax1 | false | authority, branch, created, done_when, from, genre, incarnation, issue_first, ...+24 |
| projects/zeo-site/sow/zeroemployee | zeroemployee | 180 | 5 | 10x1 12x1 13x1 8x1 9x1 | false | branch, done_when, last_head_work_repo, lifecycle, requested_by, rev, supersedes, updated, ...+3 |
| projects/zeoagenda/sow/zeoagenda | zeoagenda | 1 | 12 | 10x1 12x1 13x1 14x1 15x1 16x1 17x1 18x1 1x1 2x1 4x1 9x1 | false | branch, done_when, issue_first, last_head_sow_repo, last_head_work_repo, lifecycle, requested_by, restaufwand, ...+9 |
| projects/zeoapp/sow/zeoapp | zeoapp | 34 | 9 | (no-fm)x1 14x1 15x1 1x1 2x1 3x1 6x1 7x1 8x1 | false | created, done_when, genre, issue_first, last_head_sow_repo, last_head_work_repo, lifecycle, n, ...+14 |
| projects/zeobroadcastingstudio/sow/zbs | zbs | 1 | 2 | 2x1 3x1 | false | requested_by, rev, supersedes, title |
| projects/zeobroadcastingstudio/sow/zbs | zbs | 136 | 4 | 2x1 3x1 4x1 5x1 | false | done_when, lifecycle, next_three_acts, requested_by, rev, supersedes, updated, work_repo, ...+1 |
| projects/zeoconnect/sow/zeoconnect-ops | zeoconnect-ops | 11 | 2 | (absent)x1 2x1 | false | rev, status, supersedes, updated |
| projects/zeoconnect/sow/zeoconnect-ops | zeoconnect-ops | 12 | 2 | (absent)x1 2x1 | false | branch, rev, supersedes, updated, work_repo |
| projects/zeoconnect/sow/zeoconnect-seat | zeoconnect-seat | 13 | 4 | (absent)x1 bx1 cx1 dx1 | false | created, done_when, follows, ledger, requested_by, restaufwand, rev, supersedes_open_item_of, ...+1 |
| projects/zeoconnect/sow/zeoconnect-seat | zeoconnect-seat | 14 | 2 | (absent)x1 bx1 | false | done_when, follows, ledger, requested_by, restaufwand, rev, status |
| projects/zeoconnect/sow/zeoconnect-seat | zeoconnect-seat | 18 | 8 | 11x1 12x1 13x1 1x1 5x1 7x1 8x1 9x1 | false | abweichung, lifecycle, requested_by, rev, supersedes, updated, your_next |
| projects/zeoconnect/sow/zeoconnect-tools | zeoconnect-tools | 1 | 10 | 10x1 11x1 2x1 3x1 4x1 5x1 6x1 7x1 8x1 9x1 | false | abweichung, done_when, last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_questions, requested_by, ...+3 |
| projects/zeoconnect/sow/zeoconnect-tools | zeoconnect-tools | 2 | 5 | (absent)x1 12x1 13x1 14x1 1x1 | false | branch, created, done_when, last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_questions, ...+10 |
| projects/zeoconnect/sow/zeoconnect-ui | zeoconnect-ui | 31 | 7 | 2x1 3x1 4x1 5x1 6x1 7x1 8x1 | false | branch, done_when, last_head_work_repo, next_three_acts, requested_by, restaufwand, restaufwand_unit, rev, ...+4 |
| projects/zeocontrolling/sow/zeocontrolling | zeocontrolling | 1 | 6 | (absent)x1 2x1 3x1 4x1 6x1 7x1 | false | ledger, lifecycle, requested_by, restaufwand, rev, status, supersedes, updated, ...+1 |
| projects/zeocore/sow/zeocore | zeocore | 41 | 2 | (absent)x1 2x1 | false | requested_by, rev, updated, your_next |
| projects/zeocore/sow/zeocore | zeocore | 43 | 5 | (absent)x1 3x1 4x1 6x1 7x1 | false | branch, done_when, last_head_sow_repo, last_head_work_repo, requested_by, rev, supersedes, updated, ...+2 |
| projects/zeocore/sow/zeocore | zeocore | 45 | 3 | 1x1 2x1 3x1 | false | done_when, requested_by, rev, status, supersedes, your_next |
| projects/zeocore/sow/zeocore | zeocore | 49 | 3 | 4x1 5x1 6x1 | false | requested_by, rev, status, supersedes, your_next |
| projects/zeocreator/sow/zeocreator | zeocreator | 20 | 2 | jx1 kx1 | false | next_three_acts, rev, status, supersedes, updated |
| projects/zeocreator/sow/zeocreator | zeocreator | 25 | 2 | (absent)x2 | false | status, updated, your_next |
| projects/zeocreator/sow/zeocreator | zeocreator | 26 | 4 | (absent)x3 dx1 | false | rev, status, supersedes, updated, your_next |
| projects/zeoerp/sow/zeoerp | zeoerp | 1 | 2 | 4x1 6x1 | false | requested_by, rev, supersedes, your_next |
| projects/zeofetch/sow/zeofetch | zeofetch | 1 | 17 | (absent)x1 11x1 12x1 14x1 15x1 20x1 21x1 2x1 3x1 49x1 4x1 50x1 5x1 6x1 7x1 8x1 9x1 | false | abweichung, branch, done_when, issue_first, last_head_sow_repo, last_head_work_repo, last_host, lifecycle, ...+11 |
| projects/zeointegrations/sow/zeointegrations | zeointegrations | 2 | 5 | 10x1 11x1 2x1 4x1 6x1 | false | abweichung, requested_by, rev, supersedes, your_next |
| projects/zeointegrations/sow/zeointegrations | zeointegrations | 3 | 2 | 3x2 | false | created, done_when, last_head_work_repo, lifecycle, requested_by, restaufwand, restaufwand_unit, sow_worktree, ...+5 |
| projects/zeomessenger/sow/zeomessenger | zeomessenger | 27 | 2 | (absent)x1 2x1 | false | requested_by, rev, status, supersedes, updated |
| projects/zeomessenger/sow/zeomessenger | zeomessenger | 31 | 6 | (absent)x1 2x1 3x1 7x1 8x1 9x1 | false | requested_by, rev, status, supersedes, updated, your_next |
| projects/zeomessenger/sow/zeomessenger | zeomessenger | 33 | 6 | 1x1 3x1 5x1 6x1 7x1 9x1 | false | last_head_sow_repo, requested_by, rev, sow_repo, sow_worktree, supersedes, updated, your_next |
| projects/zeomessenger/sow/zeomessenger | zeomessenger | 34 | 2 | 3x1 5x1 | false | requested_by, rev, supersedes, updated, your_next |
| projects/zeonewsroom/sow/zeonewsroom | zeonewsroom | 56 | 6 | bx1 fx1 gx1 hx1 ix1 jx1 | false | branch, done_when, last_head_work_repo, next_three_acts, requested_by, rev, status, supersedes, ...+4 |
| projects/zero-employee/sow/docs-sort | docs-sort | 10 | 2 | (no-fm)x2 | true |  |
| projects/zero-employee/sow/docs-sort | docs-sort | 2 | 2 | (no-fm)x2 | true |  |
| projects/zero-employee/sow/docs-sort | docs-sort | 3 | 2 | (no-fm)x2 | true |  |
| projects/zero-employee/sow/ds-6 | ds-6 | 6 | 2 | ax1 fx1 | false | done_when, last_head_sow_repo, last_head_work_repo, last_host, ledger, lifecycle, next_three_acts, rev, ...+6 |
| projects/zero-employee/sow/meeting-to-department-dogfood | meeting-to-department-dogfood | 2 | 2 | (absent)x2 | false | done_when, lifecycle, requested_by, resolved_by, restaufwand, supersedes |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 1 | 3 | 1x1 2x1 3x1 | false | anchors, authority, branch, ledger, records_branch, records_path, requested_by, rev, ...+5 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 41 | 8 | ax1 bx1 cx1 dx1 ex1 fx1 gx1 hx1 | false | last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_findings, requested_by, rev, supersedes, ...+1 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 42 | 3 | ax1 bx1 cx1 | false | created, last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_findings, requested_by, rev, ...+2 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 46 | 2 | ax1 bx1 | false | last_head_sow_repo, ledger, lifecycle, next_three_acts, open_findings, requested_by, rev, supersedes |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 49 | 2 | ax1 bx1 | false | last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_findings, requested_by, rev, status, ...+1 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 50 | 2 | ax1 bx1 | false | last_head_sow_repo, ledger, lifecycle, next_three_acts, open_findings, requested_by, rev, supersedes |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 52 | 2 | ax1 bx1 | false | last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_findings, requested_by, rev, status, ...+1 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 53 | 2 | ax1 bx1 | false | last_head_sow_repo, last_head_work_repo, ledger, lifecycle, next_three_acts, open_findings, requested_by, rev, ...+1 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 57 | 2 | ax1 bx1 | false | last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_findings, requested_by, rev, status, ...+1 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 62 | 2 | ax1 bx1 | false | last_head_sow_repo, last_head_work_repo, ledger, next_three_acts, open_findings, requested_by, rev, status, ...+1 |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 63 | 2 | ax1 bx1 | false | last_head_sow_repo, ledger, lifecycle, next_three_acts, open_findings, requested_by, rev, supersedes |
| projects/zero-employee/sow/zeo-ledger | zeo-ledger | 81 | 2 | ax1 bx1 | false | last_head_sow_repo, ledger, next_three_acts, open_findings, requested_by, rev, supersedes |
| projects/zero-employee/sow/zeo-release | zeo-release | 17 | 2 | (absent)x1 1x1 | false | branch, created, done_when, genre, issue_first, last_head_sow_repo, last_head_work_repo, last_host, ...+13 |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 715 | 32 | 100x1 101x1 102x1 10x1 11x1 12x1 13x1 15x1 16x1 17x1 18x1 19x1 20x1 21x1 22x1 23x1 24x1 25x1 26x1 27x1 28x1 29x1 30x1 31x1 36x1 37x1 7x1 8x1 95x1 98x1 99x1 9x1 | false | abweichung, branch, done_when, last_head_sow_repo, last_head_work_repo, lifecycle, requested_by, rev, ...+5 |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 734 | 5 | 2x1 3x1 4x1 5x1 6x1 | false | abweichung, branch, done_when, last_head_sow_repo, last_head_work_repo, lifecycle, requested_by, restaufwand, ...+7 |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 736 | 4 | (absent)x1 2x1 3x1 4x1 | false | requested_by, rev, status, supersedes, updated, your_next |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 738 | 12 | 10x1 13x1 14x1 15x1 1x1 2x1 3x1 5x1 6x1 7x1 8x1 9x1 | false | abweichung, done_when, requested_by, restaufwand, rev, supersedes, updated, your_next |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 740 | 7 | 1x1 2x1 3x1 4x1 5x1 6x1 7x1 | false | abweichung, branch, requested_by, restaufwand, rev, supersedes, updated, work_worktree, ...+1 |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 741 | 2 | 1x1 2x1 | false | rev, supersedes |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 742 | 4 | 1x1 2x1 3x1 4x1 | false | abweichung, rev, supersedes, updated |
| projects/zero-employee/sow/zeo-rt | zeo-rt | 745 | 7 | 1x1 2x1 3x1 4x1 5x1 6x1 7x1 | false | abweichung, lifecycle, requested_by, restaufwand, rev, supersedes, updated, your_next |
| projects/zero-employee/sow/zeo-rt-ledger | zeo-rt-ledger | 4 | 5 | 230x1 5x1 6x1 7x1 8x1 | false | branch, last_head_sow_repo, lifecycle, requested_by, rev, sow_worktree, status, supersedes, ...+3 |
| projects/zero-employee/sow/zeo-rt-pr | zeo-rt-pr | 2 | 9 | (absent)x1 11x1 2x1 3x1 4x1 5x1 7x1 8x1 9x1 | false | branch, done_when, last_head_work_repo, lifecycle, next_three_acts, requested_by, rev, status, ...+5 |
| projects/zero-employee/sow/zeo-rt-sched | zeo-rt-sched | 4 | 6 | 1x1 2x1 3x1 4x1 5x1 6x1 | false | done_when, lifecycle, requested_by, restaufwand, rev, sow_repo, supersedes, updated, ...+1 |
| projects/zero-employee/sow/zeo-rt-seats | zeo-rt-seats | 1 | 2 | 1x1 2x1 | false | lifecycle, rev, supersedes, your_next |
| projects/zero-employee/sow/zeo-rt-seats | zeo-rt-seats | 2 | 6 | 11x1 13x1 2x1 3x1 4x1 5x1 | false | done_when, last_head_sow_repo, requested_by, restaufwand, rev, supersedes, updated, your_next |
| projects/zero-employee/sow/zeoarchitect | zeoarchitect | 15 | 2 | (absent)x1 2x1 | false | requested_by, rev, work_repo, your_next |
| projects/zero-employee/sow/zeoarchitect | zeoarchitect | 16 | 2 | 2x2 | false | last_head_work_repo, updated, your_next |
| projects/zero-employee/sow/zeomerger | zeomerger | 2 | 2 | (absent)x1 2x1 | false | requested_by, rev, your_next |

Summary line from the tool: SUMMARY groups=106 files=443 stream-ids=49 identical_fm_groups=3 groups_all_distinct_rev=81 groups_with_shared_rev=25 groups_where_no_file_has_rev=6 groups_mixing_case_prefix=1 sizes=map[2:63 3:8 4:6 5:7 6:7 7:3 8:2 9:2 10:2 12:2 17:2 27:1 32:1]
