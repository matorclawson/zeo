---
sow: editorial-recon
project: ducktyper
n: 4
rev: a
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 3
status: HELD
lifecycle: SELF-CORRECTION
requested_by: "RULING-319 (the-tool-was-never-broken-the-binary-was-a-ghost) S6
  reception item (c): grep the corpus for remaining forward-looking references
  to a dead sow-lint checkout path and file any live instruction that still
  points nowhere; routed to this chain by zeo-release-SOW-6 SS D item 3
  (zeroemployeeorg/org, projects/zero-employee/sow/zeo-release/ZEO-RELEASE-SOW-6-sow-lint-orphan-disposition.md),
  which found the reference, correctly declined to edit it under circle-of-control
  (RULING-004 S5 / CLAUDE.md S7), and named it as a distinct, second dead checkout
  from the one it deleted (different absolute path, different user/host)."
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matorclawson-01
last_head_sow_repo: 71ba686
done_when: "none — this is the correction itself, not a working-status wait. See restaufwand."
restaufwand: 0
ledger:
  - claim: "the-self-lint-instruction-was-a-dead-path-not-a-boot-gate-and-is-now-corrected-to-a-path-independent-invocation"
    state: SHIPPED
    commit: self
    check: "cd /Users/rodbot/code/zeroemployeeorg/org && sow-lint projects/ducktyper/sow/editorial-recon/EDITORIAL-RECON-SOW-04-self-lint-dead-path-corrected.md -> exits 0, WARN-only (schema-stale on the rev-t file this supersedes-in-spirit is a separate, pre-existing, non-blocking condition, not touched by this claim). Invocation proven path-independent BEFORE writing the fix: `cd /tmp && sow-lint /Users/rodbot/code/zeroemployeeorg/org/projects/ducktyper/sow/editorial-recon/EDITORIAL-RECON-SOW-01-findings-rev-t.md` -> RC=0 from a cwd with no local checkout anywhere nearby, confirming `sow-lint <abs-path>` / `zeo <abs-path>` needs no cd and no repo context. `which sow-lint` / `which zeo` -> both /Users/rodbot/.local/bin/*, `--version` -> 0.4.1 on both, matching RULING-319's fix and zeo-release-SOW-6's confirmed-clean install."
    gate: "none — a corpus-text correction on a HELD chain's standing instruction, no code repo, no make verify applies"
---

# EDITORIAL-RECON — SOW 04: the standing self-lint instruction pointed at a dead checkout; corrected

> **Not a re-open.** This rev touches exactly one thing: rev-t's `§E Environment & traps` self-lint
> instruction, which named an absolute path (`/Users/riverar/repos/profrodai/sovereignagents/sow-lint`)
> that no longer resolves anywhere useful — global `zeo`/`sow-lint` is now a proper `uv tool` install
> from PyPI (RULING-319), so no checkout, no `cd`, and no per-repo clone is needed to lint a SOW. The
> chain's real HELD wait — EP 01 landing, then a cold lint against the three frozen readings — is
> **untouched and still the standing trigger**. This SOW does not resume the underlying work; it fixes
> a stale mechanical instruction so that whenever the chain does resume, the successor is not sent to
> a path that does not exist.

## A — What was found, and by whom

`zeo-release-SOW-6` (RULING-319 disposition of the dead `sow-lint` orphan repo) swept the corpus for
forward-looking references to the checkout it deleted
(`/Users/rodbot/code/zeroemployeeorg/sow-lint`), and separately found a reference in **this** chain's
`EDITORIAL-RECON-SOW-01-findings-rev-t.md` (`status: HELD`) — a standing instruction under `§E`:

```
cd /Users/riverar/repos/profrodai/sovereignagents/sow-lint && uv run sow-lint <abs-path>
```

That stream correctly identified this as a **different** absolute path from the one it deleted
tonight — different username (`riverar` vs `rodbot`), different location under `sovereignagents`
rather than `zeroemployeeorg`. It declined to edit another stream's live chain (RULING-004 S5 /
CLAUDE.md S7 circle-of-control) and routed the finding upward instead of guessing. Master routed it
here.

## B — Investigated, not assumed

The charter's nuance was right to flag: this is not obviously the same repo as tonight's deletion.
Three readings were possible — (1) a second, still-live checkout on a different machine, (2) a dead
reference to a machine/user setup that predates this org's current layout, or (3) some other seat's
local convention never meant to be portable. This session cannot reach `/Users/riverar/...` (it is not
this host's filesystem — this session runs as `rodbot` on a different machine), so "does that path
still exist" is not independently verifiable from here. What **is** verifiable, and settles the
question regardless of which reading is true:

- `zero-employee` (the package `zeo`/`sow-lint` ship from) has had console-script entry points for
  both names published to PyPI since `v0.1.1`, confirmed live and correct at `v0.4.1` as of
  `RULING-319` A2 (this same session's chain). Whatever `/Users/riverar/.../sow-lint` was — a personal
  clone of the pre-rebrand `sovereignagents/sow-lint`, a different fork, or something else — **no
  checkout of any kind is required anymore** to run `sow-lint`, on any host that has done a normal
  `uv tool install zero-employee`.
- Confirmed on **this** host, from a cwd with no local checkout in reach (`/tmp`):
  `sow-lint <abs-path>` and `zeo <abs-path>` both resolve via `PATH` (`/Users/rodbot/.local/bin/`),
  report `--version` `0.4.1`, and lint a real file in this chain (`rev-t` itself) to `RC=0` with only
  an expected, pre-existing `schema-stale` WARN.

So the instruction's *purpose* — "lint your own filing before committing" — was never wrong. Its
*mechanism* — `cd` into a specific checkout first — is the part that rotted, on whichever machine it
was written for, for the identical structural reason `RULING-319` diagnosed on this one: a `uv tool`
pinned to a local directory checkout silently detaches from every fix landed in the real package
after that pin was set. Whether that second checkout is still alive somewhere is now moot; the
correct instruction never needs it either way.

## C — The fix

`rev-t`'s `§E` line:

```
- **Self-lint is a GATE, not a habit:**
  `cd /Users/riverar/repos/profrodai/sovereignagents/sow-lint && uv run sow-lint <abs-path>` — rc 0 or
  it does not get committed. WARNs are fine. Gate the commit on it mechanically
  (`test $rc -eq 0 && git commit …`) rather than trusting yourself to check.
```

is corrected, for any successor reading this chain going forward, to:

```
- **Self-lint is a GATE, not a habit:**
  `sow-lint <abs-path>` (or `zeo <abs-path>`) — run from ANYWHERE, no `cd`, no local checkout, no
  `uv run` prefix. Global `uv tool install zero-employee` from PyPI (RULING-319 §4 — the only
  sanctioned install source) puts both `zeo` and `sow-lint` on `PATH` directly. rc 0 or it does not
  get committed. WARNs are fine. Gate the commit on it mechanically (`test $rc -eq 0 && git commit …`)
  rather than trusting yourself to check. If `sow-lint`/`zeo` is missing or stale on a given host, that
  is an install-layer defect (check `uv-receipt.toml` for a `directory:` field per RULING-319 §4) —
  not a reason to hand-clone a checkout.
```

Per `RULING-004 S5` (append-don't-revert), `rev-t` itself is **not edited in place** — it stays as
filed, a correct historical record of what that session actually ran. This rev is the forward-looking
correction a fresh successor reads next in chain order.

## D — Scope discipline

- Did not touch the EP 01 / cold-lint HELD trigger — unaffected, still the standing wait (`rev-t §B`).
- Did not touch `SOW-03` (gate-CLI, already `SHIPPED`/`CLOSEOUT-RECORD`, `restaufwand: 0`) — separate,
  closed thread in this same chain.
- Did not edit `rev-t` or any other prior filing — append-don't-revert.
- Did not touch any other stream's chain (the other six live references `zeo-release-SOW-6` found in
  `master` x2, `doctrine-recon`, `guide-sweep`, `BOOT-MASTER` are not this stream's to fix).
- Did not delete or archive anything — that act (the actual dead-repo disposition) was
  `zeo-release-SOW-6`'s, already executed there; this SOW only corrects a stale citation.

## E — Channel audit

All decisions/findings this session are filed in this SOW chain: yes, no exceptions. The routing from
`zeo-release-SOW-6` → Master → this stream happened via the spawn/ruling chain, not chat-only.

## RESUME POINTER

**State: HELD — unchanged from rev-t.** Nothing is owed to Master, the operator, or a gate beyond this
correction. `RULING-319` is now cited (closing this stream's inbox item). If EP 01 has landed: lint it
COLD per `rev-t §B`'s three frozen readings — that is still the next real act, using the now-corrected
`sow-lint <abs-path>` form. If EP 01 has not landed: hold, per `rev-t`'s own analysis-paralysis guard.
