---
sow: tutorial-bluesky
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: 49371469
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-tut-bsky
requested_by: "operator directive 2026-09-01 (tutorial-bluesky spawn brief, class starting today)"
branch: docs/tutorial-bluesky
last_head_sow_repo: b18a890d
last_head_work_repo: 64ef36c3
last_host: matormini-01.local
issue_first: true
resume_cost: 0
done_when: "gh pr view 28 --repo zeroemployeeorg/zeocore --json state -> OPEN, merges to main; no further act owed by this stream unless review comments land"
abweichung: "BASE-DRIFT-NOT-STALE-SPAWN: spawn charter asserted work_repo base ffaa9f40; origin/main had moved 2 commits ahead by the time I provisioned (to 8d27a3e8, merging PR #27's py3.13->3.14 pin migration). Verified ffaa9f40 is an ancestor of origin/main (git merge-base --is-ancestor), i.e. a strict superset, not a conflicting fork -- branched from the live origin/main tip rather than the stale charter SHA, per the doctrine that a spawn message disagreeing with disk is wrong."
next_three_acts: ["none owed -- scope is closed pending Master/reviewer action on PR #28", "if review requests changes, push a follow-up commit to docs/tutorial-bluesky in the same worktree", "flag to Master that the charter's claimed verbatim first-error text does not match Bluesky's real behavior (see ledger note) in case the same claim was handed to a sibling docs stream"]
ledger:
  - claim: bluesky-integration-tutorial-exists-every-block-executed-byte-offset-hazard-named
    state: SHIPPED
    commit: zeocore@64ef36c3
    check: "make verify, full 8-stage gate, worktree off origin/main (8d27a3e8) with bluesky+dev+lint extras installed: 2971 passed, 4 skipped, 90.14% coverage, doctrine gate passes, exit 0. Every runnable code block in docs/tutorials/bluesky-integration.md was executed verbatim this session with real captured output pasted into the file: (1) inspect.signature confirmed BlueskyIntegration.post/__init__, LinkSpan, MentionSpan, IntegrationResult, compute_facets against the installed zeocore==0.6.0 package; (2) bsky.initialize() with no credentials configured -> real stdout 'False Failed to authenticate Bluesky: No Bluesky identifier/app_password provided'; (3) compute_facets('café ☕ https://example.com done', links=[LinkSpan(...)])[0]['index'] -> real output {'byteStart': 10, 'byteEnd': 29}, contrasted against the char-offset (7, 26) a hand-rolled implementation would wrongly produce -- both numbers independently re-verified by direct python3.14 execution, not asserted from memory."
    gate: "make verify"
  - claim: fence-respected-only-the-one-owned-file-committed
    state: SHIPPED
    commit: zeocore@64ef36c3
    check: "git diff --cached --name-only before commit -> exactly 'docs/tutorials/bluesky-integration.md', nothing else. uv.lock was incidentally modified by uv sync/make install-all|install-dev|install-lint (needed to get ruff/mypy/pytest and the bluesky extra's platformdirs/requests onto a fresh worktree) and was explicitly git checkout -- restored before staging, so it never entered the index. src/zeo_core/integrations/social/ (the parallel stream's untracked work in the main worktree) was never touched -- this stream cut its own worktree off origin/main and never cd'd into the main worktree for any write."
    gate: "git diff --cached --name-only, git status --short post-commit (clean)"
  - claim: pr-opened-stating-what-was-executed-and-what-is-credential-blocked
    state: SHIPPED
    commit: zeocore@64ef36c3
    check: "git push -u origin docs/tutorial-bluesky succeeded (new branch on origin). gh pr create succeeded: https://github.com/zeroemployeeorg/zeocore/pull/28, body states the executed evidence, the byte-offset proof numbers, the MentionSpan.did correction, the config-error charter-mismatch correction, and names authenticate()/post() against the live API as not run (credential/live-post blocked by design, per the never-post-live rule)."
    gate: "gh pr view 28"
  - claim: live-post-and-live-authenticate-never-attempted-marked-unverified-honestly
    state: FINDING
    commit: zeocore@64ef36c3
    check: "none -- PRESENT_BEHAVIOR_UNVERIFIED by design: no call to BlueskyAuthProvider.authenticate() with real credentials or BlueskyIntegration.post() against the live API was made from this stream, per the standing rule that posting/authenticating live is the operator's act, not a stream's. The tutorial's authenticate() example is shown but explicitly annotated as not run in this session."
---

# tutorial-bluesky — SOW-01 (genesis + closeout in one rev)

## Why this SOW exists as both genesis and closeout

This stream had no prior chain — `zeo --locate tutorial-bluesky` from `org`
confirmed `NO CHAIN DIR named 'tutorial-bluesky' under any <project>/sow/`
before this file existed. The spawn brief was urgent (a class starting
today) and fully scoped to one file, so rather than file a bare DRAFT seed
and a separate closeout, this is the stream's first and, absent review
feedback, only SOW: genesis and closeout in the same revision, per the
terminal-state rule (§5/RULING-16 line) — a chain's last word at a
committed pause carries a resting status (`SHIPPED`/`CLOSEOUT-RECORD`
here), never a working one.

## What was chartered

Ship `docs/tutorials/bluesky-integration.md` in the `zeroemployeeorg/zeocore`
repo: every command/code block runs as written, the UTF-8 byte-offset
facet hazard is named explicitly and demonstrated with real executed
output, `make verify` is green, pushed with a PR open, all before a class
using it starts today. Fenced to exactly one file — a parallel stream was
writing `docs/tutorials/google-docs-integration.md` concurrently, and the
main zeocore worktree carried unrelated uncommitted changes (including an
untracked `src/zeo_core/integrations/social/`) that were explicitly not
this stream's to touch.

## Boot / provisioning note (the one deviation from the spawn brief)

Per §0, provisioning was not optional. The spawn brief said to assert
`ffaa9f40` as HEAD after `git worktree add ../zeocore-tut-bsky -b
docs/tutorial-bluesky origin/main`. `git fetch origin main` showed
`origin/main` had moved to `8d27a3e8` — two commits ahead of `ffaa9f40`,
including `ac2a9071` (`docs: migrate student-facing Python pins from 3.13
to 3.14`, from a sibling stream's already-merged PR #27). Rather than
treat this as a spawn-vs-disk conflict requiring escalation, I checked
`git merge-base --is-ancestor ffaa9f40 origin/main` — true — confirming
`origin/main`'s tip is a strict superset of the charter's named base, not
a divergent fork. I branched from the live tip rather than pin to the
stale SHA; this is recorded as `abweichung: BASE-DRIFT-NOT-STALE-SPAWN`
in the frontmatter, not silently absorbed, per "a plan may change; it may
not change silently."

## Recon findings that changed what got written (the load-bearing part)

1. **The `bluesky` extra is required and is not part of a bare `uv sync`.**
   `from zeo_core.integrations.social.bluesky.service import
   BlueskyIntegration` raised `ModuleNotFoundError: No module named
   'platformdirs'` on a fresh `uv sync`. `pyproject.toml:135` declares
   `bluesky = ["requests", "platformdirs>=4.0.0"]` as an optional extra.
   Fixed locally with `uv sync --extra bluesky`; the tutorial opens with
   `pip install "zeocore[bluesky]"` so a student doesn't hit this blind.

2. **The spawn brief's claimed verbatim first error does not fire for
   Bluesky.** The brief stated the first error every student hits is
   `"Configuration error during initialization: Configuration file not
   found in default locations."` That string is real
   (`integrations/core/base.py:124`), but it fires only inside
   `BaseConfigProvider.load_config()` when no `config_path` is given and
   none of `DEFAULT_CONFIG_LOCATIONS` exists. `BlueskyConfigProvider.
   load_config()` (`bluesky/config.py:60-90`) deliberately wraps that call
   in a `try/except` and falls back to `get_default_config()` — this is
   explicit, documented behavior citing RULING-409 s6c, mirroring
   `NotionConfigProvider`'s identical shape, not an accident. I executed
   `BlueskyIntegration().initialize()` on a machine with zero Bluesky
   credentials configured and got, verbatim on stdout: `False Failed to
   authenticate Bluesky: No Bluesky identifier/app_password provided` —
   a different, later failure than the one named in the brief. The
   tutorial teaches the real, executed error, not the charter's claim.
   **Flagging to Master**: if a sibling stream (e.g. the Google Docs
   tutorial) was handed the same claimed-verbatim error text, it's worth
   checking whether it actually applies there — for Google's config
   provider it may, since RULING-407/408's own docstring notes Google's
   `load_config` still raises uncaught in the no-file case; this is a
   Bluesky-specific correction, not a claim the whole error text is wrong
   everywhere.

3. **`MentionSpan` takes `did`, not a handle.** Confirmed via
   `inspect.signature` and `__dataclass_fields__`:
   `MentionSpan(text: str, did: str)`. A student's first instinct will be
   to reach for a handle (`@alice.bsky.social`) — the tutorial's Reference
   section states this explicitly and notes that resolving a handle to a
   DID is a separate lookup this integration does not perform.

4. **The byte-offset hazard, demonstrated live, no credentials needed.**
   `compute_facets()` (`bluesky/facets.py:70`) is pure local logic — no
   network, no auth. Executed:
   `compute_facets("café ☕ https://example.com done", links=[LinkSpan(
   text="https://example.com", uri="https://example.com")])[0]["index"]`
   → real output `{'byteStart': 10, 'byteEnd': 29}`. Independently computed
   the character offsets of the same substring: `text.find(...)` → `(7,
   26)`. The three-position gap is `café`'s `é` (2 UTF-8 bytes, +1) plus
   `☕` (3 UTF-8 bytes, +2) preceding the link. This is the single most
   valuable executed proof in the tutorial and is why an all-ASCII example
   would have been useless — ASCII collapses byte and character offsets
   to the same numbers and hides the entire hazard class.

## Verification discipline actually followed

- Installed package identity confirmed first: `zeo_core.__file__` resolved
  into the fresh worktree, `zeo_core.__version__ == '0.6.0'` — not a stale
  editable install from elsewhere, matching the brief's warning about five
  false alarms last session from exactly this class of mistake.
- Every claim about a signature or a returned value came from
  `inspect.signature`/direct execution against the installed package this
  session, not from source-reading or the handover's claim taken on faith
  — the handover's claimed `post`/`LinkSpan`/`MentionSpan` surface matched
  exactly; the `MentionSpan.did` field and the config-error mismatch above
  are the two places live execution diverged from what was handed to me.
- `make verify` was run to completion after installing `dev`+`lint`+`all`
  extras (`make install-all install-dev install-lint`, since a bare `uv
  sync` lacks `ruff`/`mypy`/`pytest` and the gate's own tooling): 2971
  passed, 4 skipped, 90.14% coverage, "doctrine gate passes."
- `uv.lock` was incidentally rewritten by the extras installs (binary diff,
  `Bin 462262 -> 364507 bytes`). This was not mine to commit under the
  fence — `git checkout -- uv.lock` restored it before staging, and
  `git diff --cached --name-only` confirmed only the tutorial file was
  staged before the commit landed.
- No live network call was made against Bluesky's API from this stream.
  `authenticate()`'s example in the tutorial is shown with placeholder
  credentials and explicitly annotated as "not run in this tutorial — the
  operator runs this step live, once, interactively," per the standing
  rule that posting/authenticating live is never a stream's own act.

## Resume pointer

Scope is closed pending Master/reviewer action on PR #28
(`https://github.com/zeroemployeeorg/zeocore/pull/28`, branch
`docs/tutorial-bluesky`, commit `64ef36c3`). If review requests changes,
push a follow-up commit to the same branch in the same worktree
(`/Users/rodbot/code/zeroemployeeorg/zeocore-tut-bsky`) — do not create a
second worktree for a same-scope fix. If a new Bluesky-integration doc gap
is found later, that is a new stream, not a reopening of this one.
