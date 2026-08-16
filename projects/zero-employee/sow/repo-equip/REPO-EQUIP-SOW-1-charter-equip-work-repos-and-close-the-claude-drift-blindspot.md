---
sow: repo-equip
project: zero-employee
n: 1
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
status: DESIGN
lifecycle: DESIGN
issue_first: true
supersedes:
resolved_by: null
requested_by: "operator directive 2026-08-16/17: spawn a new organization for
  ducktyper-ai; zeroemployeeorg needs a way to scaffold new organizations and
  equip their repos with .claude/ and everything to get started, especially
  when the GitHub org has many repos. Follow-up directive: zero-employee is
  open source and on PyPI - many users will manipulate their own templates and
  adjust to their needs - and .claude must carry the best practices we have
  identified."
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: cf0077c
done_when: |
  1. `zeo equip <repo>` installs a working .claude/ into a WORK repo (not a
     corpus): settings.json, hooks/check-trunk-guard.sh, agents/, CLAUDE.md.
  2. `zeo equip <repo> --gates` detects the stack, RUNS the repo's own gate
     first, and installs a pre-push hook ONLY if it passes. On red it refuses,
     names what failed, and exits non-zero. Proven by test in BOTH directions.
  3. Every installed file carries an UPSTREAM-SHA stamp, and
     `zeo --resync-check` GRADES .claude/ files (today it structurally cannot -
     see s2). Proven: edit an equipped file, get STALE.
  4. A user-override layer exists so a PyPI user adapts templates WITHOUT
     forking: documented, tested, and precedence-ordered (s3).
  5. `zeo equip --all <dir>` sweeps every git repo under a directory, with a
     per-repo verdict table and a non-zero exit if any failed.
  6. New template files SHIP. The wheel's force-include list is hand-maintained
     (s4) - a test must fail if a template exists on disk but not in the built
     wheel.
  7. `make verify` green; README documents the verb.
restaufwand: |
  Charter only - no code written by this SOW. The gap is measured, not assumed:
  the shipped .claude/settings.json template is literally `{"permissions": {}}`
  while four repos carry a hardened 60-line config that exists ONLY as
  hand-copied bytes. `_is_shared_machinery` (core.py:779) returns False for any
  dotted path, so `.claude/` is invisible to --resync-check today.
ledger:
  - claim: template-is-an-empty-stub
    evidence: "src/zero_employee/scaffold_templates/claude-settings.json is
      {\"permissions\": {}} - read at charter time"
  - claim: claude-dir-is-invisible-to-resync
    evidence: "core.py:779 `if any(p.startswith('.') for p in parts): return
      False` - .claude/ can never be graded; also absent from _DOCTRINE_DIRS"
  - claim: wheel-include-list-is-hand-maintained
    evidence: "pyproject.toml:73-88 force-include enumerates each template file
      by name - a new template silently does not ship"
---

# REPO-EQUIP-SOW-1 — charter: equip work repos, and close the `.claude/` drift blind spot

## s0 — WHY THIS EXISTS (the paid lesson, not a hypothetical)

On 2026-08-16 this org standardized `.claude/settings.json` across three repos **by
hand-copying bytes**. That session found: ducktyper had a permissions block but no stash
hook; quackverse's proposed config had **no `permissions` block at all** (which would have
un-denied `git reset --hard`, `rm -rf`, publish/deploy and `.env` reads in the repo with the
active mypy campaign); profrod-site had permissions but no stash hook, plus a retired
`sow-lint` verb. Three repos, three different configs, one of them actively dangerous.

That is the same failure this project's own Master brief records at fleet scale: **42 copies
of one agent definition across 14 repos, FIVE distinct versions, 23 still teaching a retired
verb.** Hand-copying is how that happens. The operator now wants a NEW organization
(`ducktyper-ai`) with MANY repos. Doing it by hand guarantees the drift is reproduced from
day one, at a larger multiple.

**The tool must own this, or the fleet re-learns it every time.**

## s1 — WHAT `zeo equip` INSTALLS

Two tiers, because they have different failure modes.

**ALWAYS (language-agnostic, safe on any repo):**

| file | why |
|---|---|
| `.claude/settings.json` | canonical permissions + deny list (s5) |
| `.claude/hooks/check-trunk-guard.sh` | repo-identity-aware trunk guard (s5) |
| `.claude/agents/zeo-{master,stream,sparring}.md` | seat definitions |
| `CLAUDE.md` | repo entrypoint |

**WITH `--gates` (stack-detected, and REFUSES ON RED):**

Detect: `package.json` → npm scripts; `pyproject.toml`/`Makefile` → `make verify`/`pytest`.
Install a pre-push hook wired to whatever lint/typecheck/test targets actually exist.

**The refusal is the whole point of the flag.** Run the repo's gate FIRST. Install only if it
passes. If red: refuse, name what failed, exit non-zero.

Ground: quackverse currently carries 205→198 mypy strict errors and no gate. A naive gate
there fails on the first commit regardless of what changed, blocking the campaign it is meant
to protect — the operator's explicit ruling was "quackverse must remain ungated at commit."
A tool that lets a seat install a stoppage by accident has encoded the wrong lesson. Green
is a precondition, checked, not asserted.

**Pre-commit vs pre-push placement is not a style choice.** Measured 2026-08-16: ruff
format+lint = **0.15s** (pre-commit); full pytest = **11.6s**; ducktyper `tsc` across
workspaces = **27.7s**; profrod-site `astro check` = **14.6s** (all pre-push). A commit gate
must be near-free or seats reach for `--no-verify`, and a routinely-bypassed hook enforces
nothing. Cheap+mechanical at commit; expensive+authoritative at push.

## s2 — THE BLIND SPOT THIS MUST CLOSE (the load-bearing finding)

`zeo --resync-check` already exists and already does exactly the right thing: it compares
each inherited file's recorded `UPSTREAM-SHA` against a hash of the upstream file now. It is
content-hash based, so it catches **local edits**, not just missed upstream bumps.

**It cannot see `.claude/` at all.**

```python
# core.py:774-783
_DOCTRINE_DIRS = ("claude-md", "roles", "authoring", "intake", "tools")

def _is_shared_machinery(rel_path):
    if not parts or parts[0] not in _DOCTRINE_DIRS:   # .claude not listed
        return False
    if any(p.startswith(".") for p in parts):          # and dotted paths excluded outright
        return False
```

Two independent reasons `.claude/settings.json` can never be graded. **This is why the
five-version drift went unnoticed: the mechanism built to catch exactly this was structurally
blind to the directory it lives in.**

Required: make `.claude/` gradeable — while keeping `settings.local.json` (per-user, never
synced) and any user-override file (s3) excluded. Do NOT simply delete the dotted-path
guard; establish what else it protects before touching it, and say so in the SOW.

## s3 — OPEN SOURCE CHANGES THE ANSWER (operator directive)

`zero-employee` is MIT, on PyPI, `pip install zero-employee`. Users will adapt templates to
their own needs. Two consequences the design must honour:

**(a) Templates live in the PACKAGE, not in `org`.** A `pip install` must be self-sufficient —
a user who has never seen `zeroemployeeorg/org` must be able to `zeo equip` their own repo.
Canon ships in `zero_employee/scaffold_templates/`. `org` consumes the tool like everyone
else; it gets no privileged path.

**(b) A user override layer is REQUIRED, or users fork.** A forked template is drift with
extra steps, and it silently opts them out of every future improvement. Precedence, first
match wins:

```
1. <repo>/.claude/…                        already present - never clobbered (see below)
2. $ZEO_TEMPLATES_DIR/…                    env var, explicit
3. ~/.config/zeo/templates/…               per-user
4. <package>/scaffold_templates/…          shipped default
```

**Never clobber by default.** Existing files are reported as `kept`, not overwritten. `--force`
overwrites; `--diff` shows what would change. A tool that silently rewrites a user's
`settings.json` is a tool people uninstall.

An overridden file is stamped with the override's own hash, so `--resync-check` grades it
against what the user actually chose — a user override must read as CURRENT, not as
permanent STALE noise. Getting this wrong makes the check useless by crying wolf.

## s4 — THE PACKAGING TRAP (found at charter time)

`pyproject.toml:73-88` `force-include` enumerates every template **by name, by hand**. A new
template file added to `scaffold_templates/` **will not ship** unless someone remembers to
add a line. That is a silent, install-time-only failure: it works for the developer and is
broken for every pip user.

Required: a test that walks `scaffold_templates/` on disk and fails if any file is absent
from the built distribution. Prefer replacing the hand-list with a directory-level include if
hatchling supports it cleanly; keep the test regardless — the test is the guarantee, the
config is the implementation.

## s5 — `.claude/` MUST CARRY THE BEST PRACTICES WE HAVE IDENTIFIED (operator directive)

Not an empty stub. Each item below was **paid for** this week; each carries its incident so a
future reader can tell doctrine from taste.

1. **Full `deny` list, always.** `git reset --hard`, `rm -rf`, `npm/uv publish`, `vercel`,
   `Read(./.env)`, `Read(./**/.env)`. *Incident: the proposed quackverse config had no
   `permissions` block at all — shipping it would have silently un-denied all of these.*
2. **Trunk guard as a HOOK, not a permission glob.** A glob string-matches the invocation and
   can be spelled around; the hook asks git what the command would actually DO (which repo,
   which branch). *Incident: the glob version denied `git merge:*` outright, blocking seats
   from merging their own branches — the operator's exact complaint.*
3. **Guard resolves ITS OWN repo from the script's location**, never the session cwd.
   *Incident: session-scoped guard fired on pushes into unrelated repos the session had `cd`'d
   into; a ducktyper-launched seat could not push the org corpus at all.*
4. **Gate the landing act, do not forbid it.** Merge-into-trunk and push-to-trunk are ALLOWED
   where a pre-push gate exists; force-push, remote branch deletion, and rebase-while-on-trunk
   stay DENIED. *Incident: the old guard denied every trunk landing, so four gate-certified
   branches sat waiting on a human while the gates that could vouch for them ran and were
   ignored. Merge only ADDS commits and the gate re-runs on the result; rebase rewrites
   published history others have pulled. The asymmetry is deliberate.*
5. **`--abort/--continue/--skip/--quit` exempt unconditionally.** They recover from a stuck
   state and never land new history. *Caught by probe before shipping: denying them would trap
   a seat mid-merge with no way out.*
6. **Guard must honour a `checkout`/`switch` earlier in the same command.** *Incident:
   `git checkout feat/mine && git rebase origin/main` — the standard own-branch update — was
   denied for "being on trunk" when it is precisely the act of leaving trunk.*
7. **`git stash` denied where worktrees share one `.git`.** `refs/stash` is shared and
   collides. Point at `git worktree add` instead. *This hook fired on the Master seat itself
   and correctly redirected it.*
8. **No `Bash(git stash:*)` in `allow` when the stash hook is present.** The hook wins on
   precedence, so behaviour is right either way — but the stale allow entry is a lie that
   misleads the next reader.
9. **Generated boards are gitignored AND untracked.** `.gitignore` has no effect on
   already-tracked files. *Incident: `STATE.md` was ignored-but-tracked in two corpora — it sat
   permanently dirty, every commit of it was EMPTY, and its last real content commit was a
   week stale while the on-disk board showed today. It read as a week of lost work; nothing
   was lost, but nobody could tell that without checking.* `zeo equip` must leave a repo in
   the untracked-and-ignored end state, not merely write a `.gitignore` line.

**Verification standard for this list:** every claim above is behavioural, and the SOW must
prove them by probe, not by reading the file. The trunk guard was validated across **17 probe
cases** (allow: merge-to-trunk, push-to-trunk, tag push, own-branch push/rebase,
checkout+rebase, switch+rebase, `-b`+rebase, aborts, other-repo commands; deny: force-push,
both deletion spellings, trunk-rebase, `checkout main && rebase`). Reproduce that discipline.

## s6 — SCOPE, ORDER, AND WHAT THIS DOES NOT DO

Suggested order — each step is independently landable and independently useful:

1. Canonical templates into the package (replace the `{"permissions": {}}` stub) + the s4
   ship test. **Highest value alone**: it fixes what `zeo init` hands out today.
2. `zeo equip` without `--gates`, never-clobber, `--force`/`--diff`.
3. Override layer (s3) + stamping.
4. `.claude/` visible to `--resync-check` (s2).
5. `--gates` with stack detection and the green precondition.
6. `--all` sweep.

**NOT in scope:** creating the GitHub org or its repos (`gh` territory, operator's act);
installing gates into quackverse (explicitly ungated by operator ruling — the mypy **ratchet**
is the way in, and only once a full gate would pass on changed files alone, MEASURED not
assumed); any change to the doctrine `--resync-apply` path beyond making `.claude/` visible.

**Explicit non-goal:** do not let `zeo equip` create or push branches, or run `gh`. It writes
files into a working tree and reports. Landing stays the seat's act under the guard it just
installed.

## s7 — FIRST THREE ACTS FOR THE SEAT

1. Read `.claude/settings.json` and `.claude/hooks/check-trunk-guard.sh` in
   `zeroemployeeorg/ducktyper` at `ad62f582` — the current canonical bytes, already verified
   across 17 probe cases. Diff against the shipped stub. That diff IS the s5 backlog.
2. Establish what the dotted-path guard at `core.py:779` protects before touching it. Run
   `--resync-check` against a real corpus and record the baseline, so a regression is provable
   rather than argued.
3. File SOW-2 with the s2 decision (how `.claude/` becomes gradeable without breaking the
   existing check, and how a user override reads as CURRENT rather than STALE) BEFORE writing
   the equip verb. That decision constrains everything downstream.

— zero-employee Master (AGENT, RULING-206), chartered 2026-08-17
