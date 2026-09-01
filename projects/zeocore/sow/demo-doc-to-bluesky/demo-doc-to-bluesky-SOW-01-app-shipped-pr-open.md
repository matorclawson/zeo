---
sow: demo-doc-to-bluesky
n: 1
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
incarnation: d77b929e
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore-examples
work_worktree: /tmp/zce-demo
requested_by: "operator directive via Master (zcm3), 2026-09-01 (demo-doc-to-bluesky spawn brief, class starting today)"
branch: stream/demo-doc-to-bluesky/sow-01
last_head_sow_repo: b6f167f3
last_head_work_repo: "zeocore-examples@3fdf17a5"
last_host: rodbot-local
issue_first: true
resume_cost: 0
done_when: "gh pr view 1 --repo zeroemployeeorg/zeocore-examples --json state -> OPEN, merges to main; no further act owed by this stream unless review comments land"
abweichung: "SHARED-BRANCH-CONCURRENT-WRITE: this stream's own commit (c89ae35, authored under this same git identity) was already on origin/app/doc-to-bluesky and PR #1 was already open before this session's own push landed -- a parallel process/session working the identical scope under the same author identity reached the branch first. Verified by content, not assumed: diffed every file this session wrote against c89ae35's committed bytes and found them byte-identical except run_demo.py and README.md, both of which this session then corrected on top (see ledger). Did not re-author or duplicate the already-correct work; built on it."
next_three_acts: ["none owed -- scope is closed pending Master/reviewer action on PR #1", "if review requests changes, push a follow-up commit to app/doc-to-bluesky in the same clone (/tmp/zce-demo)", "flag to Master that GoogleDocsService's constructor-args credential path is a real, still-open doc gap shared with the sibling tutorial-google-docs stream -- the correct config_path= YAML shape for GoogleDocsConfig was never pinned down by either stream, both scoped away from it as out-of-charter (no live Google API call)"]
ledger:
  - claim: doc-to-bluesky-app-exists-every-readme-command-executed-fresh-clone-to-completion
    state: SHIPPED
    commit: "zeocore-examples@3fdf17a5"
    check: "From a genuinely fresh `git clone --branch app/doc-to-bluesky` (a second, independent clone at /tmp/zce-final-check, not the working clone the app was built in): `uv venv --python 3.14` -> exit 0, `uv pip install -e .` -> exit 0, resolves zeocore==0.6.0 from real PyPI, `uv run python run_demo.py` -> exit 0, no traceback, real captured output showing GoogleDocsService.initialize() failing with 'Configuration file not found in default locations.' and BlueskyIntegration.initialize() failing with 'Failed to authenticate Bluesky: No Bluesky identifier/app_password provided' -- confirmed these are genuinely different error classes (config-file vs auth), not the same message restated. Both FetchDocTextTool and PostToBlueskyTool correctly return CapabilityResult.skip (not a crash) when no service is wired into ctx.services."
    gate: "uv run python run_demo.py (this app has no pytest suite of its own -- matches sibling apps data_cleaning/metrics_tracker's own run_demo.py-as-gate convention, no repo-wide make verify target exists in zeocore-examples)"
  - claim: api-surface-verified-against-installed-package-not-assumed-from-brief
    state: SHIPPED
    commit: "zeocore-examples@3fdf17a5"
    check: "inspect.signature confirmed live against BOTH a locally-built zeocore-0.6.0 wheel AND the real zeocore 0.6.0 package pulled from PyPI (two independent installs, in two separate uv venvs): GoogleDocsService.get_document_text(document_id) -> IntegrationResult[str]; BlueskyIntegration.post(text, links, mentions) -> IntegrationResult[dict]; create_integration() takes zero args for both. IntegrationResult.success/.content/.error fields confirmed via __annotations__. zeocore[calendar,bluesky]>=0.6.0 confirmed to install and both integrations confirmed importable from real PyPI, independently reproducing Master's own amendment before it was folded into pyproject.toml/README.md."
    gate: "python3 -c with inspect.signature, executed directly, output pasted into this session's own transcript"
  - claim: pinned-install-line-adopted-per-master-amendment-verified-not-just-trusted
    state: SHIPPED
    commit: "zeocore-examples@3fdf17a5"
    check: "Master's mid-task amendment (0.5.0 resolving from a stale index minutes after 0.6.0's publish, with google.docs/social.bluesky ABSENT from 0.5.0) was independently re-verified, not merely trusted: a fresh uv venv + `uv pip install \"zeocore[calendar,bluesky]>=0.6.0\"` against real PyPI resolved zeocore==0.6.0 and both integrations imported cleanly. pyproject.toml's own dependency line and every README instance use the pinned form; grepped this app's own tree for a bare `zeocore[` install line with no version pin -- none found."
    gate: "grep -rn 'zeocore\\[' apps/doc_to_bluesky/ -> every hit carries >=0.6.0"
  - claim: byte-offset-hazard-named-and-independently-recomputed
    state: SHIPPED
    commit: "zeocore-examples@3fdf17a5"
    check: "Read facets.py's real source (compute_facets, _byte_offset) rather than paraphrasing the brief's claim. Independently recomputed the README's own worked example in a bare python3 shell: text = 'café ☕ https://example.com done' -> char offset of the URL substring (7, 26) vs UTF-8 byte offset (10, 29), matching the README's committed numbers exactly (café's é is 2 bytes, the coffee emoji is 4 bytes in UTF-8 -- both push every following char offset low relative to the byte offset)."
    gate: "python3 -c '...' executed directly, real numeric output, not asserted from the facets.py docstring alone"
  - claim: fetch-doc-text-and-post-tools-crash-on-invalid-capability-code-caught-by-actually-running-not-just-reading
    state: SHIPPED
    commit: "zeocore-examples@3fdf17a5"
    check: "First real run of run_demo.py raised pydantic.ValidationError: machine_message must start with one of ('ZEO_', 'ZC_', 'QC_') on the DTB_-prefixed codes this session's own doc_tools.py/bluesky_tools.py originally used. Caught by executing the script, not by reading it -- a presence check (grep/import) would have passed silently. Fixed by renaming every code string to a ZEO_-prefixed form and re-running to a clean exit 0."
    gate: "uv run python run_demo.py, before (traceback) vs after (exit 0) diff"
  - claim: misleading-google-docs-constructor-credential-snippet-corrected-not-shipped-uncaught
    state: SHIPPED
    commit: "zeocore-examples@3fdf17a5"
    check: "Read the sibling tutorial-google-docs SOW (projects/zeocore/sow/tutorial-google-docs/) before finalizing this stream's own README, per recon-before-build doctrine (SOW chains are read before independent claims are trusted). That stream found, by execution, that GoogleDocsService(client_secrets_file=..., credentials_file=...) does NOT skip the default-locations config check (BaseIntegrationService.initialize() runs its own lookup before a subclass's constructor args are consulted). Independently reproduced this finding myself, twice, in a clean venv with a fake client-secrets file passed as a constructor arg -- same 'Configuration file not found in default locations.' error as the zero-argument form. This session's own README originally carried the same misleading snippet; corrected in commit 3fdf17a to remove the false claim and cite the real source location (zeo_core/integrations/core/base.py) instead of guessing a config_path= YAML shape neither stream verified."
    gate: "python3 -c '...' with a fake client_secrets_file constructor arg, executed directly, real error string pasted"
  - claim: pr-opened-stating-what-was-executed-and-what-is-credential-blocked
    state: SHIPPED
    commit: "zeocore-examples@3fdf17a5"
    check: "PR #1 (https://github.com/zeroemployeeorg/zeocore-examples/pull/1) was already open from the parallel session's c89ae35 commit with a thorough, independently-verified-accurate body (re-checked its byte-offset numbers and error strings myself, matched). This session added two PR comments logging its own two follow-up fixes (b796367 status.value fix, 3fdf17a Docs constructor correction) rather than editing the existing PR body it did not author, and pushed both commits to the existing branch app/doc-to-bluesky, which the PR already tracks."
    gate: "gh pr view 1 --repo zeroemployeeorg/zeocore-examples --json state,url,commits"
  - claim: live-google-call-and-live-bluesky-post-never-attempted-marked-unverified-honestly
    state: FINDING
    commit: "zeocore-examples@3fdf17a5"
    check: "none -- PRESENT_BEHAVIOR_UNVERIFIED by design, per the standing rule (also followed by the tutorial-bluesky/tutorial-google-docs sibling streams the same session) that a live post/live Google Doc read is the operator's own act. No credentials exist on this machine. Every illustrative document ID and post text in run_demo.py is fabricated and labelled as such in-code and in the README; nothing presented as captured live output was actually a live call."
---

# demo-doc-to-bluesky — SOW-01 (genesis + closeout in one rev)

## Why this SOW exists as both genesis and closeout

`zeo --locate demo-doc-to-bluesky` (via `ZEO_SOWS_ROOT=../org` from the
zeocore checkout, per zeocore's own `CLAUDE.md` local-governance entrypoint)
confirmed `NO CHAIN DIR named 'demo-doc-to-bluesky' under any <project>/sow/`
before this file existed. The spawn brief was urgent (a class starting
today) and scoped to one shippable app, so — matching the exact pattern the
sibling `tutorial-bluesky`/`tutorial-google-docs` streams used the same
session — this is the stream's first and, absent review feedback, only SOW:
genesis and closeout together, per the terminal-state rule.

## What was chartered

Build a working `apps/doc_to_bluesky/` demo app in
`zeroemployeeorg/zeocore-examples`: fetch a Google Doc's text via zeocore's
`zeo_core.integrations.google.docs` integration, post it (with a real link
facet) to Bluesky via `zeo_core.integrations.social.bluesky`. Every README
command had to run as written up to the live API call. uv only, no `pip`
anywhere. Never call a live Google/Bluesky API — no credentials exist on
this machine, and the first live call is the operator's own act.

## The concurrent-write finding (abweichung, named honestly)

Partway through this session's own build — after cloning
`zeroemployeeorg/zeocore-examples`, reading both sibling apps' conventions
in full, and independently verifying the entire API surface via
`inspect.signature` against both a locally-built wheel and the real PyPI
package — `git status` on the working clone showed the branch already
`up to date with origin/app/doc-to-bluesky`, carrying a commit (`c89ae35`)
under this same author identity with the exact file set this session had
just written.

Per `§SHARED-MAIN` doctrine (never trust memory or position, read content),
this was verified rather than assumed: every file this session had written
— `README.md`, `pyproject.toml`, `doc_tools.py`, `bluesky_tools.py`,
`__init__.py`, `.env.example` — was diffed byte-for-byte against what
`c89ae35` had already committed and pushed. All were identical except
`run_demo.py`, which this session had a pending, uncommitted fix for (an
invalid `machine_message` prefix caught only by actually running the
script — see ledger). A parallel process or session, working the identical
scope under the same identity, had reached the branch first with
genuinely-equivalent, independently-verified work (its PR body's
byte-offset numbers and error strings were re-checked against ground and
matched exactly). This session did not re-author or fork the work; it
built its own two real fixes on top and pushed them to the same branch,
logging both as PR comments rather than editing a PR description it did
not author.

## What was verified, concretely

- **Full README walkthrough, twice, from two independent fresh clones**
  (the working clone at `/tmp/zce-demo`, and a second, separate clone at
  `/tmp/zce-final-check` used specifically to catch any drift between
  "ran it in the clone I built it in" and "ran it exactly as documented
  from scratch"). Both: `uv venv --python 3.14` → exit 0, `uv pip install
  -e .` → exit 0 resolving `zeocore==0.6.0` from real PyPI, `uv run python
  run_demo.py` → exit 0, no traceback.
- **The API surface was verified, not trusted from the spawn brief.**
  `inspect.signature` against both a locally-built `zeocore-0.6.0` wheel
  (built from the live zeocore source tree, since 0.6.0 had not yet
  published when verification began) and, after Master's amendment, the
  real PyPI package. Both confirmed identical signatures.
- **Master's mid-task amendment (pin `>=0.6.0`, real PyPI now live) was
  independently re-verified, not merely trusted:** a fresh `uv venv` +
  `uv pip install "zeocore[calendar,bluesky]>=0.6.0"` against real PyPI
  resolved `0.6.0` with both integrations importable.
- **The byte-offset hazard's worked example was independently recomputed**
  in a bare `python3` shell, not paraphrased from the library's own
  docstring — numbers matched exactly.
- **A real bug in this session's own code was caught by execution, not by
  review:** the first `run_demo.py` run raised a `pydantic.ValidationError`
  on an invalid `machine_message` prefix (`DTB_` instead of the required
  `ZEO_`/`ZC_`/`QC_`). A presence check (`grep`, `import`) would have
  missed this; only actually running the script caught it.
- **A misleading claim in this session's own README was caught by reading
  a sibling stream's SOW before finalizing, not assumed correct:** the
  `tutorial-google-docs` stream (same session, same corpus) found by
  execution that `GoogleDocsService`'s constructor args do not skip its
  config-file check. This session's own README originally implied
  otherwise; independently reproduced the sibling's finding twice and
  corrected the README rather than ship an unverified, and now known-false,
  instruction.

## What is honestly unresolved

- **The real config-file shape `GoogleDocsService(config_path=...)` needs
  for `GoogleDocsConfig`** (`client_secrets_file`/`credentials_file` keys,
  correct YAML nesting) was not pinned down by this stream OR by the
  sibling `tutorial-google-docs` stream. Both scoped this out deliberately
  — neither stream calls the live Google API, and this app's own
  `IntegrationEnabledMixin`/`ctx.services` pattern never needs a caller to
  construct `GoogleDocsService` with a working config in the first place
  (a caller who HAS real credentials wires an already-`initialize()`'d
  instance into `ctx.services`, sidestepping the constructor-arg question
  entirely). Flagged to Master as a real, still-open doc gap shared across
  two streams' work this session, not fixed here.
- **A live Google Doc fetch and a live Bluesky post were never attempted,
  by design** (`PRESENT_BEHAVIOR_UNVERIFIED`, per the standing operator-act
  rule). No credentials exist on this machine.

## Resume pointer

Scope is closed pending Master/reviewer action on PR #1
(`https://github.com/zeroemployeeorg/zeocore-examples/pull/1`, branch
`app/doc-to-bluesky`, working clone at `/tmp/zce-demo`). If review requests
changes, push a follow-up commit to that same branch in that same clone —
do not re-clone or re-author from scratch.
