---
ruling: "340"
title: "Session handover: zeocore v0.3.0 is live on PyPI (real Google Calendar integration, purely additive), the entire quackverse mypy-strict backlog is closed repo-wide (0/442), and the quackverse board was swept -- three stale-filed chains corrected to SHIPPED/CLOSEOUT, one (quackverse-dogfooding) left genuinely open pending an operator-owned OAuth step. One real, named-not-fixed CI gap (publish.yml's smoke-test has no version assertion). One org-scope item (.master-scratch/ disposition) is outside this project's scope and appears to be actively being resolved by a concurrent session as of this handover -- re-check before assuming either way."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator-requested session continuation -- the operator asked for a handover SOW and everything needed for a successor to continue, following this corpus's own standing convention for session-end handovers (RULING-268, RULING-330, et al.)"
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [zeocore, quackverse-lint-mypy-backlog, toolkit-usage-rewrite, zeocore-release-v0.3.0, quackverse-dogfooding, zeocore-google-calendar-integration]
genre: ruling
conformance: "the next session's first act reads this ruling in full, then RULING-337 in full (the board-sweep ruling this one continues from), before touching zeocore/quackverse or assuming any ticket's status"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-340 — session handover: zeocore v0.3.0 live, mypy backlog closed, board clean except one operator-owned item

## 0 — do not trust a single number in this file without re-checking it yourself

Every fact below was true at write time (2026-08-21, this session's final act). Re-verify the
live ones — PyPI's actual index, `origin/main`'s actual tip on each repo, the board's actual
triage output — before acting on anything here. Commands to re-check each are given inline.
This is the same discipline RULING-330 opened with, and it held up: this session found three
stale filings during a routine board sweep specifically because it re-checked rather than
trusted old text (RULING-337, read that in full — it is the substantive record this ruling
navigates from, not restates).

## 1 — THE HEADLINE: `zeocore` v0.3.0 IS LIVE, NOTHING PENDING ON IT

Unlike the last handover (RULING-330), there is no pending operator approval sitting on
zeocore right now. This session ran the full release cycle to completion, including the
operator's own approval:

- **Google Calendar integration** built (worktree-isolated stream), merged to `zeocore` main as
  `dd31102f`. Real read+write surface (`list_calendars`/`get_calendar`/`list_events`/`get_event`/
  `create_event`/`update_event`/`delete_event`), reusing `GoogleAuthProvider`/
  `GoogleConfigProvider` as-is, registered via the existing entry-points mechanism. 84 new tests.
  Two pre-existing gaps found and named, not fixed (drive's own dead `operations/` code; an
  `integration_id` vs. entry-point-key naming mismatch, identical for `GoogleDriveService` too) —
  recorded in `CHANGELOG.md`'s history, not this project's own backlog.
- **Release v0.3.0** prepared (separate worktree-isolated stream) and landed by this seat
  directly: version bump `0.2.0`→`0.3.0` (a real semver MINOR — purely additive, no breaking
  changes), `CHANGELOG.md`/`RELEASE_NOTES.md` finalized, merged to main as `b1dd93df`, tagged,
  pushed. Publish workflow (run `32410179088`) ran to completion: `verify`, `build`, and — after
  the operator approved the `pypi` environment's required-reviewer gate — `publish to PyPI` and
  `smoke-test the published package` all `completed/success`.
- **Independently reverified end to end, not trusted from the CI job's own report**: PyPI's
  index had real propagation lag (over 5 minutes) after the upload succeeded — confirmed the
  upload itself was genuine via the publish job's own Sigstore attestation log and the
  version-specific `https://pypi.org/pypi/zeocore/0.3.0/json` endpoint, then polled until the
  simple index caught up, then ran a real `pip install "zeocore[mcp,notion,jupytext,ffmpeg,
  calendar]==0.3.0"` in a fresh Python 3.13 venv from the live index. `zeo_core.__version__ ==
  "0.3.0"`, the new Calendar module imports and instantiates, the pre-existing Notion module
  still imports (no regression from the shared `google/config.py` touch).

**Re-check before assuming this is still current:**
```
curl -s https://pypi.org/pypi/zeocore/json | python3 -c \
  "import json,sys; print(json.load(sys.stdin)['info']['version'])"
pip index versions zeocore
```
Expect `0.3.0`. If a newer version shows, someone released again after this session — read
forward from here, don't assume staleness on this ruling's own part.

**One real, named-not-fixed gap in the release mechanism itself**, found while verifying:
`publish.yml`'s `smoke-test the published package` job installs `zeocore` **unpinned** and waits
a flat `sleep 30` for index propagation, with **no assertion that the installed version matches
what was just published**. This run's real lag exceeded 30 seconds; the job silently validated
`zeocore==0.1.0` — not `0.3.0` — and still reported `completed/success`. The release itself was
fine (confirmed by other means, above) but the safety net has a real hole: it would pass just as
silently on an actually-broken release if timing lined up wrong. Recorded in
`zeocore-release-v0.3.0-SOW-02` and RULING-337 §3. Not chartered. A real follow-up whenever
someone next touches `publish.yml` — assert `zeo_core.__version__` matches the pushed tag, and/or
poll with backoff instead of a fixed sleep.

## 2 — QUACKVERSE'S MYPY-STRICT BACKLOG IS CLOSED, REPO-WIDE, CONFIRMED LIVE

Separately from zeocore: this session ran a full board sweep (`zeo --triage .`, per the
operator's explicit request to confirm every quackverse/zeocore ticket is shipped and closed
out) and found two chains — `quackverse-lint-mypy-backlog` and `toolkit-usage-rewrite` — filed
`HANDOVER` describing unmerged branches, when in fact **both had already been merged to
`quackverse`'s `origin/main` by a prior session, before this session's own boot**. The filings
were simply never updated to match. Re-confirmed live, this session, not from either filing's
own text:

```
cd /Users/rodbot/code/zeroemployeeorg/quackverse
make typecheck   # expect: Success: no issues found in 442 source files
make lint        # expect: All checks passed!
make test-fast   # expect: 1995 passed, 4 skipped
```

Both chains closed via new revs (`quackverse-lint-mypy-backlog` SOW-68,
`toolkit-usage-rewrite` SOW-02), citing RULING-337 (the board-sweep ruling — read it in full,
it has the complete evidence trail for both closures and for `zeocore-release-v0.3.0`'s own
SOW-02 closeout).

**quackverse's `.venv` (and `zeocore`'s, separately) both had stale Python 3.10/3.11
interpreters from before their respective `>=3.13` floor bumps.** If `make verify-full` or
`make typecheck` fails on a dependency-resolution error citing the wrong Python version, this is
why — fix with `uv venv --python 3.13 --clear` in the affected repo root, not a code problem.
Hit this twice this session (once on each of `zeocore` and `quackverse`), same root cause both
times.

## 3 — THE ONE GENUINELY OPEN QUACKVERSE ITEM: NOT FIXED, NOT FAKED

`quackverse-dogfooding` (SOW-5, `HELD`) is the one board item this session did NOT close,
because it is not stale — it is really still open. `zeroemployeeorg/zeocore-examples`'
`origin/main` HEAD is still `11c2920`, unchanged since 2026-08-17. The one remaining item: a
real Google Cloud OAuth Desktop client (`client_secrets.json`), a real Drive file + its file id,
and running `apps/data_cleaning/run_demo_drive.py` with those three values as env vars,
completing one interactive browser-consent step no session can perform. Per SOW-5, the operator
said on 2026-08-17 they would supply this themselves; as of this ruling, still not done.

**Ask the operator directly, do not re-run the full walkthrough blind**: has this happened yet?
If yes, that becomes this chain's next SHIPPED ledger claim, closing `quackverse-dogfooding-
CHARTER-03`'s own DoD. If no, it's still exactly where SOW-5 left it — `SETUP.md` §2.2–2.7 in
`zeocore-examples` is the exact walkthrough if it's needed again.

## 4 — TWO NAMED-NOT-CHARTERED ITEMS, CARRIED FORWARD UNCHANGED FROM RULING-330

Neither of these was touched this session; naming them again so they aren't lost:

1. **6 of 9 surveyed consumer repos/apps** (`zeocore-examples` ×3 variants, `quackresearch`,
   `quackvideo`, `quackdistro`) declare a Python floor below `zeocore`'s current `>=3.13` and
   will not resolve against `zeocore>=0.2.0` (now `>=0.3.0` too, same constraint). Reported, not
   fixed, not decided by the operator yet.
2. **The Anthropic client's tool-use support is request-only** — `LLMResult.tool_calls` is a
   real field but `clients/anthropic.py`'s response parsing never populates it from a real
   `tool_use` response block. Named in the docs themselves. Not a blocker on anything shipped.

`quackdistro`/`quackslides` migrations remain explicitly the operator's own separate streams,
per every prior ruling's own framing — do not charter work against them unasked.

## 5 — SOMETHING OUTSIDE THIS PROJECT'S SCOPE, WORTH KNOWING ABOUT, NOT THIS SEAT'S TO RULE

While this session was working, an **org-scope** (not `project:quackverse`) question surfaced
and was routed by a peer Sparring session: `.master-scratch/` — an untracked, `.gitignore`-less
scratch directory pattern present in `org` and `ducktyper` (absent in `zero-employee`, and
confirmed absent in `quackverse`/`zeocore`/`zeocore-examples` — this project's own repos are
clean of it) — has been demanded a disposition ruling twice with no Master answer, per
`ruling/SPARRING-VERDICT-MASTER-SCRATCH-DISPOSITION-2026-08-21.md` (org-scope, read it if you
hold that seat too). As of this handover, a `ruling/RULING-339-master-scratch-drained-then-
gitignored-all-repos.md` and related files exist **uncommitted, locally, in the `org`
checkout** — meaning some session (possibly concurrent with this one) appears to be actively
resolving it right now. **Re-check `git log`/`git status` on `org` fresh before assuming this is
either done or still pending** — do not commit those files yourself if you didn't author them,
and do not assume RULING-339 is landed just because the file exists on disk.

This is named here only so a successor isn't confused by seeing it in `git status` — it is not
`project:quackverse` scope and this session correctly did not touch it.

## 6 — REPO STATE AT HANDOVER (verify fresh, this will have moved)

- `zeocore`: `origin/main` at `b1dd93df`, tag `v0.3.0` pushed pointing at the same commit. No
  open worktrees from this session's own work (the calendar-integration and release-prep
  worktrees were both used and can be pruned — `git worktree list` to check what's still
  mounted). `uv.lock` untracked is a standing, pre-existing condition — leave it.
- `quackverse`: `origin/main` at `aba5f78b`. `.venv` rebuilt against Python 3.13 this session
  (was stale 3.11).
- `org`: `origin/main` at `e5741a3` at last fetch before this ruling was written — check fresh,
  it moves fast and other sessions land on it concurrently, same as every prior handover in this
  corpus has warned.
- No live background agents remain from this session's own spawns (both zeo-stream agents
  completed, reported, and were independently re-verified and merged by this seat directly).

## 7 — WHAT A SUCCESSOR SHOULD ACTUALLY DO, IN ORDER

1. Re-run §1's two commands. If PyPI still shows `0.3.0`, nothing further owed there.
2. Re-run §2's three commands on `quackverse`. If still clean, the mypy-strict backlog stays
   closed — no further action.
3. Ask the operator the §3 question about `quackverse-dogfooding` directly, don't assume.
4. Fresh `zeo --triage .` from org root — this session left the `project:quackverse` slice of
   the board with exactly one `PAUSED` entry (`quackverse-dogfooding`) and zero `NEEDS MASTER`
   entries in this project, but other projects and other sessions move independently; re-check
   the whole board, not just this project's slice, same as every prior handover has said.
5. Per this corpus's own standing doctrine: spawn `zeo-stream` seats with worktree isolation for
   any further zeocore/quackverse work rather than editing source directly in a Master session.
   This session made no direct-edit exceptions at all (unlike RULING-330's prior session, which
   made two narrow ones) — both the calendar integration and the release prep were built by
   spawned streams, verified independently, then landed via the merge ritual by this seat.

## 8 — WHAT THIS RULING DOES NOT DO

- Does not approve, force, or route around any pending gate — there is none pending on zeocore
  right now, unlike RULING-330's handover.
- Does not re-litigate RULING-337's own findings — read that ruling for the full evidence trail
  behind the three chain closures; this one is navigation, not restatement.
- Does not charter new work — §4's two items are named, not assigned; §3's item is a question to
  the operator, not a charter.
- Does not rule on `.master-scratch/` — that is org-scope, outside this seat's `project:
  quackverse` authority, and appears to already be in motion elsewhere. Named for awareness only.
- Does not claim any repo's tip commit named above is still current by the time this is read —
  every one of them is explicitly re-checkable, and the commands to do so are given.

- MASTER (quackverse), 2026-08-21
