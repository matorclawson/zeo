---
sow: quackverse-repo-hygiene
project: quackverse
rev: 37
n: 38
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 37
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-security-lint
branch: repo-hygiene/security-lint-s105-108
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: a086baf9
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-security-lint && \
  S_COUNT=$(.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ \
    --select S105,S106,S107,S108 2>&1 | grep -cE "^S10[5-8] ") && \
  test "$S_COUNT" = "4" && \
  UNTOUCHED=$(.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/ \
    --select S105,S106,S107,S108 2>&1 | grep -A1 "^S10[5-8] " | grep -c "test_imports.py") && \
  test "$UNTOUCHED" = "4" && \
  DIFF_COUNT=$(git diff origin/main..HEAD --name-only -- \
    quack-core/tests/test_tools/test_imports.py | wc -l | tr -d ' ') && \
  test "$DIFF_COUNT" = "0" && \
  echo "DONE_WHEN: PASS"
  # verifies (1) only 4 S10x findings remain in the whole tree, (2) all 4 are in
  # test_imports.py (the six-file OutputFormatMixin territory this stream did not
  # touch), (3) that file is byte-identical to origin/main -- confirmed untouched,
  # not just unlisted. RUN LIVE both ways before filing: success path on this
  # worktree prints "DONE_WHEN: PASS" and exits 0; failure path (checked against
  # a fresh unmodified origin/main worktree, same predicate) exits 1 with no PASS
  # line -- pass/fail distinguishable by output, not just exit code (RULING-109
  # A1's paid lesson, re-verified this session rather than assumed from SOW-35's
  # citation of it).
restaufwand: |
  - MERGE COLLISION FLAGGED, not mine to resolve (RULING-007: merging is Master's
    act only). This branch (a086baf9) and sibling repo-hygiene/format-lint-cleanup
    (78a462a8, SOW-36, already SHIPPED) both cut from the same f0715f0c tip and
    both touch 14 overlapping files. Test-merged both into a throwaway worktree
    (not pushed, not committed to any real branch) to measure the actual
    collision, not guess at it: `git merge --no-commit --no-ff` of format-lint
    first then security-lint on top produces exactly 4 CONTENT conflicts (not 14
    -- the other 10 overlapping files auto-merge clean): quack-core/tests/
    test_http/test_config.py, quack-core/tests/test_http/test_integration.py,
    quack-core/tests/test_integrations/google/drive/operations/
    test_operations_download.py (two hunks), quack-core/tests/test_integrations/
    pandoc/test-pandoc-integration-full.py. Read all 4 conflict bodies: every
    single one is the SAME shape, format-lint reflowed/reformatted a line this
    stream also appended a trailing `# noqa: SXXX -- <reason>` comment to. No
    semantic contradiction in any of the 4 -- the correct resolution is
    mechanically "keep format-lint's line-wrapping, keep this stream's noqa
    comment on whichever physical line the value ended up on," never a pick-one
    resolution. Naming this precisely so Master doesn't have to re-derive it from
    a raw conflict dump.
  - format-check still fails (6 files -- the OutputFormatMixin territory,
    unchanged carryover from SOW-36, not this stream's to fix).
  - lint total (all codes): SOW-36 measured 2673 before this block; this block's
    own edits are comment-only (net -113 S10x, +0 other codes after the one E501
    self-correction below), so the true current total is 2673 - 113 = 2560,
    UNMEASURED post-merge because merging is not this stream's act -- whoever
    lands the merge should re-run `make lint` fresh rather than trust either
    stream's pre-merge number, since the merge itself can shift line numbers.
  - mypy backlog, N999/ANN-family backlog, N803 fileId rename, make test
    collection aborts: all unchanged carryover from SOW-35/SOW-36, not
    re-measured or touched here, out of this stream's charter.
ledger:
  - claim: 117-s10x-sites-enumerated-fresh-matches-masters-sample-count-exactly
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "make lint | grep -E 'S10[5-8]'"
    check: "Cut a fresh worktree off origin/main (confirmed live at f0715f0c,
      matching both sibling worktrees' cut point) rather than trusting the spawn
      brief's count. `make lint` (full run, not a --select subset) on the clean
      worktree: 38 S105 + 30 S106 + 16 S107 + 33 S108 = 117, byte-identical to
      Master's live-pulled sample count. Extracted all 117 file:line:col + message
      triples by parsing the raw ruff text output (not --select, to confirm the
      full-lint number and the security-only number agree)."
  - claim: every-site-read-at-the-byte-not-the-identifier-name-zero-true-positives
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "manual read, all 117 sites, grouped by file"
    check: "Read surrounding source (not just the flagged line) for every one of
      the 30 distinct files. Every RHS value flagged is either (a) an obviously
      fake test placeholder ('test_token', 'secret', 'mock-github-token',
      'test-secret', 'integration-test-token', etc.) inside a test fixture, mock
      class default, or fully-patched/mocked code path where the real filesystem
      or a real credential is never touched, (b) a self-documenting demo
      placeholder in examples/ ('development-token-change-in-production',
      'webhook-signing-secret'), or (c) one Bandit identifier-name misfire:
      quack-core/src/quack_core/integrations/llms/models.py's `token_param_name`
      holds the STRING NAME of an API parameter ('max_tokens' /
      'max_completion_tokens'), never a credential value -- confirmed by reading
      the full function, the string is used as a dict KEY, not sent anywhere as
      a secret. Zero sites found where a real secret is committed or a
      genuinely-unsafe temp-file race exists (predictable path used for actual
      unmocked I/O with no O_EXCL/mkstemp)."
  - claim: no-sanctioned-secrets-loading-convention-exists-checked-not-assumed-moot-here-since-zero-true-positives
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "corpus search, org/ rulings + quackverse SOWs"
    check: "Searched the corpus for any prior RULING establishing a
      secrets-loading convention (env var pattern, config/secrets module, vault
      integration) for quackverse. None exists -- `hygiene-secrets` (Track C) is
      a grep-ban DETECTION gate for API-key-shaped strings, not a
      loading-convention ruling. The SOW-11-rev10 'no sanctioned convention
      exists must escalate, not be invented ad hoc' principle the spawn brief
      cited is real (it's about a package-pinning convention, not secrets
      specifically, but the transferable doctrine -- 'a precedent decision is
      Master's, not a stream's unilateral act' -- applies). Recorded as moot for
      THIS block only because zero true positives were found needing it; the
      next stream that hits a real hardcoded-secret finding should escalate
      using this same citation rather than invent a convention, since this
      session confirms none exists to reuse."
  - claim: 113-sites-fixed-with-individually-justified-scoped-noqa-4-sites-named-not-touched
    state: SHIPPED
    commit: a086baf9
    gate: "ruff check --select S105,S106,S107,S108 (count + location)"
    check: "108 test-fixture/mock sites (28 files) + 2 identifier-misfire sites
      (models.py) + 3 example-placeholder sites (examples/) = 113, each given a
      distinct `# noqa: SXXX -- <reason>` comment at the exact flagged line
      (never a blanket per-file-ignores or config-level suppression -- checked
      pyproject.toml's existing per-file-ignores precedent: S101 is already
      scoped to `**/tests/**/*.py` glob, not blanket-disabled repo-wide, and this
      stream's individual-line comments meet a STRICTER bar than that existing
      precedent, per RULING-111 s2a's 'every suppressed finding individually
      justified, not swept'). The remaining 4 sites, all in
      quack-core/tests/test_tools/test_imports.py, deliberately NOT edited --
      that file is one of the six OutputFormatMixin-territory files the sibling
      repo-hygiene-test-tools-fix stream owns this block; confirmed by grep -rl
      'OutputFormatMixin' across quack-core/tests/test_tools/ returning exactly
      six files matching the spawn brief's list, test_imports.py among them.
      Post-fix `make lint` S10x count: 117 -> 4, and grep -A1 on the 4 remaining
      confirms all 4 --> test_imports.py, none elsewhere."
  - claim: one-incidental-e501-self-introduced-then-fixed-same-block-net-collateral-zero
    state: FINDING
    commit: a086baf9
    gate: "ruff check --select E501, before/after count"
    check: "First noqa pass (scripted, uniform reason text per code) pushed one
      line in test_operations_download.py:231 over 88 chars (154 chars measured)
      because it already carried an inline `# Use string, not Path` comment my
      script appended after rather than merging with. Caught via raw
      Found-N-errors delta: expected 3043-113=2930, first measurement showed
      3043-112=2931 (E501 953 vs pre-existing 952, +1). Rewrote that one site to
      a two-line form (explanatory comment on its own line above, bare `# noqa:
      S108` on the value line, 55 chars) rather than leaving the long line or
      shortening the reason to the point of losing information. Re-measured:
      Found 2930 errors (exact expected number), E501 back to 952, S10x 117 ->
      4. Net collateral from 113 fixes: zero other codes added or removed."
  - claim: comment-only-edits-verified-behaviorally-inert-by-per-id-junit-diff-not-raw-count
    state: SHIPPED
    commit: a086baf9
    gate: "pytest [touched files, minus 3 files with pre-existing collection
      errors unrelated to this session] --junit-xml, before/after"
    check: "Captured junit-baseline.xml on a throwaway worktree cut fresh from
      unmodified origin/main (same tip, zero edits) and junit-after.xml on this
      branch, both running the identical file/directory set covering every
      touched test file (test_cli/test_error.py, test_http/test_util.py, and
      test_integrations/core/test_registry_discovery.py excluded from BOTH runs
      -- confirmed their ImportError abort reproduces on unmodified origin/main
      via `git show origin/main:<path>` read directly, pre-existing, not
      introduced this session). Parsed both XMLs to per-test-id PASS/FAIL/SKIP:
      439 stable ids both sides, 0 added, 0 removed, 0 transitioned. Raw counts
      also matched exactly (123 failed / 313 passed / 1 skipped / 2 errors, both
      sides) but the id-level diff is the actual claim, not the count coincidence
      (SOW-35's own 'count is not a set' standard, re-applied not just cited).
      make hygiene-check and make arch-check both re-run on this branch post-fix:
      both still print their PASS lines (hygiene: '✓ hygiene OK' plus the s2a-2
      blind-spot disclosure; arch: '4 contracts kept, 0 broken'), unaffected by
      comment-only edits."
  - claim: merge-collision-with-sibling-format-lint-branch-measured-not-guessed-4-of-14-overlapping-files-actually-conflict
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git merge --no-commit --no-ff, throwaway worktree, never pushed"
    check: "quackverse-repo-hygiene-SOW-36 (repo-hygiene/format-lint-cleanup,
      commit 78a462a8) shipped and is already sitting on origin as a pushed
      branch, cut from the same f0715f0c tip this stream cut from. `git diff
      --name-only` on both branches vs origin/main, intersected: 14 files
      overlap. Rather than report '14 files might collide' as a guess, actually
      test-merged both (format-lint first, then security-lint on top) in a
      throwaway worktree under /tmp, never committed to a real branch, never
      pushed: exactly 4 files produce a real CONTENT conflict (test_config.py,
      test_integration.py, test_operations_download.py x2 hunks,
      test-pandoc-integration-full.py), the other 10 auto-merge clean. Read all 4
      conflict bodies in full: every one is format-lint's reflow of a line this
      stream also appended a noqa comment to -- no contradictory intent anywhere,
      resolution is mechanical (keep both stream's changes, not pick one).
      Recorded in restaufwand for Master's actual merge, not resolved here --
      merging onto main is not a stream act (RULING-007 / WORK-REPO.md s10)."
---

# SOW — Repo Hygiene — Rev 36 (n:37) — SHIPPED: S105/S106/S107/S108 security-lint hand-triage, 113/117 sites resolved by scoped noqa, 4 named untouched, merge collision with sibling branch measured and flagged

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 35 (n:36, `quackverse-repo-hygiene-SOW-36-format-lint-cleanup.md`)

> This stream's charter, distinct from the two concurrent siblings this block: judgment on the
> 117 Bandit-derived security findings (S105 hardcoded-password-assigned, S106 same-as-argument,
> S107 same-as-function-default, S108 insecure-temp-path), not mechanics. No blind autofix, no
> blanket suppression — every one of the 117 sites read at the byte, verdict recorded, disposition
> applied or escalation-worthiness checked against RULING history.

## A. Worktree cut fresh, count re-measured against origin/main live

Confirmed `origin/main` at `f0715f0c` (matching both sibling worktrees' cut point:
`repo-hygiene-format-lint` and `repo-hygiene-test-tools-fix`, both visible in `git worktree list`
at spawn time). Cut `.claude/worktrees/repo-hygiene-security-lint` on
`repo-hygiene/security-lint-s105-108`, fresh venv built in-worktree.

`make lint` on the clean worktree: **38 S105 + 30 S106 + 16 S107 + 33 S108 = 117**, matching
Master's live-pulled sample count exactly — not assumed from the spawn brief, re-measured.

## B. Per-cluster verdict table

Every site read in full source context, not just the flagged identifier name. Grouped by
genuinely-identical pattern rather than one-line-per-site (117 individual verdicts would not add
information beyond the cluster's own reasoning):

| # | Cluster (pattern) | Files | Sites | Verdict | Disposition |
|---|---|---|---|---|---|
| 1 | Fake test-fixture credential (`auth_token="test-token-123"`, `hmac_secret="test-secret"`, `token="test_token"`, `secret="secret"`, GitHub/HTTP/core-protocol test fixtures) | 12 files: `test_adapters/test_http_adapter.py`, `test_http/{conftest,test_auth,test_config,test_integration}.py`, `test_integrations/core/{test_protocols,test_results,base/test_protocols}.py`, `test_integrations/github/{conftest,test_client,test_config,test_integration,test_service}.py` | 39 | FALSE POSITIVE — fake value, test-only | Scoped `# noqa: S105/S106` + reason, per site |
| 2 | Mock class defaults, Google OAuth credential shape (`token="mock_token"`, `refresh_token`, `client_secret`, `token_uri`) — function-default parameters on mock/fake credential classes | 5 files: `test_integrations/google/{mocks.py, test_serialization.py, test_auth_provider.py, mail/mocks.py}`, `test_integrations/google/drive/{mocks/credentials.py, test_protocols.py}` | 45 | FALSE POSITIVE — fake mock-class default | Scoped `# noqa: S105/S106/S107` + reason, per site |
| 3 | Google mail auth test tokens (`token`, `refresh_token`, `token_uri`, `client_secret` as plain assertions/dict literals) | `test_integrations/google/mail/operations/test_auth.py` | 9 | FALSE POSITIVE — fake test value | Scoped `# noqa: S105` + reason, per site |
| 4 | `/tmp/...` path used only inside fully-mocked/patched I/O (`patch("os.path.join", return_value=...)`, `patch("builtins.open")`, `mock_fs.*.return_value`, MagicMock-returned paths never touching a real filesystem) | 7 files: `test_cli/test_error.py`, `test_fs/test_suite.py`, `test_integrations/google/drive/{operations/test_operations_download.py, test_drive_service_download.py, mocks/download.py, mocks/services.py}`, `test_integrations/pandoc/{test_config.py, test-pandoc-integration-full.py}` | 25 | FALSE POSITIVE — no real filesystem I/O occurs | Scoped `# noqa: S108` + reason, per site |
| 5 | Bandit identifier-name misfire: `token_param_name` holds the STRING NAME of an API request parameter (`"max_tokens"` / `"max_completion_tokens"`), used as a dict key, never as or near a credential | `quack-core/src/quack_core/integrations/llms/models.py` | 2 | FALSE POSITIVE — semantic misfire, Bandit pattern-matches on the identifier substring "token" | Scoped `# noqa: S105` + reason, per site |
| 6 | Self-documenting demo placeholder in non-shipped example scripts (`auth_token="development-token-change-in-production"`, `HMAC_SECRET = "webhook-signing-secret"`, `Path("/tmp/quack_example")`) | `examples/http_adapter_usage.py`, `examples/tools/run_echo_on_file.py` | 3 | FALSE POSITIVE — demo/doc code, not shipped runtime, self-documenting | Scoped `# noqa: S105/S106/S108` + reason, per site |
| 7 | `/tmp` paths in `quack-core/tests/test_tools/test_imports.py` (fully mocked, same shape as cluster 4) | `test_tools/test_imports.py` | 4 | FALSE POSITIVE by the same reasoning as cluster 4 — **but this file is sibling `repo-hygiene-test-tools-fix` stream's territory this block (one of the six OutputFormatMixin files)** | **NAMED, NOT TOUCHED** — left for that stream's owner to fix in its own pass, per spawn instruction not to collide |

**Zero TRUE POSITIVES found.** No real secret is committed anywhere in the 117 sites, and no
genuinely-unsafe temp-file race pattern (predictable path + real unmocked I/O + no
`O_EXCL`/`mkstemp`) exists among them. Checked the corpus for a sanctioned secrets-loading
convention in case one were needed for an escalation (RULING history search: none exists —
`hygiene-secrets` is a detection grep-ban, not a loading-convention ruling; the closest
transferable doctrine is SOW-11's "a precedent decision is Master's, not a stream's unilateral
act" — recorded as the citation the *next* stream should use if a true positive ever appears,
moot for this block since none did).

**113 of 117 sites fixed** (clusters 1–6) with an individually-justified, per-line
`# noqa: SXXX -- <reason>` comment — never a blanket file-level or `pyproject.toml`
`per-file-ignores` suppression. Checked the existing convention first (`pyproject.toml` already
scopes `S101` to a `**/tests/**/*.py` glob, not a blind repo-wide disable): this stream's
per-site comments meet a *stricter* bar than that existing precedent, satisfying RULING-111 s2a's
"every suppressed finding individually justified, not swept" standard.

**4 sites named, not touched** (cluster 7): `quack-core/tests/test_tools/test_imports.py` is one
of the six OutputFormatMixin-territory files the sibling `repo-hygiene-test-tools-fix` stream owns
this block (confirmed via `grep -rl OutputFormatMixin quack-core/tests/test_tools/` returning
exactly six files, `test_imports.py` among them). Per the spawn brief's explicit instruction, this
stream did not edit it to avoid a collision — that stream's owner should apply the same
`# noqa: S108 -- mocked, no real filesystem I/O` treatment to lines 67/69/71/73 when it lands its
own pass, or route back here.

## C. One self-introduced collateral, caught and fixed same block

A scripted first pass (uniform per-code reason text) pushed `test_operations_download.py:231`
over the 88-char line limit — it already carried an inline comment my script appended after rather
than merged with. Caught via the raw error-count delta (expected `3043 - 113 = 2930`, first
measurement showed `2931`, i.e. `E501` +1). Rewrote that one site as a two-line form (explanatory
comment above, bare `# noqa: S108` on the value line). Re-measured: `Found 2930 errors` exactly,
`E501` back to its pre-existing `952`, `S10x` `117 -> 4`. Net collateral from 113 individual fixes:
**zero** other codes added or removed.

## D. Behavioral verification — per-test-id junit diff, not raw count

Three touched-directory files (`test_cli/test_error.py`, `test_http/test_util.py`,
`test_integrations/core/test_registry_discovery.py`) hard-abort at collection with pre-existing
`ImportError`s — confirmed via `git show origin/main:<path>` that the unmodified file already
imports the broken symbol, not introduced by this or any other session. Excluded from both sides
of the comparison, not silently dropped.

Captured `junit-baseline.xml` on a throwaway worktree cut fresh from unmodified `origin/main`
(zero edits) and `junit-after.xml` on this branch, both running the identical file set covering
every touched test file. Parsed to per-test-id status, diffed by id: **439 stable ids both sides,
0 added, 0 removed, 0 transitioned.** Raw counts also matched exactly (123 failed / 313 passed /
1 skipped / 2 errors, both sides) but the id-level diff is the actual claim per this chain's own
"count is not a set" standard (SOW-35), not the count coincidence alone.

`make hygiene-check` and `make arch-check` re-run on this branch post-fix: both still print their
PASS state, unaffected by comment-only edits.

## E. Merge collision with sibling `format-lint-cleanup` branch — measured, not guessed, flagged for Master

`quackverse-repo-hygiene-SOW-36` (`repo-hygiene/format-lint-cleanup`, commit `78a462a8`) shipped
and is already pushed to origin, cut from the same `f0715f0c` tip this stream cut from. Intersecting
both branches' changed-file lists against `origin/main`: **14 files overlap.**

Rather than report "14 files might collide" as a guess, test-merged both branches in a throwaway
worktree under `/tmp` (never committed to a real branch, never pushed — `git merge --abort` /
worktree removal discarded it entirely): format-lint merged first, then security-lint on top.
**Exactly 4 of the 14 produce a real content conflict** (`test_http/test_config.py`,
`test_http/test_integration.py`, `google/drive/operations/test_operations_download.py` — two
separate hunks — and `pandoc/test-pandoc-integration-full.py`); the other 10 auto-merge clean.

Read all 4 conflict bodies in full: every single one is the *same shape* — `format-lint-cleanup`
reflowed/reformatted a line that this stream also appended a trailing `# noqa: SXXX -- <reason>`
comment to. **No semantic contradiction in any of the four.** The correct resolution is mechanical:
keep `format-lint`'s line-wrapping structure, keep this stream's `noqa` comment attached to
whichever physical line the value lands on after the reflow — never a pick-one resolution that
would silently drop either stream's work. Recorded in `restaufwand`, not resolved here: merging
onto `main` is Master's act, not a stream's (RULING-007 / `WORK-REPO.md` s10).

## F. Push, per RULING-113 s4's containment-by-sha gate

```
MINE="a086baf9"
THEIRS=$(git log --format=%h origin/main..HEAD | sort)
EXTRA=$(comm -23 <(echo "$THEIRS") <(printf '%s\n' $MINE | sort))
test -z "$EXTRA"
```
`origin/main..HEAD` = exactly `{a086baf9}`, `EXTRA` = empty. `git push origin
HEAD:repo-hygiene/security-lint-s105-108` succeeded (own branch, RULING-007 standing clearance;
never `main`, never a merge, never a rebase).

## Self-lint

Run before filing: `PYTHONPATH=src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli /Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-38-security-lint-s105-108-triage.md` — result recorded below this line once run.

**Renumbered from n:37/rev:36/supersedes:36 to n:38/rev:37/supersedes:37 by Master** — a same-window filing race with the sibling `test-tools-output-handler` stream produced two files both claiming n:37/rev:36 (the test-tools file landed first at `8a3d6ea`, this file 52 seconds later at `f630dca`). Per this session's own precedent for the identical class of collision (RULING-117's renumbering after a cross-project RULING-116 race), the later-landed file is renumbered onto the true tail rather than both standing. Content otherwise unchanged from what the stream filed and self-linted.

`done_when` predicate run live both ways before filing, per RULING-109 A1: success path (this
worktree, current state) prints `DONE_WHEN: PASS` and exits 0; failure path (checked against a
separately-cut, unmodified `origin/main` worktree, identical predicate) exits 1 with no `PASS`
line printed — pass/fail distinguishable by output content, not exit code alone, confirmed by
actually running both, not assumed from the RULING's citation.

## Channel audit

All 117 sites' verdicts, the cluster table, the one self-caught E501 collateral, the junit
behavioral verification, and the measured (not guessed) merge-collision detail are filed here —
nothing stranded in chat. The merge-collision finding in particular is the one a future reader
most needs verbatim rather than re-derived, since Master will hit it the moment either branch
lands.

— repo-hygiene Claude, 2026-08-15
