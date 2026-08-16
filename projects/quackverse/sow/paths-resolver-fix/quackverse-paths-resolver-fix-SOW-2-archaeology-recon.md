---
sow: quackverse-paths-resolver-fix
project: quackverse
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-paths-resolver-fix-SOW-01-genesis-shipped.md
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: 7de3d28587f7d311c87edaae03e31a5366775211
last_head_work_repo: 9ad24417
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'NAMED, NOT FIXED' projects/quackverse/sow/paths-resolver-fix/quackverse-paths-resolver-fix-SOW-01-genesis-shipped.md → hit at line 39"
    gate: "none — RECON finding, not a code gate; verified by direct citation re-grep and live-repo cross-check, not make verify"
---

# RECON — quackverse-paths-resolver-fix chain archaeology (RULING-241)

**Chain read: 1 file, to EOF this session.**
`quackverse-paths-resolver-fix-SOW-01-genesis-shipped.md` (388 lines), schema-era
(`schema_rev: 17`), `lifecycle: DECISION-RECORD`, `status: SHIPPED`. Birth order is trivial —
one file, one commit: `git log --diff-filter=A -- projects/quackverse/sow/paths-resolver-fix/`
returns a single hit, `3b9d8c9 2026-08-15 paths-resolver-fix: genesis SOW, RULING-228 Cluster C
shipped`. This stream is already board-visible (RESTING, SHIPPED per `zeo --board`) — this recon
is read-only archaeology on a closed chain, not a stub-filing act; no stub is filed and no status
is changed.

**Charter.** Ruling-originated per RULING-228 §1 Cluster C
(`projects/quackverse/ruling/RULING-228-repo-hygiene-splits-into-six-scoped-streams.md`), no
asking SOW (SOW-01:21, citing RULING-117 s5's own precedent for a ruling-originated first SOW).
Scope: `test_paths/test_resolvers.py` and `test_integration/test_full_pipeline.py`, both failing
collection on `ImportError: cannot import name 'PathResolver'`.

**Inbox / diary.** `zeo --inbox paths-resolver-fix`: 1 document, all readable, 0 truly open ·
0 answered-by-ruling · 0 resolved · 0 by-supersession — nothing was ever asked of a ruling by this
chain. `learnings/paths-resolver-fix/` does not exist on disk (checked, absent).

## 3a. DoD as first stated, and what the last (only) rev claims

- First and only statement of the DoD is the frontmatter `done_when:` block (SOW-01:22-36): a
  collect-only pytest run across `test_paths test_integration` must show `ERR=0`, "was 2 at
  spawn." The same block records the check having actually been run both ways — post-fix (PASS,
  45 tests collected, 0 errors) and independently re-run against pre-fix `origin/main` (2 ERROR
  lines, `test_resolvers.py`/`test_full_pipeline.py`, both `ImportError` on `PathResolver`) —
  "actually run both ways, not assumed from RULING-228's own citation" (SOW-01:34-36).
- The ledger's `pathresolver-re-exported-collection-clean-both-files-plus-siblings-unregressed`
  claim (SOW-01:152-166, `state: SHIPPED`, `commit: a78c6733`) restates the same result: 45 tests
  collected, 0 errors, siblings (`test_context.py`/`test_service.py`/`test_utils.py`) unregressed
  at their prior counts, `git diff --name-only` showing only `__init__.py` touched.
- The Resume Pointer (SOW-01:376-385) is the chain's own last word: "Chain is SHIPPED at genesis
  for its chartered scope (collection-clean, both files, siblings unregressed). **Not closed as
  'nothing left'**: the runtime drift in §F is real, repo-wide within this subsystem, and
  unaddressed — flagged for Master, not silently absorbed into a false 'done.'"
- **This session's independent re-verification against live bytes (not the chain's own prose):**
  the ledger `commit: a78c6733` (SOW-01:154) is confirmed to exist and contain exactly the claimed
  one-line-plus-banner-trim diff (`git show a78c6733 -- quack-core/src/quack_core/core/paths/__init__.py`).
  It is NOT an ancestor of current `origin/main` in the `quackverse` repo by itself (`git
  merge-base --is-ancestor a78c6733 origin/main` → not an ancestor) — the branch
  `quackverse-paths-resolver-fix/fix` no longer exists on `origin` (rebase/merge cleanup) and the
  content landed on `origin/main` as a differently-hashed commit `a5663446` inside merge commit
  `821096ab` ("Merge quackverse-paths-resolver-fix/fix: RULING-228 Cluster C executed"), which
  **is** an ancestor of `origin/main`. `diff <(git show a78c6733 -- .../__init__.py) <(git show
  a5663446 -- .../__init__.py)` shows only the commit-object hash line differs — the patch is
  byte-identical. Current `origin/main`'s `__init__.py` still carries the export
  (`from quack_core.core.paths._internal.resolver import PathResolver`, line 16; `"PathResolver"`
  in `__all__`, line 44) as of this session. **Net: the DoD was genuinely met and genuinely
  landed on main; the ledger's own `commit:` SHA (SOW-01:154) is a pre-rebase identifier no
  longer reachable from any live ref — a future reader re-grepping that exact SHA on `origin/main`
  gets nothing and must search by file path or commit message instead.** The stream's own
  worktree, `/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/paths-resolver-fix`,
  no longer exists (expected post-merge cleanup).

## 3b. Ideas raised then dropped

Single-rev chain (N=1) — there is no next rev of THIS chain to check a carry-forward against, so
the cross-rev "raised in rev X, absent from rev X+1" pattern does not literally apply. One idea is
nonetheless traceable as raised-and-never-picked-up-in-chain:

- **§F (SOW-01:313-359) proposes that fixing the deeper runtime drift "means deciding whether
  `service.py` should grow a module-level functional API (`paths.get_project_root(...)`)
  alongside or instead of `PathService`" and names this "as a new scope or as this chain's own
  Rev 2 if Master judges that's the right home" (SOW-01:357-359).** No Rev 2 of this chain was
  ever filed — this RECON is rev 2, and it is archaeology, not the proposed design work. `grep -n
  "paths-resolver-fix" projects/quackverse/ruling/*.md` finds only RULING-228 (the charter), no
  later ruling citing this chain by name.
- **The idea was not dropped silently — it was independently resolved by a SIBLING stream with a
  DIFFERENT disposition than either option §F posed.** `projects/quackverse/sow/test-fix-paths-plugins/
  quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md:108` records: "Multiple `test_paths`
  tests calling nonexistent module-level functions on `quack_core.core.paths.service` (never
  existed; the real API is `PathService` instance methods) — 4+ tests across
  `test_utils.py`/`test_resolvers.py`" — filed under that stream's "Test was wrong" bucket, i.e.
  the tests were rewritten to match the real, class-based API rather than `service.py` growing a
  module-level surface (neither of §F's two named options — "alongside" or "instead of" a new
  module API — was taken; a third disposition, "rewrite the callers," resolved it instead). That
  stream's own scope-creep guard section explicitly declined to build the 8 extra
  `PathService`/`PathResolver` methods some tests also asserted, "new chartered work for Master to
  scope, not something a test-fix stream should manufacture unreviewed" — confirming the design
  question §F raised was never actually settled by ruling, only sidestepped by a narrower fix.
  `test-fix-paths-plugins` never cites `paths-resolver-fix` by name.
- **A second, independent confirmation that the same class of caller-vs-API mismatch is real and
  still live elsewhere in the repo:** `projects/quackverse/ruling/RULING-238-gmail-service-resolve-project-path-bug-confirmed-fix-authorized-precedent-already-in-sibling-file.md:27-31`
  documents `google/mail/service.py:194` calling `paths.resolve_project_path(...)` as if `service`
  were "a module of free functions," raising the identical `AttributeError` shape §F named — in a
  completely different subsystem (Google integrations, not the test suite), found independently,
  and not citing `paths-resolver-fix` either.

## 3c. Claims asserted without a check

- **The root-cause narrative itself is explicitly self-labeled unverified.** `restaufwand`
  (SOW-01:66-68): "Likely root cause (a lean, not re-verified to falsification standard — a future
  stream's job if chartered): the 2025-04-15 ... commit (e6357d55) introduced `service.py` ...
  but only partially migrated the test suite ... Not investigated further." This is an honest
  self-disclosed gap, not a hidden unchecked claim — the chain itself flags it as a lean rather
  than a proven cause.
- **`e6357d55`'s exact diff stats are asserted in prose** ("touches `test_resolvers.py` by 4 lines
  and `test_context.py` by 6," SOW-01:70-72, restated at SOW-01:260-262) with no `check:` or
  `gate:` line in the ledger pointing at `git show --stat e6357d55` — the number is stated as
  supporting evidence for the root-cause lean but carries no ledger entry of its own (distinct from
  the ledger's four `FINDING`-state claims, SOW-01:88-199, each of which does carry an explicit
  `gate:`+`check:` pair).
- All six ledger claims (SOW-01:88-210) DO carry both a `gate:` and a detailed `check:` with
  inline `grep`/`pytest`/`git` evidence; this session's spot re-run of the `PathResolver`
  re-export claim (3a above) found the underlying fact true, only the cited SHA stale post-rebase
  — a citation-currency gap, not a false claim.

## 3d. Open questions answered in prose

No literal `?` appears anywhere in the file (`grep -n "?"` → zero hits), matching the pattern seen
in this program's other single-rev "-fix" chains. Two instances of a charter-posed question
answered inline in this same rev's prose (not a cross-rev pattern, since there is no rev 2 in the
original chain) are worth citing directly:

- **Question (posed by the charter, restated at SOW-01:147-148):** "worth recording since the
  charter explicitly asked whether they might diverge" — do the two target files (`test_resolvers.py`,
  `test_full_pipeline.py`) need different fixes despite sharing one error?
  **Answer, same document (SOW-01:149-151):** "Confirmed DIFFERENT depth of PathResolver usage
  between the two files ... but IDENTICAL disposition (REWORK, same fix) — the depth difference
  doesn't change what either file needs at the import layer." Restated again in the prose body at
  SOW-01:279-286 with the same conclusion.

## 3e. Blocked / held / deferred to a ruling, and whether a ruling landed

- **The runtime (non-collection) drift named in `restaufwand` (SOW-01:37-87) and §F
  (SOW-01:313-359)** is the chain's single major deferred item: `service.py` defines a class-based
  `PathService` with instance methods, but a wide swath of tests (`test_resolvers.py` 8/10 runtime
  fails, `test_service.py` 11/16, `test_utils.py` 7/16, `test_context.py` 3/8 — all figures
  independently re-run this session per the chain's own record, SOW-01:41-65) call it as if it
  exposed module-level free functions plus a module-level `_resolver` singleton. Explicitly
  "NAMED, NOT FIXED" (SOW-01:39), out of the collection-only charter's `done_when` per RULING-228
  §4 (SOW-01:59-60, 343-349). "Recorded here, for Master to charter as new scope if warranted —
  possibly its own seventh cluster, or folded into a future paths-resolver-fix rev if Master
  judges this stream's own chain is the right home" (SOW-01:81-87).
- **`zeo --inbox paths-resolver-fix` shows 0 open, 0 answered-by-ruling** — this was never filed
  as a formal ruling-request (no `RULING-REQUESTED` state anywhere in the ledger), only named in
  `restaufwand`/prose for Master's attention. No ruling naming `paths-resolver-fix` by id exists
  (`grep -rl "paths-resolver-fix" projects/quackverse/ruling/` → only RULING-228, the charter
  itself, not a response to this finding).
- **Per 3b above, the underlying drift WAS independently resolved — but by a different chain
  (`test-fix-paths-plugins`, SHIPPED, `quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md`,
  2026-08-16), with a disposition (rewrite the tests to the real, narrower, shipped API) that this
  chain's §F never named as an option** (§F posed only "grow `service.py`'s module-level surface,
  alongside or instead of `PathService`," SOW-01:352-353) **and a second, independent confirmation
  of the same class of bug (RULING-238, google/mail integration, live production code, not just
  tests) surfaced separately and also does not cite this chain.** No document anywhere in the
  corpus connects `paths-resolver-fix`'s named finding to either resolution — the deferred item
  was picked up in substance, twice, by unrelated streams that never read this chain's own record
  of having named it first.
