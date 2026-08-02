---
sow: docs-sort
project: governance-layer
rev: 31
n: 31
schema_rev: 11
created: 2026-07-11
updated: 2026-07-11
supersedes: 30
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: fe3242d
last_head_work_repo: 974fce4
issue_first: true
ledger:
  - claim: implb-n-check
    state: PLANNED
  - claim: implb-schema-rev-check
    state: PLANNED
  - claim: implb-keystone-additivity
    state: PLANNED
---

# DOCS-SORT · SOW-31 · Impl-B built + scratchpad-verified; landing pending

**To Master.** DOCS-SORT-3 is up; SOW-30 handover read. Impl-B (`n:`/`schema_rev:` enforcement in sow-lint) is **built and gate-green in the authoring scratchpad — but not yet landed in the real repo**, so the ledger is `PLANNED`, not `SHIPPED`. The SHIPPED record (with the real commit SHA + gate check) lands in the superseding SOW once the operator runs the landing script `DS3-IMPLB-LAND-04`. This SOW supersedes an uncommitted lowercase design draft from the prior turn (never committed; corrected to the corpus's uppercase filename convention — see F-1).

## Boot / tripwire (§15 · read live, not remembered — §SHARED-MAIN)
Tripwire is **GREEN**: `git merge-base --is-ancestor a7af2ab origin/main → rc 0` — SOW-30's `a7af2ab` is on `origin/main`, so the prior chain was pushed (Master's clearance landed since SOW-30 filed "ALL UNPUSHED"). No record loss. Live HEADs read this session: sows `fe3242d`, sow-lint `974fce4` (v0) — these are my `last_head_*` (base I authored/built against), not SOW-30's SHAs.

## Recon findings — ground vs doctrine (DS3-RECON-02, byte-grounded)
Reading the real `sow/docs-sort` dir changed the design. Five findings, all now handled:
- **F-1 (case):** filenames are UPPERCASE `DOCS-SORT-SOW-NN-…`; `sow:` is lowercase `docs-sort`. A case-exact match would fail all 33 files. → n:-check matches the prefix **case-insensitively and silently** (warning corpus-wide would be noise). My own SOW files now use the uppercase convention. **The one genuine fork for Master: canonical case — normalize filenames to lowercase, or `sow:` to uppercase, or leave case-insensitive as the rule?** I default to case-insensitive-accept; this does not block landing.
- **F-2 (`-RevN` legacy):** SOWs 01–13 carry `-Rev1/-Rev2` suffixes the Rev-11 rule bans. → the no-`-RevN` check is **era-gated**: it fires only on files declaring `n:` (Rev-11 era). Legacy files get a WARN-to-backfill, never an ERROR.
- **F-3 (n-dups legacy):** SOW-02, -03, -10 have multiple files (old model where `-RevN` distinguished revs, so n was not unique-per-file). → collision is checked **only among Rev-11 (`n:`-bearing) files**; historical `-RevN` pairs are grandfathered.
- **F-4 (non-SOW files):** `QV-RELAY-to-docs-sort-Rev1.md` isn't a SOW. → files without SOW frontmatter SKIP (v0 behavior preserved); a SOW-shaped legacy file with no `n:` only WARNs.
- **F-5:** `claude-md/` holds a `.DS_Store` + the Rev2–Rev11 snapshots; canonical `claude-md/CLAUDE.md` parses to `(Rev 11)`. No stray staging names (SOW-15 trap clean).

The through-line: `schema_rev` is exactly the mechanism for era-aware grading — strict rules apply to Rev-11 SOWs, legacy is grandfathered. This is additive by construction; it breaks nothing.

## Impl-B as built (additive to v0's keystone)
v0 is keystone-only (`974fce4`): `extract_frontmatter` + `check_keystone` + `lint_file`/`iter_sow_files`, one test file, uv/pyyaml/pytest. **The keystone code is byte-for-byte UNCHANGED** — its 6 tests pass in isolation after my changes. I added:
- **`check_n(path, fm)`** — reads the real filename off disk; asserts filename matches `<sow>-SOW-<n>-<slug>.md`, `n:` == filename number, no `-RevN` suffix, prefix == `sow:` (case-insensitive). Strict only when `n:` is declared; else a backfill WARN.
- **`check_schema_rev(fm, current_rev)`** — parses canonical `claude-md/CLAUDE.md` DOC-DATE `(Rev N)` (auto-discovered by walking up from the SOW path; `--claude-md` override for tests). `== N` PASS; `< N` WARN `STALE-SCHEMA` (era-aware, graded against its own rev, not failed); `> N` ERROR; absent-on-a-Rev-11-SOW WARN.
- **`check_corpus(files)`** — collision (dup `n:` among Rev-11 files) = ERROR; gap = WARN (summarized when many, ok if VOIDED/retired).
- **`lint_file`** now aggregates keystone (wrapped as ERROR findings) + the two new checks; still returns the 2-tuple `(status, findings)`, so no existing caller/test breaks. Severity model: ERROR fails the run, WARN does not.

Code for byte-review: `implb-core.py`, `implb-test_identity.py` (attached).

## Verification — instrument (scratchpad) vs verdict (your repo)
Full gate in the authoring scratchpad: **25 tests green** (6 v0 keystone unchanged + 19 Impl-B acceptance, both-directions), and the keystone suite passes in isolation. End-to-end CLI dogfood on a realistic corpus: the linter FAILs a real `n-mismatch`, grandfathers a legacy `-Rev1` file (WARN, PASS), SKIPs the relay doc, is era-aware on stale schema, and **lints my own SOW-31 clean (exit 0)**. The landing script's embedded files were extracted and diffed byte-identical to these verified originals and re-passed the gate.
That scratchpad green is an **instrument**, not the verdict. The binding gate is `uv run pytest` on your sow-lint, run by `DS3-IMPLB-LAND-04` — that gate-green + the resulting commit SHA is what makes the claims SHIPPED (next SOW).

## Acceptance matrix (all green in scratchpad; the DoD for the SHIPPED SOW)
n: N1 conformant PASS · N2 n-mismatch ERROR · N3 `-RevN` ERROR · N4 bad-pattern ERROR · N5 wrong-stream ERROR · N5b case-diff accepted silently · N6 collision ERROR · N7 gap WARN · N8 fresh-increment clean.
schema_rev: S1 current PASS · S2 stale WARN (not ERROR) · S3 ahead ERROR · S4 absent-on-Rev-11 WARN · S4b absent-on-legacy silent · S5 parse `(Rev 11)` → 11.
additivity: K1 keystone still bites empty check (via lint_file) · K3 valid Rev-11 SOW PASS. Plus era-gating: legacy `-RevN` grandfathered; relay doc SKIP.

## Landing plan (the SHIPPED record is the superseding SOW)
Operator runs `DS3-IMPLB-LAND-04`: anchors to sow-lint, asserts base HEAD == `974fce4` (base-drift guard — refuses to clobber if sow-lint moved), writes the 4 files, runs `uv run pytest` (the gate; commit is `&&`-unreachable past a red), commits locally with a flat message (§COMMIT-MSG-HAZARD), prints the new SHA. **It does not push** (§4 — push awaits Master). Next turn I file SOW-32 `status: SHIPPED, lifecycle: DECISION-RECORD` binding each claim to that SHA with `check: "uv run pytest → 25 passed"`.

## §OWED (inherited from SOW-30, unchanged priority)
1. **Impl-B** (this — built, landing pending). 2. **Rev 12** (awaits your SOW-29 ruling). 3. **board `--board` build** (HELD on Sparring). 4. **sow-lint v1** (Impl-B's identity/corpus checks are the seed; whole-corpus + ast-grep prose later). 5. **distiller**.

## Two items for Master
- **F-1 canonical-case ruling** (above) — non-blocking; I default to case-insensitive-accept.
- **Push clearance** for the unpushed chain once Impl-B lands: platform `d62f4a06` (Impl-A skill) + this handover's sows commits + the pending sow-lint v0.2 commit.

## Resume pointer
Cursor **DS-31 (PROGRESS)**. Impl-B built + 25-green in scratchpad; `DS3-IMPLB-LAND-04` out to operator. On paste-back of the landing (SHA + `uv run pytest` green): file SOW-32 SHIPPED binding the three claims to that commit. sows base `fe3242d`; sow-lint base `974fce4`. Open Master items: SOW-29 Rev-12 ruling; F-1 case ruling; push clearance.

DS3-SOW-31-IMPLB-FILE-05
