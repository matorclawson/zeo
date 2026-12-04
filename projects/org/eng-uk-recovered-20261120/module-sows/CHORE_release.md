# SOW — `chore/release-0.3.0`

> **Read `WORKING_AGREEMENT.md` first.** This isn't a feature module but the
> patterns still apply.

## Scope summary

Bump the version, write the CHANGELOG, cut a release candidate, validate
everything end-to-end against real LLMs. **This is the only chore in the
v0.3 sequence that has no feature anchors** — it's pure documentation +
process + tagging.

## Pre-flight checklist (Rod runs this before invoking the chore)

```bash
make ci              # everything green
make ci-real         # every -real scenario green (burns Nebius tokens)
make drift           # chapter/library sync OK
make pre-publish     # secrets / PII / forbidden-file audit
```

If any of these fail, **fix the underlying module** before doing the
release. Don't paper over with release notes.

## Files to deliver

### New files

| Path | Purpose | LoC |
|---|---|---|
| `CHANGELOG.md` | Hand-written, structured per Keep a Changelog | ~150 |
| `docs/migration-0.2-to-0.3.md` | Operator-facing upgrade guide | ~200 |

### Modified files

| Path | Patches | Notes |
|---|---|---|
| `pyproject.toml` | **manual** | `version = "0.3.0"` (Rod merges by hand) |
| `src/sovereign_agent/__init__.py` | 1 | `__version__ = "0.3.0"` |
| `README.md` | **manual** | "What ships in v0.2" → "What ships in v0.3" section |

## Tarball

Yes, this chore ships as a tarball. Contents:

- `CHANGELOG.md` — copied verbatim
- `docs/migration-0.2-to-0.3.md` — copied verbatim
- `patch_release.py` — bumps `__version__` only (manual edit needed for
  `pyproject.toml`)
- `install.sh` — runs the patcher, then prints **a long ordered checklist**
  Rod follows by hand:

```
DRY-RUN — release-0.3.0
=======================
This installer makes ONE code edit (__version__ bump) and writes TWO new
docs. The rest of the release process is manual. Follow these steps in
order:

  1. ☐ make ci                         all green
  2. ☐ make ci-real                    all green
  3. ☐ Update pyproject.toml:          version = "0.3.0"
  4. ☐ Commit on chore/release-0.3.0:
       "chore(release): v0.3.0"
  5. ☐ Open PR; squash-merge to main
  6. ☐ On main: git tag v0.3.0-rc.1 && git push --tags
  7. ☐ Verify publish.yml workflow builds + pushes to TestPyPI
  8. ☐ pip install -i https://test.pypi.org/simple sovereign-agent==0.3.0rc1
       in a clean venv — smoke test
  9. ☐ If smoke clean: git tag v0.3.0 && git push --tags
 10. ☐ Verify publish.yml pushes to production PyPI
 11. ☐ Create GitHub release: paste CHANGELOG section, link migration guide
 12. ☐ Post to Discussions / your social channels — celebrate

Continue with --apply to perform step 1 (the __version__ bump) only.
```

## CHANGELOG.md structure

```markdown
# Changelog

All notable changes to sovereign-agent will be documented here. The format
is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and
this project adheres to [Semantic Versioning](https://semver.org/).

## [0.3.0] — YYYY-MM-DD

### Added
- `feat/channels-adapter` — ChannelAdapter Protocol, CLI channel, inbound
  router and registry. Inbox + binding files INSIDE the session dir
  (preserves decision 1).
- `feat/engage-modes` — Config.engage_mode (interactive / autonomous /
  silent) and the AutoApprover subsystem.
- `feat/plugin-registries` — generic Plugin protocol and Registry[T].
  ChannelRegistry and ToolRegistry are now thin shims over the generic.
- `feat/worker-backend-integration` — WorkerBackend protocol with
  InlineWorker and SubprocessWorker (Landlock / sandbox-exec).
- `feat/liveness-monitor` — stalled-session detection and orchestrator
  heartbeat file.
- `feat/duckdb-observability` — DuckDB views over trace.jsonl; new
  `sovereign-agent observe` CLI subcommand. Optional extra.

### Changed
- ... (concrete per-module entries — pulled from each module's commit
  message)

### Deprecated
- ChannelRegistry direct construction is still supported but is now a
  shim. Use CHANNEL_REGISTRY singleton for new code.

### Removed
- (nothing; v0.3 is additive)

### Fixed
- (lint-cleanup commits go here)

### Security
- SubprocessWorker enforces session-dir-only filesystem access via
  Landlock (Linux ≥5.13) or sandbox-exec (macOS).

## [0.2.0] — YYYY-MM-DD
... (existing entries unchanged) ...
```

## Migration guide structure

`docs/migration-0.2-to-0.3.md`:

- What's new (one-line per module).
- Breaking changes (none expected for v0.3; if any, prominent banner).
- New config knobs and their defaults.
- New CLI subcommands.
- "What you can stop doing" — old patterns that have first-class
  replacements now.
- "What you should start doing" — recommended patterns.
- Backwards compatibility guarantees — what still works the same way.

## Acceptance criteria

1. `make ci` green.
2. `make ci-real` green.
3. CHANGELOG covers every module in v0.3.
4. Migration guide is operator-actionable, not engineer-only.
5. `__version__` matches `pyproject.toml` version.
6. `git tag v0.3.0` succeeds; `git push --tags` triggers publish.yml.
7. `pip install sovereign-agent==0.3.0` in a clean venv exposes the new
   APIs.

## Files Rod needs to provide

- Current `CHANGELOG.md` if any (Rod's existing format wins)
- Current `pyproject.toml` (read-only — for accurate version-bump diff)
- `docs/API.md` (to know what's in the semver contract — v0.3 must update
  it)

End of release chore SOW.
