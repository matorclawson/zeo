---
sow: repo-equip
project: zero-employee
n: 5
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: DRAFT
lifecycle: DESIGN-MEMO
issue_first: true
resolved_by: null
requested_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: null
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 3c83a36
done_when: "`zeo equip <repo>` installs the ALWAYS-tier files (.claude/settings.json, .claude/hooks/check-trunk-guard.sh, CLAUDE.md, .claude/agents/zeo-{master,stream,sparring}.md) into a target work repo, never clobbering an existing file (reports it as 'kept'); `zeo equip <repo> --force` overwrites; `zeo equip <repo> --diff` shows what would change without writing; behavioral tests prove all three modes against a real throwaway git repo fixture (not just reading the code); make verify green; README documents the verb. --gates, the override layer, --resync-check visibility, and --all are explicitly NOT built here -- steps 3-6 of REPO-EQUIP-SOW-1's own s6 order."
restaufwand: 2
---

# REPO-EQUIP-SOW-5 — charter: `zeo equip` verb, step 2 of REPO-EQUIP-SOW-1's own order

## 0 — where this picks up

`REPO-EQUIP-SOW-1` (`projects/zero-employee/sow/repo-equip/REPO-EQUIP-SOW-1-charter-equip-work-repos-and-close-the-claude-drift-blindspot.md`)
is the full 6-step charter. Read it in full — this SOW only picks up its
own §s6 step 2: *"`zeo equip` without `--gates`, never-clobber,
`--force`/`--diff`."* Step 1 (canonical `.claude/` templates + the
packaging guarantee test) already shipped —
`REPO-EQUIP-SOW-4-shipped-step-1-canonical-claude-templates-and-the-packaging-guarantee.md`,
`zero-employee@712eaa2`. Use those real templates; do not design new ones.

## 1 — what to build

`zeo equip <repo>` (a new CLI verb) installs the **ALWAYS tier** the
charter's §s1 table names — language-agnostic, safe on any repo:

| file | source |
|---|---|
| `.claude/settings.json` | `scaffold_templates/claude-settings.json` (real, shipped in SOW-4) |
| `.claude/hooks/check-trunk-guard.sh` | `scaffold_templates/claude-hooks/check-trunk-guard.sh` (real, shipped in SOW-4) |
| `CLAUDE.md` | `scaffold_templates/CLAUDE.md` |
| `.claude/agents/zeo-{master,stream,sparring}.md` | check whether these exist in `scaffold_templates/agents/` already — SOW-1's own table names them but the charter itself flags (§s7 item 1) that the real seat-definition bytes should be read from `zeroemployeeorg/ducktyper`'s own `.claude/agents/` at the same commit (`ad62f582`) SOW-4 already sourced the settings/hook from, not invented fresh. If they don't exist as templates yet, source them the same way SOW-4 did (real bytes, diffed, cosmetic genericization only, stated honestly) — this is real work this SOW should do, not skip. |

**Never clobber by default** (charter §s3): an existing file at the
target path is reported as `kept`, not overwritten. `--force` overwrites.
`--diff` shows what would change (a real diff against the target's
current content, or "would create" for a new file) without writing
anything.

## 2 — explicitly OUT of scope (charter §s6 steps 3-6, do not build)

- No `--gates` flag, no stack detection, no gate-then-install logic.
- No override layer (`$ZEO_TEMPLATES_DIR`, `~/.config/zeo/templates/`)
  or UPSTREAM-SHA stamping — that's step 3.
- No `.claude/` visibility to `--resync-check` — that's step 4 (has its
  own real prerequisite per SOW-1 §s2: "establish what else the
  dotted-path guard protects before touching it" — do not touch
  `core.py`'s `_is_shared_machinery`/`_DOCTRINE_DIRS` in this SOW at all).
- No `--all` sweep across a directory of repos — that's step 6.

If any of these feel tempting mid-build, stop and note it as deferred
rather than scope-creeping.

## 3 — tests required (behavioral, not just reading the code)

Per this corpus's own falsification discipline: prove each mode against
a REAL throwaway git repo fixture (pytest `tmp_path` + `git init`), not
by asserting the function was called correctly.

1. **Fresh repo, no `.claude/` at all**: `zeo equip` writes every
   ALWAYS-tier file; each one's real content matches the shipped
   template (not a stub).
2. **Repo with an existing `.claude/settings.json`** (different content
   than the template): `zeo equip` reports it `kept`, does NOT overwrite
   it — read the file back, confirm it's unchanged.
3. **Same repo, `zeo equip --force`**: now overwrites — read the file
   back, confirm it now matches the template.
4. **`zeo equip --diff`** against a repo with a modified
   `.claude/settings.json`: prints a real diff (or equivalent structured
   output) showing the difference, writes nothing — confirm via
   before/after file content comparison, not just exit code.
5. A regression-style test that the trunk-guard hook file installed is
   executable (`chmod +x` equivalent) — SOW-4 already ships it that way
   in the package; confirm `zeo equip` preserves the executable bit on
   write.

## 4 — build order (per SOW-1 §s7's own recon-before-build discipline)

1. Read `REPO-EQUIP-SOW-1` in full, then `REPO-EQUIP-SOW-4` (what step 1
   actually shipped) so you're building on the real current templates,
   not stale ones.
2. Check whether `scaffold_templates/agents/zeo-{master,stream,sparring}.md`
   already exist. If not, source them from `zeroemployeeorg/ducktyper`'s
   `.claude/agents/` at commit `ad62f582` (same commit SOW-4 used),
   following the exact same "read real bytes, diff, genericize only
   cosmetic ducktyper-specific text, state the diff honestly" discipline
   SOW-4 used for the settings/hook files.
3. Build `zeo equip <repo>` reusing `install_bridges()`'s existing
   file-copy/never-clobber patterns in `scaffold.py` where they already
   fit (don't reinvent a second copy mechanism if one already exists
   there for the `--claude` bridge flag) — check for overlap before
   writing new code.
4. Write the 5 tests in §3 first against the real behavior, prove each
   one fails before your fix and passes after (falsification discipline).
5. `make verify` green. Update README's Command Reference table with the
   new verb.

## CHANNEL AUDIT

Chartered, not Master-executed — a new CLI verb with real design
decisions (never-clobber semantics, diff output shape), matching the
discipline every other repo-equip/priority-nwa build in this chain
received (build + independent Master re-verification before merge).

— Master (AGENT, RULING-206), 2026-08-17
