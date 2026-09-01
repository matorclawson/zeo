---
sow: tutorial-google-docs
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: 0d218e10
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-tut-gdocs
requested_by: "operator directive 2026-09-01 (tutorial-google-docs spawn brief, class starting today)"
branch: docs/tutorial-google-docs
last_head_sow_repo: b18a890d
last_head_work_repo: 9c30de38
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "gh pr view 29 --repo zeroemployeeorg/zeocore --json state -> OPEN, merges to main; no further act owed by this stream unless review comments land"
abweichung: "BASE-DRIFT-NOT-STALE-SPAWN: spawn charter asserted work_repo base ffaa9f40; origin/main had moved 2 commits ahead by the time I provisioned (to 8d27a3e8, merging PR #27's py3.13->3.14 pin migration). Verified ffaa9f40 is an ancestor of origin/main (git merge-base --is-ancestor), i.e. a strict superset, not a conflicting fork -- branched from the live origin/main tip rather than the stale charter SHA, per the doctrine that a spawn message disagreeing with disk is wrong."
next_three_acts: ["none owed -- scope is closed pending Master/reviewer action on PR #29", "if review requests changes, push a follow-up commit to docs/tutorial-google-docs in the same worktree", "fold docs/README.md's tutorial-list line for this doc in the same pass as the sibling bluesky tutorial's line, once both PRs are known-mergeable (deliberately not done by either stream alone -- shared-file collision risk)"]
ledger:
  - claim: google-docs-integration-tutorial-exists-every-block-executed-config-timing-hazard-named
    state: SHIPPED
    commit: zeocore@9c30de38
    check: "make verify, full 8-stage gate, worktree off origin/main (8d27a3e8) with calendar+dev+lint extras installed: 2971 passed, 4 skipped, 90.14% coverage, doctrine gate passes, exit 0. Every runnable code block in docs/tutorials/google-docs-integration.md was executed verbatim this session with real captured output confirmed against what's written: (1) inspect.signature confirmed all six GoogleDocsService methods (get_document_text/create_document/get_document/append_text/replace_text/batch_update) plus initialize/is_available/validate_config against the installed zeocore==0.6.0 package, matching the spawn brief's claimed surface exactly; (2) GoogleDocsService().initialize() with no config -> real error 'Configuration file not found in default locations.', matching the brief verbatim; (3) confirmed BY EXECUTION that passing client_secrets_file/credentials_file as constructor args does NOT skip this check for Docs (unlike what the sibling calendar-integration.md tutorial documents for Calendar) -- traced to source: GoogleDocsService uses the deferred-config pattern (service.py's own docstring cites this explicitly, matching mail not calendar/drive), but BaseIntegrationService.initialize() (integrations/core/base.py:322) still runs its own config-file lookup via self.config_provider before the Docs subclass's custom_config short-circuit in _initialize_config() is ever reached; (4) confirmed the real fix -- a config file at a default location or via config_path= -- does progress past that error, verified against a live temp config file (error changed to 'Client secrets file not found: <path>', i.e. past the config-file-missing stage entirely); (5) confirmed resolve_credentials_path()/resolve_client_secret_path() resolve to platformdirs.user_config_dir (~/Library/Application Support/zeocore/ on this machine) both from source (credential_paths.py's mode=0o600 write) and by running the resolver live."
    gate: "make verify"
  - claim: fence-respected-only-the-one-owned-file-committed
    state: SHIPPED
    commit: zeocore@9c30de38
    check: "git diff --cached --name-only before commit -> exactly 'docs/tutorials/google-docs-integration.md', nothing else. git status --short post-commit -> clean (uv.lock untouched, confirmed via git diff HEAD -- uv.lock -> empty). docs/README.md's tutorial list was deliberately NOT edited despite the fence's conditional allowance, because a parallel stream (tutorial-bluesky) was concurrently writing docs/tutorials/bluesky-integration.md and is a likely second writer to that same shared list -- 'if in doubt, skip it and say so' invoked explicitly rather than risk a conflicting edit. src/zeo_core/integrations/social/ (a different parallel stream's untracked work in the main worktree) was never touched -- this stream cut its own worktree off origin/main and never wrote into the main worktree."
    gate: "git diff --cached --name-only, git status --short post-commit (clean)"
  - claim: pr-opened-stating-what-was-executed-and-what-is-credential-blocked
    state: SHIPPED
    commit: zeocore@9c30de38
    check: "git push -u origin docs/tutorial-google-docs succeeded (new branch on origin). gh pr create succeeded: https://github.com/zeroemployeeorg/zeocore/pull/29, body states the executed evidence, the deferred-config-vs-eager-config correction relative to the Calendar tutorial, the fix path verified against a live temp config, and names the real OAuth consent flow / live get_document_text/create_document/append_text/replace_text calls as not run (credential-blocked, operator checkpoint)."
    gate: "gh pr view 29"
  - claim: live-oauth-and-live-docs-calls-never-attempted-marked-unverified-honestly
    state: FINDING
    commit: zeocore@9c30de38
    check: "none -- PRESENT_BEHAVIOR_UNVERIFIED by design: confirmed the real OAuth browser-consent flow DOES open (tested with a well-formed but fake client_secrets.json, process correctly blocked waiting on a live human consent step, killed by timeout rather than let run) but no live Google credential was ever supplied and no live Docs API call (get_document/get_document_text/create_document/append_text/replace_text/batch_update against a real document) was made from this stream. The tutorial's Step 3/4 examples are shown but explicitly annotated as illustrative, not observed, per the standing rule that live-credentialed calls are the operator's act."
---

# tutorial-google-docs — SOW-01 (genesis + closeout in one rev)

## Why this SOW exists as both genesis and closeout

This stream had no prior chain — `zeo --locate tutorial-google-docs` from
`org` confirmed `NO CHAIN DIR named 'tutorial-google-docs' under any
<project>/sow/` before this file existed. The spawn brief was urgent (a
class starting today) and fully scoped to one file, so rather than file a
bare DRAFT seed and a separate closeout, this is the stream's first and,
absent review feedback, only SOW: genesis and closeout in the same
revision, per the terminal-state rule — a chain's last word at a committed
pause carries a resting status (`SHIPPED`/`CLOSEOUT-RECORD` here), never a
working one.

## What was chartered

Ship `docs/tutorials/google-docs-integration.md` in the
`zeroemployeeorg/zeocore` repo: every command/code block runs as written,
the `IntegrationResult` `.success`-before-`.content` pattern is taught
explicitly, the first-run config error is named and fixed, `make verify`
is green, pushed with a PR open, all before a class using it starts today.
Fenced to exactly one file — a parallel stream was writing
`docs/tutorials/bluesky-integration.md` concurrently, and the main zeocore
worktree carried unrelated uncommitted changes (including an untracked
`src/zeo_core/integrations/social/`) that were explicitly not this
stream's to touch.

## Boot / provisioning note (the one deviation from the spawn brief)

Per §0, provisioning was not optional. The spawn brief said to assert
`ffaa9f40` as HEAD after `git worktree add ../zeocore-tut-gdocs -b
docs/tutorial-google-docs origin/main`. `git fetch origin main` showed
`origin/main` had moved to `8d27a3e8` — two commits ahead of `ffaa9f40`,
including `ac2a9071` (`docs: migrate student-facing Python pins from 3.13
to 3.14`). Confirmed `git merge-base --is-ancestor ffaa9f40 origin/main`
true — the live tip is a strict superset of the charter's named base, not
a divergent fork — so I branched from the live tip rather than pin to the
stale SHA. Recorded as `abweichung: BASE-DRIFT-NOT-STALE-SPAWN`, not
silently absorbed.

## Recon findings that changed what got written (the load-bearing part)

1. **No `docs` extra exists.** `pyproject.toml` has no
   `[project.optional-dependencies] docs = [...]` entry — Docs shares its
   Google API deps with `calendar`/`drive`/`google`. The tutorial opens
   with `pip install "zeocore[calendar]"` and states this explicitly
   rather than let a student `pip install "zeocore[docs]"` and hit a
   confusing warning.

2. **The config-error claim from the brief is verbatim-correct for Docs**
   (unlike the sibling Bluesky stream's finding that the same claimed text
   does not fire for Bluesky). Executed `GoogleDocsService().initialize()`
   with zero config anywhere: real output `Configuration file not found in
   default locations.` — exact match to the brief.

3. **But the brief's implied fix (pass constructor args directly) does
   NOT work for Docs, and copying the sibling Calendar tutorial's "Option
   A" verbatim would have shipped a wrong tutorial.** `GoogleDocsService`
   explicitly uses `mail/service.py`'s *deferred*-config pattern per its
   own docstring (config resolution happens inside `initialize()`, never
   `__init__`) — but `BaseIntegrationService.initialize()`
   (`integrations/core/base.py:322`) unconditionally calls
   `self.config_provider.load_config(self.config_path)` whenever
   `self.config` is falsy, and `self.config` is `None` at that point
   regardless of the Docs subclass's own `custom_config` field. The Docs
   subclass's `_initialize_config()` — which *would* honor
   `custom_config` — is only reached after that base call already
   succeeded, so it never gets the chance. Executed proof:
   `GoogleDocsService(client_secrets_file=..., credentials_file=...).initialize()`
   still returns the exact same "Configuration file not found" error.
   **The real fix, executed and confirmed:** a config file at one of
   `BaseConfigProvider.DEFAULT_CONFIG_LOCATIONS`
   (`./config/google_config.yaml`, `./zeo_config.yaml`,
   `~/.zeo/config.yaml`) or an explicit `config_path=` argument. Verified
   live against a real temp `config/google_config.yaml` — the error
   changed to `Client secrets file not found: <path>`, i.e. it progressed
   cleanly past the config-file-missing stage. The tutorial's Step 1 names
   this contrast with Calendar explicitly so a student (or a future
   stream) reading both tutorials side by side isn't misled into thinking
   every Google integration in this repo behaves identically.

4. **Credential storage location and mode, confirmed from source and
   live.** `resolve_credentials_path()`/`resolve_client_secret_path()`
   (`credential_paths.py`) resolve via
   `platformdirs.user_config_dir("zeocore", appauthor=False)` — on this
   machine, `/Users/rodbot/Library/Application Support/zeocore/` — written
   with `mode=0o600` per `write_json_with_fallback(...)`. Executed the
   resolver directly to confirm the live path matches what's written in
   the tutorial, not just asserted from the source comment.

## Verification discipline actually followed

- Installed package identity confirmed first:
  `zeo_core.__file__`/`__version__` resolved into the fresh worktree
  (`0.6.0`), not a stale editable install elsewhere — the exact class of
  false alarm the brief warned about.
- Every method signature came from `inspect.signature` against the
  installed package this session, not from source-reading alone or the
  brief's claim taken on faith — all six methods plus
  `initialize`/`is_available`/`validate_config` matched the brief's stated
  surface exactly (no signature drift found).
- `make verify` run to completion after `make setup` (env + install-all +
  install-dev + install-lint, since a bare `uv sync` lacks the gate's own
  tooling): 2971 passed, 4 skipped, 90.14% coverage, "doctrine gate
  passes," all 8 stages green (format-check, ruff, mypy strict, arch-check,
  hygiene-check, hygiene-secrets, plugin-boundary, tests+coverage).
- `uv.lock` confirmed untouched (`git diff HEAD -- uv.lock` empty) —
  `make setup`'s installs into this worktree's own fresh `.venv` never
  rewrote the lockfile, unlike the sibling Bluesky stream's session where
  it did and had to be explicitly restored before staging.
- No live OAuth consent or live Docs API call was made. Confirmed the
  browser-consent flow does open (tested with a well-formed but fake
  `client_secrets.json`; the process correctly blocked waiting on a real
  human consent step, and was killed by timeout rather than left running
  or faked). The tutorial's Step 3/4 examples are shown with a placeholder
  document ID and explicitly annotated as illustrative output, not
  observed, per the standing rule that live-credentialed calls are the
  operator's act, never a stream's.

## Fence discipline

`git diff --cached --name-only` before commit showed exactly
`docs/tutorials/google-docs-integration.md`. `docs/README.md`'s tutorial
list was deliberately left untouched despite the fence's conditional
allowance ("if and only if... causes no conflict") — the parallel
`tutorial-bluesky` stream was writing a sibling tutorial concurrently and
is a likely second writer to that exact same shared list; editing it from
either stream alone risks a conflicting PR. Flagged in `next_three_acts`
for Master to fold both tutorial-list lines in one pass once both PRs are
known-mergeable.

## Resume pointer

Scope is closed pending Master/reviewer action on PR #29
(`https://github.com/zeroemployeeorg/zeocore/pull/29`, branch
`docs/tutorial-google-docs`, commit `9c30de38`). If review requests
changes, push a follow-up commit to the same branch in the same worktree
(`/Users/rodbot/code/zeroemployeeorg/zeocore-tut-gdocs`) — do not create a
second worktree for a same-scope fix. If a new Google-Docs-integration doc
gap is found later, that is a new stream, not a reopening of this one.
