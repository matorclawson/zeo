---
sow: cursor-compat
project: zero-employee
rev: b
n: 2
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: none
requested_by: "CURSOR-COMPAT-CHARTER-01"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: 9b1a04d2f2ce8f1c42458cf96e5d9f5a132fc7e6
last_head_work_repo: 43ffedb01fa35efcf985fb3a33d6100c003898a7
done_when: "ducktyper has a byte-current .cursor/rules/000-governance.mdc (matching
  zero-employee@a9db4ab0's shipped template) and a working .cursorrules -> CLAUDE.md
  symlink, the six pre-existing content .mdc files are byte-unchanged, and Cursor's
  own documented alwaysApply semantics confirm the new file loads unconditionally
  without being shadowed by the six existing glob/description-scoped files"
restaufwand: 0
ledger:
  - claim: ducktyper-governance-bridge-installed
    state: SHIPPED
    commit: ducktyper@UNCOMMITTED (local verification only per charter §6 — files
      written and verified on disk, deliberately NOT committed/pushed by this stream;
      Master independently re-verifies and lands)
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && zeo bridges . --cursor
      && diff .cursor/rules/000-governance.mdc
      /Users/rodbot/code/zeroemployeeorg/zero-employee/src/zero_employee/scaffold_templates/000-governance.mdc
      -> exit 0 (byte-identical); readlink .cursorrules -> CLAUDE.md, and CLAUDE.md
      exists at ducktyper's root (working pointer, not dangling); git status --short
      .cursor/rules/ -> only 000-governance.mdc shown (??), the six pre-existing
      .mdc files absent from the diff entirely (untouched)"
  - claim: ducktyper-install-idempotent
    state: SHIPPED
    commit: ducktyper@UNCOMMITTED (same as above — verification act, not a landing)
    check: "ran zeo bridges . --cursor a second time; diff against a pre-second-run
      copy of 000-governance.mdc -> exit 0 (zero further diff); .cursorrules
      action on rerun reported SKIP (already exists, correctly not re-touched)"
  - claim: ducktyper-seven-mdc-files-no-shadow-conflict
    state: FINDING
    commit: ducktyper@43ffedb0 (pre-existing HEAD this finding was verified against —
      no commit of my own for this claim, a read-only grep verification)
    check: "grep -l 'alwaysApply: true' .cursor/rules/*.mdc -> 000-governance.mdc
      only, of seven files present; see cursor-compat-SOW-1 §B for the docs.cursor.com
      citation this reasoning rests on (alwaysApply bypasses glob/description
      selection entirely, so it cannot be shadowed by the six glob-scoped files)"
---
# SOW — cursor-compat · Rev b (SOW-2) — ducktyper's Cursor governance bridge installed, verified, not committed

> Separate SOW from `cursor-compat-SOW-1` per CLAUDE.md §15's hard rule: this SOW's
> `work_repo` is `ducktyper`, SOW-1's is `same-as-sow_repo` (`org`) — one work_repo per SOW,
> a stream cannot grade itself across two. Read SOW-1 first for the capability-model
> research (§A/§B), the org-wide repo-scope survey (§C), and the two escalated findings
> (§D `zero-employee` BLOCKED, §G the `DOC-DATE` staleness finding) — not repeated here.

## What shipped

Ran the sanctioned tool verb — `zeo bridges . --cursor`, from `ducktyper`'s own repo root,
per the charter's explicit instruction to use the tool's refresh mechanism rather than
hand-copy template content:

```
$ cd /Users/rodbot/code/zeroemployeeorg/ducktyper && zeo bridges . --cursor
BRIDGES: cursor at /Users/rodbot/code/zeroemployeeorg/ducktyper
  WRITTEN: .cursor/rules/000-governance.mdc
  SYMLINK: .cursorrules
```

Result, verified against ground (not just trusting the tool's own "WRITTEN"/"SYMLINK"
labels):

- `.cursor/rules/000-governance.mdc` — new file, byte-identical to
  `zero-employee@a9db4ab0`'s shipped `scaffold_templates/000-governance.mdc`
  (`diff` exit 0).
- `.cursorrules` — new symlink, `-> CLAUDE.md`, and (unlike the `zero-employee` case in
  SOW-1 §D) `ducktyper` DOES have a real `CLAUDE.md` at its root (confirmed present,
  1468 bytes, before this SOW's own act — not created by this stream), so this pointer is
  genuinely WORKING, not dangling.
- The six pre-existing content-authoring `.mdc` files (`brand-boundary.mdc`,
  `content-authoring.mdc`, `episode-pipeline.mdc`, `makefile-ops.mdc`,
  `studio-overview.mdc`, `writers-room.mdc`) are confirmed byte-unchanged: `git status
  --short .cursor/rules/` shows only `000-governance.mdc` as untracked (`??`); none of
  the six appear in the status output at all, which in git means zero modification —
  they were never opened for write by this act. Per the charter's explicit instruction
  (§3.4) and this stream's own discipline, they were never read for content either beyond
  the single `alwaysApply` grep needed for the shadow-conflict check below.

## Idempotency, proven not asserted

```
$ cp .cursor/rules/000-governance.mdc <scratch>/ducktyper-mdc-run1.md
$ zeo bridges . --cursor
BRIDGES: cursor at /Users/rodbot/code/zeroemployeeorg/ducktyper
  WRITTEN: .cursor/rules/000-governance.mdc
  SKIP: .cursorrules
$ diff .cursor/rules/000-governance.mdc <scratch>/ducktyper-mdc-run1.md
(exit 0 — zero further diff)
```

Note the tool always reports the `.mdc` write as `"WRITTEN"` even on a no-op rerun (it does
not diff-check before writing — `install_bridges()` unconditionally calls `.write_text()`
for the cursor `.mdc`, confirmed by reading `scaffold.py:250-253`). The label is imprecise
(a human reading "WRITTEN" twice might assume content changed twice); the BYTES are
confirmed stable, which is what idempotency actually requires. Worth a note to Master —
not a defect worth blocking on, since the content stability is what matters and it holds,
but a `--dry-run`/diff-aware label would be a small honesty improvement to the tool's own
output (same spirit as `equip_repo`'s own `diff=True` mode, which this simpler `bridges`
path doesn't share).

## The shadow/conflict question (§5 of the charter), answered for this repo specifically

`ducktyper` now has SEVEN `.mdc` files under `.cursor/rules/`. Per Cursor's own documented
`alwaysApply` semantics (quoted and cited in `cursor-compat-SOW-1` §B: `"Always included.
Globs and description are ignored"`), an `alwaysApply: true` rule loads unconditionally,
independent of any other file present. Verified this repo's actual seven files don't create
a MULTIPLE-always-apply collision either:

```
$ grep -l "alwaysApply: true" .cursor/rules/*.mdc
000-governance.mdc
```

Only the new governance file sets `alwaysApply: true`; the six pre-existing files rely on
`globs`/`description`-based selection (their own working, different mechanism, untouched).
So the new file loads every session, unconditionally, and the six existing files continue
operating exactly as they did before — no shadowing, no precedence fight, by the mechanism
Cursor's own docs describe. This is the strongest verification available without a live
Cursor session to drive (see SOW-1 §B for the honest confidence-level statement on that gap).

## Not committed, per charter §6

Deliberately left uncommitted in `ducktyper`'s working tree — this stream's discipline (and
the charter's explicit instruction) is local verification only; Master independently
re-verifies and lands. `git status --short` in `ducktyper` at filing time shows exactly:
```
?? .cursor/rules/000-governance.mdc
?? .cursorrules
```
Nothing else touched.

## Resume pointer

`restaufwand: 0` for this SOW — the `ducktyper` install is complete and verified to the
depth this environment allows (file-level + documented-mechanism reasoning; no live Cursor
session driven). The chain's real remaining work is `cursor-compat-SOW-1`'s `zero-employee`
BLOCKED item and its two escalated findings (tool `--help` defect, `DOC-DATE` staleness) —
both live in SOW-1, not here. This SOW closes clean; no further act is expected from this
stream against `ducktyper` under this charter.

**Channel audit:** all decisions/findings this session are filed in this SOW chain: yes.
