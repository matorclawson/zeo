---
sow: sa-release-1.2.0
project: sovereign-agent
rev: a
n: 1
schema_rev: 17
incarnation: 9afabbf5
created: 2026-09-02
updated: 2026-09-02
supersedes: none
requested_by: "operator directive (org issue #329, via Master sam1's briefing 2026-09-02)"
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: sam1/release-1.2.0
last_host: rodbot-desktop
last_head_sow_repo: 154da853c352056f77b4839ea9c2c0e8c9a06e2a
last_head_work_repo: f04a7ba8ff11bcb7e8b15b116366a042177723a0
issue_first: true
ledger:
  - claim: version-bumped-consistently-pyproject-and-lockfile
    state: SHIPPED
    commit: f04a7ba8ff11bcb7e8b15b116366a042177723a0
    check: "grep version pyproject.toml src/sovereign_agent/__init__.py uv.lock -> all read 1.2.0; uv lock --check -> exit 0 (the exact command ci.yml runs, which make verify does not carry per commit ae4bd12's own note)"
    gate: "make verify"
  - claim: changelog-1.2.0-entries-verified-against-merged-bytes
    state: SHIPPED
    commit: f04a7ba8ff11bcb7e8b15b116366a042177723a0
    check: "each CHANGELOG bullet cross-read against its PR's real diff: PR#66 heartbeat.py/cli.py/database.py MIGRATION_17, PR#67 scripts/verify_book_depth.py::check_depth_gates + coverage_manifest.json, PR#69 .github/workflows/zeo.yml -- no invented claims, one wording correction made mid-session (full-depth -> finished-chapter scope) after re-reading the gate's actual conditional"
    gate: "make verify"
  - claim: heartbeat-behavior-verified-against-real-file-not-assumed-from-briefing
    state: SHIPPED
    commit: f04a7ba8ff11bcb7e8b15b116366a042177723a0
    check: "read src/sovereign_agent/heartbeat.py and cli.py:238-262,380-396 directly; ran the actual CLI commands in scratchpad (beat recorded: <id>, ALIVE: ... verdict line) and confirmed output byte-shape matches what docs/quickstart.md now documents"
    gate: "make verify"
  - claim: pulse-py-rider-docstring-corrected
    state: SHIPPED
    commit: f04a7ba8ff11bcb7e8b15b116366a042177723a0
    check: "read organization.py:462-485 create_pulse_work -- revalidate() False returns None before the INSERT, nothing written; confirmed run_pulse_once only calls create_pulse_work when gate(...)  is not None -- a non-firing pass never reaches the INSERT, so the corrected docstring wording (only a firing decision ever produces a row) is accurate, not merely restated"
    gate: "make verify"
  - claim: heartbeat-cli-usage-documented-at-reachable-location
    state: SHIPPED
    commit: f04a7ba8ff11bcb7e8b15b116366a042177723a0
    check: "grep -rn 'stale-after|heartbeat --status|heartbeat --source' docs/ book/ README.md at ce90e6c returned zero hits before this SOW's edit; docs/quickstart.md now has a full section with commands re-run live against a real org root and output pasted verbatim from the actual run, not invented"
    gate: "make verify"
  - claim: ch07-stale-heartbeat-table-row-corrected
    state: SHIPPED
    commit: f04a7ba8ff11bcb7e8b15b116366a042177723a0
    check: "book/ch07_the_organization_wakes_itself/README.md 'Four clocks' table Heartbeat row no longer reads 'Not implemented in this version' (stale since PR#66 merged before PR#67 branched); new wording verified against heartbeat.py's own module docstring for precision; grep -rn 'Not implemented|Four clocks' scripts/ tests/ book/coverage_manifest.json confirmed no gate depends on the old wording"
    gate: "make verify"
  - claim: full-gate-green-at-pushed-head
    state: SHIPPED
    commit: f04a7ba8ff11bcb7e8b15b116366a042177723a0
    check: "make verify -> ruff format/check clean, mypy clean (29 files), 436 passed/10 deselected, verify_runtime_dependencies/verify_source_budget/verify_curriculum/verify_book_snippets(92 executed/82 matched)/verify_book_depth(12 full+1 tour, 2 known gaps)/verify_book_labs(13/13) all green, CLI --help/doctor/demo all clean with outcome ACCEPTED -- run twice: once manually, once again by the repo's own pre-push hook on the actual pushed commit"
    gate: "make verify"
---

# SOW — sa-release-1.2.0 · Rev A · branch pushed, awaiting Master's PR

## 0. What this stream was asked to do, and what it explicitly was NOT asked to do

Master (sam1) briefed a 1.2.0 release cut covering everything merged to
`profrodai/sovereign-agent` main since 1.1.1: PR #66 (heartbeat), PR #67 (book
pedagogy depth), PR #68 (public repo modernization, already in an existing
"Unreleased" CHANGELOG section), PR #69 (zeo.yml v2.2 canon adoption) — per
org issue #329's operator-directed release cut. This stream implements only:
branch, CHANGELOG, version bump + lockfile regen, heartbeat docs, one
Sparring-flagged docstring rider, `make verify` green, push. **No PR opened,
no merge, no tag, no publish, no touch to `main`** — those are Master's/the
Operator's acts, stated explicitly in the brief and honored here.

## 1. Corpus-location gap (report this plainly, do not bury it)

My spawn message named stream id `sa-release-1.2.0` but gave no corpus path.
`sow-lint --locate`/`--inbox` require a corpus root (the `claude-md/CLAUDE.md`
marker) and neither ran from `/Users/rodbot/code/zeroemployeeorg/sovereign-agent`
(the work repo, correctly — it is not a corpus). I found three viable corpus
roots on disk (`org`, `ai-agency-os`, `org-zep4-message-transport`, each
resolving the marker successfully) before confirming `org` is the right one:
`org/projects/sovereign-agent/` exists with this project's own `sow/`,
`briefs/`, `handover/` dirs, and `sow-lint --inbox sa-release-1.2.0` run from
`org` returned a clean, coherent inbox (0 open, 0 rulings, no chain dir yet —
consistent with this being a genuinely fresh stream). Recording this because a
spawn message that doesn't disagree with the tool is still not the same as a
spawn message that names the tool's own required input, and a future spawn
should include the corpus path or corpus-selection should not require an
enumeration-and-cross-check step every time.

## 2. Recon before writing anything

Verified against real bytes, not the briefing's summary, before touching
CHANGELOG or docs:

- `src/sovereign_agent/heartbeat.py` (full file, 109 lines) — the briefing's
  summary of `record_heartbeat`/`heartbeat_status`/the append-only table/the
  Pulse-distinction docstring all checked out exactly.
- `src/sovereign_agent/cli.py:238-262` (`_heartbeat` handler) and `:380-396`
  (argparse wiring) — `--status`/`--source`(default `cli`)/`--stale-after`
  (default `900`) all confirmed by reading, and `--status` exits `0` only on
  `ALIVE` (`return 0 if status.verdict == "ALIVE" else 1`).
- Merge points for the four PRs, found via `git log --oneline --grep`: PR
  #66 = `7ceb0ce`, PR #67 = `c3ac668`, PR #68 = `6d9e266`, PR #69 = `ce90e6c`
  (current main tip). Diffed each pair directly (`git diff --stat A..B` then
  full diffs on the interesting files) rather than trusting a description.
- `src/sovereign_agent/organization.py:390-485` (`create_pulse_work`) to
  check the rider's claim about `pulse_wake_decisions` — confirmed a
  non-firing `revalidate()` returns `None` **before** the `INSERT` runs and
  the transaction commits empty; `pulse.py::run_pulse_once` only calls
  `create_pulse_work` when `gate(...)` already returned non-`None`. So a
  non-firing pass never reaches the write at all — the old docstring wording
  ("fired or not -- the row exists") was backwards, not just imprecise.
- `docs/release-notes/` (files up to 0.7.0 only) and `gh release view
  v1.1.1`/`v1.1.0` to establish that post-1.0 releases use the CHANGELOG
  entry itself as the release-notes source of truth, restated in the GitHub
  release body — that directory is legacy, not a live convention.

## 3. A finding named but deliberately NOT fixed by this stream

`book/ch07_the_organization_wakes_itself/README.md`'s "Four clocks" table had
a stale row — `Heartbeat | Not implemented in this version | ...` — left over
because PR #67 (book pedagogy, branched from a base that already had PR #66's
heartbeat merged: confirmed `7ceb0ce` is an ancestor of `c3ac668`) corrected
the equivalent claim in Chapter 0's `coverage_manifest.json` (renamed from an
absolute "no heartbeat yet" to a narrower, accurate claim) but missed this
one row in Chapter 7. I flagged this to Master mid-session rather than fixing
it unilaterally, since it is book-content authorship outside a release
stream's engineering brief. **Master's follow-up message explicitly directed
the fix as an in-scope rider**, same reasoning as the pulse.py correction —
so it is fixed in this SOW's commit (see ledger). The fix: the row now reads
`Heartbeat | Explicit \`record_heartbeat\` call | The runtime was alive at
that moment; never that work happened, never a Pulse trigger.` — matched to
the table's existing "What advances it? / What it proves" column framing and
to `heartbeat.py`'s own docstring precision. No other book content was
touched; `make verify`'s book gates (snippets/depth/labs) were re-run after
this specific edit and stayed green, confirming it is pure prose with no gate
dependency on the old wording (`grep` for the old string across
`scripts/`/`tests/`/the coverage manifest returned nothing).

## 4. The pulse.py rider (taken)

Brief offered this as optional/stream's-call. Taken, because it was
genuinely trivial (one docstring paragraph) and I had already independently
verified the claim was actually wrong (not just "flagged as wrong" — traced
the real code path in `organization.py`). Rewrapped the surrounding
paragraph cleanly rather than leaving an awkward line break.

## 5. What shipped, file by file (9 files, `f04a7ba8`)

- `pyproject.toml` — `version = "1.1.1"` → `"1.2.0"`.
- `src/sovereign_agent/__init__.py` — `__version__` same bump.
- `tests/test_cli.py`, `tests/test_clean_import.py` — the two hardcoded
  version-pin assertions updated to match (both were the exact tests the
  1.1.1 cycle's own precedent commit `ad1392b` updated the same way).
- `uv.lock` — regenerated via `uv lock` (not hand-edited). Diff is exactly
  one line: the `sovereign-agent` package's own recorded `version` field,
  `1.1.1` → `1.2.0`. `uv lock --check` (the literal command `ci.yml` runs;
  confirmed via `grep` that `make verify` does **not** carry this check —
  the exact gap named in commit `ae4bd12`'s own message from the 1.1.1
  lockfile-fix cycle) exits `0` against the new lockfile.
- `CHANGELOG.md` — renamed `## Unreleased` to `## [1.2.0] — 2026-09-02`
  (verified today's actual date via the session's own date context),
  verified the carried-over PR #68 bullet's claims against current main's
  bytes (community files, complete Apache-2.0 LICENSE, `py.typed` present,
  `MANIFEST-CRITICAL.txt` confirmed gone), and added three new bullets for
  PR #66/#67/#69, each fact-checked against the real diff (see ledger and
  §2). One wording correction made mid-authoring: initially wrote "every
  full-depth chapter" for the new Mermaid-diagram gate, then re-read
  `check_depth_gates`'s actual conditional and corrected to "every finished
  chapter (both full-depth and tour-depth)" since the mermaid check is not
  gated to `depth == "full"` the way the python-block check is.
- `docs/quickstart.md` — new "Liveness, separately: the `heartbeat` command"
  section. Every command in it was actually run (in the session scratchpad,
  not invented) and its printed output pasted from the real run — beat-id
  format, the `ALIVE: ...` verdict line, the threshold text all byte-match.
- `book/ch07_the_organization_wakes_itself/README.md` — one table row
  corrected per §3/§4 of Master's rider.
- `src/sovereign_agent/pulse.py` — one docstring paragraph in
  `_unevaluated_signals` corrected per §4.

## 6. Release notes

No separate release-notes artifact created — confirmed via `docs/release-notes/`
(stale since pre-1.0) and `gh release view` on v1.1.1/v1.1.0 that this
project's live convention is: the CHANGELOG entry **is** the release notes,
restated in the GitHub release body at tag time. The CHANGELOG entry above is
written release-note-quality (specific, falsifiable, no marketing gloss) so
Master/Operator can lift it directly into the GitHub release body without
drift. I did not create that GitHub release — tagging/publishing is
explicitly Master's/Operator's act, never a stream's.

## 7. Full `make verify`, run twice

Once manually post-commit, once again independently by the repo's own
pre-push git hook on the actual pushed commit `f04a7ba8`. Both runs: ruff
format+check clean, mypy clean (29 source files), pytest `436 passed, 10
deselected`, `verify_runtime_dependencies`/`verify_source_budget`
(`modules=29/40 nonblank_lines=6529/6600`)/`verify_curriculum` all green,
`verify_book_snippets` (13 chapters, 92 python blocks executed, 82 text-pairs
matched), `verify_book_depth` (12 full + 1 tour chapter, 2 known gaps on
record — one pre-existing, one from PR #67's own ch09 addition, neither new),
`verify_book_labs` (13/13 pass, deterministic twice), and the CLI smoke
(`--help`, `doctor`, `demo store --mode simulated` → `outcome ACCEPTED`).

## 8. Channel audit

All decisions this session — corpus-location resolution, the ch07 finding
and Master's ruling to fix it, the pulse.py rider decision, the mid-session
CHANGELOG wording correction — are filed in this SOW (§1, §3, §4, §5) rather
than left as chat-only. The one exception: the corpus-location search and an
early status check-in were narrated to Master via direct message mid-session
(a check-in request from Master, answered in kind) before this SOW existed
to receive them; their substance is fully reproduced in §1 and this file's
history, so nothing is lost, but the exchange itself happened before a
citable artifact existed.

## 9. Resume pointer for Master / a fresh Claude

Everything asked for is shipped and pushed. Nothing is blocking. If a
successor stream picks this up: the branch is `sam1/release-1.2.0` at
`f04a7ba8ff11bcb7e8b15b116366a042177723a0`, based on `origin/main` at
`ce90e6c4e46fe20aedbe7ceafc83122430670eaf` (unchanged — confirmed via
`git merge-base` immediately before filing this SOW). No PR exists yet; that
is Master's next act, not a re-open of this stream's scope.

**Terminal state:** this chain's first SOW is filed as its resting word
because the assigned work is complete and pushed, with nothing owed back to
this stream absent a review finding. `status: SHIPPED` / `lifecycle:
DECISION-RECORD` reflects a completed, verified unit of work — not a
close-out of an ongoing chain, since a review round may still return here.
