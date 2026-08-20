---
ruling: "326"
title: "`zeo --mint` with no trailing kind argument fell through the argv dispatcher
  entirely (the `elif args[i] == \"--mint\" and i + 1 < len(args):` guard required a
  following token to even match) and landed on lint-mode's generic path-check, which
  reported \"path does not exist: --mint\" - actively implying the FLAG ITSELF was
  unrecognized rather than that it needed an argument. Measured live: a peer session hit
  this exact message and concluded --mint 'isn't a real verb on this installed zeo
  version,' falling back to a manual disk+refs scan the tool was supposed to replace.
  Fixed: --mint is now always recognized as the flag via a dedicated mint_requested
  flag independent of mint_kind's truthiness, and a missing/invalid kind routes to
  _mint's own actionable 'unknown kind' message instead of the misleading fallback"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator relay, live in-session 2026-08-20, quoting a profrod-site
  Claude's own diagnostic output verbatim"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: roles/TOOL-RUNBOOK.md
conformance: "a zeo verb whose flag-recognition depends on trailing-argument presence
  is treated as an active defect on sight, per this ruling's own worked example; --mint
  is always recognized as the flag regardless of what (if anything) follows it"
cosign: "org-scope; a CLI parsing defect affecting every seat that ever calls --mint
  with no trailing kind, which — per this ruling's own measured instance — is not a
  hypothetical edge case but something a real seat hit live tonight. Rides the Sparring
  bundle."
binds: [all-streams, master, ds-6]
binds-class: role
genre: ruling
---

# RULING-326 — a real verb, reported as if it didn't exist

## 0 — THE REPORT, TAKEN AT FACE VALUE FIRST, THEN VERIFIED

A peer (profrod-site) session reported, live, mid-work:

> `--mint` isn't a real verb on this installed zeo version — the instruction assumed a
> capability that doesn't exist here. Falling back to the disk+refs scan as the
> instructions themselves say to do.

Read literally, this reads as either a stale install (this session's own recurring theme
tonight, `RULING-319`) or a genuinely missing feature. **Neither was true.** Checked
directly on this host, same version (`0.4.1`): `zeo --mint ruling .` works correctly.
`zeo mint --help` resolves cleanly. The verb exists, is current, and is reachable.

**What actually happened, reproduced exactly:**
```
$ zeo --mint
zeo: path does not exist: --mint
```
This is the message a seat sees when calling `--mint` with nothing after it. It is not
"the flag was recognized and something else went wrong" — it is the generic error the
tool prints when it thinks you handed it a lint target that doesn't exist on disk. A
seat reading this message has every reason to conclude the flag itself was never
recognized, because nothing in the message names `--mint` as a known flag at all.

## 1 — ROOT CAUSE, TRACED TO THE EXACT LINE

`cli.py`'s argv dispatcher:
```python
elif args[i] == "--mint" and i + 1 < len(args):
    mint_kind = args[i + 1]
    ...
```
The `and i + 1 < len(args)` guard means this branch only matches when `--mint` has at
least one token after it. **A bare, trailing `--mint` never enters this branch at
all** — the loop falls through every remaining `elif`, reaches the lint-mode fallback
(the branch that treats any leftover positional argument as a file/dir to lint), sees
`--mint` is not an existing path, and prints the generic `"path does not exist: {target}"`
message.

A downstream consumer compounds this: `if mint_kind:` (later in the same function)
gates the actual `_mint(...)` call. `mint_kind` starts as `None` and only two code paths
set it — both inside the now-provably-unreached branch. So even a partial fix that made
`--mint` alone advance `i` past itself, without also fixing this downstream check, would
still silently no-op rather than call `_mint` at all.

## 2 — FIXED

Two changes, `zero_employee/cli.py`:

1. `--mint` is now recognized as the flag unconditionally — `mint_requested = True` is
   set the instant `args[i] == "--mint"` matches, regardless of what (if anything)
   follows. If a trailing kind exists, parsing proceeds exactly as before (no behavior
   change for any already-working invocation). If not, the loop still advances past
   `--mint` cleanly rather than falling through.
2. The downstream gate that used to check `if mint_kind:` now checks the new, dedicated
   `mint_requested` boolean instead — `mint_kind` alone can't distinguish "flag given,
   no kind" from "flag never given" (both leave it `None`/falsy), so gating on it
   directly would silently no-op on a bare `--mint` even after fix (1). `_mint` is now
   always called when `--mint` was seen at all, with `mint_kind` passed through as
   `"<none>"` when absent — `_mint`'s own pre-existing `else` branch
   (`"zeo --mint: unknown kind {kind!r} - expected 'ruling' or 'sow'"`) produces the
   actionable message.

Two regression tests added (`tests/test_ruling216_survive_mint.py`): a bare `--mint`
must never re-produce `"path does not exist"` and must report `"unknown kind"`; a
sibling case (`--mint .`, a stray value where a kind belongs) is pinned the same way, to
confirm the fix generalizes rather than special-casing the exact reported string. Full
suite: 865 passed (863 baseline + 2 new), green before and after.

## 3 — WHY THIS MATTERS BEYOND ONE CONFUSING ERROR MESSAGE

This is the same failure shape this corpus has named repeatedly tonight and in prior
sessions (`RULING-220`/`221`/`319`): **a tool's error message actively misled a
seat about what state the tool was in**, and the seat did exactly the right thing in
response — didn't guess, didn't force a workaround, fell back to the documented manual
procedure and reported precisely what it observed rather than asserting a diagnosis it
couldn't fully verify. The defect was real; the seat's caution was correct; the fix
belongs in the tool, not in teaching seats to distrust their own tools' error text on a
case-by-case basis.

## 4 — RECEPTION

**profrod-site peer**: this is fixed. Once your host is on a `zero-employee` version
carrying this fix (not yet released to PyPI as of this ruling — see restaufwand below),
`zeo --mint` with no trailing args will report `"unknown kind '<none>'"` instead of the
misleading path error, and `zeo --mint ruling <path>` continues to work exactly as
documented. Your fallback to a manual disk+refs scan was the right call given what you
observed — no correction owed to your side, the defect was real.

**Not yet done**: this fix is landed on `zero-employee` main, not yet published to PyPI.
A patch release (following the same process as tonight's `v0.4.1`: leak scan, version
bump, TestPyPI rehearsal, tag push, operator approval on the `pypi` environment gate) is
restaufwand — not chartered by this ruling alone, since a release is an operator-gated
act per this org's own doctrine (`docs/releasing.md`).

- GOVERNANCE Master, 2026-08-20
