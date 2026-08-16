---
sow: quackverse-test-fix-paths-plugins
project: quackverse
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md
status: FINDING
lifecycle: RECON
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/test-fix-paths-plugins
branch: main
last_host: rodbot
last_head_sow_repo: e10a8605b08d5861b3ba5d7604f7784c20dfb0e7
last_head_work_repo: b7af4c7ea271f0bfa2ff6e9ae6963e6986a5352f
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Test was wrong' projects/quackverse/sow/test-fix-paths-plugins/quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md → hit at line 106"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep and live-repo cross-check (git merge-base --is-ancestor), not make verify"
---

# RECON — quackverse-test-fix-paths-plugins chain archaeology (RULING-241)

**Chain read: 1 file, to EOF this session.**
`quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md` (146 lines), schema-era
(`schema_rev: 17`), `lifecycle: CLOSEOUT-RECORD`, `status: SHIPPED`. Birth order is trivial — one
file, one commit: `git log --diff-filter=A --format='%h %ad %s' --date=short -- projects/quackverse/sow/test-fix-paths-plugins/`
returns a single hit, `3e8bdea 2026-08-16 quackverse-test-fix-paths-plugins SOW-1: baseline 135 to
87 failed, all five owned clusters ... at zero, root cause for test_paths confirmed and falsified
as pre-existing not a regression`. This stream is already board-visible (`STATE.md`: `quackverse |
quackverse-test-fix-paths-plugins | 1 | SHIPPED | CLOSEOUT-RECORD | 2026-08-16`) — RESTING, not
dark. Per the spawning instructions this recon is read-only archaeology filed as this chain's own
next rev; no stub is filed and the RESTING status is not touched.

**Inbox / diary.** `zeo --inbox test-fix-paths-plugins`: 1 document, all readable, 0 truly open ·
0 answered-by-ruling · 0 resolved · 0 by-supersession — nothing was ever asked of a ruling by this
chain. `learnings/test-fix-paths-plugins/` does not exist at the fleet-wide root (checked, absent).

## 3a. DoD as first stated, and what the last (only) rev claims

- DoD, stated once, in the stream-identity echo (SOW-1:62): "drive `test_paths`, `test_plugins`,
  `test_config`, `test_contracts`, `test_adapters` from their measured baseline failures to 0,
  diagnosing test-vs-code for each, with zero regressions elsewhere in `make test`."
- The ledger (SOW-1:21-56) claims all six work exactly to that shape: five `SHIPPED` per-cluster
  claims each citing a component-gate pytest run plus a shared `full-suite-zero-regressions`
  `SHIPPED` claim (SOW-1:47-51, baseline 135 failed / 1063 passed / 4 skipped / 14 errors → final
  87 failed / 1108 passed / 4 skipped / 14 errors, zero owned-cluster `FAILED` lines in the
  after-log), plus one `FINDING`-state claim for the `test_paths` root-cause diagnosis
  (SOW-1:52-56).
- The Resume Pointer (SOW-1:141-145) is the chain's own last word: "This chain's work is done and
  green; no open ruling-request. A resuming Claude ... starts from
  `origin/quackverse-test-fix-paths-plugins/main @ 122b4377` ... and would only have work if Master
  requests changes on this branch before merge, or charters the 8-method `PathService` surface as
  new work." The chain explicitly frames itself as **pre-merge** at time of filing.
- **This session's live-repo cross-check contradicts the pre-merge framing — in the chain's favor,
  not against it.** None of the five ledger commit SHAs (`75666da2`, `b65efe39`, `dc662af8`,
  `486b5688`, `122b4377`) are reachable from `origin/main`
  (`git merge-base --is-ancestor <sha> origin/main` → `no`, all five, this session). But the branch
  HAS landed: `origin/main` contains merge commit `09387604` ("Merge
  quackverse-test-fix-paths-plugins: 48 tests fixed (135->87 failed), zero regressions, four real
  production bugs fixed"), whose second parent `b7af4c7e` IS an ancestor of `origin/main`, and
  whose five component commits (`85836093`, `a5ad7be0`, `35ce48c8`, `00fe29b2`, `b7af4c7e`) are a
  byte-identical rebase of the ledger's five originals — spot-checked:
  `diff <(git show 75666da2 -- quack-core/src/quack_core/core/jobs.py) <(git show 85836093 -- quack-core/src/quack_core/core/jobs.py)`
  differs only in the commit-object hash line. **Net: the DoD was genuinely met and genuinely
  merged to `main` (after this SOW was filed, same session-day); the ledger's own five `commit:`
  SHAs are pre-rebase identifiers no longer reachable from any live ref** — the identical
  citation-currency pattern independently found in the sibling `paths-resolver-fix` chain's own
  archaeology (`projects/quackverse/sow/paths-resolver-fix/quackverse-paths-resolver-fix-SOW-2-archaeology-recon.md:78-83`).

## 3b. Ideas raised then dropped

Single-rev chain (N=1) — there is no next rev of THIS chain to check a carry-forward against
directly (this RECON is that next rev, and it is archaeology, not design work). Four items were
raised in "Escalation-worthy findings for Master" (SOW-1:134-139) and none of them re-appear
anywhere else in this chain (there is no later rev to drop them from — they were simply never
picked up as ledger items):

- **Finding 1, "Remote moved"** (SOW-1:136): `origin` (`sovereignagents/quackverse`) redirects to
  `git@github.com:zeroemployeeorg/quackverse.git`; flagged for a fleet-wide canonical-remote
  ruling. `grep -rli "remote moved\|repository moved\|canonical remote" projects/quackverse/ruling/*.md`
  → zero hits. No ruling landed.
- **Finding 2, `test_dependency_boundaries.py` denylist gap** (SOW-1:137): the forbidden-imports
  guard lists `"quack_core.lib"` but didn't catch `core/jobs.py`'s stale lazy import because it was
  inside a function body. `grep -rli "test_dependency_boundaries" projects/quackverse/ruling/*.md`
  → zero hits; the same string appears in three unrelated `lint-mypy-backlog`/`contracts-media-fix`
  SOWs with no connection to this finding. No ruling landed, no fix traced.
- **Finding 3, the 8-method `PathService`/`PathResolver` surface** (SOW-1:119, 138) — "a real
  design question (build it as new work, or leave the narrower API as final) that deserves a
  ruling if anyone wants that coverage back." No ruling names this stream or this design question
  directly. **But the underlying class of bug it names — code calling `core.paths.service` as if
  it exposed module-level free functions instead of `PathService` instance methods — resurfaced
  independently, repeatedly, in PRODUCTION code (not tests) across four later rulings:
  `RULING-238` (google/mail/service.py:194), `RULING-240` (google/drive/service.py, RULING-238's
  own precedent citation found wrong), `RULING-243`, and `RULING-245` (drive/mail, ninth and tenth
  in the family).** Every one of them resolves with the SAME disposition this chain independently
  chose at SOW-1:106-119 ("Test was wrong... rewrote to exercise the same capability through the
  real, shipped, narrower API rather than invent new public surface") — instantiate `PathService`
  and call the instance method, never grow a module-level API. `grep -rl "test-fix-paths-plugins"
  projects/quackverse/ruling/*.md` → zero hits: none of RULING-238/240/243/245 cite this chain by
  name, despite converging on its exact resolution independently, four more times.
- **Finding 4, `resolver.py::_find_source_directory` dead-code condition** (SOW-1:115, 139): named
  as "minor, but real," step-2 unreachable whenever `start_dir` is nested under an ancestor named
  `src`. `grep -rli "_find_source_directory" projects/quackverse/ruling/*.md projects/quackverse/sow/*/*.md`
  (excluding this chain's own file) → zero hits. Not picked up anywhere in the corpus.

## 3c. Claims asserted without a check

- **The reconciliation-math paragraph** (SOW-1:84) walks baseline-collected (1198) minus 3 removed
  tests to final-collected (1199) and asserts the delta "reconciles," but carries no ledger `check:`
  line of its own (distinct from the six ledger claims at SOW-1:21-56, each of which does carry an
  explicit `check:`+`gate:` pair) — the arithmetic is stated in prose only, not re-run behaviorally
  in this recon (out of scope for archaeology; flagged as unchecked, not verified false).
- **The Resume Pointer's "no open ruling-request" / pre-merge framing** (SOW-1:141-145, see 3a) was
  true at time of filing and carries no forward-looking check — by the time of this recon the
  branch has in fact merged (`09387604`), which the chain's own last word could not have known and
  does not claim either way. Not a false claim; a claim whose truth value changed after filing,
  same as the sibling `paths-resolver-fix` pattern.
- All six ledger claims (SOW-1:21-56) DO carry both a `gate:` and a `check:` with inline
  `pytest`/`grep` evidence; the `root-cause-test-paths-diagnosis` `FINDING` claim (SOW-1:52-56)
  explicitly self-labels its own check as `"none - a diagnostic finding recorded in this SOW's
  prose ... the falsification steps ... were not preserved as a standalone script"` — an honest
  disclosed gap, not a hidden one.

## 3d. Open questions answered in prose

`grep -n "?" projects/quackverse/sow/test-fix-paths-plugins/quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md`
→ zero hits (no literal `?` anywhere in the file). One charter-posed question is nonetheless
answered inline, framed by the chain itself as a direct answer to Master's spawn-time charge:

- **Question (Master's hypothesis, restated at SOW-1:86):** "is this a recent regression" — the
  `test_paths` `AttributeError: 'PosixPath' object has no attribute 'ok'` failure.
  **Answer, same document (SOW-1:90):** "Falsified (Master's charge: 'is this a recent
  regression'): NO." — bisected to `89cffdb1` (the most-recent-looking candidate), built a second
  worktree at its parent `89cffdb1~1`, reproduced the identical failure shape
  (`AttributeError: 'PosixPath' object has no attribute 'success'`), and traced the fixture
  (`884f0030 adding testing`) as never having been correct, predating `core/fs`'s Result-contract
  doctrine entirely.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- **`zeo --inbox test-fix-paths-plugins` shows 0 open, 0 answered-by-ruling** — this chain never
  filed a formal ruling-request (no `RULING-REQUESTED` state anywhere in the ledger); the four
  escalation findings (3b above) were named in prose "for visibility," not blocking.
- **None of the four escalation findings have a landing ruling that cites this stream by name**
  (confirmed per-finding in 3b: `grep -rl "test-fix-paths-plugins" projects/quackverse/ruling/*.md`
  → zero hits across the whole ruling corpus).
- **Finding 3 (the `PathService` module-vs-instance design question) is nonetheless the one item
  that WAS substantively resolved — four times over, in production code, by RULING-238/240/243/245
  — without any of those rulings tracing back to this chain's own prior naming of the same bug
  shape in tests.** This mirrors the archaeology already filed for sibling `paths-resolver-fix`
  (`quackverse-paths-resolver-fix-SOW-2-archaeology-recon.md:170-179`): the same underlying
  caller-vs-API mismatch was independently rediscovered and independently resolved by multiple
  streams across this program, each unaware of the others' prior record of it. This chain
  (`test-fix-paths-plugins`) itself never cites `paths-resolver-fix` either — confirmed this
  session: `grep -n "paths-resolver-fix\|mock-path-drift" projects/quackverse/sow/test-fix-paths-plugins/quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md`
  → zero hits (exit 1). The claim that this chain explicitly "picked up" a deferral FROM
  `paths-resolver-fix` or `mock-path-drift-fix` does not hold on the bytes: this chain's own text
  never names either stream. `paths-resolver-fix`'s own SOW-01 also never names
  `test-fix-paths-plugins` (it predates it) — the connection between the two is drawn only in
  `paths-resolver-fix`'s own later archaeology recon (SOW-2, filed this same session),
  retroactively. `mock-path-drift-fix` never draws the connection at all, in any of its five files
  including its own archaeology recon (`grep -rn "test-fix-paths-plugins"
  projects/quackverse/sow/mock-path-drift-fix/*.md` → zero hits, checked this session) — the two
  chains never reference each other anywhere in the corpus. Net: two of the three streams
  (`test-fix-paths-plugins`, `paths-resolver-fix`) solved the same-shaped bug independently and in
  parallel, connected only by this program's archaeology, not by either chain itself;
  `mock-path-drift-fix`'s connection to this bug class, if any, is asserted by the spawning
  instructions but not found anywhere in its own chain's bytes this session.
