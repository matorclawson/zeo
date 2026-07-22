---
sow: ds-6
n: 1
rev: a
schema_rev: 16
project: governance-layer
seat: TOOLSMITH
status: DESIGN
lifecycle: DESIGN-MEMO
created: 2026-07-22
updated: 2026-07-22
supersedes:
issue_first: true
requested_by: ruling/RULING-055-decouple-and-ds6.md
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 81f301e
last_head_work_repo: ef0c02a
---

# DS6-SOW-01 — reception, and the --migrate generator design

> **Created:** 2026-07-22 · **Last-updated:** 2026-07-22 · **Status:** DESIGN

This SOW is the reception RULING-055 s4 names: DS-6 exists the moment it lands,
citing RULING-055 (my requested_by) and DS6-CHARTER-02. The center — the
GENERATOR half of the migration engine, never built — fills here.

## A. Reception (what I am cleared to do, and by what bytes)
- RULING-055 (ruling/RULING-055-decouple-and-ds6.md, read to EOF): DS-6 spawns
  and builds `sow-lint --migrate` FIRST; visibility-first migration; citation-
  dependent fields as honest unknowns. This SOW is its receipt.
- DS6-CHARTER-02 (governance-layer/sow/ds-6/): queue item 1 = the generator;
  "THIS SHIPS BEFORE ANYTHING." I do not migrate corpora, do not rule, never
  write into a public tree (RULING-049).
- RULING-023 + A1/A2 (ducktyper/ruling/, read to EOF): the spec. Status
  ACTIVE-AMENDED-SEE-EOF; A1 records the cosign landed and states verbatim "The
  build of --migrate is CLEARED." My clearance is on disk, not summarized.

## B. Recon — every charter claim verified against live bytes (not the summary)
- migrate_check EXISTS and is the validator half I feed:
  sow-lint/src/sow_lint/core.py:444 `migrate_check(path)` -> (status,[feedback]);
  :477 `migrate_check_render`; surfaced as CLI flag `--migrate-check <FILE>`
  (cli.py:184) — hyphenated, file-taking, repo-free. My generator flag is
  `--migrate` (no hyphen): grep of the source confirms it does not yet exist.
- The required-field contract is data, not a hand-list: core.py:438
  `_MIGRATE_REQUIRED = [sow,n,schema_rev,status,created,updated,sow_repo,work_repo,project]`;
  `_STATUS_ENUM` at :440. migrate_check's feedback strings ARE the loop's input.
- Model infra present: `ollama` at /opt/homebrew/bin/ollama; `gemma4:latest`
  (9.6 GB, 3 days old) — RULING-023 s1 default is real and on-host.
- CLI is hand-rolled arg-walking (cli.py:160-190, a `while i < len(args)` loop,
  no argparse) — I extend that dispatch, matching --migrate-check's shape, and
  cover both --migrate and --migrate-check in `_USAGE` (currently neither is in
  --help; a wart I fix when I land the flag, not before).
- work_repo anchored: sow-lint @ ef0c02a, branch main, clean, pushed to
  origin/main. sow_repo (this repo) @ 81f301e, pushed.

## C. The --migrate design (built as RULING-023 + RULING-055 rule it)
`sow-lint --migrate <file> [--model <tag>]`:
1. Read <file>. If frontmatter present AND parses to a mapping -> NO-OP (print
   ALREADY-SCHEMA, exit 0). The generator only speaks when the body is
   pre-schema/frontmatter-absent. Idempotent by construction (re-run safe).
2. Send the BODY (never regenerated — RULING-023 s0 / 017 s5) to the local model
   (default gemma4:latest via ollama, overridable by --model; the tag is
   provenance, stamped per file — s1), prompted to emit ONLY schema-16
   frontmatter for the path-independent fields.
3. SPLIT THE FIELDS (RULING-055 s2, the decouple ruled in the stream's favour):
   - self-contained REAL: sow, n, schema_rev, status, created, updated, project,
     and the s15 identity block at CURRENT canonical values from the TOPOLOGY-02
     fact table (A2.1) — sow_repo: sovereignagents/org, never copied from a
     stale original.
   - citation-dependent -> EXPLICIT UNKNOWN: requested_by and any ledger commit
     ref emit the literal `unknown - pre-schema prose` (A1.2). A
     plausible-but-unresolvable identifier NEVER lands; fail closed toward honest
     absence. v1 reconstructs NO ledger — that is the SECOND pass, post-restructure
     (RULING-055 s2 item 4).
4. Concat emitted frontmatter + UNTOUCHED body.
5. PARSE-VERIFY-BEFORE-WRITE (RULING-023 s4, binds my writer first): parse my own
   concatenated output as YAML before it touches disk; refuse the write on
   parse-fail. This is the org doctrine two payers bought — the writer does not
   get to skip it.
6. Run migrate_check on the candidate. On FAIL, feed its feedback list back to
   the model; loop, CAP 5; then escalate to a human — NEVER a non-conformant
   write (s0). On PASS, write, and stamp `migrated_by:` = model tag + date +
   sow-lint version (A1.3); RECONSTRUCTED-UNVERIFIED governs every model-authored
   field downstream until archive-arch's VERIFIER samples it (s1 / A1.1).
7. Batch mode is a flag, transactional per RULING-026 s1 (branch, corpus lint,
   merge-on-green) — designed now, its own SOW when built (ONE work_repo /
   deliverable; batch is still the tool, so same repo, separate concern).

## D. Forks handed up: NONE blocking. One finding pending my own self-lint.
The spec is complete enough to build; I am not requesting a ruling. One seam I
will know the moment this SOW self-lints: the charter and RULING-055 s3 both
spell my file `DS6-SOW-<NN>` (no hyphen), while the stream/dir is `ds-6` and the
house convention (docs-sort -> DOCS-SORT-SOW) is uppercase-with-hyphen. If
check_n rejects `DS6-…` against `sow: ds-6`, that is a real charter/tool seam and
I conform the filename to what the grader wants (and, as toolsmith, note whether
check_n's normalization is what we intend). If it passes, the charter's spelling
stands. Either way the instrument decides, not me.

## E. Channel audit + resume pointer
Channel audit: all decisions/ruling-requests this session are filed in the SOW
chain: yes (no chat-only decisions; the design is entirely in section C).

Resume pointer: next act is to BUILD --migrate in work_repo sow-lint @ ef0c02a
per section C, delivered as DS6-SOW-02 (status SHIPPED, ledger bound to real
commits, checks running migrate_check on real Class-A files). If THIS DESIGN memo
is the last word you see in the ds-6 chain, the build was in flight and had not
yet paused at rest — SOW-02 is the intended resting next word (terminal-state,
RULING-052): a DESIGN status is never a chain's resting tail.
