# Publication hook compatibility correction

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** SHIPPED

This supersedes the compatibility claim in SOW01 while retaining all prior records. Published zero-employee 0.12.0 supports a single --commit-check target. A direct two-target invocation exits 2; a direct single-target check exits 0 with one passed. Its official PyPI wheel was inspected as data and verified against SHA256 03146b27bbbaa2b9afbc438878e76886fc517592ff56a387b1249a1c49e05187. No project dependency was added.

The initial compatibility implementation v2 queried --help, but the development CLI routes that to its Typer facade without the legacy flags. That is a false-negative capability probe. Version3 queries zeo help --all; observed development output advertises --commit-check PATH [PATH ...], while the released output does not. Unknown or old help conservatively keeps all per-file checks. Batch errors never fall back or disappear. Tests reproduce the facade difference and prove path preservation, legacy error propagation, deletion refusal, missing helper refusal, and real local-push brief collision refusal.

Full make verify passed 93 tests and all configured corpus gates. A real detached-HEAD hook run selected origin/main...HEAD and checked 49 governed files in one canonical batch: 49 passed, zero failed, zero cannot-grade. The owned branch and exact HEAD were restored in a finally block. An earlier ephemeral-config range probe found zero changed records and is explicitly excluded from behavioral evidence. The v2 live run also had an empty range and did not prove batching. No check bypass was used.

The full source, corrected tests, help output and verification logs are in CORPUS-PUBLICATION-HOOK-REPAIR-v2.md. The GitHub corpus workflow remains its existing per-file released-CLI implementation; its previous run was cancelled after 15 minutes, not a demonstrated validator failure. Local completion does not establish that remote CI completed. Runtime PR99 code remains at c86fde380a47657a96427f738fc8f654953f565b; its branch later merged main at c6722f5395eca203dd490840e250d2577f350712, incorporating the app visual study without changing runtime code. Live two-host, app transport and provider acceptance remain the integration boundaries recorded in runtime SOW04.

Implementation commit: da6436b08f114ebf2cbec8b66efcea8b804ae60b

## .githooks/pre-push

````text
#!/usr/bin/env bash
# Fixed Git hook entry point; versioned implementation retains all guards.
# Created 2026-09-09. The prior body remains in Git history.
set -euo pipefail
REPO_ROOT="$(git rev-parse --show-toplevel)"
exec bash "$REPO_ROOT/tools/hooks/pre-push-batch-v3.sh" "$@"

````

## tools/hooks/pre-push-batch-v3.sh

````text
#!/usr/bin/env bash
# org-zeroemployee pre-push governance gate, batch implementation v3.
# Created 2026-09-09. Queries the full command catalogue for multi-path support and preserves legacy checks otherwise.
#
# PR CI stays fast. Changed SOW/ruling files are validated locally before push,
# where the operator can fix or deliberately bypass without burning review time.

set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

python3 tools/brief-registry/check_brief_numbers.py "$REPO_ROOT"

if command -v zeo >/dev/null 2>&1; then
  ZEO=(zeo)
elif command -v uv >/dev/null 2>&1; then
  ZEO=(uv tool run --from zero-employee zeo)
else
  echo "pre-push: neither zeo nor uv is available; cannot run governance gate." >&2
  echo "  Bypass deliberately with: git push --no-verify" >&2
  exit 1
fi

UPSTREAM="$(git rev-parse --abbrev-ref --symbolic-full-name '@{upstream}' 2>/dev/null || true)"
if [ -n "$UPSTREAM" ]; then
  RANGE="$UPSTREAM...HEAD"
elif git rev-parse --verify origin/main >/dev/null 2>&1; then
  RANGE="origin/main...HEAD"
else
  RANGE=""
fi

if [ -n "$RANGE" ]; then
  CHANGED="$(git diff --name-only --diff-filter=ACDMR "$RANGE" -- | grep -E '(^|/)(sow|ruling)/.*\.md$' || true)"
  DESTRUCTIVE="$(git diff --name-status --diff-filter=DR "$RANGE" -- | grep -E '(^|[[:space:]])([^[:space:]]+/)?(sow|ruling)/.*\.md([[:space:]]|$)' || true)"
else
  CHANGED="$(git diff --cached --name-only --diff-filter=ACDMR -- | grep -E '(^|/)(sow|ruling)/.*\.md$' || true)"
  DESTRUCTIVE="$(git diff --cached --name-status --diff-filter=DR -- | grep -E '(^|[[:space:]])([^[:space:]]+/)?(sow|ruling)/.*\.md([[:space:]]|$)' || true)"
fi

if [ -n "$DESTRUCTIVE" ]; then
  echo "PUSH BLOCKED: SOW/ruling deletes or renames are append-only governance violations." >&2
  echo "$DESTRUCTIVE" >&2
  echo "  Bypass deliberately with: git push --no-verify" >&2
  exit 1
fi

if [ -z "$CHANGED" ]; then
  echo "pre-push: no changed sow/ or ruling/ files to validate."
  exit 0
fi

echo "pre-push: validating changed sow/ruling files..."
echo "$CHANGED"

FILES=()
while IFS= read -r f; do
  [ -z "$f" ] && continue
  [ -f "$f" ] || continue
  FILES+=("$f")
done <<< "$CHANGED"

if [ "${#FILES[@]}" -gt 0 ]; then
  HELP_OUTPUT="$("${ZEO[@]}" help --all 2>/dev/null || true)"
  if [[ "$HELP_OUTPUT" == *'--commit-check PATH [PATH ...]'* ]]; then
    echo "pre-push: one canonical batch for ${#FILES[@]} governed files"
    if ! "${ZEO[@]}" --commit-check "${FILES[@]}"; then
      echo "PUSH BLOCKED: changed SOW/ruling batch failed zeo --commit-check." >&2
      exit 1
    fi
  else
    echo "pre-push: installed CLI has no advertised multi-path support; retaining per-file checks"
    FAILED=0
    for f in "${FILES[@]}"; do
      if ! "${ZEO[@]}" --commit-check "$f"; then
        echo "-- FAILED: $f --" >&2
        FAILED=1
      fi
    done
    if [ "$FAILED" -ne 0 ]; then
      echo "PUSH BLOCKED: changed SOW/ruling validation failed." >&2
      exit 1
    fi
  fi
fi

````

## tools/hooks/test_pre_push_batch.py

````text
"""Exercise the real hook entry point without publishing a Git reference."""

import json
import os
from pathlib import Path
import shutil
import subprocess


SOURCE = Path(__file__).resolve().parents[2]


def setup_repo(tmp_path):
    root = tmp_path / "repo"
    root.mkdir()

    def git(*args):
        return subprocess.run(
            ["git", "-C", str(root), *args],
            check=True,
            capture_output=True,
            text=True,
        )

    git("init", "-b", "main")
    git("config", "user.name", "Hook test")
    git("config", "user.email", "hook@example.invalid")
    for name in [".githooks/pre-push", "tools/hooks/pre-push-batch-v3.sh"]:
        dest = root / name
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(SOURCE / name, dest)
    registry = root / "tools/brief-registry/check_brief_numbers.py"
    registry.parent.mkdir(parents=True)
    registry.write_text("raise SystemExit(0)\n")
    first = root / "projects/p/sow/one/first file.md"
    first.parent.mkdir(parents=True)
    first.write_text("base\n")
    git("add", ".")
    git("commit", "-m", "Initial test tree")
    base = git("rev-parse", "HEAD").stdout.strip()
    git("update-ref", "refs/remotes/origin/main", base)

    bin_dir = tmp_path / "bin"
    bin_dir.mkdir()
    log = tmp_path / "calls.jsonl"
    fake = bin_dir / "zeo"
    fake.write_text(
        "#!/usr/bin/env python3\n"
        "import json,os,sys\n"
        "if sys.argv[1:]==['--help']:\n"
        " print('Typer commands: doctor, artifact'); sys.exit(0)\n"
        "if sys.argv[1:]==['help','--all']:\n"
        " print('--commit-check PATH' if os.environ.get('HOOK_LEGACY') else '--commit-check PATH [PATH ...]'); sys.exit(0)\n"
        "with open(os.environ['HOOK_CALL_LOG'],'a') as f: "
        "f.write(json.dumps(sys.argv[1:])+'\\n')\n"
        "raise SystemExit(int(os.environ.get('HOOK_CHECK_EXIT','0')))\n"
    )
    fake.chmod(0o755)
    env = dict(os.environ, PATH=str(bin_dir) + os.pathsep + os.environ["PATH"])
    env["HOOK_CALL_LOG"] = str(log)

    def run(code=0, legacy=False):
        return subprocess.run(
            ["bash", str(root / ".githooks/pre-push")],
            cwd=root,
            env=dict(env, HOOK_CHECK_EXIT=str(code), HOOK_LEGACY="1" if legacy else ""),
            capture_output=True,
            text=True,
            timeout=10,
        )

    return root, first, git, run, log


def test_all_paths_are_preserved_in_one_call_including_spaces(tmp_path):
    root, first, git, run, log = setup_repo(tmp_path)
    first.write_text("updated\n")
    second = root / "projects/p/ruling/second.md"
    second.parent.mkdir()
    second.write_text("new ruling\n")
    git("add", ".")
    git("commit", "-m", "Two changes")
    result = run()
    assert result.returncode == 0, result.stdout + result.stderr
    calls = [json.loads(line) for line in log.read_text().splitlines()]
    assert calls == [["--commit-check", str(second.relative_to(root)), str(first.relative_to(root))]]


def test_batch_failure_blocks_the_push(tmp_path):
    _, first, git, run, log = setup_repo(tmp_path)
    first.write_text("invalid change\n")
    git("add", ".")
    git("commit", "-m", "Changed record")
    result = run(2)
    assert result.returncode == 1
    assert "PUSH BLOCKED" in result.stderr
    assert len(log.read_text().splitlines()) == 1


def test_deleting_governed_history_still_refuses_before_validation(tmp_path):
    _, first, git, run, log = setup_repo(tmp_path)
    first.unlink()
    git("add", ".")
    git("commit", "-m", "Attempted deletion")
    result = run()
    assert result.returncode == 1
    assert "append-only governance violations" in result.stderr
    assert not log.exists()


def test_legacy_cli_still_checks_every_path_and_propagates_failures(tmp_path):
    root, first, git, run, log = setup_repo(tmp_path)
    first.write_text("updated\n")
    second = root / "projects/p/sow/one/second.md"
    second.write_text("new\n")
    git("add", ".")
    git("commit", "-m", "Legacy compatibility")
    result = run(2, legacy=True)
    assert result.returncode == 1
    calls = [json.loads(line) for line in log.read_text().splitlines()]
    assert calls == [["--commit-check", str(first.relative_to(root))], ["--commit-check", str(second.relative_to(root))]]

````

## tools/brief-registry/install_hooks.py

````text
#!/usr/bin/env python3
"""Activate and verify this corpus's tracked Git hooks without copying them."""

from __future__ import annotations

import subprocess
import sys
from pathlib import Path

from check_brief_numbers import findings


def git(root: Path, *args: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        ["git", "-C", str(root), *args],
        check=False,
        text=True,
        capture_output=True,
    )


def activate(root: Path) -> tuple[bool, str]:
    root = root.resolve()
    top = git(root, "rev-parse", "--show-toplevel")
    if top.returncode != 0 or Path(top.stdout.strip()).resolve() != root:
        return False, "target is not the exact repository root"
    hook = root / ".githooks" / "pre-push"
    if not hook.is_file():
        return False, "tracked .githooks/pre-push is absent"
    if not (root / "tools/hooks/pre-push-batch-v3.sh").is_file():
        return False, "tracked tools/hooks/pre-push-batch-v3.sh is absent"
    if errors := findings(root):
        return False, "brief-number gate is red: " + "; ".join(errors)
    configured = git(root, "config", "core.hooksPath", ".githooks")
    if configured.returncode != 0:
        return False, "git refused core.hooksPath activation"
    observed = git(root, "config", "--get", "core.hooksPath")
    if observed.returncode != 0 or observed.stdout.strip() != ".githooks":
        return False, "core.hooksPath did not round-trip as .githooks"
    return True, "core.hooksPath=.githooks"


def main(argv: list[str] | None = None) -> int:
    args = list(sys.argv[1:] if argv is None else argv)
    root = Path(args[0] if args else ".")
    ok, message = activate(root)
    stream = sys.stdout if ok else sys.stderr
    print(f"BRIEF-HOOK-INSTALL: {'PASS' if ok else 'REFUSED'} ({message})", file=stream)
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())

````

## tools/brief-registry/test_check_brief_numbers.py

````text
import os
import shutil
import subprocess
from pathlib import Path

from check_brief_numbers import findings
from install_hooks import activate


def write(path: Path, text: str = "x") -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def test_unregistered_duplicate_refuses(tmp_path: Path) -> None:
    write(tmp_path / "projects/p/briefs/1-one.md")
    write(tmp_path / "projects/p/briefs/01-two.md")
    assert "UNRESOLVED brief-number collision p/1" in findings(tmp_path)[0]


def test_exact_registered_collision_passes(tmp_path: Path) -> None:
    one = "projects/p/briefs/1-one.md"
    two = "projects/p/briefs/01-two.md"
    disposition = "projects/p/briefs/2-disposition.md"
    write(tmp_path / one)
    write(tmp_path / two)
    write(tmp_path / disposition)
    write(
        tmp_path / "tools/brief-registry/known-collisions.json",
        '{"reconciled_collisions":{"p/1":{"paths":["'
        + one
        + '","'
        + two
        + '"],"disposition":"'
        + disposition
        + '"}}}',
    )
    assert findings(tmp_path) == []


def test_third_claimant_reopens_reconciled_collision(tmp_path: Path) -> None:
    test_exact_registered_collision_passes(tmp_path)
    write(tmp_path / "projects/p/briefs/001-three.md")
    assert "CHANGED reconciled collision p/1" in findings(tmp_path)[0]


def test_stale_registry_refuses(tmp_path: Path) -> None:
    write(tmp_path / "projects/p/briefs/1-one.md")
    write(
        tmp_path / "tools/brief-registry/known-collisions.json",
        '{"reconciled_collisions":{"p/1":{"paths":[],"disposition":"missing.md"}}}',
    )
    assert "STALE collision registry entry p/1" in findings(tmp_path)[0]


def run(*args: str, cwd: Path, check: bool = True) -> subprocess.CompletedProcess[str]:
    return subprocess.run(args, cwd=cwd, check=check, text=True, capture_output=True)


def test_installed_real_pre_push_hook_refuses_collision(tmp_path: Path) -> None:
    source_root = Path(__file__).resolve().parents[2]
    repo = tmp_path / "repo"
    remote = tmp_path / "remote.git"
    repo.mkdir()
    run("git", "init", "--bare", str(remote), cwd=tmp_path)
    run("git", "init", "-b", "main", cwd=repo)
    run("git", "config", "user.name", "Test", cwd=repo)
    run("git", "config", "user.email", "test@example.invalid", cwd=repo)
    run("git", "remote", "add", "origin", str(remote), cwd=repo)

    (repo / ".githooks").mkdir()
    shutil.copy2(source_root / ".githooks/pre-push", repo / ".githooks/pre-push")
    os.chmod(repo / ".githooks/pre-push", 0o755)
    (repo / "tools/hooks").mkdir(parents=True)
    shutil.copy2(source_root / "tools/hooks/pre-push-batch-v3.sh", repo / "tools/hooks/pre-push-batch-v3.sh")
    (repo / "tools/brief-registry").mkdir(parents=True)
    for name in ("check_brief_numbers.py", "install_hooks.py"):
        shutil.copy2(source_root / f"tools/brief-registry/{name}", repo / f"tools/brief-registry/{name}")
    write(repo / "tools/brief-registry/known-collisions.json", '{"reconciled_collisions":{}}')
    write(repo / "README.md")

    ok, message = activate(repo)
    assert ok, message
    assert run("git", "config", "--get", "core.hooksPath", cwd=repo).stdout.strip() == ".githooks"

    run("git", "add", ".", cwd=repo)
    run("git", "commit", "-m", "baseline", cwd=repo)
    run("git", "push", "-u", "origin", "main", cwd=repo)
    remote_before = run("git", "rev-parse", "refs/heads/main", cwd=remote).stdout.strip()

    write(repo / "projects/p/briefs/1-one.md")
    write(repo / "projects/p/briefs/01-two.md")
    run("git", "add", ".", cwd=repo)
    run("git", "commit", "-m", "known bad collision", cwd=repo)
    pushed = run("git", "push", "origin", "main", cwd=repo, check=False)
    assert pushed.returncode != 0
    assert "UNRESOLVED brief-number collision p/1" in pushed.stderr
    assert run("git", "rev-parse", "refs/heads/main", cwd=remote).stdout.strip() == remote_before


def test_hook_activation_refuses_missing_versioned_implementation(tmp_path: Path) -> None:
    run("git", "init", "-b", "main", cwd=tmp_path)
    write(tmp_path / ".githooks/pre-push", "#!/bin/sh\n")
    ok, message = activate(tmp_path)
    assert not ok
    assert "pre-push-batch-v3.sh is absent" in message

````

## Makefile

````text
SHELL := /bin/bash
PYTHON ?= python3
ZEO ?= zeo

.PHONY: verify verify-environment format-check lint typecheck syntax-check test verify-identity verify-doctrine verify-changed

verify: verify-environment format-check lint typecheck syntax-check test verify-identity verify-doctrine verify-changed
	@echo "make verify GREEN: every configured corpus gate passed"

verify-environment:
	@command -v "$(PYTHON)" >/dev/null || { echo "python3 is required" >&2; exit 1; }
	@command -v "$(ZEO)" >/dev/null || { echo "zeo is required" >&2; exit 1; }
	@"$(PYTHON)" -c 'import pytest' || { echo "pytest is required for the existing collected test suite" >&2; exit 1; }

format-check:
	@echo "FORMAT: NOT CONFIGURED — this stdlib corpus has no formatter configuration"

lint:
	@echo "LINT: NOT CONFIGURED — this stdlib corpus has no linter configuration"

typecheck:
	@echo "TYPECHECK: NOT CONFIGURED — this stdlib corpus has no typechecker configuration"

syntax-check:
	@"$(PYTHON)" -m compileall -q tools

test:
	@"$(PYTHON)" -m pytest -q \
		tools/brief-registry/test_check_brief_numbers.py \
		tools/corpus-verify/test_check_doctrine.py \
		tools/seat-registry/test_presence.py \
		tools/seat-registry/test_resolve_membership.py \
		tools/seat-watchdog/test_watchdog.py \
		tools/seat-watchdog/test_rotation.py \
		tools/hooks/test_pre_push_batch.py
	@"$(PYTHON)" tools/message-envelope/lint_envelope.py --self-test
	@"$(PYTHON)" tools/stream-instruments/zeo-mirror-sync.py --selftest

verify-identity:
	@"$(PYTHON)" tools/brief-registry/check_brief_numbers.py .
	@"$(ZEO)" --commit-check-corpus

verify-doctrine:
	@"$(PYTHON)" tools/corpus-verify/check_doctrine.py .

verify-changed:
	@"$(ZEO)" doctor --changed

````

## /tmp/zeo-current-all-help-20260909.log

````text
zeo (zero-employee) - portable SOW governance tooling

Orientation (preferred entry points)
  zeo                        Human orientation dashboard
  zeo orient [--json]        Same briefing; --json for agents
  zeo new                    Start intake / SOW / project
  zeo work [stream]          Continue governed work
  zeo next [--json]          Highest-priority next action
  zeo help                   Progressive help (this file: zeo help --all)
  zeo triage | zeo board     Operator views (legacy: --triage / --board)

USAGE
  zeo <file-or-dir>          Lint a SOW / ruling / boot doc (grades it against canonical).
  zeo --board [path]         Write local STATE.md (gitignored). Path optional (auto-found).
  zeo --triage [path]        The operator worklist: who needs a ruling, a successor, unsticking.
  zeo --promote <stream-dir>  Plan the canonical renames (dry-run, writes nothing).
  zeo --resync-check <upstream> [target]
                                  Report CURRENT / STALE / SKIP per inherited file.
  zeo --resync-apply <upstream> [target]
                                  RE-DERIVE inherited files (UPSTREAM-SHA + transforms).
                                  Skips locally authored files. Never commits or pushes.
  zeo hooks install [path]   Write thin tools/hooks stubs + Git pre-commit/commit-msg hooks;
                                  gitignore STATE.md / stream-index.md (local views).
  zeo hooks pre-commit       Run the pre-commit gate (called by the thin stub).
  zeo hooks commit-msg <path> Validate current commit message trailers.
  zeo hooks session-start    SessionStart orientation + local board refresh.
  zeo hooks stop             Stop hook: session-cost log + uncommitted advisory.
  zeo hooks pretooluse-git   PreToolUse advisory before git commit/push.
  zeo init [path] [--cursor|--codex|--gemini|--claude|--agents|--all]
                                  Scaffold a corpus: claude-md/CLAUDE.md marker + root
                                  CLAUDE.md (@import). Tool bridges are opt-in.
  zeo scaffold <project> <stream> [n] [title] [--cursor|--codex|--gemini|--claude|--agents|--all]
                                  Create projects/<project>/CLAUDE.md + Rev-17 SOW under
                                  sow/<stream>/ (wrapper around `zeo sow new`). Bridges opt-in.
  zeo sow new <project> <stream> --title "..." [options]
                                  Create a valid Rev-17 SOW without writing YAML.
                                  Options: --status --done-when --restaufwand --body-from
                                  --spec -|--json|--edit|--interactive
  zeo sow set|add|remove FILE KEY VALUE
                                  Mutate one frontmatter field (or list membership) safely.
  zeo sow draft <project> <stream> --title "..." [--peer human|agent] [--prompt FILE]
                                  Ollama body draft loop; ZEO owns frontmatter.
  zeo sow from-intake FILE [project] [stream]
                                  Lower-level alias for `zeo intake promote`.
  zeo intake [new|open|edit|doctor|context|mission|propose|promote] ...
                                  Frictionless intent capture → grounded SOW promotion.
                                  `zeo intake "title"` creates OPEN intake without YAML.
  zeo doctor PATH | zeo doctor --changed
                                  Actionable readiness check for one SOW (or git-changed files).
  zeo bridges [path] --cursor|--codex|--gemini|--claude|--agents|--all
                                  Install/refresh selected IDE/agent bridges only.
                                  Distinct from --resync-* (doctrine SHA sync).
  zeo equip <repo> [--force|--diff]
                                  Install .claude/ (settings, trunk-guard hook, agents)
                                  + CLAUDE.md into a work repo. Never clobbers by default.
  zeo cold-start <repo-path> [--sows-root PATH] [--project NAME] [--compat-existing-noop]
                                  RULING-278 s3 full ten-item Ist-Aufnahme. Target-owned
                                  commands require approved external containment; otherwise
                                  they record CANNOT-COMPLETE without execution.
                                  Empty chain writes SOW-01; a partial tail appends one
                                  digest-bound superseding revision; a full tail is a no-op.
  zeo seat [init|use NAME]
                                  Named GitHub-identity switching (docs/seats.md).
  zeo execution validate PATH | zeo execution import PATH [--out PATH]
                                  Validate or canonicalize a JSON execution receipt.
  zeo dispatch acquire|check-remote|cleanup
                                  Exclusive ownership for unattended mutation (library).
  zeo relay register|resolve|send|receive|ack|status|start
                                  Seat-instance registry and runtime message ledger.
  zeo workspace create|list|retire
                                  Git worktree per seat instance.
  zeo mcp-server
                                  Stdio MCP server for structured ZEO tools.
  zeo test-runtime codex --scenario NAME
                                  Codex compatibility canary (fake runtime in CI).
  zeo doctor --codex
                                  Codex capability and relay-registry diagnostics.
  zeo --inbox <stream> [path]
                                  Show ONE stream's open questions + rulings that answered it.
                                  Path optional - run it from anywhere: zeo --inbox example-stream
  zeo --commit-check-corpus [path]
                                  doctrine(1): a corpus-level pass, once per commit, that
                                  catches a same-tree ruling-number collision --commit-check's
                                  per-file gate cannot see. Does NOT catch the cross-seat race
                                  at either individual commit - the bound is in its own --help
                                  text and in the code, not just this ruling.
  zeo --ruling-index [path]  doctrine(2)/s4: regenerate ruling-index.md WHOLE -
                                  every ruling integer's current owner, plus a TOMBSTONE row
                                  for any integer a `minted_as:` field renumbered away from.
                                  Navigation, not evidence (same caveat as stream-index.md).
  zeo --mint ruling [path]   doctrine(3): the next free ORG-SCOPE ruling integer,
                                  read live off disk. NOT reserved - a concurrent peer can
                                  claim the same one; the race limitation prints on every call.
  zeo --mint sow <stream> [path]
                                  The next SOW n: for one stream (same read locate_stream
                                  already does). Same race limitation, printed every call.
  zeo mint ruling|sow …      Canonical subcommand form of --mint (legacy flags kept).
  zeo index streams|rulings  Canonical form of --stream-index / --ruling-index.
  zeo --stream-index [path]  Write local stream-index.md (gitignored) - stream id → path
                                  (doctrine). Regenerated WHOLE on every run.
  zeo --digest [since] [path]
                                  What happened in a session, read-only, pasteable - folds
                                  in tools/hooks/zeo-digest.sh, same bounding logic (one
                                  author's commits since the last commit by someone else,
                                  or an explicit --since window like 4h/1d).

OPTIONS
  --board            Regenerate local STATE.md (gitignored) from every SOW's frontmatter.
  --stream-index     Regenerate local stream-index.md (gitignored; doctrine) - id-to-path map
                     that `binds:` and requested_by's <stream>#<n> form resolve through.
  --inbox <stream>   A stream's own view: what it's waiting on, what was ruled for it,
                     AND what proactively binds it via `binds:` whether it asked or not.
  --triage           The operator worklist: whom do I help today (six buckets).
  --priority [path]  RULING-279: Nutzwertanalyse ranking of every OPEN/PAUSED/BLOCKED
                     stream (Dringlichkeit/Impact/Restaufwand/Risiko, tokens only,
                     never currency) - top-N funded + next-M near-miss with their
                     Nutzwert delta (s3 opportunity cost, stated not implied). A
                     SEPARATE verb from --triage by design (s5) - does not change
                     --triage's own sort order.
  --top <N>          Funded-stream count for --priority (default 3).
  --near-miss <M>    Near-miss stream count for --priority (default 3).
  --commit-check PATH [PATH ...]
                     At the commit path, lint one or more paths from one canonical corpus
                     in one indexed pass; a ghost requested_by is an ERROR, not a WARN.
  --commit-check-corpus [path]
                     doctrine(1): ruling-number collisions, corpus-wide, once per
                     commit - beside --commit-check's per-file pass, not folded into it.
  --ruling-index [path]
                     doctrine(2)/s4: regenerate ruling-index.md whole (owner + any
                     tombstone rows from a `minted_as:` renumber). Navigation, not evidence.
  --mint ruling|sow <stream> [path]
                     Next free integer. Pass --words "four to five words" to
                     RESERVE a canonical stub on disk (exclusive create).
  --words "..."      Slug words for --mint reservation (kebab-normalized).
  --digest [since] [path]
                     example-stream-CHARTER-03 item 4: what happened in a session - commits, rulings
                     and SOWs filed, self-corrections, what's owed, uncosigned org-scope
                     rulings, tree state, session cost. Ports zeo-digest.sh's sections and
                     its author-boundary bounding logic unchanged.
  --quiet            Suppress the per-file SKIP diagnosis blocks (genre-unknown,
                     preschema-block) on a lint run; the named-cause summary counts
                     still print (doctrine item 2).
  --migrate <file>   Generate schema-16 frontmatter for a PRE-SCHEMA file (Class-A only).
                     The body is never regenerated; the gate is the only exit.
  --model <tag>      Claimant model for --migrate (default: gemma4:latest).
  --migrate-check <file>
                     Grade a file as if it must be a conformant SOW (the gate).
  --promote <dir>    DRY-RUN the rename plan for one stream dir: n in git birth order,
                     predecessor, corpus. Writes NOTHING; refuses on any collision.
  --resync-check <upstream> [target]
                     Is an inherited doctrine corpus current? Compares each file's
                     recorded UPSTREAM-SHA against the upstream file now.
  --resync-apply <upstream> [target]
                     Re-derive inherited doctrine from upstream (writes files; no commit).
  hooks install [path]
                     Install thin hook stubs + Git pre-commit/commit-msg hooks; gitignore boards.
  hooks pre-commit|commit-msg|session-start|stop|pretooluse-git
                     Hook runners (logic lives in the package; stubs just exec these).
  init [path] [--cursor|--codex|--gemini|--claude|--agents|--all]
                     Scaffold corpus marker + CLAUDE.md entrypoint; bridges opt-in.
  scaffold <project> <stream> [n] [title] [--cursor|--codex|--gemini|--claude|--agents|--all]
                     Scaffold a project workstream SOW (Rev 17); bridges opt-in.
  bridges [path] --cursor|--codex|--gemini|--claude|--agents|--all
                     Install selected IDE/agent bridges (not doctrine --resync-*).
  equip <repo> [--force|--diff]
                     Install .claude/ + CLAUDE.md ALWAYS-tier files. Never clobbers by default.
  --kosten [stream]   Corpus artifact token ESTIMATE + DERIVED USD (fixed tax, SOWs,
                     rulings, waste). Session tokens are NOT here — use --session-cost.
  --repo-cost [path] Ahead-of-work: estimate tokens in a repo/tree and DERIVE USD at
                     --model rates (input-only). Default path: cwd.
  --session-cost     After a run: usage from --transcript or --cost-log × dated rates.
  --transcript <p>   Claude Code JSONL transcript for --session-cost.
  --cost-log <p>     session-costs.jsonl for --session-cost (default under corpus).
  --append-cost-log <p>
                     Append one JSONL session-cost record (for Stop hooks).
  --count-via local|anthropic
                     Token estimator for --kosten/--repo-cost (default local=tiktoken
                     proxy). anthropic uses the free count_tokens endpoint (API key).
  --calibrate        With local estimator: sample fixed-tax files via Anthropic and
                     scale the walk by the ratio (needs an Anthropic API credential).
  --api-key-env <VARNAME>
                     Env var name to read the Anthropic API key from for
                     --count-via anthropic / --calibrate (default ANTHROPIC_API_KEY).
                     RULING-279 s4/s5: a narrow escape hatch for a credential under a
                     non-default variable name — NOT full ant-CLI-equivalent
                     credential-chain resolution, which is out of scope.
  --json             Machine-readable JSON for --repo-cost / --session-cost / --kosten.
  --model <id>       Rate-table model for cost verbs (default from model_rates.toml);
                     also the claimant model tag for --migrate.
  --claude-md <p>    Override the canonical CLAUDE.md path (default: auto-discovered).
  --skill <p>        Grade a specific skill/boot doc for currency.

The sows repo is auto-discovered by walking up to a claude-md/CLAUDE.md marker,
so --board and --inbox need NO path when you're in or near the repo.

Legacy aliases remain supported (--board, --triage, --stream-index, --ruling-index, --digest, --mint).

````

## /tmp/zeo-published-all-help-20260909.log

````text
zeo (zero-employee) - portable SOW governance tooling

Orientation (preferred entry points)
  zeo                        Human orientation dashboard
  zeo orient [--json]        Same briefing; --json for agents
  zeo new                    Start intake / SOW / project
  zeo work [stream]          Continue governed work
  zeo next [--json]          Highest-priority next action
  zeo help                   Progressive help (this file: zeo help --all)
  zeo triage | zeo board     Operator views (legacy: --triage / --board)

USAGE
  zeo <file-or-dir>          Lint a SOW / ruling / boot doc (grades it against canonical).
  zeo --board [path]         Write local STATE.md (gitignored). Path optional (auto-found).
  zeo --triage [path]        The operator worklist: who needs a ruling, a successor, unsticking.
  zeo --promote <stream-dir>  Plan the canonical renames (dry-run, writes nothing).
  zeo --resync-check <upstream> [target]
                                  Report CURRENT / STALE / SKIP per inherited file.
  zeo --resync-apply <upstream> [target]
                                  RE-DERIVE inherited files (UPSTREAM-SHA + transforms).
                                  Skips locally authored files. Never commits or pushes.
  zeo hooks install [path]   Write thin tools/hooks stubs + Git pre-commit/commit-msg hooks;
                                  gitignore STATE.md / stream-index.md (local views).
  zeo hooks pre-commit       Run the pre-commit gate (called by the thin stub).
  zeo hooks commit-msg <path> Validate current commit message trailers.
  zeo hooks session-start    SessionStart orientation + local board refresh.
  zeo hooks stop             Stop hook: session-cost log + uncommitted advisory.
  zeo hooks pretooluse-git   PreToolUse advisory before git commit/push.
  zeo init [path] [--cursor|--codex|--gemini|--claude|--agents|--all]
                                  Scaffold a corpus: claude-md/CLAUDE.md marker + root
                                  CLAUDE.md (@import). Tool bridges are opt-in.
  zeo scaffold <project> <stream> [n] [title] [--cursor|--codex|--gemini|--claude|--agents|--all]
                                  Create projects/<project>/CLAUDE.md + Rev-17 SOW under
                                  sow/<stream>/ (wrapper around `zeo sow new`). Bridges opt-in.
  zeo sow new <project> <stream> --title "..." [options]
                                  Create a valid Rev-17 SOW without writing YAML.
                                  Options: --status --done-when --restaufwand --body-from
                                  --spec -|--json|--edit|--interactive
  zeo sow set|add|remove FILE KEY VALUE
                                  Mutate one frontmatter field (or list membership) safely.
  zeo sow draft <project> <stream> --title "..." [--peer human|agent] [--prompt FILE]
                                  Ollama body draft loop; ZEO owns frontmatter.
  zeo sow from-intake FILE [project] [stream]
                                  Lower-level alias for `zeo intake promote`.
  zeo intake [new|open|edit|doctor|context|mission|propose|promote] ...
                                  Frictionless intent capture → grounded SOW promotion.
                                  `zeo intake "title"` creates OPEN intake without YAML.
  zeo doctor PATH | zeo doctor --changed
                                  Actionable readiness check for one SOW (or git-changed files).
  zeo bridges [path] --cursor|--codex|--gemini|--claude|--agents|--all
                                  Install/refresh selected IDE/agent bridges only.
                                  Distinct from --resync-* (doctrine SHA sync).
  zeo equip <repo> [--force|--diff]
                                  Install .claude/ (settings, trunk-guard hook, agents)
                                  + CLAUDE.md into a work repo. Never clobbers by default.
  zeo cold-start <repo-path> [--sows-root PATH] [--project NAME]
                                  RULING-278 s3 Ist-Aufnahme, PARTIAL: checklist items
                                  1/3/8/9/10 only (items 2,4-7 need the stack detector,
                                  not yet shipped -- deferred and named in the output).
                                  Read-only against the target repo; writes ONE SOW,
                                  status: FINDING, into the SOWS repo, never the work repo.
  zeo seat [init|use NAME]
                                  Named GitHub-identity switching (docs/seats.md).
  zeo execution validate PATH | zeo execution import PATH [--out PATH]
                                  Validate or canonicalize a JSON execution receipt.
  zeo dispatch acquire|check-remote|cleanup
                                  Exclusive ownership for unattended mutation (library).
  zeo relay register|resolve|send|receive|ack|status|start
                                  Seat-instance registry and runtime message ledger.
  zeo workspace create|list|retire
                                  Git worktree per seat instance.
  zeo mcp-server
                                  Stdio MCP server for structured ZEO tools.
  zeo test-runtime codex --scenario NAME
                                  Codex compatibility canary (fake runtime in CI).
  zeo doctor --codex
                                  Codex capability and relay-registry diagnostics.
  zeo --inbox <stream> [path]
                                  Show ONE stream's open questions + rulings that answered it.
                                  Path optional - run it from anywhere: zeo --inbox example-stream
  zeo --commit-check-corpus [path]
                                  doctrine(1): a corpus-level pass, once per commit, that
                                  catches a same-tree ruling-number collision --commit-check's
                                  per-file gate cannot see. Does NOT catch the cross-seat race
                                  at either individual commit - the bound is in its own --help
                                  text and in the code, not just this ruling.
  zeo --ruling-index [path]  doctrine(2)/s4: regenerate ruling-index.md WHOLE -
                                  every ruling integer's current owner, plus a TOMBSTONE row
                                  for any integer a `minted_as:` field renumbered away from.
                                  Navigation, not evidence (same caveat as stream-index.md).
  zeo --mint ruling [path]   doctrine(3): the next free ORG-SCOPE ruling integer,
                                  read live off disk. NOT reserved - a concurrent peer can
                                  claim the same one; the race limitation prints on every call.
  zeo --mint sow <stream> [path]
                                  The next SOW n: for one stream (same read locate_stream
                                  already does). Same race limitation, printed every call.
  zeo mint ruling|sow …      Canonical subcommand form of --mint (legacy flags kept).
  zeo index streams|rulings  Canonical form of --stream-index / --ruling-index.
  zeo --stream-index [path]  Write local stream-index.md (gitignored) - stream id → path
                                  (doctrine). Regenerated WHOLE on every run.
  zeo --digest [since] [path]
                                  What happened in a session, read-only, pasteable - folds
                                  in tools/hooks/zeo-digest.sh, same bounding logic (one
                                  author's commits since the last commit by someone else,
                                  or an explicit --since window like 4h/1d).

OPTIONS
  --board            Regenerate local STATE.md (gitignored) from every SOW's frontmatter.
  --stream-index     Regenerate local stream-index.md (gitignored; doctrine) - id-to-path map
                     that `binds:` and requested_by's <stream>#<n> form resolve through.
  --inbox <stream>   A stream's own view: what it's waiting on, what was ruled for it,
                     AND what proactively binds it via `binds:` whether it asked or not.
  --triage           The operator worklist: whom do I help today (six buckets).
  --priority [path]  RULING-279: Nutzwertanalyse ranking of every OPEN/PAUSED/BLOCKED
                     stream (Dringlichkeit/Impact/Restaufwand/Risiko, tokens only,
                     never currency) - top-N funded + next-M near-miss with their
                     Nutzwert delta (s3 opportunity cost, stated not implied). A
                     SEPARATE verb from --triage by design (s5) - does not change
                     --triage's own sort order.
  --top <N>          Funded-stream count for --priority (default 3).
  --near-miss <M>    Near-miss stream count for --priority (default 3).
  --commit-check     At the commit path: a ghost requested_by is an ERROR, not a WARN
                     (doctrine - gate the future; landed ghosts stay WARN).
  --commit-check-corpus [path]
                     doctrine(1): ruling-number collisions, corpus-wide, once per
                     commit - beside --commit-check's per-file pass, not folded into it.
  --ruling-index [path]
                     doctrine(2)/s4: regenerate ruling-index.md whole (owner + any
                     tombstone rows from a `minted_as:` renumber). Navigation, not evidence.
  --mint ruling|sow <stream> [path]
                     Next free integer. Pass --words "four to five words" to
                     RESERVE a canonical stub on disk (exclusive create).
  --words "..."      Slug words for --mint reservation (kebab-normalized).
  --digest [since] [path]
                     example-stream-CHARTER-03 item 4: what happened in a session - commits, rulings
                     and SOWs filed, self-corrections, what's owed, uncosigned org-scope
                     rulings, tree state, session cost. Ports zeo-digest.sh's sections and
                     its author-boundary bounding logic unchanged.
  --quiet            Suppress the per-file SKIP diagnosis blocks (genre-unknown,
                     preschema-block) on a lint run; the named-cause summary counts
                     still print (doctrine item 2).
  --migrate <file>   Generate schema-16 frontmatter for a PRE-SCHEMA file (Class-A only).
                     The body is never regenerated; the gate is the only exit.
  --model <tag>      Claimant model for --migrate (default: gemma4:latest).
  --migrate-check <file>
                     Grade a file as if it must be a conformant SOW (the gate).
  --promote <dir>    DRY-RUN the rename plan for one stream dir: n in git birth order,
                     predecessor, corpus. Writes NOTHING; refuses on any collision.
  --resync-check <upstream> [target]
                     Is an inherited doctrine corpus current? Compares each file's
                     recorded UPSTREAM-SHA against the upstream file now.
  --resync-apply <upstream> [target]
                     Re-derive inherited doctrine from upstream (writes files; no commit).
  hooks install [path]
                     Install thin hook stubs + Git pre-commit/commit-msg hooks; gitignore boards.
  hooks pre-commit|commit-msg|session-start|stop|pretooluse-git
                     Hook runners (logic lives in the package; stubs just exec these).
  init [path] [--cursor|--codex|--gemini|--claude|--agents|--all]
                     Scaffold corpus marker + CLAUDE.md entrypoint; bridges opt-in.
  scaffold <project> <stream> [n] [title] [--cursor|--codex|--gemini|--claude|--agents|--all]
                     Scaffold a project workstream SOW (Rev 17); bridges opt-in.
  bridges [path] --cursor|--codex|--gemini|--claude|--agents|--all
                     Install selected IDE/agent bridges (not doctrine --resync-*).
  equip <repo> [--force|--diff]
                     Install .claude/ + CLAUDE.md ALWAYS-tier files. Never clobbers by default.
  --kosten [stream]   Corpus artifact token ESTIMATE + DERIVED USD (fixed tax, SOWs,
                     rulings, waste). Session tokens are NOT here — use --session-cost.
  --repo-cost [path] Ahead-of-work: estimate tokens in a repo/tree and DERIVE USD at
                     --model rates (input-only). Default path: cwd.
  --session-cost     After a run: usage from --transcript or --cost-log × dated rates.
  --transcript <p>   Claude Code JSONL transcript for --session-cost.
  --cost-log <p>     session-costs.jsonl for --session-cost (default under corpus).
  --append-cost-log <p>
                     Append one JSONL session-cost record (for Stop hooks).
  --count-via local|anthropic
                     Token estimator for --kosten/--repo-cost (default local=tiktoken
                     proxy). anthropic uses the free count_tokens endpoint (API key).
  --calibrate        With local estimator: sample fixed-tax files via Anthropic and
                     scale the walk by the ratio (needs an Anthropic API credential).
  --api-key-env <VARNAME>
                     Env var name to read the Anthropic API key from for
                     --count-via anthropic / --calibrate (default ANTHROPIC_API_KEY).
                     RULING-279 s4/s5: a narrow escape hatch for a credential under a
                     non-default variable name — NOT full ant-CLI-equivalent
                     credential-chain resolution, which is out of scope.
  --json             Machine-readable JSON for --repo-cost / --session-cost / --kosten.
  --model <id>       Rate-table model for cost verbs (default from model_rates.toml);
                     also the claimant model tag for --migrate.
  --claude-md <p>    Override the canonical CLAUDE.md path (default: auto-discovered).
  --skill <p>        Grade a specific skill/boot doc for currency.

The sows repo is auto-discovered by walking up to a claude-md/CLAUDE.md marker,
so --board and --inbox need NO path when you're in or near the repo.

Legacy aliases remain supported (--board, --triage, --stream-index, --ruling-index, --digest, --mint).

````

## /tmp/zeo-published-cli-batch-probe-20260909.log

````text
Installed 21 packages in 19ms
zeo: pass a file/dir to lint, or run `zeo` for orientation / `zeo help` for commands.

````

## /tmp/zeo-published-single-check-20260909.log

````text
=== zeo 0.12.0 · canonical Rev 17 ===

GOVERNANCE (graded first — the currency-enforcer):
    ✓ design-authoring-SKILL.md current at Rev 17
    ✓ learnings-authoring-SKILL.md current at Rev 17
    ✓ message-envelope-SKILL.md current at Rev 17
    ✓ ruling-authoring-SKILL.md current at Rev 17
    ✓ sow-authoring-SKILL.md current at Rev 17
    ✓ stream-instruments-SKILL.md current at Rev 17
    ✓ BOOT-MASTER.md current at Rev 17
    ⚠ [skill-rev-missing] skill has no 'Teaches CLAUDE.md Rev N' header - cannot determine its era
    ✓ BOOT-SPARRING.md current at Rev 17
    ⚠ [skill-rev-missing] skill has no 'Teaches CLAUDE.md Rev N' header - cannot determine its era
    ⚠ [skill-rev-missing] skill has no 'Teaches CLAUDE.md Rev N' header - cannot determine its era

1 passed · 0 failed · 0 cannot-grade

````

## /tmp/zeo-org-hook-v3-gate-20260909.log

````text
FORMAT: NOT CONFIGURED — this stdlib corpus has no formatter configuration
LINT: NOT CONFIGURED — this stdlib corpus has no linter configuration
TYPECHECK: NOT CONFIGURED — this stdlib corpus has no typechecker configuration
........................................................................ [ 77%]
.....................                                                    [100%]
93 passed in 2.35s
PASS generated-template
PASS truncated-echo
PASS bad-type
PASS abbrev-sha
PASS commentary-created-at
PASS binding-in-from
PASS supersedes-on-evidence
REFUSED: no-flag-SOW-1.md: no opt-in: zeo_mirror='' (must be literal 'true') — default is stays org/-only
REFUSED: RULING-999-should-never-mirror.md: HARD-BLOCK: genre='ruling' is never eligible for .zeo/ (RULING-321 §2(c)), regardless of any flag
MIRRORED: /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpxbkmeih0/good-SOW-1.md -> /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpxbkmeih0/work-repo/.zeo/work-repo/sow/some-stream/good-SOW-1.md  (opted in: zeo_mirror: true, genre not in the never-eligible set)
SELFTEST PASSED: 8/8 cases — opt-in default-deny holds, ruling/charter/intake hard-block holds, walk-up composes
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
COMMIT-CHECK-CORPUS: 0 ruling-number collisions across 374 ruling file(s), 0 SOW n-collisions across 2896 SOW file(s)
doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent
doctor: no changed SOW/ruling markdown
make verify GREEN: every configured corpus gate passed

````

## /tmp/zeo-org-hook-v3-pr-range-20260909.log

````text
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
pre-push: validating changed sow/ruling files...
projects/zero-employee/sow/continuous-capacity-operations/continuous-capacity-operations-SOW-01-operating-loop-charter.md
projects/zero-employee/sow/continuous-capacity-operations/continuous-capacity-operations-SOW-02-runtime-implementation-and-operating-boundaries.md
projects/zero-employee/sow/continuous-capacity-operations/continuous-capacity-operations-SOW-03-published-evidence-and-protected-review-boundary.md
projects/zero-employee/sow/operator-portfolio-provisioning/operator-portfolio-provisioning-SOW-01-app-operating-surface-recon-and.md
projects/zero-employee/sow/operator-portfolio-provisioning/operator-portfolio-provisioning-SOW-02-remote-runtime-boundary-and-issue.md
projects/zero-employee/sow/operator-portfolio-provisioning/operator-portfolio-provisioning-SOW-03-remote-operator-implementation-in-progress.md
projects/zero-employee/sow/operator-portfolio-provisioning/operator-portfolio-provisioning-SOW-04-runtime-gateway-implementation-and-app.md
projects/zero-employee/sow/operator-publication-hook/operator-publication-hook-SOW-01-canonical-batch-publication-preserves-all.md
projects/zero-employee/sow/runtime-outage-recovery/runtime-outage-recovery-SOW-03-merged-and-reconciled.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-02-restoration-readiness-finding.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-03-restoration-implementation-sequence.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-04-live-inventory-correction-and-review.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-05-authenticated-operator-console-implementation.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-06-implementation-review-and-live-console-evidence.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-07-frozen-review-head-and-compact-option-correction.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-08-self-contained-review-publication.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-09-single-downloadable-review-file.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-10-implementation-review-correction-intake.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-11-corrected-implementation-and-review-evidence.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-12-merge-head-evidence-and-single-file-export.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-13-final-review-packet-with-completed-ci.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-14-accepted-increment-and-bounded-followups.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-15-accepted-increment-followup-implementation.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-16-automatic-tag-publication-correction.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-17-tag-correction-remote-delivery.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-18-submodule-and-deadline-findings.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-19-submodule-and-deadline-verification.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-20-console-increment-accepted.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-21-pending-cancellation-decision.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-22-pending-cancellation-verified.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-23-pending-cancellation-integrated.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-24-pending-cancellation-delivery.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-25-pending-cancellation-accepted.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-26-review-corrections-delivered.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-27-elders-closeout-and-inline-attribution.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-28-self-contained-closeout-published.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-29-complete-restoration-execution.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-30-explicit-console-workflow-grants.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-31-restoration-workspace-and-provider-contract.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-32-owned-workspace-allocation.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-33-assigned-rebase-conflict-recovery.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-34-restoration-implementation-ready-for-review.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-35-doctrine-cli-compatibility-correction.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-36-corrected-restoration-implementation-handover.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-37-workflow-review-corrections.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-38-workflow-corrections-verified.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-39-launchd-ci-attribution-wiring.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-40-workflow-corrections-final-handover.md
projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-41-elders-implementation-accepted.md
pre-push: one canonical batch for 49 governed files
=== zeo 0.12.0 · canonical Rev 17 ===

GOVERNANCE (graded first — the currency-enforcer):
    ✓ design-authoring-SKILL.md current at Rev 17
    ✓ learnings-authoring-SKILL.md current at Rev 17
    ✓ message-envelope-SKILL.md current at Rev 17
    ✓ ruling-authoring-SKILL.md current at Rev 17
    ✓ sow-authoring-SKILL.md current at Rev 17
    ✓ stream-instruments-SKILL.md current at Rev 17
    ✓ BOOT-MASTER.md current at Rev 17
    ⚠ [skill-rev-missing] skill has no 'Teaches CLAUDE.md Rev N' header - cannot determine its era
    ✓ BOOT-SPARRING.md current at Rev 17
    ⚠ [skill-rev-missing] skill has no 'Teaches CLAUDE.md Rev N' header - cannot determine its era
    ⚠ [skill-rev-missing] skill has no 'Teaches CLAUDE.md Rev N' header - cannot determine its era

WARN: projects/zero-employee/sow/tmux-seat-identity-runtime/tmux-seat-identity-runtime-SOW-16-automatic-tag-publication-correction.md
    ⚠ [sow-repo-placeholder] sow_repo: 'example-org/org' is the packaged scaffold DEFAULT, not a real identity — this field was never filled in with the actual sows repo. Fix: set sow_repo to the real remote (e.g. from `git remote get-url origin`)

HINT: projects/zero-employee/sow/operator-portfolio-provisioning/operator-portfolio-provisioning-SOW-01-app-operating-surface-recon-and.md
    → [hint-missing-gate] ledger claim 'grounded-app-portfolio-provisioning-recon' has a check but no gate: naming the contract. Fix: add gate: "make verify" (or the contract this check satisfied)

49 passed · 0 failed · 0 cannot-grade

````
