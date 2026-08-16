---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 43
n: 47
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 46
status: HELD
resolved_by: "ruling: 256"
lifecycle: HANDOVER
issue_first: true
requested_by: "RULING-255 s8, chartering round20 on the recon-corrected
  72-finding/24-file IntegrationResult/AuthResult-family Optional-narrowing
  cluster (lint-mypy-recon-round20 SOW-1), with
  google/drive/service.py:903-904 explicitly excluded from scope"
standdown_cause: GATE-CLOSED
standdown_ground: "session pausing at a clean, gate-green commit
  (2426a24e) with no obstruction: no ruling-request is open, no
  chartered floor is unmet, coverage confirmed at the 90.07% floor,
  the full 72/24 scope shipped in one pass (no split needed), zero
  regressions confirmed via positive line-diff."
next_three_acts: ["re-verify git merge-base origin/main HEAD fresh
  (every round, not just once)", "check all four gates fresh (lint,
  typecheck, test-fast, AND test/coverage) before any work", "recon
  the fs-module sibling PathResult/DataResult Optional-narrowing
  pattern (named by RULING-255 s2/the recon SOW s3 but not chartered)
  to charter depth as a plausible round21 target, or continue
  clustering the remaining 281 errors by error-code (arg-type 42,
  attr-defined 36, index 30+ now shifted upward by narrowing exposing
  downstream index/arg-type findings, assignment 29, no-any-return 28,
  dict-item 21, ... -- same methodology as every prior round)"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round20-strict
branch: quackverse-lint-mypy-backlog/round20-strict
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 2426a24e
done_when: |
  N/A -- this is a HELD/HANDOVER record. A continuing session's own SOW
  states its own done_when. The chain's own eventual target (0 mypy
  errors, coverage floor held) is unchanged.
restaufwand: |
  281 mypy strict errors remain (down from 354 at this round's start --
  73 cleared this round: the full chartered 72-finding cluster plus one
  free downstream error the narrowing incidentally resolved, confirmed
  via positive content-diff not just count-matching -- zero regressions,
  coverage held at 90.07% throughout). Trend: FALLING every round/session
  since round 10
  (842->619->532->507->496->445->444->414->401->391->368->354->281). The
  fs-module sibling Optional-narrowing pattern (named by RULING-255 s2,
  not chartered) remains available for a future round's own recon.
ledger:
  - claim: fresh-worktree-off-origin-main-round20
    state: SHIPPED
    commit: 9989de5a
    gate: "git merge-base --is-ancestor origin/main HEAD; git fetch
      origin; make setup (fresh venv, new worktree carries no .venv);
      make lint; make typecheck; make test-fast; make test, all run
      fresh before any work"
    check: "Created .claude/worktrees/lint-mypy-round20-strict via git
      worktree add off origin/main (branch
      quackverse-lint-mypy-backlog/round20-strict), confirmed HEAD ==
      origin/main == 9989de5a exactly (zero divergence, not just
      ancestor -- byte-identical), matching RULING-255 s0's own live
      re-measure exactly. make setup completed clean (uv venv +
      install-all + install-dev). Fresh gates matched RULING-255's own
      live-measured numbers exactly before any local change: make lint
      0 errors, make typecheck 354 errors/91 files, make test-fast 1978
      passed/4 skipped/0 failed, make test (coverage) 90.07% PASS."
  - claim: integrationresult-cluster-verified-against-fresh-log
    state: FINDING
    commit: 9989de5a
    gate: "grep/regex cross-check of the fresh make typecheck log
      against the recon SOW's own citations, before editing anything"
    check: "Extracted the cluster's matching error shapes (operator:
      'Unsupported right operand type for in', 'Unsupported operand
      types for </>', 'Unsupported left operand type for >'; union-attr:
      the .message.lower() shape) from this round's own fresh typecheck
      log via regex, stripped the one unrelated datetime finding
      (test_artifacts.py:290), landed on exactly 72 lines across exactly
      24 files -- byte-identical to the recon SOW's reconciled count and
      file list (62 in-shape + 9 int-vs-None + 1 message.lower() stray).
      Cross-checked the dense test_mock.py:146 line directly: 3 distinct
      mypy error messages on one source line (>, <, and 'left operand
      type for >'), confirming the recon's own explanation for why that
      sub-shape's true count (9) exceeds round19's undercounted claim
      (7). File split by directory for reference (not used, since 72/24
      was taken as one pass): 14 google files + 9 llms files + 1 fs
      file (test_standalone.py, the PathResult sibling) = 24."
  - claim: integrationresult-cluster-shipped-full-72-24-scope-one-pass
    state: SHIPPED
    commit: 2426a24e
    gate: "make lint + make typecheck + make test-fast + make test
      (coverage), full depth, all four checked before considering this
      landing-ready; positive line-diff (comm -13 on sorted
      file:line:message, before vs after, AND a second content-only
      diff ignoring line numbers) run to positively confirm zero new
      findings, not just a matching total count"
    check: "Took the full recon-chartered 72/24 scope as ONE PASS, not
      split -- per RULING-255 s2's own recommendation (a single-idiom,
      no-per-site-design-fork cluster gains nothing from a two-round
      split beyond coordination overhead) and confirmed practical here:
      all 24 files were mechanical read-and-confirm sites, no site
      needed a different treatment than assert X is not None
      immediately before the flagged line. One site needed care beyond
      the flat idiom: test_mock.py's dense two-operand comparison
      (result.content > client._count_tokens_with_provider(...).content)
      compares two DIFFERENT unnarrowed expressions on one line -- a
      single assert can't narrow a fresh call's return value, so the
      fresh call was extracted to a local (shorter_result) and narrowed
      separately before the comparison. All other 71 sites used the
      flat idiom directly. Post-fix make typecheck: 354 -> 281 errors
      (73 cleared), 91 -> 80 files. Grepped the post-fix log for the
      same cluster shapes used in target verification: exactly ONE
      match remains, and it is the recon's own named non-cluster stray
      (test_artifacts.py:290, datetime comparison, RunManifest.
      finished_at -- confirmed NOT part of this cluster, correctly left
      alone). Positive diff, TWO WAYS: (a) raw file:line:message sorted
      comm -13 showed 15 'new' lines, but (b) a second diff stripping
      line numbers and comparing by file+message alone came back
      COMPLETELY EMPTY -- proving all 15 apparent 'new' lines were
      pre-existing errors whose line numbers shifted downward because
      of this round's own inserted assert lines, not genuine new
      findings. Zero regressions, positively confirmed, not just
      count-matched. drive/service.py:903-904 (RULING-255's named
      exclusion) confirmed untouched via git diff --stat origin/main --
      -- (empty output). Remaining three gates re-run and confirmed
      clean: make lint 0 errors (unchanged), make test-fast 1978
      passed/4 skipped/0 failed (byte-identical), make test (coverage)
      90.07% (byte-identical, expected for pure test-assertion-only
      edits -- zero source lines touched, 71 insertions/3 deletions
      across 24 test files, net +68 lines all on the coverage
      denominator's excluded test-file side)."
  - claim: branch-pushed-clean
    state: SHIPPED
    commit: 2426a24e
    gate: "git push -u origin quackverse-lint-mypy-backlog/round20-strict;
      git status --short; git branch -r --contains 2426a24e; git
      merge-base --is-ancestor origin/main HEAD"
    check: "Pushed cleanly (new branch, plain push, not a force-push --
      nothing to override). Working tree clean at handover. origin/main
      re-fetched immediately before pushing: still at 9989de5a,
      confirmed still an ancestor of this branch's HEAD (no new merges
      landed on main mid-round; nothing to rebase onto). git branch -r
      --contains 2426a24e confirms
      origin/quackverse-lint-mypy-backlog/round20-strict carries the
      commit -- durability verified by the tool, not assumed from a
      local commit existing."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 43 (n:47) — round20: IntegrationResult/AuthResult cluster shipped, 354 to 281 mypy, full 72/24 scope in one pass

**Created:** 2026-08-16 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 42 (n:46, round19 handover)

## 0 — session arc

RULING-255 chartered round20 on the recon-corrected 72-finding/24-file
`IntegrationResult`/`AuthResult`-family Optional-narrowing cluster
(`lint-mypy-recon-round20` SOW-1), correcting round19's own undercounted
byproduct claim (59/21) after a dedicated recon-only stream verified the
true count to charter depth. `google/drive/service.py:903-904` was
explicitly excluded (production source, different root cause and risk
class).

1. **Booted per doctrine and re-verified `zeo --locate`**: the spawn
   message's given stream id (`lint-mypy-backlog`, bare directory form)
   did NOT resolve via `zeo --locate` -- `--locate`/`--inbox` reported
   "NO CHAIN DIR" against that id. Read SOW-46's own frontmatter,
   confirmed the declared `sow:` field is `quackverse-lint-mypy-backlog`
   (the full form), re-ran `--locate`/`--inbox` against the corrected id,
   confirmed `n:47 supersedes:46` live and 0 truly-open items -- disk
   agreed with the corrected id, not the spawn message's bare form,
   exactly the failure mode BOOT-LITTLE-CLAUDE warns about. No ruling
   drift otherwise: RULING-255 and the recon SOW both cited correctly by
   the spawn message.
2. **Read RULING-255, the recon SOW (`lint-mypy-recon-round20` SOW-1),
   SOW-46, and SOW-42 in full** before any work, per the spawn brief's
   own instruction.
3. **Verified fresh ground truth**: `git fetch origin` confirmed
   `origin/main` at `9989de5a`, matching both RULING-255's own re-measure
   and the spawn message. Created a fresh worktree/branch off it (round20
   needs its own, per this chain's naming convention). `git merge-base
   --is-ancestor origin/main HEAD` confirmed true, and HEAD ==
   origin/main exactly (zero divergence). `make setup` (fresh venv). All
   four gates re-run fresh, matched RULING-255's own live-measured
   numbers exactly: lint 0, typecheck 354/91, test-fast 1978/4/0,
   coverage 90.07%.
4. **Cross-checked the cluster against a fresh typecheck log** before
   editing anything (s1 below) -- landed on exactly 72 findings/24 files,
   byte-identical to the recon's own reconciled count.
5. **Shipped the full 72/24 scope in one pass** (s2 below) -- explicit
   decision, stated per RULING-255 s2's own pre-approval to split if
   needed; this round found the split unnecessary and completed the
   whole chartered scope in one clean, gate-verified commit.
6. **Pushed the branch**, confirmed clean and durable, filed this
   handover.

## 1 — cluster re-verification against this round's own fresh log

Same discipline as SOW-46's target 1 (re-verify a ruling's recon live,
not trust it textually). Regex-extracted every line in this round's own
fresh `make typecheck` output matching the cluster's known error shapes
(`operator`: "Unsupported right operand type for in", "Unsupported
operand types for </>", "Unsupported left operand type for >";
`union-attr`: the `.message.lower()` shape), stripped the one
known-unrelated `datetime` finding (`test_artifacts.py:290`,
`RunManifest.finished_at`), and got exactly **72 lines spanning exactly
24 distinct files** — byte-identical to the recon SOW's own reconciled
total (62 in-shape + 9 int-vs-None + 1 `message.lower()` stray).

Spot-checked the recon's own trickiest citation directly:
`test_mock.py:146` genuinely carries **3** distinct mypy error messages
on one source line (`>`, `<`, and "Unsupported left operand type for
>"), confirming why the true int-vs-None sub-count (9) exceeds round19's
undercounted claim (7) — round19 had counted that line once instead of
three times.

File-count breakdown by directory (computed for reference, not used
since the full scope was taken as one pass): 14 `google/{drive,mail}`
files + 9 `llms/*` files + 1 `test_fs/test_standalone.py` (the
`PathResult` sibling) = 24.

## 2 — the shipped fix: full 72/24 scope, one pass

**Decision**: took the entire recon-chartered scope as one pass rather
than splitting on RULING-255's pre-approved fallback line
(`google/{drive,mail}` vs `llms/*`). This matches the recon's own
recommendation (s7 of the recon SOW): a single-idiom, no-per-site-design
-fork cluster gains nothing from a two-round split beyond coordination
overhead, since risk is uniform across every site rather than
concentrated in a subset. Confirmed in practice: all 24 files were
genuinely mechanical read-and-confirm sites.

**Idiom applied** (per SOW-42/45 precedent, re-confirmed by the recon to
transfer uniformly): `assert X is not None` immediately before the
flagged line, for each of the four field shapes —

- `.error: str | None` (49 sites, the dominant shape)
- `.message: str | None` (7 sites, plus 1 more via the `.lower()`
  union-attr stray)
- `.last_error: str | None` (`ProviderStatus` sibling class,
  `llms/fallback.py`, 2 sites)
- `.content` generic resolved to `str`/`int`/`dict` (1 `str` site via
  `.content` `in`-test, 9 `int`-vs-`None` comparison sites, 1
  `dict[Any, Any] | None` `in`-test site)
- sibling `PathResult.data: list[str] | None` (`test_standalone.py`, 2
  sites, same `in`-test shape)

**One site needed more than the flat idiom**: `test_mock.py`'s dense
two-operand comparison —

```python
assert (
    result.content > client._count_tokens_with_provider([messages[0]]).content
)
```

compares `result.content` (narrowable in place) against a **second,
freshly-called** expression's `.content` — a single `assert X is not
None` can't narrow a fresh function call's return value inline. Fixed by
extracting the fresh call to a local and narrowing it separately:

```python
shorter_result = client._count_tokens_with_provider([messages[0]])
assert shorter_result.content is not None
assert result.content > shorter_result.content
```

All other 71 sites used the flat `assert X is not None` idiom directly,
with no behavioral change to the test's own logic.

## 3 — verification, done live not trusted textually

- **Cluster fully cleared**: post-fix `make typecheck` re-grepped for the
  same shapes used in s1's verification — exactly **one** match remains,
  and it is the recon's own named non-cluster stray
  (`test_artifacts.py:290`, unrelated `datetime` comparison, correctly
  left untouched).
- **Positive diff, two ways** (the count-is-not-a-set discipline from
  TOOL-RUNBOOK, applied more thoroughly than a single pass): (a) a raw
  `file:line:message` sorted `comm -13` diff (before vs after) showed 15
  lines that looked "new"; (b) a second diff stripping line numbers and
  comparing by `file:message` alone came back **completely empty** —
  proving all 15 apparent "new" lines were pre-existing errors whose line
  numbers shifted downward because of this round's own inserted `assert`
  lines (e.g., a finding previously at `test_standalone.py:273` shifting
  to a new line number after a line was inserted above it at 187), not
  genuine new findings. **Zero regressions, positively confirmed.**
- **Exclusion respected**: `git diff --stat origin/main --
  quack-core/src/quack_core/integrations/google/drive/service.py`
  returned empty — the named production-code exclusion was never touched.
- **Count**: 354 → 281 (73 cleared — 72 chartered findings plus one
  downstream error the narrowing incidentally resolved for free, not a
  discrepancy; confirmed via the content-diff that nothing was silently
  broken to produce that extra clearance).
- **File count**: 91 → 80 files (11 files dropped from the typecheck
  report entirely — every finding in those files belonged to this
  cluster).
- Remaining three gates: `make lint` 0 errors (unchanged), `make
  test-fast` 1978 passed/4 skipped/0 failed (byte-identical — no new
  tests, only assertions inserted into existing ones, matching SOW-42's
  own precedent exactly), `make test` (coverage) 90.07% PASS
  (byte-identical — 71 insertions/3 deletions across 24 test files, zero
  source-file lines touched, coverage-neutral by construction per SOW-42
  and the recon's own s6 assessment).

Commit `2426a24e`.

## 4 — carry-forward, named debt

- **281 mypy errors remain.** Trend: FALLING every round/session since
  round 10
  (842→619→532→507→496→445→444→414→401→391→368→354→281).
- **The `fs`-module sibling pattern** (`PathResult`/`DataResult`-family
  `.data`/`.meta` Optional fields, same idiom, named by RULING-255 s2/the
  recon SOW s3 as "unconfirmed identical, left for round20's own
  judgment") — **not chartered here**, explicitly left for a future
  round's own recon, same as RULING-255 itself declined to charter it.
  `test_utility_operations.py:113-114,248` and `test_standalone.py:283`
  are the recon's own named candidate sites.
- Named debt carried forward, unchanged from prior rounds:
  `repo-restructure` (RULING-111 s1/RULING-232/RULING-234 s1), the
  duplicate `LLMIntegration` class in `quack_core.integrations.llms.
  service` (SOW-35), `examples/toolkit_usage.py`'s
  confirmed-needs-full-rewrite status (SOW-30), `test_plugins/
  test_protocols.py`'s uncollected-pytest-class gap (likely
  `quackverse-coverage-90`'s lane), the shared
  `BaseIntegrationService.__init__`'s `log_level: int | str` vs `int`
  mismatch (seen in both `github/auth.py` and `github/service.py`, left
  alone both times).
- **RULING-232 mint collision** — still flagged, still not resolved,
  unchanged from every prior round's carry-forward.

## 5 — discipline ledger

- `git stash`: zero uses (mechanically blocked; never attempted).
- No `quack-core` directory/package/import-path changes.
- No blanket `# type: ignore` added anywhere.
- No new dependency installed.
- All four gates (lint/typecheck/test-fast/coverage) checked fresh at
  round start and again after the shipped fix — not deferred to the end,
  per RULING-255 s4's binding instruction.
- Zero divergence from `origin/main` verified BEFORE starting (HEAD ==
  origin/main exactly, not just ancestor-of), per this chain's standing
  rebase-at-round-start discipline.
- Positive diff verification used TWICE (raw line-diff, then a second
  content-only diff stripping line numbers) — a stronger check than
  SOW-46's own single-pass positive diff, motivated by this round's
  larger edit surface (24 files vs SOW-46's single config file) making
  line-number shift a real possibility worth explicitly ruling out.
- Sibling-seat safety: `org` repo carried uncommitted `STATE.md`/
  `stream-index.md` from a sibling seat at filing time (confirmed via
  `git status --short` before staging) — read only (filenames, not
  content), never staged, never touched. This SOW's own commit targets
  only its own new file, by explicit pathspec.
- Channel audit: all decisions (the one-pass-vs-split call, the
  test_mock.py dense-line special case, the fs-sibling non-charter
  decision) are filed in this SOW chain, not chat prose. No exceptions.

## 6 — resume pointer

Branch `quackverse-lint-mypy-backlog/round20-strict` @ `2426a24e`, pushed
to origin (plain push, new branch, not a force-push; confirmed durable
via `git branch -r --contains 2426a24e` returning the origin ref, not
just a local-commit-exists assumption). Worktree
`/Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round20-strict`
clean. `origin/main` re-confirmed unchanged at `9989de5a` immediately
before pushing — nothing to rebase onto yet; Master's merge of this
branch is what will move it next. A continuing session should
re-verify `git merge-base origin/main HEAD` fresh (main may have moved by
the time this is read), run all four gates fresh, then either (a) recon
the named `fs`-module sibling pattern to charter depth as a plausible
round21 target, or (b) continue clustering the remaining 281 errors by
error-code using this chain's own established methodology.

**Recommendation to Master**: ready for merge-ritual review. One clean
commit (`2426a24e`), zero regressions (positively confirmed via two-way
diff), typecheck strictly decreased (354→281), coverage held exactly at
the 90.07% floor, the full RULING-255-chartered scope shipped in one pass
with no silent partial and no scope creep into the named exclusion.

— quackverse-lint-mypy-backlog, round 20, 2026-08-16
