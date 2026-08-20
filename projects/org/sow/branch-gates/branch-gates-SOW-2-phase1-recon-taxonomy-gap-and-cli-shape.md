---
sow: branch-gates
project: org
rev: 2
n: 2
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
status: FINDING
lifecycle: RECON
execution_model: AGENT
issue_first: true
done_when: "n/a — FINDING status; the measurement below IS the done-state for Phase 1. Next act (SOW-3, later) is Master's call: rule the taxonomy gap, or hold for branch-sweep."
restaufwand: 3
write_set: "projects/org/sow/branch-gates/ only — no code, no hooks, no linter, per the seed's own next_three_acts (report only this rev)"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_sow_repo: 71ba686
last_head_work_repo: 65c7b57
ledger:
  - claim: phase1-branch-state-taxonomy-and-cli-shape-recon
    state: FINDING
    commit: self
    check: "none — this filing IS the recon record; every sub-claim below cites the git/grep command run, not a summary"
next_three_acts: ["Master rules on the taxonomy gap (open independently vs wait on branch-sweep SOW-3)", "once ruled, design --branches' exact classification predicate against a named-and-ratified taxonomy", "prototype --branches as a new zeo verb (main() dispatch string + _cmd_branches handler + Typer passthrough), same shape as board's --repair"]
---

# branch-gates SOW-2 — Phase 1 recon: taxonomy is unratified, CLI shape confirmed, real branch survey done

## 0 — what this rev is and isn't

Per the seed's `next_three_acts`: read the charter to EOF, run Phase 1, **report only**,
file this SOW with the measurement before proposing any change. Nothing in
`zero-employee` was touched. This filing's `work_repo` is stated as `zero-employee`
because Phase 1 required reading its live source to answer "does the CLI shape still
fit the charter's proposed verbs" — no line of it was edited.

## 1 — the charter is 13 days old; premises re-verified, not assumed

Both premises named in the spawn context were checked against live bytes, not accepted:

**(a) CLI shape.** `zero_employee/cli.py` (3909 lines) is a **Typer shim over a legacy
argv-parser core**: `main(argv)` (starts `cli.py:2563`) is still a long `if args[0] ==
"<verb>"` dispatch table calling `_cmd_<verb>` handlers; each handler is then re-exposed
as a Typer subcommand via a `**_PASSTHROUGH` wrapper (`cli.py:3729-3881`, e.g.
`_typer_board` at `cli.py:3791` calling into `_cmd_board_alias`). So "Typer subcommands"
and "the old argv-parser shape" are **not actually in tension** — every existing verb is
both simultaneously, by construction. A new `--branches` verb (or a `zeo branches`
subcommand — same thing under this shim) fits the SAME pattern already used for
`board --repair` (`_board(root, repair: bool = False)`, `cli.py:535`, wired to
RULING-319 A2's fence-hardening fix): add a dispatch string in `main()`, a `_cmd_branches`
handler, and a `@app.command("branches", **_PASSTHROUGH)` passthrough. No CLI-shape
change is needed to the charter's plan; the "Typer vs argv-parser" framing in the spawn
context was a false either/or once the source was actually read (`cli.py:2563-2571`
strip-argv comment, `cli.py:3729` `_PASSTHROUGH` dict, `cli.py:3791-3796` board wiring).

**(b) tonight's incident (RULING-319).** Read in full
(`ruling/RULING-319-the-tool-was-never-broken-the-binary-was-a-ghost.md`, plus amendments
A1/A2). Confirmed independently on this host, not trusted from the ruling's own text:
```
$ zeo --version          → 0.4.1
$ uv tool list -v        → zero-employee v0.4.1 (sow-lint, zeo)
$ cat uv-receipt.toml    → requirements = [{ name = "zero-employee" }]   (no directory: field)
```
This host is clean per RULING-319 §4's conformance test. RULING-319 is a **different,
adjacent** problem to this charter's (global tool-install provenance vs. git branch
lifecycle within a repo) — not conflated here, cited only because it's binding
(`binds: [all-streams, ...]`, `NOT-YET-CITED` in this stream's inbox) and because it is
the reason this Phase-1 recon can trust `zeo`'s own output as ground truth rather than a
second ghost-binary layer of doubt. This citation answers RULING-319's
`NOT-YET-CITED` status for this stream.

## 2 — the load-bearing finding: the charter's own taxonomy has no ratified home

The charter says `--branches` classifies branches "per the ruling's table," and its header
says `Governs: DRAFT-RULING-NNN sections 2 and 3`. The originating intake
(`intake/2026-08-07-branch-lifecycle-and-parallel-seats.md`) carries
`resolved_by: "ruling: RULING-251"`. **That resolver is a mismatch, verified independently
here, not taken on trust:**

```
$ grep -n "^title:\|branch\|LIVE\|STALE-BASE\|ORPHANED\|RESCUE" ruling/RULING-251-the-four-gate-defects-that.md
  → RULING-251 is "FOUR GATE DEFECTS" (collision-check-counts-filenames, org-band
    retroactivity, STATE-fence tool-name key, pre-commit dirties-tree-it-just-committed).
    It names branch-gates/branch-sweep only as examples of dark streams it happened to
    find while auditing something unrelated (line 115-116). It never defines or ratifies
    LIVE / STALE-BASE / ORPHANED / MERGED / RESCUE.
$ grep -rl "five-state\|LIVE.*STALE-BASE\|branch-lifecycle" ruling/
  → only hit: RULING-251 itself (the mismatched resolver), nothing else.
```

**This was not discovered fresh — a sibling stream already found it.**
`branch-sweep` (this charter's sibling, same intake, same DRAFT-RULING-NNN reference)
picked this up first: its own `branch-sweep-SOW-2-charter-picked-up-recon-only.md`
(2026-08-17, `n:2, status:DRAFT`) names the exact same `resolved_by` mismatch in its §1,
and states plainly it is proceeding on an **unratified working interpretation** of the
five names (obvious git-derivable reading, explicitly flagged as this-stream's-own, not
doctrine) rather than inventing or waiting. `zeo --locate branch-sweep` confirms that
chain's tail is still `n:2, status:DRAFT` — its own Phase 2 (the actual full inventory
table across every repo) was never filed; the chain stalled after naming the gap.

**Consequence for branch-gates' own Phase 1 (this filing):** I did not re-derive a third
independent interpretation. I adopted branch-sweep's stated reading for the survey in §3
below (same five names, same obvious git-derivable meaning) so the two sibling streams'
findings are comparable rather than divergent-by-construction — but this is, same as
branch-sweep said of its own reading, **an unratified working interpretation, not a
ratified taxonomy**, and `--branches`' actual classification predicate (Phase 2, not this
rev) cannot be built as "final" against it. This gap is a **Master-scoped ruling
question**, not something either stream resolves by picking harder.

## 3 — the branch-state survey (real repos, real commands, quoted)

Four repos checked: `zeroemployeeorg/org` (this sows repo), `zeroemployeeorg/zero-employee`
(the tooling work_repo), `zeroemployeeorg/ducktyper`, `profrodai/org`. All reachable.
`git fetch origin` run first in each so remote refs are current, not stale local cache.

### zeroemployeeorg/org
```
$ git rev-parse origin/main → 71ba686
```
| branch | ahead/behind vs origin/main merge-base | is-ancestor-of-main | reading (branch-sweep's §1 interpretation) |
|---|---|---|---|
| `seat/master-quackverse-2026-08-07` | ahead=0, behind=695 | YES | **MERGED** — fully absorbed, 0 unique commits |
| `origin/migrate/aa-batch-1` (remote-only) | behind=885 | YES | **MERGED** |
| `backup-before-cherry-pick-sow40` | ahead=4, behind=642 | NO | real unmerged content, badly stale base — **STALE-BASE** (or ORPHANED by name/intent; see caveat below) |
| `backup-sow44-with-foreign-f028675` | ahead=2, behind=636 | NO | same shape — **STALE-BASE**/ORPHANED caveat |
| `branch-sweep/full-inventory-report` | ahead=1, behind=162 | NO | **STALE-BASE** — real, more recent content |
| `origin/rescue/stash-0` (remote-only) | behind=820 | NO | **RESCUE** by naming convention (`rescue/*`), per charter's own explicit "never auto-delete, rescue/* least of all" |

### zeroemployeeorg/zero-employee (this stream's own work_repo)
```
$ git rev-parse origin/main → 65c7b57
```
| branch | ahead/behind | merged | reading |
|---|---|---|---|
| `origin/cursor/sow-authoring-ergonomics` | ahead=0, behind=68 | YES | MERGED |
| `origin/cursor/intake-grounded-promote` | ahead=0, behind=64 | YES | MERGED |
| `origin/cursor/orientation-os` | ahead=0, behind=61 | YES | MERGED |
| `origin/cursor/zero-friction-thin-hooks` | ahead=0, behind=70 | YES | MERGED |
All four `cursor/*` branches here are fully merged (0 ahead), 10 days stale by last-commit
age, never deleted — a live example of the "safe to prune, nobody has" shape MERGED exists
to name.

### zeroemployeeorg/ducktyper (largest sample — ~45 remote branches)
```
$ git rev-parse origin/main → (current tip, moves fast — this repo had a same-day commit
  2026-08-20T02:59 at check time)
```
Representative rows:
| branch | ahead/behind | merged | reading |
|---|---|---|---|
| `origin/rename/sovereignagents-to-zeroemployee-v1` | ahead=0, behind=136 | YES | MERGED |
| `origin/covers/variant-recency-guard` | ahead=1, behind=10 | NO | freshest unmerged branch found in this repo — closest thing to **LIVE** in the sample, still 10 behind |
| `origin/feat/covers-palette-preference-gp` | ahead=7, behind=79 | NO | STALE-BASE |
**No branch in this repo's ~45-branch sample had `behind=0`** (checked programmatically:
`for each remote branch, merge-base against origin/main, count commits main is ahead of
that merge-base; zero branches returned 0`). Every unmerged branch has already drifted
from a moving trunk by the time it's observed.

### profrodai/org
```
$ only branches: main, origin/main (in sync) — no other refs, local or remote.
```
Trivial case, useful as the "quiet repo" baseline (zero WORK-1 to N states occupied).

### The finding this survey forces, independent of the taxonomy-ratification gap
**A `LIVE` branch (freshly based, actively committed, `behind` ≈ 0) may be structurally
rare-to-absent in this org's actual current state** — checked across ~50 real branches,
zero qualified strictly by "behind=0." Whatever `--branches`' final LIVE predicate turns
out to be, it cannot require `behind==0` literally or it will classify nearly everything
as non-LIVE on a fast-moving multi-seat trunk — it needs a threshold, not an equality, and
that threshold is exactly the kind of design-fork the missing ruling should settle, not a
number this stream picks alone.

### Caveat on STALE-BASE vs ORPHANED
The two `backup-*` branches in `org` are genuinely ambiguous under branch-sweep's own
stated reading: they have real unique commits (ahead=2, ahead=4) so they read as
STALE-BASE by "real unmerged content, base drifted," but their `backup-` naming and
zero subsequent activity for 5 days also fits ORPHANED's "no discoverable owning
SOW/stream actively driving it." branch-sweep's reading doesn't disambiguate this case
(a branch can satisfy both readings at once) — named here as a second, smaller taxonomy
gap for whoever rules §2's larger one, not resolved by guessing.

## 4 — do the charter's three deliverables still make sense?

Re-checked against tonight's context (§1b) and the taxonomy gap (§2):

1. **`--branches` verb** — still the right shape (CLI-wise, per §1a) but **cannot be
   built to a final classification predicate until §2 is ruled**. Building it against
   branch-sweep's stated-unratified reading would let two independently-improvised
   interpretations both go live as if they were the same ratified thing, which is the
   exact "prose reminders have failed twice" pattern the original intake was filed to
   stop (`intake/2026-08-07-...md` §WHY). Recommend: do not implement Phase 2 until
   Master either (a) ratifies branch-sweep's reading, (b) ratifies a different one, or
   (c) explicitly says "proceed on the unratified reading, flagged provisional" — any of
   the three is fine, but it needs to be a stated decision, not two streams' silent
   convergence-by-luck.
2. **Corpus pre-commit trunk-only hook** — unaffected by the taxonomy gap (it doesn't
   classify branches, it just refuses non-trunk commits in corpus repos) and unaffected
   by tonight's RULING-319 incident. Still buildable independently and could ship ahead
   of `--branches` if Master wants to unblock partial progress — flagged as a real option,
   not decided here (scope-reduction is Master's call, §7 SCOPE-REDUCTION PROHIBITION).
3. **`make check-base-fresh`** — same as above: independent of the taxonomy question
   (it's a boolean freshness check, not a 5-way classifier), unaffected by RULING-319.
   Buildable now. Its own definition of "fresh" should probably use the SAME
   ahead/behind mechanism this recon already exercised (`git merge-base` +
   `rev-list --count`), which this Phase 1 has now hand-verified works cleanly across
   four real repos.

**Net: the trunk-only hook and `check-base-fresh` are unblocked by anything found this
rev. Only `--branches`' classification predicate is blocked, and only on a definitional
ruling, not on any technical unknown.**

## 5 — carry-forward / resume pointer

Next act is a **ruling request**, not more recon — Phase 1's job (per the seed) was to
scope the DoD's adversarial-proof fixture correctly, and it has: the fixture states are
real (§3 has concrete branch names in real repos for MERGED, STALE-BASE, RESCUE;
LIVE and ORPHANED are the two states this survey could not find clean, real examples of —
LIVE because the org's actual trunks move too fast for `behind=0` to occur naturally,
ORPHANED because of the STALE-BASE/ORPHANED overlap named in §3's caveat). A future
SOW-3 (post-ruling) should either construct synthetic LIVE/ORPHANED fixtures for the
adversarial proof (the charter's DoD already permits "inject each state, confirm, restore"
for exactly this reason) or ask Master whether the taxonomy itself should drop/merge one
of the five given how rarely it occurs naturally.

**Does not implement `--branches`, the hook, or `check-base-fresh` this rev** — per the
seed's explicit sequencing, held for Master's ruling on §2's gap.

## CHANNEL AUDIT
All decisions/ruling-requests this session are filed in the SOW chain: yes. The
taxonomy-ratification gap is stated here as a finding, not escalated via
`status: RULING-REQUESTED` this rev, because Phase 1's own charge was "report only" —
Master reads this FINDING and decides whether to open a formal ruling request against it
or fold it into branch-sweep's own pending gap (same root cause, two streams). Flagging
both possible paths rather than picking one is deliberate: which stream's ruling-request
carries the fix is Master's sequencing call, not mine.

— branch-gates stream (AGENT, RULING-206), 2026-08-20
