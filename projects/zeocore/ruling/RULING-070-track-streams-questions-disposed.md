---
ruling: "070"
title: "The closed-out track streams' open questions disposed — Track B's scope fork ruled on the merits (S1: own-changes scope, runner debt to its own charter), Track A's and Track C's requests closed moot-superseded-by-events with their closing commits named"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: quackverse/sow/track-b/SOW-TrackB-forward-fixes-Rev6.md
created: 2026-07-23
updated: 2026-07-23
landing_commit: self
cosign: "project-scope, Master-final (RULING-021 §1). §1 answers a fork posed in the asking SOW's own §C. §2-§3 close rows on terminal-state ground, not on question content. Citations of integers ≤045 are project-qualified per RULING-047 §1."
binds: [quackverse, quackverse-track-A, quackverse-track-B, quackverse-track-C]
genre: ruling
---

# The closed-out track streams' open questions, disposed

## Why this ruling exists
The board carries four OPEN rows for streams that merged and went offline on 2026-07-12:
`track-A` SOW-18 and SOW-19, `track-B` SOW-6, `track-C` SOW-3. A request is closed by a RULING and
by nothing else — not by a later SOW, and not by the stream ceasing to exist. Left unruled they
render OPEN forever, inflating the board and telling a reader that live forks fence directions no
one is building in. One of the four deserves an answer on its merits; three close on events. Both
are real verdicts.

`[BYTES-READ: track-b/SOW-TrackB-forward-fixes-Rev6.md §A-§C (the instrument correction, the
attribution table's bottom line, the S1 fork statement) and track-a/SOW-TrackA-core-fs-completion-
Rev18.md frontmatter + ledger + §A, both this session. NOT read: Rev-18's "R-A" body, Rev-19, and
track-c Rev-3's fork text — §2 and §3 rest on terminal state, not on question content, and §4 says
plainly what that means.]`

## §1 — track-B SOW-6: ruled on the merits. Option S1 is correct and is RATIFIED.
The fork as the stream posed it: does "done" for Track B mean gate-clean over *its own two changes*
(S1), or gate-clean over all of `quack-runner/src` (~90 items: 10 format, 70 ruff, ~13 real-type, 7
broken-test-collection) that packaging merely made VISIBLE?

**RULED: S1.** Track B's scope is its own changes — `config.py:23` and the runner `pyproject.toml` —
gate-clean for the files it touched, plus its two regression tests (import-origin for Item 1,
hack-free-import for Item 2) in a NEW test file rather than the broken pre-existing suite.

**WHY, so it is not re-litigated.** The stream's own attribution table is the ground: *neither of its
two changes introduces a single red.* The ~90 items pre-date it and were authored elsewhere.
Absorbing them because a packaging change made them visible would convert a small forward-fixes
stream into a legacy-hardening program — the scope explosion §7 bans, and unfalsifiable scope for
the stream that inherits it. **Visibility is not authorship.** A stream that surfaces pre-existing
debt has done the fleet a service; it has not thereby acquired the debt.

**Where the runner debt went (as ruled, and as executed):** to its own charter,
`quack-runner-hardening` — bring the legacy runner to gate standard, with the gate scope growing to
cover the runner only under that charter. This ruling ratifies that routing.

**Also ratified, for the record:** the stream's §A instrument correction. Rev-5's "gate dies at
format-check" was `No module named ruff` — the dev toolchain was absent from the worktree venv, so
format-check/ruff/mypy did not run, they were MISSING. **A missing instrument reads as neither pass
nor fail** (§6). The stream caught it, ran `make install-dev`, re-measured, and avoided reporting a
false-red foreign gate failure. That is the doctrine working; it is recorded here so the next stream
inherits the tell.

## §2 — track-A SOW-18 and SOW-19: CLOSED, moot-superseded-by-events.
Rev 18 filed RULING-REQUESTED with its cleanup gate-proven (cold `mypy --strict --no-incremental -p
quack_core.core.fs` → 41 files clean, 38→0) but `commit: pending-uncommitted-working-tree`, held on a
Master ruling. **The hold was released by events and the work landed:** Track A continued through
Revs 19–22, was rebased and merged at `33126122`, and filed its CLOSEOUT at `2646c6c6` before going
offline. A commit-hold on a stream that has since committed, merged, and closed out is not a live
question; both rows close.

## §3 — track-C SOW-3: CLOSED, moot-superseded-by-events.
Track C merged at `2646c6c6` and filed its CLOSEOUT; its four import-linter directionality contracts
ran as Track A's migration audit at merge (4 kept, 0 broken). The stream is offline. The row closes
on the same ground as §2.

## §4 — What this ruling does NOT do (the honest limit on §2 and §3)
§2 and §3 close BOARD ROWS on terminal-state ground: an offline, merged, closed-out stream has no
live decision to fence. They do **not** adjudicate whatever those requests contained — Rev-18's
"R-A" body and track-C Rev-3's fork text were not read to EOF for this filing. **If either held a
durable DOCTRINE question** (a gate-definition rule outliving its asking stream, say) **that question
is not answered here and must be re-raised fresh, on its own merits, by whoever still needs it** — it
must not be resurrected by citing a closed stream's SOW as though this ruling had decided it.
Closing a row is not answering a question, and this ruling says which it did for each.

## §5 — Citation form
Per RULING-047 §1, integers with multiple landed occupants are cited project-qualified, and integers
≤045 are qualified as hygiene: `quackverse/RULING-041`, `quackverse/RULING-034`,
`quackverse/RULING-025`. This ruling's own integer is single-occupant at filing (verified by
`git ls-tree origin/main` enumeration in the landing block, per RULING-047 §4's interim rule).

## Execution it clears
Nothing to build — all three streams are offline and merged. Four board rows close. The
`quack-runner-hardening` charter carries the runner debt S1 declined, and is spawned at Master's
discretion under one-stream-until-green.
