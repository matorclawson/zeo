---
sow: config-secrets-hardening
project: zeocore
n: 4
rev: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 3
requested_by: "projects/zeocore/sow/config-secrets-split/Charter-config-secrets-hardening-dotenv-and-docs.md"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: fix/config-secrets-hardening
last_host: rodbot
last_head_sow_repo: 9392b7835f31a615c61cd0b9e3cf68ab0c2b8ad3
last_head_work_repo: 06828f0338aebe26f2977535cf37cbe89ea1e306
issue_first: true
restaufwand: 0
done_when: "make verify passes with coverage >= 90% on fix/config-secrets-hardening -- MET (this rev)"
ledger:
  - claim: get-started-and-readme-secret-construction-defects-fixed
    state: SHIPPED
    commit: zeocore@06828f03
    check: "grep -n 'model_dump\\|api_key=\\|token=' GET-STARTED.md README.md -> the two prior defect
      sites (685-701 code example, 726-750 YAML example) now read secrets from os.environ / omit
      api_key entirely; a new .env.example ships at repo root with placeholder-only values for
      NOTION_TOKEN, GITHUB_TOKEN, OPENAI_API_KEY, ANTHROPIC_API_KEY (all four grep-confirmed as the
      real env var names read by src/zeo_core/integrations/{notion,github,llms}/*.py)"
    gate: "make verify"
  - claim: gitignore-covers-the-two-repo-relative-default-config-locations
    state: SHIPPED
    commit: zeocore@06828f03
    check: "cd zeocore && git check-ignore -v zeo_config.yaml config/zeo_config.yaml -> both exit 0,
      matched by .gitignore:55-56; git check-ignore -v examples/zeo_config.yaml config/other.yaml
      subdir/config/zeo_config.yaml -> all exit 1 (pattern does not swallow unrelated/nested files);
      git add --dry-run .env.example -> still reports addable (whitelist untouched)"
    gate: "tests/test_config/test_gitignore_secrets.py (part of make verify)"
  - claim: mode-parameter-threaded-through-fs-write-path-credential-writers-pass-0600
    state: SHIPPED
    commit: zeocore@06828f03
    check: "make verify (zeocore, fix/config-secrets-hardening) -> 2448 passed, 4 skipped, coverage
      90.04% (floor 90%, --cov-fail-under=90 passes); new tests in tests/test_fs/test_utils.py,
      tests/test_fs/test_standalone.py, tests/test_integrations/{google,notion,github}/test_auth*.py
      assert stat.S_IMODE(...) == 0o600 on both the atomic and non-atomic branches, and assert
      preserve-current (0o644 stays 0o644) when mode= is omitted"
    gate: "make verify"
  - claim: env-writeback-consumers-sized-not-changed-per-fence
    state: FINDING
    commit: zeocore@06828f03
    check: "none -- a recon finding recorded in prose below, not a runnable check; the charter
      fences this item as size-and-report, not land"
---

# SOW-04 -- config-secrets-hardening: docs, .env.example, .gitignore, 0600 credential writes (SHIPPED)

Citing **RULING-356** (governing; adopts `.env` on blast-radius/audience grounds, ".env IS
adopted... because it changes what a mistake costs") and the charter this stream was spawned
against (`Charter-config-secrets-hardening-dotenv-and-docs.md`). This rev executes all four
chartered work items, in the charter's load-bearing order, on `zeocore` branch
`fix/config-secrets-hardening` (commit `06828f03`), and reports the fenced env-writeback sizing
without touching it.

## 1. Docs + `.env.example` (led, per charter -- "the only item actively instructing users today")

Read `GET-STARTED.md` in full (952 lines) rather than trusting the two line numbers the charter
named, per its own instruction ("assume there is more than one instance and check"). Found a
**second** instance the ruling's line-number citation (690/696) did not cover:

- `GET-STARTED.md:685-701` ("Creating Custom Configuration") -- the code example RULING-356 s3
  named: `MyAppConfig(api_key="your-api-key")` then `.model_dump()`'d into `config.custom`.
  Rewritten: the model is still constructed (`os.environ["MY_APP_API_KEY"]`), but only its
  non-secret fields (`endpoint`, `timeout`) are copied into the `ZeoConfig.custom` dict that gets
  persisted -- the object holding the secret is never `model_dump()`'d onto anything written to
  disk.
- `GET-STARTED.md:726-750` ("Configuration File Format") -- a **second, previously uncited**
  defect: a full worked YAML example whose `custom.my_app` block included
  `api_key: "your-api-key"` literally in the YAML. This is the exact shape RULING-356 s3
  condemns (a secret in a file no gitignore rule protected, before item 2 below), just in the
  doc's "here is what a config file looks like" section rather than its Python example.
  Rewritten to drop the key and add an inline comment pointing at `.env`/`.env.example`.

Also added: a new "Secrets and `.env`" subsection (after "Environment Variables", before
"Integration Authentication") stating the split plainly -- secrets in `.env`, settings in YAML --
and explicitly **not** claiming the library loads `.env` on import (matching the charter's
already-decided fence, s5 below). One "Configuration Management" bullet
(`GET-STARTED.md` "Keep sensitive data... out of your configuration files") now cross-references
that new section instead of standing alone as unenforced advice.

`README.md` swept (208 lines, full read + targeted grep for
`api_key=|token=|model_dump`) -- **zero defect instances found**. Its only secret-adjacent
mentions (`NOTION_TOKEN` graceful-skip note, `llms` extra mention) were already safe.

Shipped `.env.example` at repo root (`zeocore/.env.example`, new file). Real key names, grep-
confirmed against actual `os.environ.get(...)` call sites in
`integrations/{notion,github,llms}/{auth,config,clients}/*.py`: `NOTION_TOKEN`, `GITHUB_TOKEN`,
`OPENAI_API_KEY`, `ANTHROPIC_API_KEY`. Every value is a placeholder string
(`your-notion-integration-token` etc.) -- no byte in the file resembles a real credential.
`.gitignore:42`'s pre-existing `!.env.example` whitelist already covered it; verified it still
does (see item 2's check).

## 2. `.gitignore` config-YAML patterns

`config/loader.py:52-57` (`DEFAULT_CONFIG_LOCATIONS`) names four locations. Only **two** are
repo-relative and thus coverable by a repo-local `.gitignore` at all:

    ./zeo_config.yaml            <- coverable, now covered
    ./config/zeo_config.yaml     <- coverable, now covered
    ~/.zeo/config.yaml           <- outside any repo tree, NOT coverable by this file
    /etc/zeo/config.yaml         <- outside any repo tree, NOT coverable by this file

Added two anchored patterns (`/zeo_config.yaml`, `/config/zeo_config.yaml`) rather than bare
`zeo_config.yaml` or a `config/` wildcard, specifically to satisfy the charter's narrowing
instruction: `git ls-files` confirmed no tracked YAML currently lives under `examples/` or any
`config/` dir, but the anchored form means a *future* legitimately-tracked
`examples/zeo_config.yaml` (or any nested `config/zeo_config.yaml` elsewhere in the tree) stays
trackable regardless. **Behaviourally verified**, not read-only:

    git check-ignore -v zeo_config.yaml           -> exit 0, .gitignore:55
    git check-ignore -v config/zeo_config.yaml     -> exit 0, .gitignore:56
    git check-ignore -v examples/zeo_config.yaml   -> exit 1 (not ignored)
    git check-ignore -v config/other_settings.yaml -> exit 1 (not ignored)
    git check-ignore -v subdir/config/zeo_config.yaml -> exit 1 (not ignored, not anchored globally)

**A byte-level correction to my own first pass, recorded rather than smoothed:** I initially
assumed `git check-ignore -v <path>` exit 0 means "ignored" unconditionally, and wrote a
regression test asserting `.env.example` returns exit 1 (not ignored). It returned exit 0 and the
test failed -- correctly. `-v` reports exit 0 whenever *any* pattern matches, **including a
negation (`!`) pattern**; exit 0 does not by itself mean "this file is ignored." Confirmed the
real behaviour with `git status --porcelain` / `git add --dry-run .env.example`, both of which
report it as a normal trackable untracked file. Fixed the test to check `git add --dry-run`
directly and to assert the *last matching line* in `check-ignore -v`'s output is the `!`-prefixed
one, rather than trusting the exit code alone for a negated pattern. This is the kind of
first-pass-wrong the charter's "behavioural claims: prove them, don't read source" instruction
exists to catch, and it caught it.

## 3. `mode:` parameter on the fs write path

Traced the full call chain from the three credential writers down to the syscall, reading every
file in the path rather than assuming the charter's two-hop description was complete:

    standalone.write_json(path, data, atomic, mode)          [service/standalone.py]
      -> service.write_json (StructuredDataMixin)             [service/structured_data.py]
        -> operations._write_json(path, data, atomic, indent, mode)  [_ops/serialization_ops.py]
          -> self._write_text(path, content, atomic=atomic, mode=mode)  [_ops/write_ops.py]
            -> _atomic_write(path, content, mode)   OR   _write_file_text(path, content, mode)
                                                          [_internal/file_ops.py]

Added `mode: int | None = None` at every layer (also threading `write_yaml`/`write_bytes`/
`write_text` alongside `write_json` for chain consistency, since they share the same
`_atomic_write`/`_write_file_*` primitives). Default `None` at every layer means **omitting
`mode` reproduces the exact prior behaviour** -- confirmed by running the full existing
`tests/test_fs/` suite (296 passed, 1 skipped, zero regressions) before adding any new test.

**Both branches covered**, per the charter's explicit requirement:

- `_atomic_write`: an explicit `mode` is now applied to the temp file *unconditionally*,
  including when overwriting a pre-existing file whose mode was looser -- this is the actual
  defect fix (previously `existing_mode` from the pre-existing file was always preserved,
  forever, with no path to tighten it). When `mode is None`, the old `elif existing_mode`
  preserve-current branch is untouched.
- `_write_file_text` / `_write_file_bytes` (the `atomic=False` / plain-`open()` branch): now
  `os.chmod(path, mode)` after write when `mode` is given. This is the branch the charter flagged
  as probed at `0644` under a real umask with no explicit mode -- confirmed still true for the
  no-`mode` case (see probe below), and confirmed closed when `mode=0o600` is passed.

**Behavioural probe** (repo-relative paths under the fs service's real `base_dir`, umask
`0o022`, cleaned up after, never committed):

    atomic=True,  mode=0o600, new file            -> 0o600
    atomic=False, mode=0o600, new file             -> 0o600  (closes the umask-governed hole)
    atomic=True,  mode=0o600, pre-existing 0o644   -> 0o600  (the actual defect: now tightens)
    atomic=True,  mode=None,  pre-existing 0o644   -> 0o644  (preserve-current control, unchanged)

All three credential writers now pass `mode=0o600` explicitly, one-line diffs at the confirmed
sites (line numbers shifted slightly from the charter's citation by the added comment lines):

    google/auth.py:290   standalone.write_json(self.credentials_file, data, mode=0o600)
    notion/auth.py:225   fs.write_json(self.credentials_file, credentials, atomic=True, mode=0o600)
    github/auth.py:243   fs.write_json(self.credentials_file, credentials, atomic=True, mode=0o600)

## 4. Regression tests

- `tests/test_fs/test_utils.py` -- two new `_internal`-layer tests directly on `_atomic_write`:
  mode tightens a pre-existing loose file; mode=None still preserves it (control).
- `tests/test_fs/test_standalone.py` -- new `TestWriteJsonMode` class, five tests covering both
  branches, the tightening behaviour, and the preserve-current control, all via
  `standalone.write_json` (the actual entry point the credential writers call). Every write lands
  inside `tmp_path`, which `_isolated_singleton` points the fs service's `base_dir` at, so
  `allow_absolute=False` never fires (per the charter's explicit warning about
  `ZeoPathOutsideBaseDirError`).
- `tests/test_integrations/{notion,github}/test_auth*.py` -- end-to-end tests through the real
  `save_credentials()` path (existing `*_creds_relpath` fixtures already write inside the repo
  sandbox), asserting `stat.S_IMODE(...) == 0o600` on the file `save_credentials()` actually
  produced.
- `tests/test_integrations/google/test_auth_provider.py` -- Google's existing test file fully
  mocks `standalone.write_json`/`split_path`/`join_path`/`create_directory` (no real-fs write
  path exists in that file's convention, and building one would require a real dummy
  `client_secrets_file` plus replicating `_verify_client_secrets_file()`, out of scope for this
  charter). Extended the existing `assert_called_once()` test to also assert
  `call_kwargs.get("mode") == 0o600`, matching the file's own established mocking convention
  rather than introducing a divergent style.
- `tests/test_config/test_gitignore_secrets.py` -- new file, subprocess-based against the real
  `git check-ignore`/`git add --dry-run`, per the charter's "prove behaviourally, not by reading
  source" instruction. Walks up from `__file__` to find `.git` rather than hardcoding a path.

`make verify` (fix/config-secrets-hardening, zeocore@06828f03): **2448 passed, 4 skipped,
coverage 90.04%** (floor 90%, `--cov-fail-under=90` in `Makefile:244` -- gate passes). Starting
coverage per the charter was 90.05%; the net new-lines/new-tests ratio landed one hundredth of a
point lower but still comfortably clears the enforced 90% floor. Checked the diff for genuinely
new *uncovered* lines (not just files-still-under-100%): the only new-and-uncovered lines are two
defensive `except OSError: pass` fallbacks around the new `os.chmod(temp_file, mode)` call in
`_atomic_write`, mirroring the identical pre-existing untested pattern for the `existing_mode`
branch right next to it (a chmod-failure race is hard to trigger without mocking `os.chmod`
itself) -- not a new quality gap, the same shape the file already carried.

## Already-decided fence, respected

Did not wire `.env` loading into the library on import, per RULING-356 s5 / charter's explicit
"already decided" section. The new "Secrets and `.env`" doc section states this plainly (`uv run
--env-file .env ...`, your own `python-dotenv` call, or your process manager -- not zeocore
itself).

## Env writeback opt-in -- sized per charter fence, NOT changed

Charter: "size the consumers before chartering; default-OFF is a breaking change... Size it and
report; do not change it." Traced the real call graph rather than re-stating RULING-355's
`[INFERRED]` estimate:

`LLMConfigProvider._setup_environment_variables` (`llms/config.py:228-273`) fires unconditionally
inside `load_config()`. Only classes that actually call `.load_config()` on an
`LLMConfigProvider` reach it. Two production construction sites exist
(`llms/service/__init__.py:103`, `llms/service/integration.py:48`) but only ONE is reachable from
real application code:

- `llms/__init__.py:73` `create_integration()` -- **not actually wired into anything.**
  `modules/discovery.py:205-215` states explicitly, in its own docstring/comment: "Only looks for
  `create_plugin`, NOT `create_integration`... (removed `create_integration`)." Grepped for every
  other caller of `create_integration` in `src/`: none. This factory is dead code for the
  purposes of blast-radius sizing -- nothing in the shipped product currently reaches it.
- `prompt/_internal/enhancer.py:27` (`enhance_with_llm_safe`) -- the one live path. Traced its
  only caller, `prompt/service.py:161`: gated behind an explicit `use_llm` boolean the caller
  must opt into (`if use_llm: rendered_prompt = enhance_with_llm_safe(...)`). Not unconditional.

**Separately, and worth flagging:** `get_llm_client` (`llms/registry.py:41`) -- the function
GET-STARTED.md's own worked example uses (`GET-STARTED.md:466/475`, unchanged by this stream) --
does **not** go through `LLMConfigProvider`/writeback at all. It is a direct-construction path
with its own `api_key` resolution. So the writeback consumer count is narrower than RULING-355's
`[INFERRED]` flag suggested: **one gated production call site**, not a broad, unenumerated
surface. Recorded as a `FINDING` ledger entry (no code changed) so the next stream chartering
that item starts from a real count instead of re-deriving it.

## Discipline ledger

- Read the charter, both rulings (356 governing, 355 superseded-but-intact) to EOF, and
  `sow-authoring-SKILL.md` before authoring, per the charter's explicit "read to EOF" instruction.
- `zeo --inbox config-secrets-hardening` at boot: zero open questions, zero binding rulings beyond
  RULING-356 (which this rev cites as its `requested_by` chain root via the charter). Nothing
  fenced this work.
- Corrected my own gitignore-test assumption about `check-ignore -v` exit-code semantics mid-work
  (s2 above) rather than shipping a test that happened to pass for the wrong reason.
- Did not touch `uv.lock`, `.claude/`, or `CLAUDE.md` in the work repo -- pre-existing
  modifications/untracked files present before this session started, explicitly excluded from
  every `git add` by naming every pathspec, per this corpus's own standing warning about a prior
  stream sweeping a foreign file in via an unscoped commit.
- Pushed `fix/config-secrets-hardening` to `origin` (RULING-007 standing clearance for a stream's
  own branch at a committed pause) -- did not push/merge any trunk.

## Resume pointer

Nothing left in THIS charter's four items -- `restaufwand: 0`, `done_when` met on this rev. Open
follow-on work, not chartered here:

1. **Env writeback opt-in itself** (item 3 in RULING-356's revised order) -- now sized (one gated
   call site, not a broad surface) but not yet chartered for a code change. A future charter can
   cite this rev's finding directly instead of re-deriving the count.
2. **Typed secret models / `SecretStr`** -- stays open per RULING-356 s5, untouched here.
3. This SOW does not merge `fix/config-secrets-hardening` into any trunk -- that is Master's act.

**Channel audit:** all decisions/ruling-requests this session are filed in this SOW chain: yes,
no exceptions -- no `RULING-REQUESTED` was needed this rev; all four charter items landed inside
their fence with no fork requiring escalation.

-- STREAM (config-secrets-hardening), 2026-08-21
