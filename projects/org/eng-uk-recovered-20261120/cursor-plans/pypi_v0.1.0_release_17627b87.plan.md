---
name: PyPI v0.1.0 Release
overview: Prepare `ffmpeg-zeo` as a polished, installable PyPI package, validate the exact distributions, then publish v0.1.0 through Trusted Publishing and create a GitHub release. The release will keep MCP optional, remove the ineffective `bin` extra, and use Zero Employee Organizations / `zeroemployeeorg` as the canonical owner.
todos:
  - id: metadata
    content: Harden packaging, ownership, optional dependencies, and entry points
    status: completed
  - id: docs
    content: Rewrite README and add changelog/contributing documentation
    status: completed
  - id: automation
    content: Add secure publish workflow and strengthen CI
    status: completed
  - id: verify
    content: Run full tests and validate wheel/sdist contents and installation
    status: completed
  - id: release
    content: Publish to TestPyPI, tag v0.1.0, publish to PyPI, and create GitHub release
    status: in_progress
isProject: false
---

# Release ffmpeg-zeo v0.1.0

## 1. Harden package and legal metadata
- Update [`pyproject.toml`](pyproject.toml) to use one dynamic package version sourced from [`src/ffmpeg_zeo/__init__.py`](src/ffmpeg_zeo/__init__.py), include `LICENSE` and `NOTICE` in distributions, add Repository/Documentation/Changelog URLs, align author/maintainer metadata, and route the CLI entry point through its error-handling `main()` wrapper.
- Keep MCP as an optional extra, but make [`src/ffmpeg_zeo/mcp_server.py`](src/ffmpeg_zeo/mcp_server.py) fail with a clear `pip install "ffmpeg-zeo[mcp]"` instruction when unavailable.
- Remove the empty `bin` extra and correct [`src/ffmpeg_zeo/errors.py`](src/ffmpeg_zeo/errors.py) to describe the real FFmpeg installation, environment-variable, and `doctor --download` paths.
- Align [`LICENSE`](LICENSE), [`NOTICE`](NOTICE), and [`plugin/ffmpeg-zeo/.claude-plugin/plugin.json`](plugin/ffmpeg-zeo/.claude-plugin/plugin.json) on “Zero Employee Organizations” / `zeroemployeeorg`, while retaining Rod Rivera as maintainer contact.

## 2. Add release-grade documentation
- Rewrite [`README.md`](README.md) as the PyPI landing page: positioning and badges, requirements/platform caveats, base and MCP installation, probe-first quick start, recipes, fluent graphs, stream selection/overlay/concat examples, compile-before-run and Graph JSON, async/progress/error handling, complete CLI and MCP setup, binary discovery, best practices, architecture, development, support, and licensing.
- Add [`CHANGELOG.md`](CHANGELOG.md) in Keep a Changelog style with a dated `0.1.0` section covering the typed IR, Python/CLI/MCP surfaces, recipes, probing/catalog, binary resolution, packaging, documentation, and known platform constraints. Use this section as the source for GitHub release notes.
- Add [`CONTRIBUTING.md`](CONTRIBUTING.md) with the `uv` setup, FFmpeg prerequisite, formatting/lint/type/test/build commands, test expectations, and release/versioning conventions.

## 3. Add secure publish automation
- Add [`.github/workflows/publish.yml`](.github/workflows/publish.yml) with the requested manual `testpypi`/`pypi`/`both` selector and automatic production publishing for `v*` tags.
- Gate publishing on lint, formatting, type checks, tests, package build, metadata validation, and a clean-wheel import/CLI smoke test; upload one immutable distribution artifact and publish it through OIDC to the preconfigured `testpypi` and `pypi` GitHub environments.
- Validate that a tag such as `v0.1.0` exactly matches package version `0.1.0` before production upload, assign the PyPI environment URL, use least-privilege job permissions, and pin third-party actions to current immutable releases/commit SHAs rather than the outdated moving versions in the example.
- Update [`.github/workflows/ci.yml`](.github/workflows/ci.yml) to current secure action references and include build/type validation so pull-request CI matches release expectations without duplicating publication.

## 4. Test the exact release artifacts
- Add focused tests for the corrected CLI entry point, missing-MCP guidance, and strict version behavior; preserve integration coverage against real FFmpeg.
- Run formatting, Ruff, type checking, the full pytest suite, `uv build`, distribution metadata checks, archive-content inspection (`LICENSE`, `NOTICE`, `py.typed`), and installation/import/CLI smoke tests from the built wheel in an isolated environment.
- Render-check the README as package metadata and confirm the wheel/sdist report version `0.1.0` with no unintended plugin, test, cache, or secret files.

## 5. Publish and create the feature release
- Commit the release-preparation changes and push `main`, then manually dispatch `publish.yml` to TestPyPI only and verify installation of `ffmpeg-zeo==0.1.0` from TestPyPI.
- After TestPyPI succeeds, create and push annotated tag `v0.1.0`; monitor the tag-triggered workflow through successful production PyPI publication and verify installation plus project metadata from PyPI.
- Create the GitHub `v0.1.0` feature release from the changelog notes, link the PyPI package, attach the built wheel and sdist, and report the GitHub release, PyPI project, TestPyPI project, and workflow results.