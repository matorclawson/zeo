---
sow: repo-equip
project: zero-employee
n: 8
rev: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: null
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
resolved_by: null
requested_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: repo-equip-sow7-step3-override-layer-stamping
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 66d1a25
done_when: "met this rev: `zeo equip` resolves each ALWAYS-tier file's content
  through the 4-level precedence chain (repo's own file, never clobbered >
  $ZEO_TEMPLATES_DIR/... > ~/.config/zeo/templates/... > packaged
  scaffold_templates/...), first match wins, via
  scaffold.resolve_template_content(); every WRITTEN file (never a kept one)
  is stamped with an UPSTREAM-SHA line hashing the CONTENT ACTUALLY WRITTEN
  (the resolved override, not the packaged default), hash scope matched to
  core.py's existing resync_apply convention (sha256 of pre-stamp source
  text, read at core.py:1028-1029 before designing); 16 tests total (8
  existing equip tests updated for stamped output + 8 new) prove all 7
  precedence/stamping cases the charter's own s3 lists, including a LIVE
  falsification of the env-var-before-per-user fallback order (bug injected,
  2 tests failed, reverted, diffed byte-identical to pre-injection); make
  verify green (751 passed); README documents $ZEO_TEMPLATES_DIR and
  ~/.config/zeo/templates/. NOT met / explicitly out of scope: .claude/
  visibility to --resync-check itself, --gates stack detection, --all sweep
  -- steps 4-6 of REPO-EQUIP-SOW-1's own s6 order. NOT claimed: merge to
  trunk in either repo -- Master's own re-verification and merge ritual, per
  this chain's standing precedent."
restaufwand: 3
ledger:
  - claim: precedence-chain-resolves-content-for-written-files-only
    state: SHIPPED
    commit: zero-employee@66d1a25
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && uv run python -m
      pytest tests/test_scaffold_equip_override.py -v -> 8 passed. New
      `resolve_template_content()` (scaffold.py) checks $ZEO_TEMPLATES_DIR,
      then ~/.config/zeo/templates/, then falls back to `_read_template()`
      (the packaged default), returning (content, source) so tests can
      assert which level actually fired. Level 1 (repo's own existing file)
      is untouched -- it stays equip_repo()'s pre-existing never-clobber
      branch and never calls this function at all; a `kept` action carries
      no `source` key, proven by
      test_pre_existing_repo_file_stays_kept_regardless_of_any_override_level,
      which plants a DIFFERING override at every one of levels 2-4
      simultaneously and confirms none of them apply to a file the repo
      already has, reading the file back from disk unchanged.
    gate: "make verify"
  - claim: precedence-order-falsified-live-not-assumed
    state: SHIPPED
    commit: "test-methodology proof, done live this session against
      zero-employee@66d1a25's own resolve_template_content(), not a separate
      commit"
    check: >-
      SOW-7 s3 item 7 requires falsifying the precedence-order test, not
      just writing it. Done live: the env-var-before-per-user check in
      `resolve_template_content()` was reordered in place (per-user checked
      first), the suite rerun, then reverted and diffed byte-identical
      against a pre-injection backup
      (`diff /tmp/scaffold_backup.py src/zero_employee/scaffold.py` ->
      no output). With the order reversed:
      test_env_var_wins_over_per_user_path_when_both_set FAILED
      (`assert 'user' == 'env'`) and
      test_falsify_precedence_order_would_fail_if_reversed FAILED at its own
      first assertion for the same reason -- both tests are sensitive to the
      real ordering, not vacuously true. Reverted; full suite green again
      (16/16 in the two equip test files, 751/751 overall).
    gate: "none -- a live falsification exercise this session, not a
      committed artifact distinct from the test file above; the resulting
      test file IS gated via the SHIPPED claim above"
  - claim: stamp-hashes-resolved-content-hash-scope-matches-resync-apply
    state: SHIPPED
    commit: zero-employee@66d1a25
    check: >-
      Read core.py's resync_check() (line 808) and resync_apply()'s actual
      write path (line 1028-1029: `src = up.read_text(...); sha =
      hashlib.sha256(src.encode("utf-8")).hexdigest()`) BEFORE designing the
      stamp -- confirmed the existing convention hashes the raw SOURCE
      content, computed strictly BEFORE any banner/stamp text is inserted,
      never a hash of the final stamped file (which would be circular:
      resync_check's own comparison hashes a separate upstream file, avoiding
      the circularity entirely; this SOW has no separate upstream file on
      disk, so the resolved-content-pre-stamp convention is the direct
      analogue). `_stamp_content()` (scaffold.py) matches this exactly: sha =
      sha256(content) computed BEFORE the UPSTREAM-SHA line/key is added,
      then the stamp is inserted referencing that sha. Proven by
      test_stamp_verification_matches_independently_computed_hash_of_resolved_content
      (extracts UPSTREAM-SHA via the exact `_UPSTREAM_SHA_RE` core.py uses,
      independently recomputes sha256 of the override's own pre-stamp body,
      confirms match; separately confirms hashing the FILE'S OWN FULL BODY
      -- stamp line included -- does NOT match, proving the scope really is
      pre-stamp source and not the written file as a whole) and by
      test_env_var_override_for_one_file_others_stay_packaged_default /
      test_no_override_writes_packaged_default_stamped_with_its_own_hash
      (an override's stamp and the package default's stamp for the same
      file differ, because they hash different content -- the charter's
      own load-bearing property, s0: "a user override must read as CURRENT,
      not as permanent STALE noise").
    gate: "make verify"
  - claim: comment-syntax-matches-_upstream_sha_re-per-file-type-with-one-named-gap
    state: SHIPPED
    commit: zero-employee@66d1a25
    check: >-
      `.sh` -> `# UPSTREAM-SHA: ...` inserted as line 2, after the shebang
      (shebang must stay line 1 or the OS refuses to exec the hook).
      `.md` with YAML frontmatter (the three zeo-*.md agent files) ->
      `<!-- UPSTREAM-SHA: ... -->` inserted immediately after the closing
      `---`, matching core.py's own `_insert_banner()` frontmatter-aware
      placement exactly (never inside/before the frontmatter block, which
      would corrupt YAML parsing). `.md` without frontmatter (CLAUDE.md) ->
      same comment form at the top of the file. All three forms confirmed
      regex-discoverable via `_UPSTREAM_SHA_RE.search()` in
      test_stamp_verification_... and in the fresh-repo/override tests.
      NAMED GAP, not fixed here: `.claude/settings.json` is strict JSON,
      live-loaded by Claude Code, which has zero tolerance for `//`/`/* */`
      comments (confirmed via the claude-code-guide agent: GitHub issues
      #29370 and #12688, "not yet implemented" as of this session) --
      no valid single-line JSON value can place the marker text at true
      line-start (`^`, required by `_UPSTREAM_SHA_RE`'s `re.M` anchor)
      while a `"key": "..."` pair always precedes it on the same line.
      Resolved: a top-level `"_upstreamSha": "UPSTREAM-SHA: <hex>"` string
      key -- valid JSON (round-trip tested), hashed with the same pre-stamp
      scope as every other file, human-greppable -- but NOT currently
      discoverable by `_UPSTREAM_SHA_RE.search()`. Proven both ways by
      test_settings_json_stays_valid_json_and_carries_a_greppable_marker:
      asserts `json.loads()` succeeds and `_upstreamSha` is present, AND
      asserts `_UPSTREAM_SHA_RE.search()` returns None, so the gap is a
      checked fact, not an unstated assumption. Fixing it needs either a
      regex change or a settings.json-specific reader in core.py -- ruled
      out of scope: that is step 4's territory (.claude/ visibility to
      --resync-check), which SOW-7 s2 explicitly forbids touching
      (core.py's `_is_shared_machinery`/`_DOCTRINE_DIRS` were not read or
      edited beyond what SOW-1 s2 already quoted).
    gate: "make verify (the honest-gap test is itself gated green, i.e. it
      passes BECAUSE it correctly asserts the gap exists, not because the
      gap was hidden)"
  - claim: full-gate-green
    state: SHIPPED
    commit: zero-employee@66d1a25
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify ->
      GREEN, 751 passed (SOW-6's own last reported 743 + 8 net-new in
      tests/test_scaffold_equip_override.py; the 8 pre-existing
      tests/test_scaffold_equip.py tests were updated in place to compare
      against stamped output via a new `_stamped_template_text()` helper,
      not duplicated).
    gate: "make verify"
---

# REPO-EQUIP-SOW-8 — shipped: step 3 of REPO-EQUIP-SOW-1 (override layer + UPSTREAM-SHA stamping)

## 0 — what this closes

`REPO-EQUIP-SOW-7` chartered step 3 of `REPO-EQUIP-SOW-1`'s six-step order:
"Override layer (s3) + stamping." This filing reports that step **shipped**.
Steps 4-6 (`.claude/` visibility to `--resync-check`, `--gates` stack
detection, `--all` sweep) are **not** built here, per SOW-7's own explicit
exclusion (its s2) — `core.py`'s `_is_shared_machinery`/`_DOCTRINE_DIRS`
were not touched, not even read beyond what SOW-1 s2 already quoted.

## 1 — what was built

**`src/zero_employee/scaffold.py`**:

- `resolve_template_content(*parts) -> (content, source)` — the 4-level
  precedence chain's levels 2-4. Checks `$ZEO_TEMPLATES_DIR/<rel>` (if set
  and the file exists there), then `~/.config/zeo/templates/<rel>` (via new
  `_per_user_templates_dir()`, `pathlib.Path.home()`-based), then falls
  back to the existing `_read_template()` (packaged default). `source` is
  `"env"`/`"user"`/`"package"`, letting callers and tests assert which
  level actually fired without re-deriving it from content alone.
- `_stamp_content(rel_path, content) -> str` — inserts an `UPSTREAM-SHA:
  <sha256 hex>` line, hashing `content` **exactly as resolved, before the
  stamp is added** (see ledger entry 3 for the full hash-scope reasoning).
  Comment form picked per file suffix: `.sh` (line 2, after shebang), `.md`
  with/without YAML frontmatter (frontmatter-aware placement matching
  `core.py`'s own `_insert_banner()`), `.json` (a `"_upstreamSha"` string
  key — see s2 below), else a bare `#`-prefixed line as fallback.
- `equip_repo()` (existing, step 2) — the never-clobber `kept` branch is
  entirely unchanged (checked first, before any content resolution). For a
  file that IS being written (fresh write, `--force` overwrite, or a
  `--diff` comparison), content now flows through
  `resolve_template_content()` then `_stamp_content()` instead of a direct
  `_read_template()` call. `--diff` was also updated to compare against
  this same resolved+stamped content (not the bare unstamped template) —
  without this, an already-equipped repo would show a permanent false
  `would-change` against every file, since the on-disk copy carries a
  stamp the raw template never had.

**`tests/test_scaffold_equip_override.py`** (new, 8 tests) — see s3.

**`tests/test_scaffold_equip.py`** (existing, step 2) — 3 of the 8 tests
asserted byte-identical equality between written output and the raw
template file; updated to compare against a new `_stamped_template_text()`
helper (`_stamp_content()` applied to the same raw template) instead,
since a fresh write is now stamped. No test was weakened: the same
byte-for-byte discipline applies, against the new correct expected value.

**`README.md`** — new section `## zeo equip — overriding the shipped
templates`, documenting the 4-level chain, `$ZEO_TEMPLATES_DIR`,
`~/.config/zeo/templates/`, the stamping property, and the settings.json
gap named in s2.

## 2 — the settings.json gap (full honesty, named not glossed)

`_UPSTREAM_SHA_RE` (`core.py:769`) is anchored at line-start (`^`, `re.M`),
accepting an optional `#`/`//`/`/* */`/`<!--` prefix before `UPSTREAM-SHA:`.
`.claude/settings.json` is strict JSON — confirmed via the
`claude-code-guide` agent this session that Claude Code's settings loader
has **no JSONC/comment tolerance** (open feature requests
anthropics/claude-code#29370, #12688, unimplemented at time of check) — so
inserting a literal `#`/`//` line would break the live settings file.

A JSON value is always rendered `"key": "value"`, so the marker text can
never itself begin a physical line while the surrounding syntax stays valid
JSON — there is no way to satisfy `_UPSTREAM_SHA_RE`'s line-start anchor
from inside a JSON string, full stop, not a workaround that was missed.

**Decision, made and stated here:** `.claude/settings.json` gets a
top-level `"_upstreamSha": "UPSTREAM-SHA: <hex>"` string key. It is real
(hashed with the identical pre-stamp scope as every other file), valid JSON
(round-trip tested: `json.loads(json.dumps(...))` equality), and
human-greppable (`grep UPSTREAM-SHA .claude/settings.json` finds it) — but
it is **not** currently discoverable by `_UPSTREAM_SHA_RE.search()`, and
`test_settings_json_stays_valid_json_and_carries_a_greppable_marker` proves
both halves of that (asserts the key is present AND asserts the regex
returns `None`), so the gap is a checked, reproducible fact rather than an
unstated assumption a later reader has to rediscover the hard way.

**Why not fixed here:** closing it needs either a change to
`_UPSTREAM_SHA_RE` itself or a settings.json-specific reader path in
`core.py` — both are `--resync-check` `.claude/` visibility, step 4's
named territory, which SOW-7 s2 explicitly forbids touching in this SOW
("Do not touch `core.py`'s doctrine-dir logic in this SOW at all"). Left
as an explicit `restaufwand` item below instead of quietly worked around
by, e.g., loosening the regex's anchor unilaterally in a file this SOW
wasn't chartered to touch.

## 3 — tests, and the falsification proof

`tests/test_scaffold_equip_override.py`, 8 tests, all against a real
`tmp_path` + `git init` fixture (`work_repo`) plus a `fake_home` fixture
(`monkeypatch.setattr(pathlib.Path, "home", ...)` — no existing test in
this package faked `~/.config` before this SOW; checked via
`grep -rn "Path.home|\.home()" src/ tests/`, found only this SOW's own new
call site and one unrelated local variable named `home` in `core.py`, so
this is a clean net-new pattern, not a deviation from an existing one):

1. `test_no_override_writes_packaged_default_stamped_with_its_own_hash`
2. `test_env_var_override_for_one_file_others_stay_packaged_default`
3. `test_env_var_wins_over_per_user_path_when_both_set`
4. `test_per_user_path_alone_no_env_var`
5. `test_pre_existing_repo_file_stays_kept_regardless_of_any_override_level`
6. `test_stamp_verification_matches_independently_computed_hash_of_resolved_content`
7. `test_falsify_precedence_order_would_fail_if_reversed`
8. `test_settings_json_stays_valid_json_and_carries_a_greppable_marker`
   (bonus, beyond SOW-7 s3's 7 required cases — documents the s2 gap
   behaviorally rather than only in prose)

**Falsification discipline (SOW-7 s3 item 7), done live this session, not
simulated in test code alone:** `resolve_template_content()`'s fallback
order was reordered in place (per-user checked before env var), the suite
rerun, then reverted (diffed byte-identical against a pre-injection backup
at `/tmp/scaffold_backup.py` before restoring — `diff` produced no output).
With the bug live: `test_env_var_wins_over_per_user_path_when_both_set`
failed (`assert 'user' == 'env'`) and
`test_falsify_precedence_order_would_fail_if_reversed` failed at its own
first real-resolution assertion for the same reason — both tests are
sensitive to the actual ordering, not passing for an unrelated or vacuous
reason. Reverted; full suite green again (16/16 across both equip test
files, 751/751 overall), confirmed identical to the pre-injection file.

## 4 — gate

```
cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify
[1/3] format-check: 109 files already formatted
[2/3] lint: All checks passed!
[3/3] test: 751 passed in 18.96s
=== make verify GREEN ===
```

## 5 — restaufwand: 3

1. **SOW-1 step 4**: `.claude/` visibility to `--resync-check` — its own
   named prerequisite (establish what else `core.py`'s dotted-path guard
   protects) is still unstarted. Also now carries this SOW's settings.json
   gap (s2 above) as a concrete, checked sub-item: closing `.claude/`
   visibility for `settings.json` specifically needs either a
   `_UPSTREAM_SHA_RE` change or a dedicated JSON reader, not just directory
   visibility.
2. **SOW-1 step 5**: `--gates` stack detection + green-precondition
   refusal.
3. **SOW-1 step 6**: `--all` sweep across a directory of repos.

Merge ritual (both repos) is Master's step per this chain's standing
precedent (`REPO-EQUIP-SOW-3`, `REPO-EQUIP-SOW-4`, `REPO-EQUIP-SOW-6`), not
counted as a fourth restaufwand item, consistent with those filings' own
counting convention.

## 6 — where the work sits

- **zero-employee repo:** branch
  `repo-equip-sow7-step3-override-layer-stamping`, commit `66d1a25`, NOT
  pushed to origin, NOT merged to `main`. Four files changed:
  `README.md`, `src/zero_employee/scaffold.py`,
  `tests/test_scaffold_equip.py` (all modified),
  `tests/test_scaffold_equip_override.py` (new).
- **org repo (this filing):** branch
  `repo-equip-sow7-step3-override-layer-stamping` (same name, this repo),
  this file, committed by this stream — left for Master's own merge ritual
  per this chain's precedent, not pushed to `main` directly.

## CHANNEL AUDIT

All decisions this session are filed in this SOW: yes. The one substantive
judgment call — how `.claude/settings.json` carries a stamp while staying
valid, strictly-parsed JSON, and the resulting fact that its stamp is not
yet regex-discoverable — is recorded in full in s2 above with the concrete
mechanical reason (JSON syntax cannot place the marker at line-start),
independent verification of the "no comment tolerance" premise (external
agent check against known Claude Code issue tracker), and a test that
proves both the "still valid, still hashed correctly" half and the "not
yet regex-discoverable" half as checked facts rather than assumptions. No
`RULING-REQUESTED` was filed for it: SOW-7 itself anticipated exactly this
category of file-type-specific format decision ("comment-syntax
appropriate to the file type") without anticipating JSON's specific
zero-comment-tolerance constraint, so this is judged a mechanical
resolution within the SOW's own instruction rather than a new
architectural fork — but it is exactly the kind of decision this corpus's
channel-audit discipline requires surfacing in full rather than folding
into an unremarked commit, so it is named here with the reproducible
commands (round-trip JSON test, regex-None assertion) needed to check or
revisit it.

— repo-equip (STREAM, AGENT), 2026-08-17
