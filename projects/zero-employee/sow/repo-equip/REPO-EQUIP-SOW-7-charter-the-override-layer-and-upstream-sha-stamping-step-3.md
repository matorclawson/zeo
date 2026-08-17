---
sow: repo-equip
project: zero-employee
n: 7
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
last_head_work_repo: a899844
done_when: "zeo equip resolves each ALWAYS-tier file's content through the 4-level precedence chain (repo's own .claude/... [never clobbered regardless] > $ZEO_TEMPLATES_DIR/... > ~/.config/zeo/templates/... > packaged scaffold_templates/...), first match wins; every WRITTEN file (not kept ones) is stamped with an UPSTREAM-SHA line hashing the CONTENT ACTUALLY WRITTEN (so an override reads as current against itself, not against the packaged default); behavioral tests prove precedence resolution at each of the 4 levels against a real fixture, plus a test proving a user override's stamp differs from the packaged default's stamp (proving it grades as current against ITSELF); make verify green; README documents the override env vars. --resync-check visibility into .claude/, --gates, and --all sweep are explicitly NOT built here -- steps 4-6 of REPO-EQUIP-SOW-1's own order."
restaufwand: 2
---

# REPO-EQUIP-SOW-7 — charter: the override layer + UPSTREAM-SHA stamping, step 3

## 0 — where this picks up

`REPO-EQUIP-SOW-1` (read in full) is the 6-step charter. Steps 1
(canonical templates, `REPO-EQUIP-SOW-4`) and 2 (the `zeo equip` verb
itself, `REPO-EQUIP-SOW-6`, `zero-employee@a899844`) are shipped. This
SOW picks up step 3 only, per the charter's own §s6 order: *"Override
layer (s3) + stamping."*

Read `REPO-EQUIP-SOW-1` §s3 in full — it is short but exact, quoted here
for convenience, do not re-derive from memory:

```
1. <repo>/.claude/…                        already present - never clobbered
2. $ZEO_TEMPLATES_DIR/…                    env var, explicit
3. ~/.config/zeo/templates/…               per-user
4. <package>/scaffold_templates/…          shipped default
```

> "An overridden file is stamped with the override's own hash, so
> `--resync-check` grades it against what the user actually chose — a
> user override must read as CURRENT, not as permanent STALE noise.
> Getting this wrong makes the check useless by crying wolf."

## 1 — what to build

`zeo equip <repo>` currently (per `REPO-EQUIP-SOW-6`, `scaffold.py`'s
`equip_repo()`) reads content straight from the packaged
`scaffold_templates/` via `_read_template()`. This SOW makes that content
resolution go through the 4-level precedence chain above BEFORE deciding
what to write:

1. If the target file already exists in the repo, it is `kept` — this is
   already correct behavior from step 2, unchanged by this SOW (level 1
   in the chain above is really "don't touch it," not a source to read
   FROM).
2. If not present, check `$ZEO_TEMPLATES_DIR/<relative-template-path>` —
   if set and the file exists there, use ITS content.
3. Else check `~/.config/zeo/templates/<relative-template-path>` — same.
4. Else fall back to the packaged `scaffold_templates/` content, as
   today.

**Stamping**: whatever content is actually written (from ANY of levels
2-4) gets an `UPSTREAM-SHA: <sha256 of that exact content>` line
inserted (comment-syntax appropriate to the file type — check
`_UPSTREAM_SHA_RE` in `core.py` line 769 for the exact accepted comment
forms: `#`, `//`, `/* */`, `<!-- -->`). This is the load-bearing property
the charter names: an override's stamp hashes the override's OWN content,
not the packaged default's — so `--resync-check` (once it can see
`.claude/` at all, which is step 4, NOT this SOW) will grade a
deliberate user override as current, not flag it as perpetually stale
against a default the user explicitly chose not to use.

## 2 — explicitly OUT of scope (charter §s6 steps 4-6, do not build)

- No `.claude/` visibility to `--resync-check` itself (`core.py`'s
  `_is_shared_machinery`/`_DOCTRINE_DIRS`) — that is step 4, and it has
  its own real prerequisite the charter names (§s2: "establish what else
  the dotted-path guard protects before touching it"). Do not touch
  `core.py`'s doctrine-dir logic in this SOW at all.
- No `--gates` stack detection — step 5.
- No `--all` sweep — step 6.

If tempted to touch `--resync-check` to "prove the stamping actually
works end to end," resist — write a test that reads the stamp back and
verifies the hash matches the written content directly, which proves the
stamping mechanism correctly without needing `--resync-check` to see it.

## 3 — tests required (behavioral, falsification discipline)

1. No override present at any level: `zeo equip` writes the packaged
   default content, stamped with the packaged default's own hash.
2. `$ZEO_TEMPLATES_DIR` set, contains an override for one file:
   `zeo equip` writes the override's content for that file, packaged
   default for the others; the override's stamp hashes the OVERRIDE's
   content (not the package's).
3. Both `$ZEO_TEMPLATES_DIR` and `~/.config/zeo/templates/` contain an
   override for the same file: `$ZEO_TEMPLATES_DIR` wins (precedence
   order, level 2 before level 3) — test both present, confirm the env
   var's content is what's written.
4. `~/.config/zeo/templates/` override alone (no env var set): its
   content is used, correctly falling to level 3.
5. A file the repo already has (pre-existing, per step 2's never-clobber
   behavior): still `kept` regardless of what any override level
   contains — the precedence chain resolves content only for files being
   WRITTEN, never overrides the never-clobber decision itself.
6. Stamp verification: for a written file, extract the `UPSTREAM-SHA`
   value via the same regex `core.py` uses, independently compute
   sha256 of the file's own body (minus the stamp line itself, or
   however the real hash scope is defined — READ `resync_check`'s own
   hashing logic in `core.py` around line 808-846 before designing this,
   do not invent a different hash scope than what `--resync-check`
   itself will eventually expect), confirm they match.
7. Falsify at least the precedence-order test (#3): confirm it would
   fail if the fallback order were accidentally reversed, before trusting
   it passes correctly.

## 4 — build order

1. Read `REPO-EQUIP-SOW-1` §s3 in full, then `REPO-EQUIP-SOW-6`'s
   shipped `equip_repo()` (`scaffold.py`) and `_cmd_equip` (`cli.py`) —
   build on what exists, don't restructure it unnecessarily.
2. Read `core.py`'s `resync_check()` (line 808) and its `UPSTREAM-SHA`
   regex (line 769) FIRST, so the stamp format and hash scope this SOW
   produces will actually be readable by that existing mechanism later
   (step 4 will wire visibility, but the STAMP FORMAT must already be
   compatible — check now, don't guess).
3. Add the precedence-resolution helper, wire it into `equip_repo()`,
   add stamping to the write path.
4. Write the 7 tests in §3 first against real fixtures (tmp_path +
   env var monkeypatching for `$ZEO_TEMPLATES_DIR`, a fake `$HOME` for
   the per-user path — check how existing tests in this package fake
   `~/.config` paths, if any, for the pattern to match).
5. `make verify` green. README: document `$ZEO_TEMPLATES_DIR` and the
   per-user config path.

## CHANNEL AUDIT

Chartered, not Master-executed — real precedence-ordering and
hash-scope design decisions, matching the discipline steps 1 and 2 of
this same chain received (build + independent Master re-verification
before merge, including manually probing the precedence chain against
real fixtures, not just reading the code).

— Master (AGENT, RULING-206), 2026-08-17
