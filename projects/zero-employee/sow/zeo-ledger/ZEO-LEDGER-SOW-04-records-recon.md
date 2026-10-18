---
sow: zeo-ledger
n: 4
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md (sha256 6da9ea8c29d35644b06ce41b33f4ce8cf4c312aac366812d04f0cb1bdf483318) section 5 (L-A) and section 4 (push route); operator on org#734 comment 5804554308"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 3d234a7b
last_head_work_repo: 3d234a7b
anchors:
  - "ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md sha256 6da9ea8c29d35644b06ce41b33f4ce8cf4c312aac366812d04f0cb1bdf483318 (replaces rev 1, df1c3161)"
  - "RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md sha256 d0a1122b8104918440235d9bf4cea7bc34d495140efb8cf8836abf513d31370a"
  - "RULING-NNN-runtime-keeps-itself-running-R31-amendment-5-2026-09-23.md sha256 2ae9950d612f92ec9868f79ba22041b8117784613b6f03ca9dfe8d907a2703b5"
  - "RULING-NNN-streams-run-under-zeo-R32-2026-09-23.md sha256 3b1260e9e1c9523a6a7c9423248b6c915df3c0257bf4521947bee9c7366b0537"
  - "RULING-NNN-briefs-R33-2026-09-23.md sha256 a00415ce0819d18fa161012b0727bf5cd66b3bcab127d73016b1a266cff9da56"
next_three_acts:
  - "elders: review this recon and rule on proposals (a), (b) and (c), and on the four questions in section 7"
  - "ZEO-LEDGER meanwhile: L-C step 1, the GitHub-issue backlog inventory, then stop for the elders"
  - "on ZEO-RT's word that re-pin 2 is live: merge #733, then #726, #727, #731 per charter rev 2 section 3"
ledger:
  - claim: push-route-records-zeo-ledger
    state: SHIPPED
    commit: ebad8079
    check: "evidence ZEO-LEDGER-SOW-04/push-route/api-push-v3-run1.log: every blob, tree and commit SHA returned by the git-data API equals the local one for 2d04eeac 549946d1 ff57bfb4 ebad8079; ref created only after, old absent, new ebad80797b4339d07609c32e437b4349cfdd8883; ref-readback.txt reads the same from the API"
    gate: "charter rev 2 section 4, SHA equality at every object"
  - claim: la-q1-layout
    state: FINDING
    commit: 3d234a7b
    check: "evidence layout.txt: zeroemployeeorg/org resolves to rodriveracom/org-zeroemployeeorg, id 1271719396; claude-md authoring roles ruling projects learnings exist on main ae2f9108 and on ops 8aa6bab1, STATE.md on neither; STATE.md is gitignored on main as a local view; claude-md/CLAUDE.md header reads Rev 17, DOC-DATE and LAST-REVIEWED 2026-08-02, while its body carries Rev 18 text"
  - claim: la-q2-validator
    state: FINDING
    commit: 3d234a7b
    check: "evidence validator.txt: Go port zero-employee internal/corpus, first added adec720e 2026-09-11, oracle tests pinned to the frozen legacy implementation a3ce04bf; legacy sow-lint is the Python console script zero_employee.cli:cli_entry at a3ce04bf; zero-employee main 25967602 has 0 .py files; ~/.local/bin/sow-lint is a symlink to the Go zeo; the Go commit-check graded ZEO-LEDGER SOW-02 and SOW-03 at 0 failed"
  - claim: la-q3-branches
    state: FINDING
    commit: 3d234a7b
    check: "evidence branches.txt: records/pomar 7e679522 54 files, records/zeo-ledger ebad8079 18 files, records/zeo-rt 2dc2e67e 224 files; all additions only, all based on main ae2f9108, none behind; one file outside its lane: records/pomar projects/pomar/config/hygiene-denylist.txt"
  - claim: la-q4-strays
    state: FINDING
    commit: 3d234a7b
    check: "evidence strays.txt: ops/zeo-runtime 44 files; ~/.local/share/zeo-independent 1372 md of 6714 files in 22 dirs; ~/.local/share/zeo 9209 md of 68555 files in 37 dirs; /Volumes/ZeoWork/tmp 9203 md of 73170 files in 10 dirs; /private/tmp/claude-501 5771 md of 295086 files in 24 dirs; counts by top-level directory, no file opened"
  - claim: la-q5-rulings
    state: FINDING
    commit: 3d234a7b
    check: "evidence rulings.txt: R-17 to R-25 (R-23 and R-24 in one file), R-27, R-28, R-29 on ops with SHA256SUMS consistent; R-30 a3, R-31 a2 a3 a5 and R-33 on records/zeo-rt; R-26, R-30 original a1 a2, R-31 original a1 a4, R-32 and the three charters are in no branch; main carries no legacy_name R-17 to R-33"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `FINDING` · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-04: the records recon (L-A, R-30g step 1)

This is the recon charter rev 2 §5 asks for. It answers each of the five questions from retained readbacks, or says UNKNOWN. It ends with three proposals, then **stops for the elders' review**.

- **Read-only.** I wrote only my own SOW and evidence.
- **Evidence:** `projects/zero-employee/evidence/zeo-ledger/ZEO-LEDGER-SOW-04/`, with `SHA256SUMS`, committed at `3d234a7b`.
- **The push this SOW records** is §0.

## 0. The push of `records/zeo-ledger` (charter rev 2 §4)

The chain `2d04eeac` → `549946d1` → `ff57bfb4` → `ebad8079` was recreated through the GitHub git-data API as `matorclawson`, with blobs, trees built on the parent's tree, and commits with the exact author, committer, dates and message. **Every SHA the API returned equals the local one.** Only then was the ref created.

| Ref | Old | New |
|---|---|---|
| `refs/heads/records/zeo-ledger` | absent | `ebad80797b4339d07609c32e437b4349cfdd8883` |

Evidence: `push-route/api-push-v3-run1.log` and `push-route/ref-readback.txt`. Two earlier runs refused before writing anything, and both scripts are kept, since versions are never overwritten:

- v1 read the 404 body of the absent ref as a SHA;
- v2 read the `diff-tree --raw` fields in the wrong order.

The local upstream is now `origin/records/zeo-ledger`. Nothing was forced. The route touched no other branch.

## 1. The layout (Q1)

- **The org repo is the canonical corpus itself.** `zeroemployeeorg/org` resolves to `rodriveracom/org-zeroemployeeorg`, the same repo id, 1271719396, created 2026-06-17. It does not inherit from an upstream; it is the upstream that TOPOLOGY.md calls the sows home. So "which canonical corpus, at what commit" has one answer: this repo's own `main`, `ae2f9108`.
- **On `main` (`ae2f9108`):**
  - `claude-md/` (15 files), `authoring/` (6), `roles/` (17), `ruling/` (367; highest `RULING-446`), `projects/` (15 projects) and `learnings/` (74) all exist.
  - **`STATE.md` does not exist, and `main`'s `.gitignore` excludes it** under "zeo generated boards (local views — do not commit)". This conflicts with R-30b, which wants a generated `STATE.md` on `main`. See Q-E2 in §7.
- **On `ops` (origin `8aa6bab1`):**
  - It is exactly `main` plus 23 commits by the ZEO-RT seat, and 0 behind `main`.
  - The only additions are `ops/zeo-runtime/`: `README.md`, `HANDOFF.md`, `STATE.md`, 28 `log/` entries and 13 `rulings/` files. The `.gitignore` gains `!ops/*/STATE.md`.
- **The doctrine header is STALE.** `claude-md/CLAUDE.md` line 3 reads `DOC-DATE: 2026-08-02 · LAST-REVIEWED: 2026-08-02 · (Rev 17) · REVIEW-CADENCE: per-sprint`.
  - That is about seven weeks with no review line, past its own cadence.
  - The body already carries Rev 18 text: "PASTE-RELAY PHYSICS RETIRED (Rev 18)" and "§EXPLICIT-PATHSPEC (Rev 18 …)".
  - `CHANGELOG.md` is still titled "Rev 1–17", with no Rev 18 entry.
  - The Go check says the skills are "current at Rev 17", and three role docs have no doctrine header: `BOOT-PRINCIPAL.md`, `BOOT-STEWARD.md`, `BOOT-SUBAGENT.md` (`validator.txt`).
- **The briefs section R-33 asks about exists,** at exactly R-33b's path: `projects/<project>/briefs/`, 434 files on `main`. By project: zero-employee 253, ducktyper 137, sovereign-agent 31, zeocore 12, zeo 1 (`layout.txt`). New briefs under R-33 go into the same directories. The Go binary also carries an `org-tools brief-check`.
- **`ruling-index.md` is generated,** but was last generated on 2026-08-27. It is stale against `ruling/`.

## 2. The validator (Q2)

- **A Go port exists.** It is `zero-employee` `internal/corpus`:
  - `lint.go`, `frontmatter.go`, `relations.go`, `render.go`, `views.go` and `ruling_index.go`;
  - first added at `adec720e` (2026-09-11);
  - present at `zero-employee` origin `main` `25967602` (2026-09-23T22:56Z).
  - Its flags mirror `sow-lint`: `--commit-check`, `--commit-check-corpus`, `--board`, `--inbox`, `--triage`, `--restaufwand`, `--soll-ist`, `--ruling-index`, `--stream-index` and more.
  - **Its parity with the legacy linter is built in.** `oracle_test.go` pins "expectations captured by the frozen legacy implementation, never by this package" to `oracleSourceCommit = a3ce04bf…`, and `lint_batch_parity_test.go` exists beside it.
- **What the go-only migration did:**
  - **`sow-lint`:** Python `sow-lint` was the console script `zero_employee.cli:cli_entry` (alias of `zeo`) in `zero-employee`'s `pyproject.toml`, last present at `a3ce04bf` (190 `.py` files). `zero-employee` `main` now has 0 `.py` files.
  - **In the org repo:** the five Python support tools were retired on 2026-09-12. Their originals went to the private archive `profrod-principal/zero-employee-python-archive`, ref `refs/heads/python-appendix-20260912-org-active-support-v1`, commit `be3903be` (`tools/corpus-verify/org-support-python-retirement-stage-b-20260912-v1.md`).
    - That archive is **not visible** to `matorclawson` (API 404).
    - The org repo still holds 240 `.py` files, frozen historical tools, and none of them is on the gate path.
  - **The skills** were kept, with dated Go folds, and the SOW schema is unchanged.
  - **The board and the inbox** became `zeo --board` and `zeo --inbox`, in Go.
  - **The org gate** (`Makefile` `verify`) runs the Go binary's `--commit-check-corpus`, `doctor --changed`, `org-tools doctrine-check` and `org-tools brief-check`, against a pinned binary digest.
- **On this host:**
  - `~/.local/bin/sow-lint` is a symlink to `~/.local/bin/zeo`, which is the pinned Go binary (release `727ac7cb`, sha256 `23835ce2…`).
  - A **stale Python install remains off PATH:** `~/.local/share/uv/tools/zero-employee/` (2026-09-06), built from `/private/tmp/zes7-main`. It was not run. Removing it is an operator act (R-31e item 6).
- **Where `sow-lint` still lives, for a parity run:** only in git history, at `zero-employee` `a3ce04bf`, and in the private archive. There is no runnable Python `sow-lint` anywhere I may run it. R-30c keeps Python off matormini.
- **I ran the Go port read-only on my own SOWs.** The binary was the standing qualified `zeo` (sha256 `54800dd4…`, release `6f26535b`). `--commit-check` returned **1 passed, 0 failed** for SOW-02 and for SOW-03. The only hint was `hint-missing-gate` per claim (`validator.txt`).

## 3. The records branches (Q3)

| Branch | Head | Commits beyond `main` | Files | Status | Lane |
|---|---|---|---|---|---|
| `records/pomar` | `7e679522` | 15 | 54 | all added | **1 file outside:** `projects/pomar/config/hygiene-denylist.txt` |
| `records/zeo-ledger` | `ebad8079` | 4 | 18 | all added | clean |
| `records/zeo-rt` | `2dc2e67e` | 41 | 224 | all added | clean |

All three are based on `main` `ae2f9108` and are 0 behind it. There is no `records/zbs` yet, and nothing for DuckTyper, which is correct under R-9. The lane is taken as R-30d's `projects/<p>/sow/<stream>/`, `projects/<p>/evidence/<stream>/` and `learnings/<stream>/` (`branches.txt`).

## 4. Stray records (Q4)

Counts are by top-level directory. `*.md` is counted as record-like, which is an upper bound, since directories that hold repo snapshots count their docs too. No file was opened, and anything that might hold credentials was named, not read (`strays.txt`).

| Location | Dirs | `*.md` | All files | Largest writers (writer inferred from the directory name) |
|---|---|---|---|---|
| `ops/*` on `ops` | — | 43 | 44 | ZEO-RT seat: 23 commits, 28 logs, 13 ruling copies |
| `~/.local/share/zeo-independent/` | 22 | 1 372 | 6 714 | `overnight-717-719-20260921` (661), `architect-20260916` (507), `r16a-transfer-20260920` (53); ZEO-RT and the independent seats before it; `claude-resume-20260922` (11) is ZEO-RT's |
| `~/.local/share/zeo/` | 37 | 9 209 | 68 555 | `go-only-migration-20260911` (6 306) and `woodpecker-retirement-20260914-v1` (1 660), the principal and runtime seats; `self-deploy-20260923` (521) and `app-capability-recon-20260909-v1` (409); `ducktyper-*` (DuckTyper seat, R-9: listed, never touched) |
| `/Volumes/ZeoWork/tmp/` | 10 | 9 203 | 73 170 | `sovereign-agent` (8 700), `ducktyper` (384), `claude-zeort` (44) and `zeo-rt` (37), which are ZEO-RT's; `zeo-ledger` (9), which is this stream's scratch |
| `/private/tmp/claude-501` | 24 | 5 771 | 295 086 | Claude Code temp dirs per project: `rasa-community` (5 499), `org-projects-sovereign-agent` (155), `profrod-site` (74), `ducktyper` (32), `zeocore` (10) |

GitHub issues are L-C's, not counted here.

## 5. The rulings (Q5)

"In git" means on an origin branch. "Local" means only on this machine. No copy is on `main`: no file there carries `legacy_name` R-17 to R-33.

| Item | Where a copy exists | sha256 |
|---|---|---|
| R-17, R-18, R-19, R-20, R-21, R-22 | git, `ops:ops/zeo-runtime/rulings/` | `e12bbb0e`, `46a5f267`, `52738e7c`, `5fb77c44`, `1a05b7c6`, `7749ce34` |
| R-23 and R-24 (one file) | git, `ops` | `7cc5d9a0` |
| R-25 | git, `ops` | `b635cf59` |
| **R-26** | **nowhere found** | — |
| R-27 | git, `ops` (`93c6303e`); local `claude-resume-20260922/r27/`: `R-27-restored.md` has the same hash, and `R-27-as-received-flattened.md` is **different**, `769fd3e7` | `93c6303e` |
| R-28, R-29 | git, `ops`; the same bytes locally in `claude-resume-20260922/` | `72b2a545`, `f4a4604e` |
| R-30 original | local only, `/Volumes/ZeoWork/tmp/zeo-rt/R-30-as-pasted.md` | `b1aafc66` |
| **R-30 a1, a2** | **nowhere found** | — |
| R-30 a3 | git, `records/zeo-rt` SOW-20 evidence; inbox | `d0a1122b` |
| R-31 original, a1 | local only, `/Volumes/ZeoWork/tmp/zeo-rt/` | `afeff7e0`, `6aaf656f` |
| R-31 a2, a3 | git, `records/zeo-rt` SOW-16 and SOW-19 evidence | `e085f508`, `a76faae8` |
| R-31 a4 | inbox only | `e1693eb2` |
| R-31 a5 | git, `records/zeo-rt` SOW-21 evidence; inbox | `2ae9950d` |
| R-32 | inbox; local `/Volumes/ZeoWork/tmp/zeo-rt/R-32-as-pasted.md` | `3b1260e9` |
| R-33 | git, `records/zeo-rt` SOW-17 evidence; inbox | `a00415ce` |
| ZEO-LEDGER-SOW-01, rev 1 | inbox; org#734 issue body, byte-identical | `df1c3161` |
| ZEO-LEDGER-SOW-01, rev 2 | inbox only | `6da9ea8c` |
| **POMAR-SOW-01** | **not found**: `records/pomar` starts at SOW-02; the MacBook Pro is UNKNOWN from here | — |
| **ZBS-SOW-01** | **nowhere found** | — |

The `ops` copies agree with `ops/zeo-runtime/rulings/SHA256SUMS`, all 12 OK. `runbook-remaining-acts.md` sits beside them; it is not a ruling.

**Missing from every branch, for the elders' bundle:** R-26, R-30 original, R-30 a1, R-30 a2, R-31 original, R-31 a1, R-31 a4, R-32, POMAR-SOW-01, ZBS-SOW-01, and ZEO-LEDGER-SOW-01 revs 1 and 2. Local copies exist for five of them, but nobody has verified those against the elders' originals. The elders' hashes decide.

## 6. Proposals (stop for the elders' review)

### (a) The validator (R-30c)

1. **The Go port is the validator.** It is `zeo`, from `zero-employee` `internal/corpus`, pinned by digest the way the org `Makefile` already pins `ZEO` / `ZEO_EXPECTED_SHA256`. No build is needed.
2. **Pin one binary for ZEO-LEDGER.** Today this host has two releases, `6f26535b` and `727ac7cb`. I propose the org `Makefile`'s qualified pin, and the elders name which one. Until then I use the standing `6f26535b` binary, and each SOW records its sha256.
3. **Parity is measured by the port's own oracle tests,** which are pinned to the legacy source `a3ce04bf`. If the elders want an independent run, the legacy Python runs off matormini (R-30c) over a snapshot of `main` `ae2f9108`, and the Go port runs over the same snapshot here. Each differing verdict is filed as a deliberate change or a bug.
4. **Stale leftovers are the operator's to remove (R-31e item 6):**
   - the Python install `~/.local/share/uv/tools/zero-employee/`;
   - `/private/tmp/zes7-main`, if it still exists.
5. **The doctrine header's staleness** (Rev 17 header over a Rev 18 body) goes to whoever owns doctrine, as a finding. I do not edit it: it is a shared file.

### (b) The daily integration PR

1. **Where.** A branch `zeo-ledger/integrate-YYYYMMDD` from `main`, in the `org-integrate` worktree. `zeo-ledger/` is on the amendment 5 publisher policy's prefix list.
2. **Which branches.** Every `records/*` on origin except DuckTyper's (R-9), in a fixed alphabetical order by stream. Today that is `records/pomar`, `records/zeo-ledger` and `records/zeo-rt`, plus `records/zbs` once it exists. Each head is read from the API at the start and pinned in the PR body.
3. **The checks, per branch, before it is merged.** Any failure refuses the whole branch for that day:
   1. **Lane.** Every path in `main...head` is under `projects/<p>/sow/<s>/`, `projects/<p>/evidence/<s>/`, `learnings/<s>/` or `projects/<p>/briefs/` (R-33b). For `zeo-ledger` only, `projects/<p>/imported/github/` is also allowed (charter §7).
   2. **Append-only.** The diff holds added files only: `--diff-filter=A` must equal the whole diff.
   3. **Schema.** `zeo --commit-check` over every new SOW or ruling file, with 0 failed.
   4. **Evidence.** Every `SHA256SUMS` verifies. No evidence file is over 1 MB.
   5. **Credentials.** The pattern scan over added lines finds 0 hits. A real hit is an incident: stop and notify.
4. **Merging.** `git merge --no-ff` per branch, in order. Disjoint lanes make conflicts impossible by construction, so any conflict refuses that branch.
5. **The PR.** One PR, whose body lists each branch head, its file counts and its check outputs. It merges only when `ci/zeo/org` is green and the operator has approved that exact head, with a merge commit.
6. **A lane violation is refused, never merged in part.**
   - The branch is left out of that day's PR.
   - A finding goes into my next SOW, and a comment on org#734 names the stream and the path.
   - The stream cures it with a new commit that removes the stray path, so its branch's net diff is clean. Its history is never rewritten.
   - **Today this applies to `records/pomar`:** `projects/pomar/config/hygiene-denylist.txt`. See Q-E1.
7. **The board.** `STATE.md` is gitignored on `main`, so no board goes into the PR until Q-E2 is ruled.

### (c) The batch plan for R-30g steps 3 to 5

Sizes come from §4 and §5. Every batch runs these checks:

- each landed body's sha256 equals its source's;
- `zeo --commit-check`, with 0 failed;
- `SHA256SUMS` verify;
- the credential scan;
- the file-size limit.

It is recorded in an index SOW, pushed to `records/zeo-ledger`, and reaches `main` only through the daily PR.

- **Step 3: land the rulings,** after the numbering rule is settled (Q-E3). The next free number is above `RULING-446`.
  - **Batch R1:** R-17 to R-25 and R-27 to R-29 from `ops`. 11 files, about 71 KB (R-23 and R-24 share one file), each checked against `ops`'s `SHA256SUMS`.
  - **Batch R2:** R-30 a3, R-31 a2, a3 and a5, and R-33 from `records/zeo-rt`, plus R-31 a4 and R-32 from the inbox. 7 files, about 130 KB.
  - **Batch R3:** the elders' bundle of the missing items (§5), up to 12 files. Landed only when the bundle's hashes are given.
  - Each ruling keeps its body verbatim and gains frontmatter: `legacy_name`, and the sha256 of the elder's original. R-25 is marked superseded in part (R-30b).
- **Step 4: convert ZEO-RT's `ops/zeo-runtime/log`** (28 files, about 140 KB) and its STEPS reports.
  - **The lane question.** R-30d gives the `zeo-rt` directory one writer, ZEO-RT. So I propose importing them verbatim into my own lane, at `projects/zero-employee/imported/ops/zeo-rt/<file>`, the same way as L-C. `zeo-rt`'s numbering stays untouched.
  - Three batches of about 10 files. See Q-E4.
- **Step 5: classify the stray locations.** There are about 440 000 files in 93 top-level directories, so I propose classifying by **directory** first: 93 decisions (record, evidence, runtime-state, tool, scratch or unknown), one table per location.
  - Then records are landed in batches of 50 files or 5 MB, whichever comes first.
  - Evidence over 1 MB is listed by manifest.
  - DuckTyper's directories are listed and never touched (R-9).
  - **No actor deletes anything.**

## 7. Questions for the elders

- **Q-E1.** Does `projects/<p>/config/` belong to a stream's lane? If not, `records/pomar` is refused until POMAR removes `hygiene-denylist.txt` from its branch.
- **Q-E2.** R-30b wants a generated `STATE.md` on `main`, but `main`'s `.gitignore` excludes it as a local view. Which rules: un-ignore it, or keep the board as a local view generated by `zeo --board`?
- **Q-E3.** Rulings R-17 to R-33 land as `ruling/RULING-<NNN>`. Does numbering continue from `RULING-446`, or use a reserved band?
- **Q-E4.** Do ZEO-RT's old log entries become `zeo-rt` SOWs, written by ZEO-RT, or verbatim imports in my lane, as proposed in (c)?

## 8. Resume pointer

1. **Durability.** `records/zeo-ledger` on origin must contain this SOW's commit.
2. **Next:** L-C step 1, then stop.
3. **L-B waits** for the elders' review of this SOW.
4. **The merges wait** for re-pin 2.
