---
sow: zeocreator
n: 18
rev: d
supersedes: none
schema_rev: 17
genre: sow
project: zeocreator
created: 2026-10-10
updated: 2026-10-10
requested_by: "operator, 2026-10-10, relayed by the Architect (msg-architect-release-principle-zeocreator and msg-architect-makefile-cli-principle-zeocreator): decouple development from release; every project has a Makefile and a CLI other seats can operate; one short SOW with the repository's release plan, built on ZEOCORE-SOW-14"
cites: "ZEOCORE-SOW-14 rev f (records/zeocore-sow14-unified-release b9b45392); ZEOCREATOR-SOW-17 (local ac8acbb0)"
status: DESIGN
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 3   # (1) the Architect reviews this plan, (2) the operator adopts ZEOCORE-SOW-14 with pypi:zeocreator, (3) the first Creator release through it
next_three_acts: ["send the record ref to the Architect", "on adoption, open the release.yaml PR for pypi:zeocreator", "rewrite the installation guide to the one command; open the Makefile and CLI PR (§5)"]
done_when: "the Architect has reviewed this plan and the operator has adopted ZEOCORE-SOW-14 with pypi:zeocreator as a target, or ruled otherwise"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocreator
work_repo: zeroemployeeorg/zeocreator
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocreator
branch: records/zeocreator
last_host: matormini
last_head_sow_repo: ac8acbb0
last_head_work_repo: 9b409c9c
ledger:
  - claim: creator-in-use-is-already-a-release
    state: FINDING
    commit: zeocreator@9b409c9c
    check: "PyPI has zeocreator 0.5.3 and 0.5.4; zeonewsroom's uv.lock takes zeocreator 0.5.4 from https://pypi.org/simple (pin ==0.5.4); publish.yml verifies, builds one wheel/sdist pair, publishes by OIDC on a v*.*.* tag, and tests the uploaded version; make dist-check tests the installed wheel outside the checkout"
---

# ZEOCREATOR-SOW-18: zeocreator's release plan, on ZEOCORE-SOW-14

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 (rev b: §5, Makefile and CLI; rev c: §5 first PR built; rev d: cli_protocol 1 exit codes) · **Status:** `DESIGN`

> **Stream:** `zeocreator` · **SOW:** `ZEOCREATOR-SOW-18 rev a` · **DoD:** the plan is reviewed, and `pypi:zeocreator` is adopted as a target of the shared component.

zeocreator is a Python library with one CLI, `zeo-creator`. It isn't a service and holds no credentials. This is a plan only: it releases nothing.

## 1. The artifact
- **What ships:** one wheel and sdist pair of `zeocreator==X.Y.Z` on PyPI. It's built once from tag `vX.Y.Z` and comes with `SHA256SUMS` and a GitHub Release with notes.
- **How it's built today:** `publish.yml` runs `make verify`, builds the pair once, publishes through OIDC, and tests the uploaded version.
- **On ZEOCORE-SOW-14:** it becomes the target `pypi:zeocreator`, on the same PyPI adapter as `pypi:zeocore`, with no new component. The stages:
  - **Manifest:** a reviewed `release.yaml`, merged by the merger.
  - **Build:** CI, with no deploy authority.
  - **Promote:** the operator's standing rule for `pypi:zeocreator`.
  - **Apply:** OIDC trusted publishing, with no stored key.
- **This answers C8.** The release actor becomes the operator's standing promotion rule for the target. The remaining question is who holds the PyPI trusted-publisher configuration for `zeocreator`.

## 2. Install and upgrade: one command
- **Library consumers (zeonewsroom today):**
  - **The pin:** an exact pin in their own project, `uv add "zeocreator==X.Y.Z"`, then `uv sync --locked`. The lock records each file's sha256, and uv checks it on every install.
  - **The check:** `zeo-creator doctor --json` passes.
- **The CLI on a host:** `uv tool install "zeocreator==X.Y.Z"`, then `zeo-creator --version` and `zeo-creator doctor --json`.
- **When the shared installer from ZEOCORE-SOW-14 exists,** these two become its one documented command for `pypi:` targets:
  - it verifies the digests against the release's `SHA256SUMS` before and after installing;
  - it keeps the prior version;
  - it refuses to install into a development tree.
  Creator adds nothing of its own.

## 3. Rollback
- **Library consumers:** pin the previous version, `uv add "zeocreator==<prev>"`, then `uv sync --locked`. Or revert the lock commit.
- **The CLI:** `uv tool install "zeocreator==<prev>"`.
- **PyPI:** keeps every version and never rewrites one. A bad release is yanked, never deleted. Yanking is a promotion-class act, so it's the operator's.

## 4. Off checkout-run
- **Nothing in use runs Creator from a checkout today.** zeonewsroom installs 0.5.4 from PyPI. The repo has no deployed service.
- **What runs from worktrees is development only:**
  - my T10 checks, which install unreleased heads into a peer's scratch environment;
  - the local branches of PRs #16–#19.
- **The rule from now on:**
  - No peer consumes Creator through a git or path source, only a released version.
  - A fix a peer needs (PR #18, #19) reaches them as a release, never as a branch install.
  - T10 evidence stays labelled as development checks.
- **The release order:**
  - 0.6.0, K2's compatibility release: the zeocore range, once zeocore 0.14.0 is on PyPI.
  - The next minor for #18 and #19, once the council allows behaviour changes.
  - Both go through the shared component.
- **The docs:** `docs/getting-started/installation.md` will show only the one install command, and give the version-pinned rollback alongside it.

## 5. Makefile and CLI (operator, 2026-10-10)
**The rule:** every project has a Makefile and a CLI that other seats can operate. Shell scripts are only named transitions.

**What exists at `9b409c9c`:**
- **Makefile:** `make verify` is the gate contract (release-check, check, digest-vectors, dist-check), with `make doctor`, `make capabilities` and `make version`.
- **No shell scripts:** `scripts/` holds Python checks, run by make targets.
- **The CLI, `zeo-creator`:**
  - **Verbs:** `capabilities`, `contracts`, `contract-schema`, `doctor`, `runtime-provider` and `--version`.
  - **Help:** `--help` on each.
  - **Output:** JSON through `--json`, or JSON by design for `contract-schema`, `contracts` export and `runtime-provider`.
  - **Exits:** 0 ok, 1 doctor failed, 2 unknown contract.

**Gaps, to close in one PR (reviewed by the Architect):**
| Gap | Change |
|---|---|
| no `make install` | `make install VERSION=X.Y.Z`: installs that release as a tool (`uv tool install "zeocreator==X.Y.Z"`), then runs `zeo-creator doctor --json`. Rollback is the same target with the previous version. It moves to the shared installer once that exists |
| no `make release` | `make release-plan`: runs `make verify`, then writes and checks the `release.yaml` manifest for `pypi:zeocreator` (version, tag, wheel and sdist sha256). It never publishes: promotion stays with the operator's standing rule (repo CLAUDE.md) |
| exit codes and JSON not stated as a protocol | document one exit table (0 ok, 1 a check failed, 2 bad input) and JSON on every verb, modelled on the zeocore command. Covered by a CLI test |
| `doctor` checks `zeocore == 0.11.0` exactly | follows ADR 0003's range in 0.6.0 (already on K2's list of sites) |

**Built (rev c):** local `zeocreator@1294ce60`, branch `principal/makefile-install-cli-protocol-20261010` on main `9b409c9c`. `make verify` exit 0 (358 + 34 tests); `make doctor` ok.
- `make install VERSION=X.Y.Z`, which refuses with exit 2 when no version is given.
- The protocol section and the install section in `docs/reference/cli.md`.
- `tests/test_cli_protocol.py`: help on every command, JSON verbs, exit 2 on bad input.
- **Deliberately left out:** `make release-plan`. It waits for ZEOCORE-SOW-14's `release.yaml` shape, so no manifest format is invented here.
- **Review:** the Architect approved `1294ce60` (`ans_6dcc5a49eb0944b4`), asking for Zeocore's `cli_protocol` 1 exit family so codes mean the same in every tool.
- **Rev d, at `9d318c9f`:** adopted. Exits are 0 done, 1 internal (prints only `{"ok": false, "outcome": "internal"}`), 2 invalid, 20 refused (`doctor` failed); 10–13 don't apply. `make verify` exit 0 (360 + 34 tests). This supersedes the earlier "1 a check failed" in this section.
- **Open, the Architect's to decide:** `cli_protocol` 1's JSON-lines-only stdout. `runtime-provider`'s canonical bytes are consumed by Runtime, so that's an output-contract change, proposed as a separate PR.
- **The push** waits on the operator, as for #16–#19.

## 6. Asks
| To | Ask |
|---|---|
| Architect | review this plan |
| operator (via ZEOCORE-SOW-14) | add `pypi:zeocreator` to the PyPI adapter's targets; set its standing promotion rule; confirm who holds `zeocreator`'s PyPI trusted-publisher configuration (C8) |
| zeocore | the installer for `pypi:` targets, with sha256 checks and kept-prior rollback, so Creator documents one command |
