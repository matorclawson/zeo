---
ruling: "277"
title: "quackverse-lint-mypy-backlog round 28's five-stream parallel fan-out (core-adapters, github, google-drive, llms, pandoc-misc) landed on main in sequence, 190 to 29 mypy-strict errors, each independently gated by Master on-branch and post-merge before pushing, zero collisions across the file-disjoint partition. round27-1b-trial archived as superseded-not-landed (its own 2 findings independently duplicated, byte-identical, inside round28-drive's larger diff). Four genuine bugs found and flagged during the fan-out (not silently absorbed as mypy idioms, per this chain's own RULING-236 discipline) are adjudicated here: _dev/run_local.py's dead import, config/tooling/logger.py's dead import, core/serialization.py's dataclass-type-vs-instance asdict() gap, and pandoc/service.py's unguarded output_path -- all four authorized to fix directly, next round, using each site's own already-traced correct behavior, no further diagnosis owed. examples/toolkit_usage.py's 9 findings are NOT authorized for a mechanical fix -- they need a rewrite-or-remove decision against the current Doctrine-v3 tools API, scoped out of the mypy-backlog chain entirely and handed to a project-level SOW"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-61-round28-core-adapters-shipped-190-to-176-plus-three-bugs-found.md, quackverse-lint-mypy-backlog-SOW-64-round28-pandoc-tools-misc-cluster-shipped-190-to-147-plus-one-bug-found.md (or its corrected filename if renumbered), and the round27-1b-trial SOW pair's own recommendation to archive rather than land"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quackverse main HEAD resolves to a descendant of e8878622 with typecheck strictly lower than 29 once the four bugs below are fixed; each fix matches the idiom this ruling authorizes, not an invented alternative; toolkit_usage.py remains untouched by any lint-mypy-backlog round until a separate project-level ruling authorizes its rewrite or removal"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-277 — round 28 fan-out landed (190 → 29); four flagged bugs adjudicated; toolkit_usage.py scoped out of this chain

## 0 — what this ruling covers

This session ran `quackverse-lint-mypy-backlog` round 28 as a five-stream parallel fan-out
across file-disjoint clusters of the ~190-error mypy-strict surface — a departure from this
chain's prior one-stream-per-round serial pattern, adopted to go faster per the operator's own
explicit instruction this session. This ruling records the landing (§1), the round27-1b-trial
archival decision (§2), and adjudicates the four genuine bugs the fan-out's own streams found
and correctly declined to fix unilaterally (§3), plus scopes `examples/toolkit_usage.py` out of
this chain entirely (§4).

## 1 — landing record: five branches, sequential merges, zero collisions, gated 4x each

Each of the five round-28 streams (`core-adapters`, `github`, `google-drive`, `llms`,
`pandoc-misc`) worked a file-disjoint cluster in its own worktree, off `main` at `672ea439`.
Master independently re-verified every branch's four gates fresh before merging (not trusted
from any stream's own citation), merged `--no-ff` one at a time — rebasing each subsequent
branch onto the growing `main` before its own gate — gated again post-merge, then pushed:

| merge | commit | files | typecheck delta |
|---|---|---|---|
| core-adapters | `1978d8b1` | 8 | 190 → 176 |
| github | `9aed5c20` | 8 | 176 → 140 |
| google-drive | `f85dc26b` | 12 | 140 → 114 |
| llms | `4a5a96ec` | 16 | 114 → 72 |
| pandoc-misc | `e8878622` | 16 | 72 → 29 |

Every merge's post-merge gate matched its pre-merge branch gate exactly (lint GREEN,
test-fast 1981→1989 passed across the sequence as new regression tests were added by
individual streams, 0 failed throughout, coverage held 90.07–90.10% against the 90% floor
every step). No two branches touched the same file — confirmed both by Master's own
file-partition diff before spawning and by every subsequent rebase landing with zero
conflicts. Final state: `origin/main` at `e8878622`, **29 mypy-strict errors / 12 files**,
down from 190 at session start.

All five branches archived (tagged `archive/integrated/quackverse-lint-mypy-backlog-<branch>`,
pushed, local refs deleted only after independent `merge-base --is-ancestor` confirmation, not
`git branch -d`'s own heuristic alone) and worktrees removed.

## 2 — round27-1b-trial: archived as superseded-not-landed

`round27-1b-trial` (HEAD `e4495582`) was spawned to run a live trial-and-revert on the
Family-1B `join_path` coercion pair, per SOW-60 §3/§5. It executed correctly (190 → 188,
trial verdict KEEP) — but the parallel `round28-drive` stream, working the broader
`google/drive/` cluster and unaware of round27's own worktree at spawn time, independently
reached and applied the byte-identical `str(...)` fix at the same two sites, as one small part
of a much larger, already-landed diff. `round27-1b-trial`'s own two closing SOWs (self-filed,
including a self-caught `n:63` numbering collision, corrected without Master's intervention)
recommended archiving rather than landing, to avoid either a direct conflict or a silent
double-apply. **Ruling: recommendation accepted.** `round27-1b-trial` is tagged
`archive/superseded/quackverse-lint-mypy-backlog-round27-1b-trial`, its worktree removed, its
local branch ref deleted — its own trial-and-revert conclusion (1B is a safe, proven idiom)
stands as independently-confirmed evidence, credited in `round28-drive`'s own commit message,
even though the branch itself did not land.

## 3 — four genuine bugs found mid-fan-out: adjudicated, not left open

Per this chain's own RULING-236 disclosure discipline, four streams found bugs distinct from
routine type-annotation gaps and correctly declined to fix them unilaterally, flagging each in
their own SOW instead. Master independently re-read all four sites directly against live
source before ruling (not accepting any stream's characterization on citation alone):

**Bug 1 — `quack-core/src/quack_core/_dev/run_local.py:16`.** `from
quack_core.contracts.capabilities.demo import EchoRequest, echo_text`. Confirmed directly:
`demo/__init__.py`'s own docstring states *"DO NOT export implementations — they are for
reference/testing only"*, and its `__all__` lists only `EchoRequest`/`VideoRefRequest`.
`echo_text` lives in `demo/_impl.py`, never re-exported — this import would raise
`ImportError` the moment this dev-only orchestration script is actually run. Grepped: nothing
else imports this script.

**Ruling: authorized to fix.** Import `echo_text` from its true location
(`quack_core.contracts.capabilities.demo._impl`) directly, or — preferable, since the
package's own docstring explicitly marks `_impl` as internal/reference-only — treat this as a
signal the dev script itself should import from `_impl` with a comment acknowledging it's
reaching past the public boundary deliberately (a `_dev/`-only script is exactly the case that
docstring's own "for reference/testing only" carve-out anticipates). Either fix is acceptable;
prefer the one with the shorter diff. No further diagnosis owed — this is a mechanical
re-export/import-path fix, not a design fork.

**Bug 2 — `quack-core/src/quack_core/config/tooling/logger.py:94`.** `from
quack_core.core.logging import log_teaching as core_log_teaching`, inside a wrapper function.
Confirmed directly: `core/logging/__init__.py`'s `__all__` lists only
`get_logger`/`configure_logger`/`LOG_LEVELS`/`LogLevel`. `log_teaching` lives in
`core/logging/config.py`, never re-exported — same dead-import shape as Bug 1. Grepped: zero
callers of this wrapper anywhere in the codebase, which is why it has gone unnoticed.

**Ruling: authorized to fix.** Import `log_teaching` from its true location
(`quack_core.core.logging.config`) directly. If `core/logging/__init__.py`'s own `__all__` is
an intentional narrow public surface (plausible, matching Bug 1's package's own explicit
docstring convention), do not widen it just to satisfy this one internal wrapper — reach past
it directly with a citing comment, same shape as Bug 1's fix. No further diagnosis owed.

**Bug 3 — `quack-core/src/quack_core/core/serialization.py:196`.** `if is_dataclass(data):
return asdict(data)`. Confirmed directly (Python's own documented semantics, not assumed):
`is_dataclass()` returns `True` for both a dataclass *instance* and a dataclass *type*, but
`asdict()` accepts only instances and raises `TypeError` on a type argument.
`normalize_for_json`'s own `data: Any` parameter admits a dataclass type as a legal call from
any caller's perspective — a real reachable path, not hypothetical.

**Ruling: authorized to fix.** Narrow the guard to `if is_dataclass(data) and not
isinstance(data, type):` before calling `asdict(data)` — the standard, minimal-diff fix for
this exact stdlib gotcha. Whatever falls through (a bare dataclass *type* passed to this
function) should fall to `normalize_for_json`'s own next branch/fallback, not raise — confirm
by reading what already happens today when `is_dataclass(data)` is `False`, and match that
existing fallback behavior for the type-not-instance case rather than inventing new handling.
No further diagnosis owed.

**Bug 4 — `quack-core/src/quack_core/integrations/pandoc/service.py:328,366`.**
`html_to_markdown` and `markdown_to_docx` both accept `output_path: str | None = None`; when
`None`, the `if output_path:` guard skips resolution entirely and `None` flows unguarded into
`self.converter.convert_file(input_path, output_path, format)`, which requires `str`.
Confirmed directly: no default-path synthesis exists anywhere in either method.
`input_path` is guarded (required, no default); `output_path` is not, despite being optional
in the signature. Two existing tests call these methods without `output_path` and pass only
because the converter is fully mocked in that test — the real, unmocked path would raise
`TypeError`.

**Ruling: authorized to fix, with a specific default rule.** When `output_path` is `None`,
synthesize a default in the same directory as `input_path`, with the same base filename and
the target format's own conventional extension (`.md` for `html_to_markdown`, `.docx` for
`markdown_to_docx`) — this is the conventional default this class of converter method uses
elsewhere in this codebase (check `pandoc/operations/*.py` for an existing
`_resolve_output_path`-shaped helper before writing a new one; reuse if one already exists,
per this chain's own "match existing idiom, don't invent" discipline every round has followed).
Add a regression test exercising the `output_path=None` path against the real (not mocked)
converter, matching this chain's own established practice of testing a newly-guarded branch
rather than leaving it dead (round28-drive's own `test_resolve_file_details_mime_type_fallback`
is the precedent shape). If no existing default-path helper is found and the "same dir, same
basename, target extension" rule feels underspecified once the actual call sites are read,
that is grounds to file a narrower follow-up ruling-request with the specific ambiguity named
— but attempt the straightforward default first; this is very unlikely to need escalation.

## 4 — `examples/toolkit_usage.py`: scoped OUT of the lint-mypy-backlog chain entirely

Named independently by both `round28-core-adapters` (SOW-61 §2) and this fan-out's own recon
threads as a full architecture-generation-behind example: it imports `OutputFormatMixin`,
`QuackToolLifecycleMixin`, and `quack_core.workflow.output.YAMLOutputWriter`, none of which
exist in the current API — `quack_core.tools`'s own current `__init__.py` docstring states
explicitly *"NEVER import from: quack_core.workflow.* (doesn't exist anymore)"*. This is not a
type-annotation gap a mypy-backlog round's minimal-diff mandate can responsibly touch; it is a
rewrite-against-the-current-`BaseQuackTool`/`ToolContext`/`LifecycleMixin`-contract decision,
or a removal decision, either of which is genuine design work with its own scope.

**Ruling: `examples/toolkit_usage.py`'s 9 findings are not authorized for any fix inside
`quackverse-lint-mypy-backlog`.** This file is removed from that chain's own scope entirely,
effective immediately — no future round of this specific chain should charter it, mechanically
or otherwise. Whether to rewrite it against current Doctrine-v3 conventions or delete it
outright is a project-level product decision outside a lint-backlog chain's own charter; it
should be raised as its own `quackverse` SOW/ruling-request when someone has the standing to
make that call, not folded into mypy-count-reduction work. quackverse's mypy-strict count will
have a durable floor of 9 (this file's own finding count) until that separate decision is made
and acted on — this is expected and acceptable, not a chain failure.

## 5 — what this ruling does not do

- Does not itself fix any of the four bugs in §3 — authorizes a following stream/round to fix
  them directly, per each bug's own named fix shape, without further ruling-request round-trips.
- Does not rule on `examples/toolkit_usage.py`'s eventual fate (rewrite vs. remove) — only that
  the decision is out of this chain's scope, per §4.
- Does not touch `round28-google-mail` (a sixth stream spawned after this fan-out's own five
  landed, working the last untouched mechanical cluster) — that stream's own result is not yet
  in hand at this ruling's filing and will be adjudicated separately once it reports.
- Does not amend RULING-274/275/276's own standing conclusions on trunk-landing authority —
  this ruling's own landing (§1) was executed exactly per that lineage's conditions (gate
  before, gate after, sequential merges, Master's own act).

## 6 — reception, and the next act

1. A follow-up round fixes the four bugs named in §3, using each one's own authorized fix shape
   — no further diagnosis or ruling-request needed for any of the four.
2. `examples/toolkit_usage.py` is removed from this chain's own working surface (§4) — do not
   re-flag it in a future round's recon as if it were still an open question for this chain.
3. Once `round28-google-mail` (or its renamed successor) reports, a closeout SOW records its
   landing the same way §1 records this session's five, and quackverse's typecheck count is
   re-measured fresh — not assumed from any single branch's own solo delta.
4. Once the four bugs (§3) are fixed and google-mail lands, quackverse's mypy-strict count
   should sit at 9 (`examples/toolkit_usage.py` alone) — the durable floor this ruling
   establishes until §4's separate decision is made.

— MASTER (quackverse), 2026-08-17
