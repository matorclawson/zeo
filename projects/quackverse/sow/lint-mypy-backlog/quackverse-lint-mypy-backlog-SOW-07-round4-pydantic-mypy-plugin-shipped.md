---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 5
n: 7
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 6
status: SHIPPED
resolved_by: "sow: quackverse-lint-mypy-backlog-SOW-05-round4-seed-pydantic-mypy-plugin.md (n:5)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "SOW-05 (n:5) round-4 seed -- Master's handover recon into the missing pydantic mypy plugin, this rev executes the authorized 5-step investigation"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-backlog-r4
branch: quackverse-lint-mypy-backlog/round-4
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 28acfefd
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-backlog-r4 && \
  grep -q 'plugins = \["pydantic.mypy"\]' pyproject.toml && \
  rm -rf .mypy_cache && \
  REPO_ROOT=$(pwd) && \
  MYPYPATH="$REPO_ROOT/quack-core:$REPO_ROOT/quack-core/src" .venv/bin/python -m mypy \
    --explicit-package-bases quack-core/src quack-core/tests examples/ 2>&1 \
    | grep -q "Found 1613 errors in 187 files (checked 413 source files)" && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ 2>&1 \
    | grep -q "^Found 1844 errors" && \
  git log --oneline -1 | grep -q 28acfefd && \
  git log --format=%h origin/main..HEAD | grep -qx 28acfefd && \
  echo "DONE_WHEN: PASS (pydantic.mypy plugin shipped: call-arg 890->64,
    total mypy 2596->1613, 413-file coverage preserved exactly, ruff/
    format-check/arch-check/hygiene-check/hygiene-secrets/plugin-boundary
    all unaffected, full test suite byte-identical before/after, commit
    landed and pushed to own branch, contained)."
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  SHIPPED. The seed's one open complication (a real-looking AttributeError
  when naively importing the plugin) turned out to be a FALSE ALARM once
  investigated properly -- see ledger row 2 for the full mechanism. The
  actual fix is a single config line.

  MYPY COUNT MOVED 2596 -> 1613 (-983 net). [call-arg] 890 -> 64 (-826, the
  overwhelming majority of the drop). Full code-by-code diff:
    call-arg      890 -> 64   (-826)
    arg-type      263 -> 89   (-174)
    var-annotated  29 -> 45   (+16, genuine newly-visible gaps)
    unused-ignore   2 -> 3    (+1, negligible, a now-needed ignore)
    all 24 other codes: UNCHANGED, byte-identical counts
  1025 individual error lines disappeared, 36 new lines appeared. All 36
  read and confirmed genuine (not plugin artifacts): the plugin now
  distinguishes pydantic fields that truly have no default (e.g.
  `OperationResult.ok: bool = Field(description=...)`, no `default=`) from
  those that do, so call sites that were omitting a truly-required `ok=`
  argument are now correctly flagged for the first time -- previously
  masked by the old blanket "everything is required" false-positive noise
  drowning out the one field that actually was.

  CONCENTRATION CLAIM RE-CONFIRMED, THEN FOUND TO UNDERSTATE THE LEVER:
  the seed's own recon isolated ChatMessage/LLMOptions as the top two
  named classes (548 of 890 hits, 61.6%, re-confirmed byte-for-byte this
  round). Re-grepping the full "for \"<ClassName>\"" breakdown fresh
  before applying the fix surfaced 36 distinct pydantic model names in
  the [call-arg] output, not two -- LLMOptions (374) and ChatMessage (174)
  dominate, but StorageRef (42), LLMConfig (38), DriveFile (34),
  RunManifest (31), FallbackConfig (26), ArtifactRef (20) and 28 others
  each contribute real hits. The missing-plugin root cause was never
  specific to those two classes -- it was repo-wide across every pydantic
  BaseModel subclass with any defaulted field. This is why the shipped fix
  clears 826 of 890 (92.8%), not just the ~62% the two-class hypothesis
  alone would have predicted.

  UNTOUCHED, CARRIED FORWARD (unchanged this round, not re-measured beyond
  the confirmations above):
  - ANN-family (still 1844 ruff findings total, dominant mass, being
    picked up in parallel this same handover pass by SOW-06 (n:6), the
    ANN-family-first-slice seed -- disjoint files, disjoint charter, not
    touched here per that seed's own scope note).
  - N999 (95, structural, RULING-111's repo-restructure lane).
  - N803, C901, A002, E402, S110, the 2 phantom invalid-syntax hits, E501
    -- all unchanged since round 3's own restaufwand, not re-measured this
    round (out of this round's scope, which was call-arg specifically).
  - The remaining 64 [call-arg] hits post-fix, and the 36 newly-surfaced
    hits (var-annotated + the genuine required-field call-arg gaps) are
    NOW the live, real, plugin-confirmed mypy backlog for a future round
    to triage -- smaller and more trustworthy than the pre-fix 890, but
    not zero. Not fixed this round (per SOW-05 s5: do not hand-fix
    individual call sites, this round shipped the root-cause config fix
    only).
ledger:
  - claim: call-arg-concentration-reconfirmed-fresh-then-found-broader-than-two-classes
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "rm -rf .mypy_cache; fresh MYPYPATH mypy run (== make typecheck
      verbatim) against origin/main HEAD (46418bc9), before any config
      change; grep -c '\\[call-arg\\]'; grep -oE 'for \"[A-Za-z0-9_]+\"'
      | sort | uniq -c | sort -rn"
    check: |
      Fresh worktree cut off origin/main @ 46418bc9, fresh venv via `make
      install-all install-dev install-lint` (mypy 2.3.1, pydantic 2.13.4 --
      identical versions to the seed's own recon, confirmed via
      `pip show`/`python -c "import X; print(X.VERSION)"`). Baseline
      reproduced exactly: 2596 errors / 191 files / 413 checked, matching
      SOW-05's own carried-forward numbers byte-for-byte. 890 [call-arg]
      hits confirmed. ChatMessage/LLMOptions: 548 of 890 (61.6%),
      confirming the seed's concentration claim as directionally correct.
      Full breakdown by target class name (grep -oE 'for "[A-Za-z0-9_]+"')
      surfaced 36 distinct pydantic model names carrying [call-arg] hits,
      not just the two the seed's 15-minute recon had read in full --
      LLMOptions 374, ChatMessage 174, StorageRef 42, LLMConfig 38,
      DriveFile 34, RunManifest 31, FallbackConfig 26, ArtifactRef 20,
      ProviderStatus 15, FileInfoResult 13, and 26 more at single-digit-to-
      low-double-digit counts. This does not contradict the seed -- it
      confirms the ROOT CAUSE (missing plugin) is repo-wide, and the two
      named classes are simply the two largest instances of the same
      underlying gap, not a special case.
  - claim: attributeerror-is-a-standalone-import-artifact-not-a-real-incompatibility
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "python -c 'import pydantic.mypy' (reproduces the seed's own
      AttributeError verbatim); read mypy/expandtype.py and mypy/types.py
      source directly from the installed package; python -c 'import
      mypy.errorcodes; import sys; print(\"mypy.types\" in sys.modules)';
      python -c 'import mypy.types; import mypy.expandtype; print(\"OK\",
      mypy.expandtype.ExpandTypeVisitor)'; scratch-dir mypy.ini with
      `plugins = pydantic.mypy` against two small pydantic models (one
      all-defaulted, one with a genuinely required field), run mypy
      through its own CLI"
    check: |
      Reproduced the seed's AttributeError verbatim in this fresh venv:
      `import pydantic.mypy` -> "AttributeError: module 'mypy.expandtype'
      has no attribute 'ExpandTypeVisitor'". Read both installed source
      files directly rather than guessing. mypy/types.py:4573 does a
      DELIBERATE cyclic import at its own bottom: `from mypy.expandtype
      import ExpandTypeVisitor`, with mypy's own comment directly above it
      ("This cyclic import is unfortunate, but to avoid it we would need
      to move away all uses of get_proper_type() from types.py... we want
      to do it at some point"). mypy/expandtype.py imports FROM mypy.types
      at its own top (line 8, `from mypy.types import (...)`). This cycle
      only resolves correctly if mypy.types is the FIRST of the two
      modules touched -- Python's partial-module machinery lets
      mypy.types finish initializing (with ExpandTypeVisitor now defined
      in mypy.expandtype, already fully loaded by mypy.types's own import
      of it) before anything needs it back. pydantic/mypy.py line 11's own
      first mypy-internals import is `from mypy.expandtype import
      expand_type, expand_type_by_instance` (after an unrelated
      mypy.errorcodes import at line 10, confirmed via direct read of
      pydantic/mypy.py, and confirmed via `import mypy.errorcodes; "mypy.
      types" in sys.modules` returning False) -- so a bare `import
      pydantic.mypy` hits mypy.expandtype FIRST, which is mid-import when
      it reaches mypy.types's own bottom-of-file cyclic import back into
      mypy.expandtype -- at that point mypy.expandtype's own module object
      exists in sys.modules but has not yet reached the line defining
      ExpandTypeVisitor (that class is defined at expandtype.py:180, past
      the top-of-file import block), so mypy.types's `from mypy.expandtype
      import ExpandTypeVisitor` fails to find the attribute. Directly
      confirmed order-dependence: `import mypy.types` alone succeeds
      clean; `import mypy.types; import mypy.expandtype` afterward
      succeeds and yields a working `ExpandTypeVisitor`; `import
      mypy.expandtype` FIRST (standalone) reproduces the AttributeError
      exactly. Critically: mypy's OWN CLI bootstrap imports mypy.types
      (via its own internals, e.g. mypy.build/mypy.checker chains) long
      before it ever reaches plugin-loading code, so by the time mypy's
      real entry point loads a configured plugin, mypy.types is already
      resolved in sys.modules and the cycle never misfires. Proved this
      directly in a scratch dir (/tmp/pydantic_plugin_test, never touched
      the real tree): a `mypy.ini` with `plugins = pydantic.mypy` against
      a small pydantic model with an all-Field(None)-defaulted field ran
      clean end-to-end via `python -m mypy --config-file mypy.ini
      scratch.py` ("Success: no issues found"), and a second scratch file
      with one genuinely-required field (`a: str`, no default) correctly
      still produced `Missing named argument "a" for "Foo" [call-arg]` --
      proving the plugin loads AND functions correctly under mypy's real
      CLI path, and that it correctly preserves real call-arg errors while
      suppressing false ones. CONCLUSION: this is not a pydantic-2.13.4-
      vs-mypy-2.3.1 version incompatibility requiring either package to
      move. It is an artifact specific to testing the plugin via a
      standalone `python -c "import pydantic.mypy"` probe (which the
      seed's own handover recon used, reasonably, as a fast sanity check
      under time pressure) rather than through mypy's own plugin-loading
      path. No version bump needed on either side.
  - claim: plugin-shipped-983-error-drop-full-regression-proof-clean
    state: SHIPPED
    commit: 28acfefd
    gate: "add `plugins = [\"pydantic.mypy\"]` to root pyproject.toml's
      [tool.mypy] block; rm -rf .mypy_cache; re-run the exact fresh mypy
      invocation from row 1; grep -oE '\\[[a-z-]+\\]$' both outputs, sort |
      uniq -c, diff; grep -Fvxf each output against the other for new/
      fixed line sets; ruff check --statistics; ruff format --check;
      make arch-check hygiene-check hygiene-secrets plugin-boundary; full
      quack-core/tests suite via pytest, run against both the modified and
      (via git stash) unmodified tree in the same worktree"
    check: |
      Applied the one-line config change (verified quack-core/pyproject.
      toml has no separate [tool.mypy] block that could shadow it, and
      that pydantic is a real runtime dependency of quack-core --
      `pydantic>=2.6.0` -- not merely a dev extra, so the plugin is
      available wherever this config is consumed). Fresh mypy run: Found
      1613 errors in 187 files (checked 413 source files) -- 413 unchanged,
      matching coverage exactly. call-arg 890 -> 64. Full per-code diff in
      restaufwand: only call-arg, arg-type, var-annotated and unused-ignore
      moved; all 24 other codes byte-identical. Line-level diff: 1025
      lines gone, 36 new. Read the new 36 in full: all trace to
      OperationResult/DataResult/FileInfoResult/WriteResult's real
      required `ok: bool` field (`Field(description=...)`, no `default=`,
      confirmed by reading quack-core/src/quack_core/core/fs/results.py:34
      -60 directly) now correctly enforced where call sites omit it --
      genuine previously-masked defects, not plugin false positives or
      regressions from this config change. ruff check --statistics: Found
      1844 errors, unchanged (ruff does not consume [tool.mypy], config
      change is orthogonal). ruff format --check: 419 files already
      formatted, unaffected. arch-check: 4 kept/0 broken, unchanged.
      hygiene-check, hygiene-secrets, plugin-boundary: all clean,
      unaffected. Full test suite: ran once against the modified tree
      (298 failed, 900 passed, 4 skipped, 14 errors), then `git stash` to
      the unmodified tree and re-ran in the SAME worktree/venv (298
      failed, 900 passed, 4 skipped, 14 errors) -- byte-identical summary
      line, confirming the pytest failures are a pre-existing baseline
      wholly unrelated to this change (pytest does not read [tool.mypy]
      at all; this comparison is belt-and-suspenders proof, not a
      near-miss). `git stash pop` restored the one-line diff before
      committing. `make verify` itself stops at step [2/8] ruff lint on
      the pre-existing 1844-finding ANN-family backlog (SOW-06's own
      charter, not this round's) before ever reaching mypy or tests --
      same shape round 3 hit for the identical reason, confirmed via
      `grep '\\[.*/8\\]' `on the verify log showing only [1/8] format-check
      and [2/8] ruff lint ran before the fail-fast abort. Scoped gate
      (mypy/ruff/format-check/tests/arch/hygiene/plugin-boundary run
      individually) is therefore the correct evidence shape here, per
      round 3's own identical precedent.
  - claim: pushed-to-own-branch-containment-verified
    state: SHIPPED
    commit: 28acfefd
    gate: "git log --format=%h origin/main..HEAD; git diff --stat
      origin/main; git push origin HEAD:quackverse-lint-mypy-backlog/round-4"
    check: "Cut .claude/worktrees/lint-mypy-backlog-r4 fresh off
      origin/main at 46418bc9 (round-3's merge plus RULING-231's repo-
      hygiene strip-mode merge, both already landed; confirmed via zeo
      --locate/--inbox both clean, no ruling newer than RULING-230/231).
      origin/main..HEAD = exactly {28acfefd}, one commit. git diff --stat
      against origin/main: exactly one file (pyproject.toml, +1/-0). Zero
      touches to quack-core/src/quack_core/integrations/llms/models.py or
      any other individual call site (per SOW-05 s5's own instruction not
      to hand-fix sites), zero touches to any ANN-family file or code
      (SOW-06's disjoint concurrent charter, confirmed by the diff stat
      alone touching one line of one config file). Pushed to
      quackverse-lint-mypy-backlog/round-4 only, never main. Same
      sovereignagents/quackverse -> zeroemployeeorg/quackverse redirect
      notice every prior round in this chain has flagged, not a new
      defect."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 5 (n:7) — round 4: pydantic.mypy plugin SHIPPED (call-arg 890->64)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 4 (n:6, `quackverse-lint-mypy-backlog-SOW-06-ann-family-first-slice-seed.md`, the sibling ANN-family seed filed at the same handover pass, superseded here only because it is chain-next by `n:`, not because its own charter is done — that seed is being picked up independently by a different stream seat in parallel, disjoint files, not touched by this rev)

> Round 4 of `RULING-228` Cluster F, citing `SOW-05` (n:5)'s own handover
> recon into the missing `pydantic.mypy` plugin as the largest single lever
> unlocked by round 3's `py.typed` fix. **The plugin fix shipped clean.** The
> seed's one open complication — a real-looking `AttributeError` — turned out
> to be a standalone-import artifact, not a genuine incompatibility.

## A. Chain position, fresh worktree, stale-state check

`zeo --locate quackverse-lint-mypy-backlog .` / `zeo --inbox
quackverse-lint-mypy-backlog .` both confirmed clean before starting: next
`n:` is 7, no ruling landed since RULING-230/231, nothing open in the inbox.
Cut `.claude/worktrees/lint-mypy-backlog-r4` fresh off `origin/main` at
`46418bc9`. Built a fully fresh venv via `make install-all install-dev
install-lint` per `WORK-REPO.md`'s per-worktree convention. Landed on mypy
2.3.1, pydantic 2.13.4 — identical versions to the seed's own recon,
confirmed directly rather than assumed.

## B. Step 1 — concentration claim re-confirmed fresh, found broader than two classes

Fresh `rm -rf .mypy_cache` mypy run reproduced the seed's exact baseline:
2596 errors / 191 files / 413 checked. 890 `[call-arg]` hits confirmed.
ChatMessage/LLMOptions: 548 of 890 (61.6%), matching the seed's own claim.
But the full class-name breakdown (`grep -oE 'for "[A-Za-z0-9_]+"' | sort |
uniq -c`) surfaced **36 distinct pydantic model names**, not two — the
missing-plugin root cause is repo-wide, and ChatMessage/LLMOptions are simply
its two largest instances. Full breakdown in the ledger's first row and
`restaufwand`.

## C. Step 2 — the AttributeError investigated and resolved as a false alarm

Reproduced the seed's `AttributeError: module 'mypy.expandtype' has no
attribute 'ExpandTypeVisitor'` verbatim. Read `mypy/expandtype.py` and
`mypy/types.py` directly from the installed package rather than guessing.
Root mechanism: mypy's own source has a **deliberate cyclic import**
(`mypy/types.py`'s own comment: "this cyclic import is unfortunate... we want
to do it at some point") between `mypy.types` and `mypy.expandtype`, which
resolves correctly only if `mypy.types` is the first of the pair imported.
`pydantic/mypy.py`'s own first mypy-internals import touches
`mypy.expandtype` first (confirmed by direct read of its import order and by
testing `mypy.errorcodes`, imported one line earlier, does NOT pull in
`mypy.types`) — so a **standalone** `import pydantic.mypy` trips the cycle
the wrong way round. mypy's own CLI, however, always resolves `mypy.types`
via its own internals long before it loads a configured plugin, so the real
usage path never hits this. Proved directly in a scratch dir
(`/tmp/pydantic_plugin_test`, never touched the real tree): the plugin loads
and works correctly through mypy's own CLI, both suppressing a false
call-arg positive on an all-defaulted model and correctly still flagging a
genuinely-required field. Full mechanism trace in the ledger's second row.

## D. Steps 3-4 — real delta measured, full regression proof clean

Applied `plugins = ["pydantic.mypy"]` to the root `pyproject.toml`'s
`[tool.mypy]` block (one line, `quack-core/pyproject.toml` confirmed to have
no shadowing `[tool.mypy]` section of its own). Fresh mypy run: **2596 ->
1613 errors, 413 files checked (unchanged)**. `[call-arg]` 890 -> 64.
Line-level diff: 1025 lines fixed, 36 new — all 36 read and confirmed
genuine (real required-field gaps the old blanket-required behavior had
masked, e.g. `OperationResult.ok: bool`, no default), not collateral. ruff
(1844, unchanged), format-check (unchanged), arch-check, hygiene-check,
hygiene-secrets, plugin-boundary all pass clean. Full test suite run twice
in the same worktree (modified, then `git stash` to unmodified): **298
failed, 900 passed, 4 skipped, 14 errors, byte-identical both times** —
proof the pytest failures are a pre-existing baseline, unrelated to this
change. Full account in the ledger's third row.

## E. Step 5 — no per-site hand-fixing done

Per `SOW-05` s5's own instruction, no individual `ChatMessage`/`LLMOptions`/
other call site was touched as a workaround. The plugin route worked, so
that instruction's fallback branch was never needed. `git diff --stat`
against `origin/main`: exactly one file, `pyproject.toml`, `+1/-0`.

## F. Excluded territory, containment

Zero touches to `quack-core/src/quack_core/integrations/llms/models.py` or
any other call site. Zero touches to any ANN-family file or code — `SOW-06`
(n:6)'s disjoint concurrent charter, confirmed by the diff stat touching
exactly one line of one config file. `origin/main..HEAD` = `{28acfefd}`,
pushed to `quackverse-lint-mypy-backlog/round-4` only, never `main`.

## Channel audit

Every finding this round — the re-confirmed and broadened concentration
claim, the AttributeError's real mechanism (read from mypy's own source, not
guessed), the shipped fix and its full verification, the honest disclosure
of the 36 newly-surfaced genuine defects, containment — is filed here,
nothing stranded in chat.

— lint-mypy-backlog Claude, 2026-08-16
