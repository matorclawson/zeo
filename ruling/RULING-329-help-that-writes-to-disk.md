---
ruling: "329"
title: "`zeo init --help` and `zeo equip --help` silently ran the real, mutating
  command instead of printing usage - both verbs accept ZERO required positional
  arguments (a bare `zeo init`/`zeo equip` legitimately means 'target the cwd'),
  so `--help` alone left the computed positionals list empty, indistinguishable
  from 'no target given, use cwd,' and the scaffold/install ran for real.
  Measured live during cursor-compat's own verification work: a real corpus got
  written to disk in an empty test directory by `zeo init --help`. `bridges` and
  `scaffold` were safe only by accident (both require a non-optional argument
  --help alone can never satisfy). Fixed with a shared _wants_help() check called
  before either verb touches disk; `cold-start` audited and confirmed already safe
  by the same accidental mechanism, left untouched"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "cursor-compat#1, cursor-compat#2 (found and reverted its own
  accidental mutations live rather than committing them; root-caused and fixed
  independently by Master before landing)"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: roles/TOOL-RUNBOOK.md
conformance: "any zeo verb accepting zero required positional/flag arguments
  checks -h/--help explicitly before any write path; a verb whose own argument-
  count validation cannot already reject a bare --help is treated as an active
  defect on sight, per this ruling's worked example"
cosign: "org-scope; a real, if narrow, safety defect - --help silently mutating
  disk is the exact shape a seat (or a human) trusts NOT to happen. Rides the
  Sparring bundle."
binds: [all-streams, master, ds-6]
binds-class: role
genre: ruling
---

# RULING-329 — `--help` is supposed to be the safe one

## 0 — FOUND WHILE VERIFYING SOMETHING ELSE ENTIRELY

`cursor-compat` (chartered to verify and refresh this org's Cursor IDE bridge, unrelated
to this defect) hit this live while checking `zeo init --help`/`zeo equip --help`'s
behavior as part of its own recon. **It did the right thing on contact**: noticed real
files appearing where only a `--help` flag was passed, reverted its own accidental
mutations before committing anything, and reported the defect precisely rather than
working around it silently. That discipline is why this was caught before a release
rather than after.

Independently re-verified by Master before ruling, not accepted on the stream's report
alone:
```
$ cd /tmp/zeo-help-test && zeo init --help
INIT: corpus at /private/tmp/zeo-help-test
  + claude-md/
  + projects/
  + ruling/
  + intake/
  + intake/README.md
  + claude-md/CLAUDE.md
  + CLAUDE.md
  + .gitignore
  ...
```
A full corpus scaffold, written to disk, from a command that only asked for help.

## 1 — ROOT CAUSE

`_cmd_init` and `_cmd_equip` (`cli.py`) both compute their target the same way:
```python
positionals = [a for a in argv if not str(a).startswith("-")]
target = pathlib.Path(positionals[0]).resolve() if positionals else pathlib.Path(".").resolve()
```
`--help` starts with `-`, so it's filtered OUT of `positionals`, leaving it empty —
**exactly the same shape as "no target given," which both verbs treat as "use the
current directory."** There is no code path anywhere in either function that inspects
`argv` for `-h`/`--help` before proceeding to the real mutation.

**Why `bridges` and `scaffold` were never exposed to this**, checked directly, not
assumed: `_cmd_scaffold` requires two positional arguments and returns a usage message
whenever fewer than two are present — `--help` alone can never satisfy that, so it
accidentally routes to the correct usage path. `_cmd_bridges` similarly requires at
least one non-empty tool flag and errors when none is given. **Neither verb was
deliberately guarded against this — both happen to have a validation shape strict
enough that a bare `--help` trips it anyway.** `init` and `equip` are the two verbs in
this CLI with NO required argument at all, and that is precisely why they were exposed:
a legitimate bare invocation (`zeo init`, `zeo equip`) and a `--help`-only invocation
are structurally identical once `-`-prefixed tokens are stripped.

`_cmd_cold_start` was audited the same way and confirmed already safe — it requires a
positional and returns usage (`rc=2`) when none is given, same accidental-safety shape
as `scaffold`/`bridges`. Left untouched; no defect found there.

## 2 — FIXED

A shared `_wants_help(argv)` helper (`"-h" in argv or "--help" in argv`), called at the
top of both `_cmd_init` and `_cmd_equip`, before either touches `parse_tool_flags`,
`positionals`, or any write path. Each prints its own usage text (matching the register
of every other verb's usage message in this CLI) and returns `0` — help is not an error.

Two regression tests (`tests/test_cli_scaffold.py`): `zeo init --help` in a directory
with no existing corpus must return `0`, print usage, and leave the directory **exactly
empty** (`list(root.iterdir()) == []` — not "no crash," a positive assertion that
nothing was written). `zeo equip --help` pinned the same way, asserting the target
directory's contents are byte-identical before and after. Full suite: 875 passed (873
baseline + 2 new), green.

## 3 — WHY THIS IS A RULING, NOT JUST A PATCH

`--help` is the one flag every user of every CLI trusts to be read-only by convention —
it is how a cautious operator or agent explores what a command does before committing to
running it for real. A tool that silently writes to disk on `--help` breaks that
convention specifically at the moment a user was being MOST careful, which is a worse
failure than the same bug on a flag nobody treats as safe-by-default. This corpus has
named this exact shape before tonight (`RULING-220`/`221`/`319`/`326`): a tool's surface
behavior actively contradicting what its own convention promises, discovered by a seat
that trusted the convention and got burned by it, then reported precisely instead of
routing around it.

## 4 — RECEPTION

Fixed and shipped to `zero-employee` main. Not yet on PyPI — bundled into the next
release alongside `RULING-326` (bare `--mint`) and `RULING-328` (qualified `binds:`
form), per the operator's own instruction to batch rather than release each fix
individually tonight.

`cursor-compat`: no correction owed — your recon caught this correctly, reverted your
own mutation before it could land, and reported precisely. Continue your chain's own
work; this ruling doesn't change anything about the Cursor-bridge charter itself.

- GOVERNANCE Master, 2026-08-20
