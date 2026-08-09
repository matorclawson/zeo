---
sow: quackverse-track-C
n: 3
predecessor: quackverse-track-C-SOW-2-trackc-tier1-linters.md
legacy_name: SOW-TrackC-tier1-linters-Rev3.md
project: quackverse
corpus: org
rev: 3
created: 2026-07-09          # chain origin (Rev 1); this rev authored 2026-07-10
updated: 2026-07-10
supersedes: 2
status: RULING-REQUESTED     # requesting the §8 dependency ruling — where the work is
resolved_by: "ruling: RULING-070"   # §3 CLOSED moot-superseded-by-events; merged 2646c6c6, 4 contracts kept 0 broken. Written by GOVERNANCE Master per RULING-020 §7 and RULING-214 §2. 2026-08-07
lifecycle: ESCALATION        # the document's genre — distinct from status
issue_first: true

# ── §15 identity block (F3) — declared, never assumed ──────────────────
sow_repo: sovereignagents-sows                                              # where I REPORT
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows  # resolve to git-REAL path if this is a /Users symlink (git rev-parse --show-toplevel)
sow_branch: main                                                           # sow_repo lives on main
work_repo: quackverse                                                       # where I CHANGE CODE — EXACTLY ONE (hard rule); ducktyper-ai/quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-linters
branch: feat/tier1-linters                                                 # the work branch (what gets graded)
last_host: riverar                                                         # the desktop that authored this
last_head_sow_repo: pending-fill-on-commit-of-this-SOW                     # durability tripwire: a resuming Claude checks origin/main contains it
last_head_work_repo: a0797158                                              # feat/tier1-linters sits AT the pinned base — no linter work committed yet

# ── ledger (the SEAM-proof keystone; all pre-SHIPPED so commit: pending) ──
ledger:
  - claim: directional-import-contracts
    state: HELD              # held on the import-linter ruling below (§8), not started
    commit: pending
    check: "temp file importing a Tool from a Capability → make verify-full FAILS with file:line naming the forbidden import; remove file → passes. Repeat per rule: Integration-not-leaf, Plugin->Tool/Cap, any Tool import, producer->consumer"
  - claim: fs-directionality-linters
    state: HELD              # held on the ruling; the _ops Result-TYPE rule is the ONE rule that might justify ast-grep
    commit: pending
    check: "temp _internal file importing service → make verify-full FAILS file:line; temp _ops file referencing a Result type → FAILS file:line; both clean when removed"
  - claim: hygiene-grep-bans
    state: DRAFT             # NEEDS NO NEW DEP — clones hygiene-check (L205); can proceed while the ruling is out
    commit: pending
    check: "temp production file with inspect.stack() → make verify-full FAILS; with 'sk-' literal / '/Users/' abs path → FAILS; each file:line"
  - claim: success-data-linter-nonblocking
    state: HELD              # unchanged from Rev 2 — chosen wait on Track A
    commit: pending
    check: "none — HELD on Track A: linter present in REPORT-ONLY mode (does NOT fail the build); flips to hard-fail as A's final step, Master coordinates"
  - claim: passes-clean-on-current-tree
    state: DRAFT             # final verification gate
    commit: pending
    check: "make verify-full on untouched a0797158 → the HARD linters pass clean (or flag exactly the enumerated known-broken spots as expected); no false-positive on the base tree"
---

# SOW — Track C: Tier-1 Linters (Rev 3 — §8 dependency ruling requested)

**What changed from Rev 2.** Rev 2 was a `DRAFT` DECISION-RECORD; this rev escalates to `RULING-REQUESTED` / `ESCALATION` to put the two new-dependency questions in front of Master through the only channel Master reads — a filed SOW. Three structural upgrades ride along, per the CLAUDE.md-author feedback on this stream:

1. **§15 identity block (F3), replacing Rev 2's single `code_repo:` line.** Rev 8 of CLAUDE.md supersedes the `code_repo` naming with self-evident `sow_repo` (where I report) / `work_repo` (where I change code). Rev 2's `code_repo` field is retired here — append-don't-revert, so Rev 2 keeps it for the chain record.
2. **Repo-anchored boot made frontmatter-explicit (F4).** This stream was already anchoring every block to its worktree by instinct + §1; the identity block now makes that machine-readable rather than habitual.
3. **Ledger states reflect the real gate.** The two import-linter-dependent claims move `DRAFT → HELD` (a *chosen* wait on the ruling, not an external BLOCK); `hygiene-grep-bans` stays `DRAFT` because it needs no new dep and can proceed in parallel.

Prose plan/charter otherwise unchanged in spirit from Rev 2.

---

## §8 THE RULING REQUESTED — two new dependencies

Both tools the Tier-1 plan names are absent from the lockfile (provisioning resolved 17 packages; neither present). Per §8 I present each with live-registry evidence and hold all install blocks until Master rules. Facts below are from PyPI/libraries.io as of 2026-07-10, not memory.

**Dep 1 — `import-linter`** (the direction/boundary tool for the §11 taxonomy arrows)
- Canonical package: `pypi.org/project/import-linter`; config `.importlinter`, CLI `lint-imports`; docs at import-linter.readthedocs.io.
- Adoption: 51 dependent packages, 45 releases, first published 2019-01-27, latest 2.9 ~a month ago (2025-12-11). BSD. Mature, maintained, widely depended-on — not a slopsquat profile.
- **Name-collision guard (on record):** `pylint-import-linter` and `flake8-import-linter` are *different* wrapper packages. I install ONLY the exact name `import-linter`.

**Dep 2 — `ast-grep-cli`** (structural pattern tool, for rules a regex can't express)
- **Installable name is `ast-grep-cli`, NOT "ast-grep"** — the tool's common name differs from its pip name, exactly where a wrong name slips in. `pip install ast-grep-cli` is the project's own official pip path; provides the `ast-grep`/`sg` CLIs. Latest 0.44.1 (2026-07-04); long version history.
- **Sibling-package guard:** `ast-grep-py` is the *library* binding (`from ast_grep_py import SgRoot`); `grep-ast` is an *unrelated* tool by a different author. A Makefile grep-ban target wants the **CLI**, so `ast-grep-cli` — not the other two.

### ▶ LIVE PROPOSAL (own callout so a distiller pass doesn't lose it)
**Approve `import-linter` now; DEFER `ast-grep-cli` until a specific rule proves it necessary.** Walking the HARD-now bundle against "cheapest tool that catches the pattern — do NOT build a cathedral":
- All five directional import contracts → `import-linter` (`forbidden` + `independence`/`layers` contract types cover every one).
- fs `_internal`→service → `import-linter forbidden` (it's an *import*).
- fs `_ops` referencing a Result **type** → this is the ONLY rule that might not be an import (a type *annotation* reference, not an `import`). If import-linter can't express it, THIS is what earns `ast-grep`. Everything else can't justify a second dep.
- All grep-bans (test-detection, secrets, abs paths) → plain `grep`, cloning `hygiene-check`. Zero new dep.

So my lean: (1) yes to `import-linter`; (2) hold `ast-grep-cli` pending a zero-dep recon that proves the `_ops` Result-type rule is un-expressible in import-linter or grep. Pulling a dep we might not need is the cathedral the SOW forbids.

### Three questions for Master
1. Approve `import-linter` install now? *(lean: yes)*
2. Approve `ast-grep-cli` now, or hold pending proof the `_ops` Result-type rule needs it? *(lean: hold)*
3. Install target — fold into `.[dev]` extras (so `verify-full`'s `install-dev` step picks it up on clean install), or a dedicated `.[lint]` extra? *(this affects the `pyproject.toml` edit; naming it here avoids a second round-trip)*

---

## What SHIPPED already (resume pointer — verified, not asserted)

Boot + provisioning are complete and byte-verified; a resuming Claude does NOT redo them:
- Worktree `quackverse-linters` provisioned from the pinned base **`a0797158`** on branch `feat/tier1-linters`; tree clean (blocks `C-BOOT1`, `C-PROV1`).
- `make env` + `make install-quackcore` green; `import quack_core` resolves with **zero `sys.path` hacks** — the Makefile's own import guard printed `OK` (block `C-PROV2`), the §11 acceptance criterion.
- Live-bytes recon (block `C-PROV2b`): `hygiene-check` recipe present at Makefile **L205**; wiring points `verify:` L150 (hygiene at L162–163, step [4/5]) and `verify-full:` L171 (runs `verify`). **Insertion pattern settled:** each hard linter = a new `.PHONY` target cloning the L205 shape (`grep -rEn '<pattern>' $(PKG_SRC) || true`; `sed 's/^/    /'`; `exit 1` on hit → `file:line`), added into `verify:` via one `@$(MAKE) --no-print-directory <target>` line, which puts it in both `verify` and `verify-full` for free. Scope dir `quack-core/src/quack_core` (`PKG_SRC`, production-only) exists.

## Carry-forward / discipline notes
- **Zero-dep work available while the ruling is out** (does NOT need Master): build `hygiene-grep-bans` (no new dep), and recon the *real* module boundaries under `quack-core/src/quack_core` so the import-linter contracts are written against live module paths, not the strategy doc's names (§3 live-bytes-win). I'll run these in parallel unless told to hold.
- **Feedback to relay upward (author asked for this):** Rev 1/2's "Boot Block 1 · Step 1" folded `git worktree add` (a mutation) into what it labels the read-only boot — the exact §1 violation Linter B should catch mechanically. This stream ran a compliant read-only boot instead and provisioned one-step-per-block. Recorded, not worked-around.
- **Wart, recorded not fixed (circle of control):** the sow-authoring skill (Rev 8) prescribes filenames `<STREAM>-SOW-<NN>-<slug>.md` with NO `-RevN` suffix (rev in frontmatter), but this chain and CLAUDE.md §5 both use the `-RevN` suffix on disk. I followed the **live chain** convention (`…-Rev3.md`) — repo wins; renaming the chain is Master's call, not a unilateral stream act.

## Two-desktop rule
One machine at a time (riverar OR rodrivera; operator announces switches). On a switch: commit + push at a clean pause, recreate the worktree on the other machine from `origin/feat/tier1-linters`, then continue. Never edit the same branch on both machines at once.

## Done when
Every hard-linter ledger claim reaches `SHIPPED` with a real commit + a check that proves the linter FIRES (add-violation → RED `file:line` → remove → clean); `success-data` linter present but HELD (report-only). APPLY ≠ COMMIT; no push without Master. Record warts; fix only linter scope.
