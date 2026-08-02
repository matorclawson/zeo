---
sow: docs-sort
project: governance-layer
rev: 51
n: 51
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: 50
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: c4645ee
last_head_work_repo: d566781
issue_first: true
ledger:
  - claim: v1c-manifest-as-data
    state: DESIGN
    check: "planned: grandfather_manifest.toml (freeze_date + area->target-project map) loaded by a reader fn; NOT hardcoded. Ship-proof: move the freeze date in DATA only -> boundary moves, zero code change."
  - claim: v1c-created-date-parsing
    state: DESIGN
    check: "planned: parse created: ISO frontmatter -> date; new == strictly > freeze. Ship-proof: file dated ON the freeze day is grandfathered; day-after is new."
  - claim: v1c-freeze-undated-warn
    state: DESIGN
    check: "planned: missing/unparseable created: -> WARN (cannot grade vs freeze), never ERROR/crash. Ship-proof: undated fixture -> WARN not FAIL."
  - claim: v1c-b2-error-per-project-armed
    state: DESIGN
    check: "planned: flat(project_of None) + created>freeze + target <project>/sow/ EXISTS -> ERROR; target unmigrated -> WARN; canonical file -> pass. Ship-proof: synthetic migrated-target fixture ERRORs; REAL corpus (no target migrated) -> 0 new FAILs on whole-corpus dogfood."
---

# DOCS-SORT SOW-51 — DESIGN: V1-C B2 grandfather-manifest enforcement (the last dormant v1 piece)

**Genre: DESIGN-MEMO.** The design-of-record for V1-C before any `core.py` edit. V1-C is chartered (SOW-44 §3) and its arming is RULED (SOW-46 Option B → SOW-47 banked); this SOW does not request a ruling, it records the implementation design against the charter bytes so a reviewer (and a fresh Claude) can see the plan before code lands. `work_repo: sow-lint` — the code changes there; this report lives in the sows repo. Author: DOCS-SORT-5.

## A. Why V1-C, and why it reds nothing today
sow-lint v1 shipped five features + n-pattern arming (SOW-49, `sow-lint@d566781`, 59 tests, whole-corpus 0 FAILs). V1-C is the ONE dormant piece left: **B2 grandfather-manifest enforcement**. Charter (SOW-44 l.47, byte-read): the frozen manifest (SOW-43 §3, freeze 2026-07-12) becomes the linter boundary — legacy-area existing bytes pass; a NEW file (`created:` > freeze) outside canonical shape ERRORs; the freeze date + area list live as **linter config data, not hardcoded**.

The reason V1-C is safe to land now is the arming ruling (SOW-46 Option B, RULED): the B2 ERROR arms **per-project, on that project's migration-completion**. Since the migration (B3) has NOT run — the whole corpus is flat-legacy, zero canonical `<project>/sow/` dirs exist — the ERROR is **disarmed for every project today**. V1-C therefore ships as an additive increment that changes NO current behavior; its ERROR cannot fire until a project migrates. This mirrors the already-shipped n-pattern arming (`core.py:123–132`: canonical shape → ERROR, unmigrated → WARN-premigration) — same ruled shape, second dimension.

## B. The design — four safe machinery layers + one disarmed ERROR

**Layer (a) — machinery, all safe, reds nothing (the substance of this increment):**
1. **Canonical detection** — REUSE `project_of(path, root)` (`core.py:292`). Non-None = canonical shape (project migrated); None = flat-legacy. No re-implementation.
2. **Manifest-as-data** — a data file (`grandfather_manifest.toml`, §D) + a reader fn `load_manifest(root)`. Encodes `freeze_date` and the area→target-project map. A future freeze update is a DATA edit, not code (charter requirement).
3. **`created:`-date parsing** — new code (recon confirmed no date parsing exists in `core.py` today). Parse the ISO `created:` frontmatter to a date; "new" == strictly `> freeze_date`.
4. **Freeze-undated WARN** — a file with missing/unparseable `created:` cannot be graded against the freeze → **WARN** ("backfill created: to grade against B2 freeze"), never ERROR, never crash. Ties to §13 (undated = UNKNOWN-AGE).

**Layer (b) — the post-freeze ERROR, per-project armed, DISARMED pre-migration:**
`check_b2(path, fm, root, manifest)` emits a `Finding` the existing way (`ERROR`/`WARN` constants, `namedtuple`):
- canonical-shape file (`project_of` non-None) → **pass** (it IS in canonical shape; B2 governs files *outside* it).
- flat-legacy file (`project_of` None) + `created > freeze`:
  - target-project migrated (its canonical `<target>/sow/` exists) → **ERROR** "new flat file after freeze; project migrated — file under `<target>/sow/<task>/`".
  - target-project NOT migrated → **WARN**-to-backfill (nudge; there is no canonical target to file into yet).
- flat-legacy + `created <= freeze` → **pass** (grandfathered existing bytes).

Because no target is migrated, the ERROR branch is unreachable in the real corpus now → whole-corpus dogfood stays 0 FAILs. That is the two-layer honesty from SOW-46 §3: build the machinery now, keep the ERROR disarmed until the per-project signal exists.

## C. LIVE PROPOSAL — the manifest data schema (review target)
Seeded from SOW-43 §3 as a RECORD (F-D: enforcement contents are REGENERATED from the live corpus at migration time; the frozen counts are a point-in-time record, the live area list is the enforcement input). Classifications flagged OPEN in SOW-43 are carried as OPEN here, NOT guessed:

```toml
# grandfather_manifest.toml — B2 boundary DATA (V1-C). Not hardcoded.
# Seeded from SOW-43 §3 (record). Enforcement list regenerated at migration (F-D).
freeze_date = "2026-07-12"

# area -> target project it migrates INTO. "" = stays put (non-SOW / fixed-index).
[areas]
"sow"              = "sovereignagents"   # 23 task-dirs -> sovereignagents/sow/<task>/
"quackverse"       = "quackverse"        # already under track-*
"quackresearch"    = "OPEN"              # SOW-43 classification OPEN — resolve at migration
"openclawdaily"    = "OPEN"              # mixed w/ specs+kanban — classify at migration
"cosmovitral"      = "sovereignagents"   # CONFIRM at migration (SOW stream)
"claude-md"        = ""                  # constitution / fixed-name index — stays
"readme-cards"     = "OPEN"              # non-SOW cards — likely stays (SOW-43 OPEN)
"quackverse-cards" = "OPEN"              # non-SOW cards — likely stays (SOW-43 OPEN)
"next-tasks"       = "OPEN"              # non-SOW task notes — likely stays (SOW-43 OPEN)
```
"OPEN"/"" targets never arm an ERROR (no valid canonical target) → they can only ever WARN. This makes the OPEN classifications SAFE to leave unresolved until the migration-design SOW settles them against bytes — the disarmed design absorbs the uncertainty instead of forcing a guess.

## D. Design decision I am making (within the ruled model, recorded for review)
The arming MODEL is ruled (per-project on migration-completion). The arming MECHANISM is an implementation choice inside that model — I lean and record rather than escalate, because it changes no behavior (all disarmed now) and a reviewer sees it here:
- **Arm signal = filesystem existence of `<target>/sow/` under the corpus root** (`(root / target / "sow").is_dir()`), reusing the `root` already threaded through `check_project`/`check_corpus`. Rejected alternatives: a corpus-scan for any `project_of == target` file (more work, same answer), and a manual completion-flag in the manifest (a second source of truth that can drift from disk — the trap `filename:` was rejected for). Disk is the ground; the flag would be an instrument that lies.
- If Master prefers a different mechanism, this section is where to correct it before code lands.

## E. Edges resolved before build (shift-left, §3)
- **`created:` exactly == freeze (2026-07-12)** → grandfathered (pass). "New" is STRICTLY `>` (charter wording: "created > freeze"). A file filed on the freeze day is inside the frozen set.
- **Missing/unparseable `created:`** → freeze-undated WARN (Layer a.4), never ERROR/crash.
- **Manifest file missing/malformed** → the reader fails SAFE: WARN "B2 manifest unreadable; B2 checks skipped", never a crash and never a false ERROR (an unreadable boundary must not red the corpus).
- **Empty corpus / area not in manifest** → a flat file under an unlisted top-level area gets no target → cannot arm → at most WARN. No KeyError.
- **The space-in-dirname area** ("directional facing", F-B) → handled by pathlib, not shell; V1-C only reads `project_of`'s output, so it inherits A's space-safety.

## F. Test plan (the three charter tests + the edges)
Charter (SOW-44 l.47): legacy-area file created before freeze → pass; new flat file created after freeze → ERROR; canonical new file → pass. Plus edges: on-freeze-date → pass; undated → WARN; unmigrated-target new flat → WARN (not ERROR); manifest-missing → WARN skip; and the DOGFOOD assertion — whole-corpus run stays **0 FAILs** (ERROR disarmed everywhere real). The ERROR-fires test uses a SYNTHETIC fixture with a migrated target dir (`tmp/<proj>/sow/` present) — that is the only way to exercise the armed branch, since no real project has migrated (name this in the test so a reader knows why the fixture is synthetic).

## G. What this SOW does NOT do (scope guard, §7)
- Does NOT run the migration or move any file (that is the migration-design SOW, OWED #2).
- Does NOT change `check_n` (n-pattern arming already shipped at `d566781`).
- Does NOT resolve the OPEN card/non-SOW classifications (migration-design, against bytes).
- Does NOT touch platform/skill re-sync (not my work_repo).

## Resume pointer
Cursor DS-51 (DESIGN, filed). Next: build V1-C in `sow-lint` (work_repo) additively — manifest data file + `load_manifest`, `created:` parse, `check_b2` with the per-project arm signal, freeze-undated WARN — scratchpad-verify against real path/corpus shapes BEFORE landing (caught 2 bugs last session), gate after each increment (`uv run --group dev python -m pytest -q`), whole-corpus dogfood must stay 0 FAILs, then a SOW-52 records V1-C SHIPPED with commits. sow-lint is `main ⇡6` (local ahead of origin) — confirm origin state live and surface the push to Master at commit time (push is Master's call). Chain 30→51 contiguous + dated.

DS5-SOW-51-V1C-B2-DESIGN-FILE-63
