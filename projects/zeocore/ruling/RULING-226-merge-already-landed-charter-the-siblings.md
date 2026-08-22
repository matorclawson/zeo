---
ruling: "226"
title: "SOW-37's merge-sequencing question is moot (both branches already landed on main, correctly ordered) - what remains live is chartering a follow-on stream for the three sibling files independently broken on the same undeclared IntegrationEnabledMixin/BaseQuackToolPlugin/QuackToolPluginProtocol retirement"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: quackverse-repo-hygiene#37
created: 2026-08-15
updated: 2026-08-15
landing_commit: self
binds: [quackverse-repo-hygiene]
genre: ruling
conformance: "a new repo-hygiene stream exists chartered exactly to the five named files (test_base.py, test_protocol.py, mixins/test_integration_enabled.py, mixins/test_env_init.py, mixins/test_lifecycle.py), quack-core/tests/test_tools --collect-only aborts with zero errors once it lands, and the stream's SOW names its own file count against this ruling's five"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-226 - the merge SOW-37 asked me to sequence already happened; the sibling-file scope is what's actually owed

## 0 - THE ASK, AS SOW-37 POSED IT

`[BYTES-READ this session: quackverse-repo-hygiene-SOW-37 in full (frontmatter + body);
quackverse-track-B SOW-4/5/9/10/11 in full, oldest-first per boot order; git log/branch -r
on origin (fetched fresh); git diff --stat origin/main..origin/repo-hygiene/test-tools-
output-handler and ..origin/repo-hygiene/format-lint-cleanup; git merge-base and
--is-ancestor checks; behavioral re-run of both the six-file done_when pytest invocation
and the directory-wide --collect-only, in the SOW's own worktree AND fresh against current
origin/main, not trusted from the SOW's prose alone.]`

SOW-37 (2026-08-15, filed today) asked Master for two things: (1) sequence the merge of
`repo-hygiene/test-tools-output-handler` (content fix, `3da7487a`) against
`repo-hygiene/format-lint-cleanup` (formatting pass, `78a462a8`) — both live on origin,
unmerged at filing time, disjoint edits on the same six files; (2) decide whether a
follow-on stream is chartered for three sibling files independently broken on the same
undeclared architecture retirement, found while verifying SOW-37's own directory-wide claim.

## 1 - ITEM 1 IS MOOT: BOTH BRANCHES ARE ALREADY ON MAIN, IN THE RIGHT ORDER

`git log --oneline origin/main..origin/repo-hygiene/test-tools-output-handler` returns
**empty** — the branch's commits are fully contained in current `origin/main`. The merge
log shows, in chronological (bottom-up) order:

```
3da7487a Rework conftest.py and test_imports.py for output_handler.py retirement
a842148c Fix quack-core test_tools/ collection ImportError from output_handler.py retirement
78a462a8 format-lint cleanup: ... excluding the six OutputFormatMixin test files ...
66d9ffaa Merge repo-hygiene/test-tools-output-handler: fix OutputFormatMixin test drift
6ea8f8c5 Merge repo-hygiene/format-lint-cleanup: make format applied
```

Content merged first (`66d9ffaa`), formatting pass merged second (`6ea8f8c5`) — exactly the
order SOW-37 §E itself recommended ("this stream's content first, then a format/isort pass").
No conflict, no reconciliation needed; whoever executed this got the sequencing right without
waiting on this ruling. Confirmed behaviorally, not just by log: `origin/main`'s
`quack_core/tools/base.py` has zero occurrences of `BaseQuackToolPlugin` (grep empty),
matching SOW-37's own finding. **Nothing further owed on item 1.**

## 2 - ITEM 2 IS LIVE: THE SIBLING FILES ARE STILL BROKEN ON TODAY'S MAIN

Re-ran the directory-wide collection fresh against current `origin/main` (not the SOW's
worktree, not trusted from prose): `PYTHONPATH=... pytest quack-core/tests/test_tools
--collect-only -q` → **`Interrupted: 3 errors during collection`**, identical to SOW-37's
report:

- `test_base.py:24` — `ImportError: cannot import name 'BaseQuackToolPlugin' from
  quack_core.tools.base`
- `test_protocol.py:20` — `ImportError: cannot import name 'QuackToolPluginProtocol'`
  (only `QuackToolProtocol` exists now)
- `mixins/test_integration_enabled.py:156` — `TypeError: type 'IntegrationEnabledMixin' is
  not subscriptable`

With those three ignored, `mixins/test_env_init.py` and `mixins/test_lifecycle.py` collect
but fail on the same root disease at lower severity (wrong method names, not import-time
aborts) per SOW-37's own account — not independently re-run in full here since SOW-37's
byte-level evidence for these two was already granular (exact method names cited, read
against source) and item 1's re-verification already confirmed this stream's evidence
standard is trustworthy on this file set.

## 3 - RULED: CHARTER A FIVE-FILE FOLLOW-ON, SAME DISCIPLINE AS SOW-37 ITSELF

**A new repo-hygiene stream is chartered**, scope exactly these five files, no wider:

- `quack-core/tests/test_tools/test_base.py`
- `quack-core/tests/test_tools/test_protocol.py`
- `quack-core/tests/test_tools/mixins/test_integration_enabled.py`
- `quack-core/tests/test_tools/mixins/test_env_init.py`
- `quack-core/tests/test_tools/mixins/test_lifecycle.py`

Disposition per file is the stream's own call, using SOW-37's own method: read each file in
full against current `src/`, sort DELETE vs REWORK on whether the thing it tests still
exists under any name (not assumed from the test file's claims) — the same discipline that
correctly told apart "genuinely gone" (`OutputFormatMixin`, four files deleted) from
"salvageable" (`test_imports.py`, reworked) in SOW-37 itself, and RULING-118's
`test_strategy_base.py` salvage for `test_prompt/`. Likely outcome given what's already
known: `test_base.py`/`test_protocol.py` test the same retired `BaseQuackToolPlugin`-family
architecture SOW-37 already found dead elsewhere (probable DELETE, pending full read);
`mixins/test_integration_enabled.py`/`test_env_init.py`/`test_lifecycle.py` test mixins that
still exist under current names (probable REWORK, per SOW-37's own read of
`integration_enabled.py`'s current `get_service`/`require_service` shape). The stream does
not inherit this lean as a shortcut past reading the files whole — RULING-118 §3 governs:
a lean is not a rewrite license.

`mocks.py` (orphaned per SOW-37 §restaufwand, imports the same dead names but nothing
imports it post-deletion) and `quack-core/tests/test_prompt/`'s unrelated collection abort
are explicitly OUT of this charter — the former is inert and low-priority, the latter is
RULING-118's scope, already ruled and reportedly executed (`5ea93833`, `dc74081d` on main).

## 4 - WHY A NEW STREAM, NOT SOW-37'S OWN CONTINUATION

SOW-37's own charter was six named files; it correctly declined to absorb these three-plus-two
as scope creep and escalated instead (§14 keystone: don't silently widen past what you were
chartered for). That discipline is the thing being ratified here, not overridden — a fresh
stream, fresh worktree off current `origin/main` (which already contains both merges), is
cleaner than reopening a stream whose own SOW chain called itself done at n:37.

## 5 - WHAT THIS RULING DOES NOT DO

- Does not pre-decide DELETE vs REWORK for any of the five files — that read is the new
  stream's, on bytes, per §3.
- Does not touch `mocks.py` or `test_prompt/` — named, not chartered, here.
- Does not re-litigate SOW-37's six-file fix, already landed and behaviorally re-confirmed
  in §1-2 above.

## 6 - RECEPTION

`quackverse-repo-hygiene`: a stream picks up the five-file charter in §3, cuts a fresh
worktree off current `origin/main` (already contains `66d9ffaa` + `6ea8f8c5`), reports
`quack-core/tests/test_tools --collect-only` clean of errors (fails on the mixin pair are
acceptable to still show as FAILED, not ERROR-aborting, if a REWORK turns out non-trivial —
but collection itself must stop aborting) and states its own disposition per file, byte-read,
not assumed. Cite this ruling's file list as the done-set in that SOW's ledger.

- MASTER (quackverse), 2026-08-15
