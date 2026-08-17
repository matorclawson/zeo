---
sow: zeocore-extraction
n: 1
schema_rev: 17
project: quackverse
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-17'
updated: '2026-08-17'
genre: sow
resolved_by: null
issue_first: true
requested_by: "operator directive, 2026-08-17, this session, direct to Master:
  prepare quack-core for open-source pip release under MIT license --
  create examples, create documentation, decide repo structure, rename
  from quackverse/quack-core to a zeo-prefixed name (zeoverse/zeocore/etc),
  use canonical Python naming throughout. Locked with the operator across
  several rounds of AskUserQuestion this session: relicense AGPL-3.0 to
  MIT (operator confirmed rights), v1 ships quack-core only (other
  quack-* packages stay in the private quackverse monorepo), standalone
  repo not a monorepo, repo/PyPI name zeocore, Python import zeo_core,
  full rename depth (not just the import path -- Quack* classes, QUACK_*
  env vars, config filenames, the .quack/ marker all rename too, no
  back-compat owed since this is a clean v1), root-detection replaced
  with standard pyproject.toml/.git walk-up instead of a hardcoded
  directory-name marker."
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_work_repo: 224d17cb
done_when: |
  zeocore v0.1.0 is live on real PyPI (`pip install zeocore` resolves and
  installs), the GitHub repo (zeroemployeeorg/zeocore) is public with CI
  green across Python 3.10-3.13, and README/docs/examples describe the
  actual current API (not an aspirational or stale one) -- ALL independently
  verified true at this filing, not merely reported by a stream.
restaufwand: |
  0 on this SOW's own chartered scope (extraction through v0.1.0 publish,
  all steps below shipped and independently verified). What remains for
  the CHAIN, named explicitly rather than left implicit: (1) two genuine
  design forks worth a real design/ filing before deciding
  (zeocore-extraction-DESIGN-01 python-version-floor,
  zeocore-extraction-DESIGN-02 extras-install-verification), both filed
  alongside this SOW; (2) a broader "what's next for zeocore" priority
  list that is NOT a bounded either/or and therefore does not belong in
  design/ genre -- recorded instead in this SOW's own s6 below and in this
  stream's learnings entry, for whoever charters the next round to read
  before re-deriving it from scratch; (3) Sparring's cosign on RULING-286
  (the design/ genre itself) remains separately owed, per that ruling's
  own s4/s5 -- not this stream's to resolve, named here only so a future
  reader of this SOW does not mistake the genre as fully ratified.
ledger:
  - claim: quack-core-extracted-with-full-git-history-preserved
    state: SHIPPED
    commit: zeocore@320a98b1 (extraction boundary, verified matching
      quackverse@aba5f78b's own quack-core/ subtree exactly)
    gate: "git subtree split --prefix=quack-core, run by Master personally
      (not delegated -- git history surgery judged too irreversible-feeling
      to hand to a stream), on a disposable local clone, never touching the
      working quackverse monorepo. File-count cross-check: 226 src files /
      210 test files in the extracted repo, byte-identical to a fresh
      survey of quackverse/quack-core/ immediately before the split."
    check: "305 commits of genuine quack-core-scoped history, oldest-first
      ordering intact, no monorepo-sibling-package bleed-through (spot-
      checked: no commit in the extracted history touches a path outside
      what is now the new repo's own root)."
  - claim: full-rename-quack-to-zeo-verified-zero-functional-residue
    state: SHIPPED
    commit: zeocore@d4e4aef7 (the rename commit itself) plus follow-on
      fixes through 224d17cb
    gate: "grep -ri quack sweep across the whole repo (src, tests, docs,
      config, Makefile, .importlinter, LICENSE), run independently by
      Master, not trusted from the executing stream's own citation"
    check: "quack_core -> zeo_core (import identity), quack-core ->
      zeocore (PyPI dist name, Makefile vars, marker-dir list), ~26
      Quack* classes -> Zeo* (QuackError -> ZeoError etc), QUACK_* env
      vars -> ZEO_*, quack_config.yaml/quack_policy.yaml ->
      zeo_config.yaml/zeo_policy.yaml, .quack/ -> .zeo/, entry-point
      group strings quack_core.modules/.integrations ->
      zeo_core.modules/.integrations (pyproject.toml AND the loader call
      sites updated together, not just one). Final independent sweep:
      every remaining 'quack' hit is a justified historical/provenance
      comment (git-origin notes, CHANGELOG entries describing the fork's
      own history) -- zero functional identifiers remain."
  - claim: two-broken-things-fixed-not-merely-renamed
    state: SHIPPED
    commit: zeocore@c02b0f04 (version sourcing), f6e76fdd (root detection)
    gate: "actual wheel build + install into a fresh, independent venv
      (not the repo's own dev venv), run by Master personally"
    check: "1) [tool.hatch.version] pointed at src/zeo_core/__init__.py
      but that file had NO __version__ string at all -- confirmed broken
      by grep before the fix, confirmed fixed by building a real wheel
      (zeocore-0.1.0-py3-none-any.whl), pip-installing it into
      /tmp/zeocore-clean-install-test, and running
      'import zeo_core; zeo_core.__version__' from that fresh venv,
      import location confirmed resolving to the installed site-packages
      copy not any dev source tree. 2) core/paths/_internal/utils.py's
      project-root detection hard-coded a check for a directory literally
      named 'quack-core' (monorepo-specific, meaningless in a standalone
      repo) -- replaced with a walk-up for pyproject.toml or .git, no
      hardcoded name, 9 new tests covering nested-subdirectory discovery,
      both .git forms, and non-hanging termination at the filesystem
      root."
  - claim: mit-relicense-landed
    state: SHIPPED
    commit: zeocore@9af47820
    gate: "new root LICENSE file (standard MIT text) + pyproject.toml
      license field/classifier update, grep for Copyright/SPDX/AGPL/MIT
      across all of src/ to confirm the correct scope of the change"
    check: "LICENSE replaced with standard MIT text; pyproject.toml
      license field/classifier updated from AGPL-3.0/GPLv3 to MIT.
      Confirmed zero per-file legal headers existed anywhere in the
      source tree before this change (grep for
      Copyright/SPDX/AGPL/MIT across all of src/ -- zero hits, only the
      unrelated QV-LLM monorepo-tooling marker comment, later stripped
      separately) -- so this was correctly a single-file change, not a
      per-file header sweep, confirmed by direct verification rather
      than assumed simplicity."
  - claim: docs-and-examples-rebuilt-against-verified-current-api
    state: SHIPPED
    commit: zeocore@429900da (README/GET-STARTED rewrite),
      91b31fff (examples), 224d17cb (README second rewrite, see below)
    gate: "every code example independently re-run by Master before
      being accepted, every factual claim (extras taxonomy, module list,
      Python version, install command syntax) checked against live
      pyproject.toml/source, not carried forward from the prior README's
      own claims"
    check: "Old README described a fictional architecture (a Ticket
      System, an Artifact Store, a Ledger, Discovery primitives) that
      does not exist anywhere in current source -- confirmed by grep,
      zero such modules. GET-STARTED.md stated a wrong Python version
      requirement (3.13 vs the real >=3.10) and a broken install command.
      A first rewrite pass fixed both plus found and fixed FURTHER
      fabricated content the original survey had not caught: a
      zeo_core.cli module that does not exist anywhere, wrong env-var
      names, a custom-plugin example implementing the wrong protocol
      shape. Three new examples (toolkit_usage.py ported from an
      already-verified monorepo rewrite, minimal_tool.py, error_handling.py)
      -- each actually executed by Master, real output confirmed, not
      merely typechecked."
  - claim: readme-rewritten-second-time-for-adoption-quality
    state: SHIPPED
    commit: zeocore@224d17cb
    gate: "researched actual README source (not paraphrased summaries)
      of httpx, pydantic, attrs, ruff, click, polars, typer, FastAPI,
      rich via a dedicated research pass; every claim in the rewritten
      README independently verified against live source/config before
      being written; the quick-start snippet run character-for-character
      as printed"
    check: "Prior README was accurate but thin (a bullet list, one
      badge) -- operator explicitly flagged it as not meeting the bar of
      well-adopted Python OSS projects. Rewrite applied cross-project
      patterns found in the research (terse one-line hook, inline REPL-
      style output on the quick-start, a 'why typed result over
      exception' positioning paragraph instead of a competitor
      comparison table, honest minimal badges with NO downloads badge
      and NO fabricated used-by/sponsors content given 0 stars/0
      downloads at filing time, an honest 'project status: first
      release, API may shift' note). Caught and fixed a real bug WHILE
      verifying the rewrite's own quick-start snippet: an earlier draft
      referenced ctx without constructing it, and claimed
      result.status prints as the bare string 'success' when it
      actually prints CapabilityStatus.success -- both caught by
      actually running the snippet, not by review. Also found and fixed
      a real, independent packaging bug while verifying the extras
      table's own claims: zeocore[all] was missing requests, which the
      github integration hard-depends on (import requests in
      auth.py/client.py/several operations modules) -- invisible until
      now only because requests happened to already be present in every
      dev venv used so far as some other package's transitive
      dependency. Verified the fix in a genuinely fresh venv with none
      of that transitive baggage."
  - claim: ci-green-across-full-python-support-matrix-after-catching-three-real-bugs
    state: SHIPPED
    commit: zeocore@ad7253e1 (final fix landing all 4 legs green)
    gate: "gh api against GitHub's own Actions run/job endpoints, run
      directly by Master, never trusted from a stream's own report of
      what CI showed"
    check: "CI's FIRST EVER real run on this repo (a truly fresh
      checkout, unlike any local dev session this whole project which
      only ever ran Python 3.13) immediately found a real,
      whole-suite-crashing bug on Python 3.10/3.11: an autouse test
      fixture monkeypatched pathlib.Path.__init__ only, but
      Path.__init__ is literally object.__init__ pre-3.12 (all real
      parsing happens in __new__ on those versions) -- calling through
      to it with any args raised TypeError on every single Path(...)
      construction, INTERNALERROR-aborting the whole suite. Fixed by
      coercing on both __new__ and __init__, matching whichever one does
      the real work per version -- root cause independently re-derived
      by reading Path's actual source on all 4 versions via
      inspect.getsource, not guessed. Fixing that surfaced a SECOND, real
      bug: unittest.mock's dotted-string @patch() target resolution
      changed in 3.11 (pkgutil.resolve_name vs an eager getattr-walk),
      and three call sites depended on the newer semantics, causing
      silent cross-test state pollution on 3.10 (57 failures, later
      root-caused to three distinct mechanisms and fixed at each site,
      not papered over). Fixing THAT surfaced a THIRD: typing.Protocol's
      __instancecheck__ changed its structural-membership check from
      hasattr to inspect.getattr_static in 3.12, so 5 tests asserting a
      bare MagicMock() does not satisfy a runtime-checkable protocol
      passed on 3.12/3.13 and failed on 3.10/3.11 -- fixed via explicit
      spec= on the mocks (version-stable, expresses the real intent)
      rather than a version-gate. Final state, confirmed via GitHub's
      own API: all 4 matrix legs (3.10/3.11/3.12/3.13) conclusion
      'success'."
  - claim: published-to-pypi-v0.1.0-verified-installable-behaviorally-not-just-per-ci-report
    state: SHIPPED
    commit: zeocore@224d17cb (tagged v0.1.0)
    gate: "pip install zeocore==0.1.0 into a genuinely fresh venv, by
      Master, then running the real README quick-start against it --
      not trusted from the publish workflow's own 'success' status alone"
    check: "First tag-push attempt failed cleanly at the build step
      (make build depended on the PyPA build package, never declared in
      the dev extra -- only worked locally by accident via a stale dev
      venv's own transitive install). Fixed (added build>=1.0.0 to dev
      extra, plus an explicit sdist exclude list after a SEPARATE real
      bug: hatchling's sdist target has no include/exclude config by
      default and does not reliably defer to .gitignore, so a stray
      local multi-version-testing venv's own absolute-path symlink broke
      sdist packaging entirely -- fixed with an explicit exclude list,
      independently reproduced and re-verified fixed). Republished via
      manual workflow_dispatch (matching the operator's own actual release
      process, confirmed directly by the operator mid-session, not
      assumed) staged through TestPyPI first, then real PyPI. A first
      PyPI trusted-publisher OIDC exchange failed with 'invalid-publisher'
      -- diagnosed as almost certainly a first-use pending-publisher quirk
      once the operator confirmed the actual PyPI-side config
      (repository/workflow-filename/environment-name) was already correct;
      resolved on retry via manual dispatch. Published to PyPI
      confirmed both via PyPI's own JSON API (pypi.org/pypi/zeocore/json
      returning version 0.1.0) AND by Master personally installing
      zeocore==0.1.0 into a fresh venv and running the real quick-start
      example against it, output matching the README exactly. Publish
      workflow itself redesigned (TestPyPI staging via workflow_dispatch,
      separate testpypi/pypi GitHub Environments, a post-publish
      smoke-test job that installs the just-published package and
      imports it) against a proven pattern the operator pointed to from
      a sibling repo, not invented from scratch -- CONTRIBUTING.md now
      documents the full release process and the exact
      trusted-publisher setup requirements, since ambiguity in 'what
      exactly has to match' is what caused the one real publish hiccup."
genre: sow
---

# SOW — zeocore-extraction — Rev 1 (n:1) — extraction, rename, and v0.1.0 public release

**Created:** 2026-08-17 — **Status:** SHIPPED — **Lifecycle:** CLOSEOUT-RECORD

## 0 — what this closes

The operator asked, mid-session (this same session that had just driven quackverse's own
mypy-strict backlog from 190 to 0), for something categorically different: take the one
mature package in the monorepo (`quack-core`, 226 src files, 90%+ coverage, 0 lint/type
errors as of the mypy work) and prepare it for a real, public, MIT-licensed PyPI release
under a new name. This SOW records that work end to end — extraction through a genuinely
live, verified-installable v0.1.0 on real PyPI — not a report of intent, a closeout of
completed, independently-verified work.

## 1 — decisions locked with the operator before any file was touched

Per this chain's own standing discipline (never assume a naming/scope/licensing decision
that's genuinely the operator's to make), five real forks were surfaced via `AskUserQuestion`
before any extraction work began:

1. **License**: AGPL-3.0 → MIT. Operator confirmed rights to relicense.
2. **v1 scope**: `quack-core` only. `quack-runner`, `quack-integrations`, and the empty stub
   packages (`quack-agents`, `quack-chat`, `quack-showrunner`) stay in the private
   `quackverse` monorepo, untouched, for a possible later release.
3. **Structure**: standalone repo, not a monorepo — nothing else was mature enough to justify
   an umbrella structure on day one.
4. **Naming**: repo `zeocore`, PyPI distribution `zeocore`, Python import `zeo_core` — checked
   available on both PyPI and as a repo name under the operator's actual GitHub org
   (`zeroemployeeorg`) before committing.
5. **Rename depth**: full, not just the import path — operator confirmed no back-compat is
   owed for a clean v1, so `Quack*` classes, `QUACK_*` env vars, config filenames, and the
   `.quack/` marker all renamed too, not just `quack_core` → `zeo_core`.

## 2 — the work, in the sequence it actually happened

Two survey agents (structural, OSS-readiness-gap) ran in parallel before any transform work,
surfacing real problems beyond naming: a broken version-sourcing mechanism, monorepo-specific
root-detection logic, a README describing a nonexistent architecture, and an entire missing
community/release layer (no CONTRIBUTING/CODE_OF_CONDUCT/CHANGELOG/CI anywhere).

**Extraction** (Master, personally — the one step judged too irreversible-feeling to
delegate): `git subtree split --prefix=quack-core` on a disposable local clone, producing a
new standalone repo with 305 commits of genuine history, root-relative paths, zero ties back
to the monorepo.

**Rename + repair + license** (spawned stream, independently re-verified by Master at every
gate): the full `quack`→`zeo` rename described in the ledger above, plus two genuinely broken
mechanisms fixed for real (version sourcing, root detection), plus the MIT relicense. One real
production bug found and fixed along the way, unrelated to the rename itself: pandoc
conversion validation logic was silently weakening its own correctness checks by checking
whether the substring `"test"` appeared in a file path string — a real user with `"test"`
anywhere in a legitimate filename got falsely lenient validation. Fixed by removing the
path-sniffing entirely, replaced with an explicit config-driven signal.

**Docs + examples** (spawned stream, independently re-verified): rebuilt from scratch where
the old content was stale/fabricated, mechanically renamed where it was already accurate.
Three new, individually-executed-and-confirmed examples.

**CI** (spawned stream, independently re-verified): GitHub Actions workflows for the
test/lint/typecheck matrix and PyPI trusted-publish-on-tag. This is where the real payoff of
building CI at all showed up immediately — see the ledger's own CI entry for the three
cross-version bugs it caught on its very first real run, each root-caused to the actual
CPython/stdlib source difference and fixed properly, not papered over or version-gated away.

**Publish** (Master, personally, plus two more spawned fix rounds): the actual `v0.1.0` cut,
including two real packaging bugs found only by attempting a genuine publish (a missing build
dependency, a broken sdist exclude config) and one process/tooling gap (the publish workflow's
own design was upgraded mid-session against a sibling repo's proven pattern the operator
pointed to, adding TestPyPI staging and a post-publish smoke test, after the operator flagged
that the original design didn't match best practice).

**README rewrite for adoption** (Master, personally, after the operator flagged the original
as "extremely basic" and below the bar of well-adopted Python OSS projects): a dedicated
research pass into 9 real, well-regarded Python projects' actual README source, applied as a
concrete rewrite rather than generic polish — see the ledger's own entry for what changed and
why.

## 3 — the discipline held throughout, named explicitly

Every single claim in this SOW's own ledger was independently re-verified by Master before
being written down here — a stream's own "done" report was never treated as the check. This
showed up as real value more than once: the version-sourcing fix wasn't trusted until an
actual wheel was built and installed into a genuinely fresh venv; the CI-green claim wasn't
trusted until `gh api` was queried directly against GitHub's own run/job records, not a
stream's paste of terminal output; the final PyPI publish wasn't trusted until Master
personally `pip install`ed the real, live package and ran the real README example against it.

## 4 — genuine forks, filed separately as design/ genre (RULING-286)

Two real, bounded, 2+-option comparisons surfaced during this work that are not yet decided
and genuinely could go either way — filed as their own `design`-genre documents (per
`authoring/design-authoring-SKILL.md`, RULING-286), not folded into this closeout SOW's own
prose:

- `zeocore-extraction-DESIGN-01-python-version-floor.md` — whether `requires-python = ">=3.10"`
  should move, given Python 3.10's own EOL is roughly two months away as of this filing and
  this session's own CI matrix already found three real cross-version bugs specifically
  because 3.10/3.11 are still supported.
- `zeocore-extraction-DESIGN-02-extras-install-verification.md` — whether/how to add CI
  coverage that would have actually caught the `zeocore[all]` missing-`requests` bug found
  tonight, given that CI's own current install path (`make setup` = `install-all` +
  `install-dev` + `install-lint` together) would not have caught it either, for the same
  transitive-dependency-masking reason the bug went unnoticed locally.

## 5 — what this SOW does NOT decide

Per the same restraint the design-genre's own doctrine names: a broad "what should we do with
zeocore next, in terms of features" is NOT a bounded either/or, and forcing it into a design
filing would misuse the genre. That content lives in §6 below (a plain priority list, not a
comparison) and in this stream's own `learnings/` entry — not stretched into a fake fork to
satisfy an instruction that named a genre without necessarily knowing its actual bar (this
was independently confirmed against RULING-286's own primary text and against zero-employee's
own Master, who built and governs the genre, before this SOW was structured this way).

## 6 — where I'd take zeocore next (priority list, not a design fork)

Recorded here because it's real, useful, and asked for — but explicitly NOT a comparison of
mutually exclusive options, so it does not belong in `design/` genre. Ordered roughly by
leverage-per-effort, based on what this session's own work actually surfaced as gaps, not
speculation:

1. **Close the two open design forks first** (§4) — both are cheap to decide and block real
   follow-on work (the version floor affects every future CI run's own cost/coverage tradeoff;
   the extras-verification question affects how much a future dependency-drift bug like
   tonight's `requests` gap costs to catch next time).

2. **`zeo_core.adapters.http`'s test depth is thin relative to its surface.** It's the one
   module offering a real "expose a tool over the network" story, and it's the only integration
   point a consumer building a service (not just a script) would reach for first. Worth an
   honest look at its coverage number specifically (not just the repo-wide 90% floor, which a
   thin-but-passing module can hide behind) before anyone treats it as production-ready.

3. **`src/zeo_core/_dev/`'s `run_local.py` is genuinely dev-only orchestration code shipping
   inside the public package.** It works (fixed tonight, see the earlier mypy-backlog
   session's own RULING-277), but a stranger `pip install`ing zeocore has no reason to receive
   a script meant for this org's own local iteration. Worth a real decision: exclude it from
   the wheel (a `[tool.hatch.build.targets.wheel] exclude` entry, same mechanism used tonight
   for the sdist fix), or keep it and document why a public package ships an internal dev
   script.

4. **`examples/` has exactly three files.** They're real and each individually verified this
   session, which is a good floor, not a ceiling. The most valuable next example, based on
   what a real adopter would actually reach for: something demonstrating one full integration
   end-to-end against a live (or realistically mocked) external service — GitHub is probably
   the lowest-friction choice (no OAuth dance, a personal access token is enough), and would
   directly answer "does this actually work with a real integration, or only the toy example"
   for anyone evaluating the package.

5. **No `mkdocs`/Sphinx docs site exists.** `GET-STARTED.md` and the module-level docs
   (`contracts/README.md`, `core/fs/ARCHITECTURE.md`, etc) are real and accurate, but they're
   scattered markdown files, not a browsable site. Worth doing once (not before) the package
   has had a little real usage — a docs site optimized for an API surface that's still likely
   to shift before 1.0 is optimizing the wrong layer first.

6. **No `py.typed`-consumer-facing type-checking CI** (i.e., a check that a downstream
   project importing `zeo_core` and running mypy against ITS OWN code sees the types zeocore
   ships resolve correctly, not just that zeocore's own internal `mypy --strict` passes).
   `py.typed` is present (confirmed this session) but never behaviorally proven from a
   consumer's own vantage point — the same "textual vs behavioral" gap this whole project has
   caught elsewhere.

7. **Consider a `0.2.0` milestone scoped explicitly to "things a real early adopter's first
   week of usage would surface"** rather than a large speculative feature push — this
   project's own session-long pattern (survey before building, verify before trusting,
   real bugs found by actually using the thing rather than by review) is worth applying to
   zeocore's own roadmap, not just to the extraction work that produced it.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: yes — this closeout
SOW, its two sibling `design/` filings (§4), and this stream's `learnings/` entry are the
complete record. No decision was left in chat alone.

— zeocore-extraction, 2026-08-17
