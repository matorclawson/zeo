---
ruling: "337"
title: "Board sweep across every quackverse/zeocore chain per operator request ('make sure all status and tickets are shipped and closed out'): three chains were already landed on live main/PyPI by a prior session but never had their filings updated past HANDOVER/HELD -- independently reverified against real, live state (not the stale filings' own text) and closed here. One chain (quackverse-dogfooding) remains genuinely open, correctly, waiting on an operator-owned credential step no session can perform."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "operator directive, 2026-08-20: 'go through your board and make sure that all status and ticket for zeocore, former quackverse, are now shipped and closedout'"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [quackverse-lint-mypy-backlog, toolkit-usage-rewrite, zeocore-release-v0.3.0, quackverse-dogfooding]
genre: ruling
conformance: "quackverse-lint-mypy-backlog SOW-67 and toolkit-usage-rewrite SOW-01 both re-filed with status: SHIPPED / lifecycle: CLOSEOUT citing this ruling; zeocore-release-v0.3.0 SOW-01 re-filed status: SHIPPED / lifecycle: CLOSEOUT citing this ruling and the live PyPI release; quackverse-dogfooding SOW-05 left untouched (genuinely open, not stale) with the operator asked directly whether the credential step happened"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-337 — quackverse board sweep: three chains SHIPPED-but-unfiled, closed; one genuinely open, named not faked

## 0 — the ask, and the method

The operator asked for a full board sweep of every zeocore/quackverse chain to confirm shipped
and closed-out status. Per this seat's own standing discipline (a stream's or a stale filing's
own text is a claim, not a receipt), every chain below was checked against **live, current
repo/PyPI state**, not against what its own SOW frontmatter claims — the two disagreed for three
of the four chains checked, in the same direction each time (real work landed on `main`/PyPI in
a prior session; the SOW filing recording that work was never updated past `HANDOVER`/`HELD` to
reflect it).

`zeo --triage .` (run fresh, `org` at `94cd7e9`) surfaced exactly four `project:quackverse`
chains in `PAUSED`: `quackverse-dogfooding` SOW-5, `quackverse-lint-mypy-backlog` SOW-67,
`toolkit-usage-rewrite` SOW-1, `zeocore-release-v0.3.0` SOW-1. All four read in full below.

## 1 — `quackverse-lint-mypy-backlog` SOW-67: stale filing, real work landed, chain fully closed

SOW-67's own frontmatter (`status: HANDOVER`, `standdown_cause: RELIEVED`) describes a branch
(`quackverse-lint-mypy-backlog/round29-authorized-bugs`, commit `b29f082e`) as committed but
**not pushed, not merged** — "Master lands it" is the SOW's own stated next act.

This is stale. `git log --oneline --all` on `quackverse` shows `b29f082e`'s content already
landed as `06c6388c` ("fix: RULING-277 SS3 four authorized bugs -- 29 to 24 mypy errors") and
merged as `b464396d` ("Merge quackverse-lint-mypy-backlog round29-authorized-bugs...14 to 9"),
both already on `origin/main` at session boot, from a prior session this one did not run.

**Independently reverified live, this session, not taken from any filing's text:**
- `make setup` rebuilt against Python 3.13 (stale 3.11 `.venv` cleared and recreated — the same
  drift pattern found and fixed on `zeocore` earlier this session).
- `make typecheck`: **`Success: no issues found in 442 source files`** — the repo-wide
  mypy-strict floor is genuinely **0**, matching both this chain's own predicted target
  (RULING-277 S6) and `toolkit-usage-rewrite`'s own claimed result (§2 below).
- `make lint`: `All checks passed!`
- `make test-fast`: `1995 passed, 4 skipped, 1 warning` — matching SOW-67's own cited baseline
  exactly, no regression.

**Ruled:** `quackverse-lint-mypy-backlog` chain is CLOSED. RULING-277 S6's predicted floor (9,
`examples/toolkit_usage.py` alone) is reached and then closed entirely by `toolkit-usage-rewrite`
landing (§2) — the chain has no further known scope. SOW-67 re-filed `status: SHIPPED` /
`lifecycle: CLOSEOUT`, citing this ruling and the live `442 source files, 0 issues` result as its
closing check, superseding its own stale `HANDOVER`/`RELIEVED` framing without rewriting its
substantive ledger (which was and remains accurate — only the "not yet landed" framing was
stale).

## 2 — `toolkit-usage-rewrite` SOW-01: stale filing, real work landed, mypy-strict genuinely 0

Same shape of staleness. SOW-01's own frontmatter (`status: HANDOVER`, commit `c461304f`,
"NOT pushed... Master lands it") describes work not yet merged. `git log` shows `c461304f`
already merged as `aba5f78b` ("Merge quackverse-toolkit-usage-rewrite... typecheck 9 to 0"),
present on `origin/main` at this session's boot, landed by a prior session.

**Independently reverified live, this session:** the same `make typecheck` run in §1 above
(`Success: no issues found in 442 source files`) is this chain's own closing evidence too — its
`done_when` explicitly named "typecheck 0 repo-wide" as the bar, and that bar is met, confirmed
against real live source, not the SOW's own citation of it.

Did not re-run the example script's own behavioral proof (`python examples/toolkit_usage.py`
against a real JSON fixture) — SOW-01's own ledger already documents that check was run
directly against the real, unmocked API and produced correct output (§ledger claim
`rewrite-preserves-all-four-teaching-goals-except-one-explicitly-dropped-not-faked`); re-running
it would only be re-deriving a fact this ruling's own live typecheck/lint/test sweep already
corroborates indirectly (the file imports and typechecks cleanly against the same live source
tree used for both checks).

**Ruled:** CLOSED. SOW-01 re-filed `status: SHIPPED` / `lifecycle: CLOSEOUT`, citing this ruling.
Its own `next_three_acts` third item — "quackverse-lint-mypy-backlog's own closeout SOW/ruling
recording [the chain] has no further known scope" — is answered directly by §1 above.

## 3 — `zeocore-release-v0.3.0` SOW-01: stale filing, work landed BY THIS SESSION, PyPI live

Distinct from §1/§2 in one respect: this session itself did the landing (not a prior session).
SOW-01's own frontmatter (`status: HELD`, `standdown_cause: DOD-MET`, `next_three_acts`: review
PR #2, merge + gate main, cut+push the tag) predates this session's own merge-ritual work,
performed directly and independently verified earlier this session:

- PR #2 reviewed, diff inspected directly (`git diff --stat`/`git diff` on `config.py`,
  `pyproject.toml`, `src/zeo_core/__init__.py` — matched exactly what the branch's own SOW
  described, no surprises).
- Rebased (no-op, already current), gated on the branch (fresh `.venv` rebuilt against 3.13,
  `make verify-full`: 2431 passed, 4 skipped, coverage 90.05%, zero `FAILED` lines grep-verified).
- Merged `--no-ff` to `zeocore` main as `b1dd93df`, gated again on main (same clean result),
  pushed.
- Tag `v0.3.0` cut and pushed, pointing at `b1dd93df`.
- Publish workflow run `32410179088` watched: `verify before publish` and `build sdist + wheel`
  green, `publish to PyPI` paused on the operator-reviewer gate exactly as `v0.2.0` was, operator
  approved it, `publish to PyPI` and `smoke-test the published package` both
  `completed/success`.
- **Behaviorally reverified live**, not trusted from the CI job's own (later found partially
  defective, see below) smoke test: fresh Python 3.13 venv, real
  `pip install "zeocore[mcp,notion,jupytext,ffmpeg,calendar]==0.3.0"` from the live PyPI index,
  `zeo_core.__version__ == "0.3.0"` confirmed, `GoogleCalendarService`/`create_integration`
  import and instantiate, `NotionIntegration` still imports (no regression from the shared
  `google/config.py` touch two releases carried).

**One real defect found and named, not silently absorbed, while verifying this release:** the
`smoke-test the published package` CI job installs `zeocore` unpinned and waits a flat `sleep
30` for PyPI index propagation, with no assertion that the installed version actually matches
what the workflow just published. This run's real propagation lag exceeded 30 seconds; the job
installed and validated `zeocore==0.1.0` — not `0.3.0` — and still reported
`completed/success`. The upload itself was independently confirmed genuinely successful (real
Sigstore attestations, `https://pypi.org/project/zeocore/0.3.0/` returns 200, the
version-specific JSON endpoint confirms `0.3.0`) — this is a real gate weakness in the smoke
test's own design, not a failed release. Named here for the same reason RULING-323 named Defects
A/B rather than fix them inline: outside this release's own chartered scope, a real follow-up
for whoever next touches `publish.yml` (assert `zeo_core.__version__` matches the tag; poll with
backoff instead of a fixed sleep).

**Ruled:** CLOSED. `zeocore` `v0.3.0` is genuinely live, verified independently start to finish.
SOW-01 re-filed `status: SHIPPED` / `lifecycle: CLOSEOUT`, citing this ruling, the merge commits
(`dd31102f` calendar, `b1dd93df` release), the tag, and the live PyPI URL as its closing
evidence.

## 4 — `quackverse-dogfooding` SOW-5: genuinely open, correctly, not touched

Unlike the three chains above, this one's `HELD` status is accurate, not stale. Checked live:
`zeroemployeeorg/zeocore-examples`'s `origin/main` HEAD is still `11c2920`, unchanged since
SOW-5 was filed on 2026-08-17. The one remaining item SOW-5 names — the operator personally
running `apps/data_cleaning/run_demo_drive.py` with a real Google Cloud OAuth Desktop client,
completing one interactive browser-consent step no session can perform — has not happened; no
new commit, no new SOW revision, nothing to indicate it ran.

**Not ruled closed.** Manufacturing a closeout here would misrepresent real state to satisfy the
board-sweep request's letter over its substance. Per SOW-5's own §2, a fresh session's first act
on this chain should be to ask the operator directly whether they completed the credential step
— not re-ask the full walkthrough if it's already done, not assume it's done if they haven't
said so. This ruling does that asking in its own reception section (§6).

## 5 — what this ruling does not do

- Does not touch `quackdistro`, `quackslides`, or any consumer-repo migration — none of the four
  chains checked involve them.
- Does not re-litigate `DESIGN-01`/`DESIGN-02` (still `OPEN` per `quackverse-dogfooding`'s own
  chain) — those remain a future resolution round's act, unchanged by this ruling.
- Does not fix the smoke-test propagation-assertion gap named in §3 — named, not fixed, per
  circle-of-control, same discipline as RULING-323 §3's Defects A/B.
- Does not touch any `project:ducktyper` chain — the board's other `PAUSED`/`NEEDS MASTER`
  entries this same triage run surfaced are outside `project:quackverse` scope and not this
  ruling's concern.

## 6 — reception

**To the operator:** three of the four paused quackverse chains were already fully done — two by
a prior session, one by this one — and are closed by this ruling. The fourth,
`quackverse-dogfooding`, is still waiting specifically on you: a real Google Cloud OAuth Desktop
client (`client_secrets.json`), a real Drive file + its file id, and running
`apps/data_cleaning/run_demo_drive.py` with those three values, completing one interactive
browser-consent step (`SETUP.md` §2.2–2.7 in `zeocore-examples` is the exact walkthrough). Per
SOW-5 you said you'd supply this yourself on 2026-08-17; as of this ruling it has not yet
happened. Let me know if you'd like to do it now, or if the item should be re-scoped/dropped.

- MASTER (quackverse), 2026-08-20
