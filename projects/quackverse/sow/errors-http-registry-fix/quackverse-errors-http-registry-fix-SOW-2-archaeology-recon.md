---
sow: quackverse-errors-http-registry-fix
project: quackverse
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-errors-http-registry-fix-SOW-01-three-findings-shipped.md
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: fe6b421
last_head_work_repo: 7f5ca0e8
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'NAMED, NOT FIXED' projects/quackverse/sow/errors-http-registry-fix/quackverse-errors-http-registry-fix-SOW-01-three-findings-shipped.md → hit at line 39"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep, not make verify"
---

# RECON — quackverse-errors-http-registry-fix chain archaeology (RULING-241)

**Chain read: 1 file, to EOF this session.** `quackverse-errors-http-registry-fix-SOW-01-three-findings-shipped.md`
(158 lines), schema-era (frontmatter present, `schema_rev: 17`), `lifecycle: DECISION-RECORD`,
`status: SHIPPED`. Birth order is trivial — one file, one commit: `git log --diff-filter=A` on the
file returns a single hit, `c57c9a0 2026-08-15 quackverse-errors-http-registry-fix: first SOW,
three findings SHIPPED`. This stream is already board-visible (RESTING, SHIPPED per `zeo --board`)
— this recon is read-only archaeology on a closed chain, not a stub-filing act.

**Charter.** Ruling-originated per RULING-228 §1 Cluster E
(`projects/quackverse/ruling/RULING-228-repo-hygiene-splits-into-six-scoped-streams.md:79`):
three unrelated single-symbol collection breaks bundled into one stream "EXPLICITLY on the
condition that the executing stream treats them as three independent findings ... and does not
assume a shared root cause just because they're filed together" (RULING-228:79-82).

**Inbox / diary.** `zeo --inbox errors-http-registry-fix`: 1 document, all readable, 0 truly open ·
0 answered-by-ruling · 0 resolved · 0 by-supersession — nothing was ever asked of a ruling by this
chain. `learnings/errors-http-registry-fix/` does not exist on disk (checked, absent).

## 3a. DoD as first stated, and what the last (only) rev claims

- First and only statement of the DoD is the frontmatter `done_when:` block
  (SOW-01:22-36): a collect-only pytest run across `test_errors test_http
  test_integrations/core` must show `ERR=0`, "was 3 at spawn." The same block records the
  check having actually been run twice — once post-fix (PASS, 166 tests collected) and once
  independently re-run against pre-fix `origin/main` via `git stash` (3 ERROR lines,
  `test_handlers.py`, `test_util.py`, `test_registry_discovery.py`) — "actually run both ways,
  not assumed from RULING-228's own citation" (SOW-01:35-36).
- The same document's `status: SHIPPED` / Disposition section (SOW-01:144-149) claims the DoD
  fully met: "All three findings resolved with no remaining judgment call ... Three commits, one
  per finding ... pushed to `origin/quackverse-errors-http-registry-fix/fix`. No merge to main
  performed by this seat" (SOW-01:144-149).
- **This session's independent re-verification of that last claim, against live bytes (not the
  chain's own prose):** the three ledger commits (`61722089`, `6e00ca10`, `fc2eb118`,
  SOW-01:56,61,66) are NOT ancestors of `origin/main` in the `quackverse` repo (checked via
  `git merge-base --is-ancestor <sha> origin/main` → `NOT ancestor` for all three), and the
  named branch `quackverse-errors-http-registry-fix/fix` exists on neither the local `quackverse`
  clone nor `origin` (`git fetch origin quackverse-errors-http-registry-fix/fix` → "fatal:
  couldn't find remote ref"). This is NOT a broken claim: `git log origin/main --oneline | grep
  -i errors-http-registry-fix` finds the identical three commits (same messages, byte-identical
  diffs per `diff <(git show 61722089) <(git show 3a6ad6f7)` → only the commit-object hash line
  differs) landed on `origin/main` under different hashes — `3a6ad6f7`, `a6864b13`, `90d79039` —
  via merge commit `a8a3e53a` ("Merge quackverse-errors-http-registry-fix/fix: RULING-228 Cluster
  E executed"), confirmed an ancestor of `origin/main`. The branch itself is gone (expected
  post-merge cleanup; the stream's own worktree directory,
  `/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/errors-http-registry-fix`, no
  longer exists either). **Net: the DoD was genuinely met and the work genuinely landed on
  main, but the ledger's own `commit:` SHAs (SOW-01:56,61,66) are pre-rebase identifiers, no
  longer reachable from any live ref — a future reader re-grepping those exact SHAs on `origin/main`
  will get nothing and must know to search by commit message instead.**

## 3b. Ideas raised then dropped

Single-rev chain (N=1) — there is no next rev to check a carry-forward against, so the
cross-rev "raised in rev X, absent from rev X+1" pattern this section normally extracts does not
apply here. Nothing is recorded under 3b for that reason, not because the check was skipped.

## 3c. Claims asserted without a check

- **"pushed to `origin/quackverse-errors-http-registry-fix/fix`"** (SOW-01:148) is stated in prose
  (Disposition, §5) with no `check:` line anywhere in the ledger pointing at a push verification —
  the three ledger claims (SOW-01:54-68) each gate on a local collect-only pytest run, none on a
  remote-ref check. See 3a above: the claim is TRUE in substance (the work reached `origin/main`)
  but the specific branch/SHA the prose names is now unfindable by direct lookup — an unchecked
  claim that happened to be correct, not one proven wrong.
- **mypy, named explicitly as not run:** "`mypy` was not run standalone on these test files — the
  repo's mypy invocation aborts on a pre-existing, unrelated package-name issue" (SOW-01:130-132).
  This is an honest self-disclosed gap (matches the chain's own admission), not a hidden unchecked
  claim — recorded here per 3c's instruction to note claims made without a check, same treatment
  as the chain's own candor.
- All three ledger claims themselves (SOW-01:54-68, `finding-1` / `finding-2` / `finding-3`) DO
  carry both a `gate:` and a detailed `check:` with `git log -p` and `grep -rn` evidence inline —
  re-run this session: `git log -p` on `61722089`/`6e00ca10`/`fc2eb118` (via their landed-on-main
  equivalents `3a6ad6f7`/`a6864b13`/`90d79039`) confirms the described diffs; no discrepancy found
  between the ledger's prose and the actual commit contents.

## 3d. Open questions answered in prose

None found. `grep -n "?" quackverse-errors-http-registry-fix-SOW-01-three-findings-shipped.md`
returns zero hits — the document contains no literal question anywhere, so there is no
question-then-prose-answer pattern to extract.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- **`test_registry.py::test_load_integration_module`** — the identical missing-symbol gap
  (`IntegrationRegistry.load_integration_module`) as finding 3, but in a sibling file outside this
  stream's three named files. Explicitly deferred: "NAMED, NOT FIXED ... out of this stream's
  collection-only charter per RULING-228 §4" (SOW-01:39-49), confirmed pre-existing and unaffected
  via `git stash` A/B (4 failed/3 passed, byte-identical before and after, SOW-01:116-120), and
  named again in the Resume Pointer as future work "if Master judges it worth its own scope"
  (SOW-01:155-157). `zeo --inbox errors-http-registry-fix` shows 0 open, 0 answered-by-ruling — no
  ruling has been requested or landed for this deferred item from within this chain. (Whether a
  LATER stream picked it up independently is outside this stream's own directory and not chased
  here, per scope.)
- **`quack-core/tests/README.md`'s stale directory-tree listing** (still shows the now-deleted
  `test_registry_discovery.py`) — named as "cosmetic drift in a docs file, not fixed here, out of
  scope for a collection-only charter" (SOW-01:50-52). No ruling requested; no later document in
  this chain (there is no later document) to check for resolution.
- **Merge to `quackverse` main** — explicitly deferred by the executing seat: "No merge to main
  performed by this seat" (SOW-01:149), "the next natural act is Master merging
  `quackverse-errors-http-registry-fix/fix` into `quackverse` main ... this seat did not merge, per
  the ritual's explicit 'push YOUR branch only... do not merge'" (SOW-01:153-155). Per 3a above,
  this DID happen (merge commit `a8a3e53a` on `origin/main`, confirmed by ancestor check) — the
  deferral was resolved outside this stream's own chain (Master merged it), and this stream's chain
  never records that closing act itself (there is no later document to record it in).
- **mypy abort on `quack-core`'s package-name issue** — attributed to "the same `f1c0f9ea`-class
  abort RULING-111/117 already diagnosed elsewhere in this corpus" (SOW-01:132-134) — cited as
  already-ruled-on elsewhere, not a fresh block raised by this chain.
