# Corpus publication hook repair

**Created:** 2026-09-09 · **Status:** VERIFIED

Code commit 281e2fc9a3cbf00e5ee8a454dfdb7914502e5129. During publication of the runtime packet, the old hook called zeo once per file and GitHub closed the open connection while checks were still running. The exact server-side cause is unknown; repeated corpus-index construction is directly visible in the old hook and canonical CLI. The interrupted push was not a successful delivery. The existing CLI supports --commit-check PATH [PATH ...] and preserves per-target semantics while building indexes once. This repair uses that existing operation, retains the brief-number and destructive-history guards, and refuses on a batch error. It does not skip any check.

The fixed Git entry point delegates to a newly versioned full hook implementation. The installer verifies that implementation exists. Fixture copying was updated; the original collision-refusal behavioral test remains intact. The initial fixture omission produced one failed corpus test; after repair the entire gate passed 92 tests. Tests also cover one invocation with all paths including spaces, fail-closed validator status, and deletion refusal. A real batch over all 130 changed SOWs returned 130 passed, zero failed, zero cannot-grade.


## .githooks/pre-push

````text
#!/usr/bin/env bash
# Fixed Git hook entry point; versioned implementation retains all guards.
# Created 2026-09-09. The prior body remains in Git history.
set -euo pipefail
REPO_ROOT="$(git rev-parse --show-toplevel)"
exec bash "$REPO_ROOT/tools/hooks/pre-push-batch-v1.sh" "$@"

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


## tools/hooks/pre-push-batch-v1.sh

````text
#!/usr/bin/env bash
# org-zeroemployee pre-push governance gate, batch implementation v1.
# Created 2026-09-09. Reuses the existing canonical multi-path validator.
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
  echo "pre-push: one canonical batch for ${#FILES[@]} governed files"
  if ! "${ZEO[@]}" --commit-check "${FILES[@]}"; then
    echo "PUSH BLOCKED: changed SOW/ruling batch failed zeo --commit-check." >&2
    exit 1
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
    for name in [".githooks/pre-push", "tools/hooks/pre-push-batch-v1.sh"]:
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
        "with open(os.environ['HOOK_CALL_LOG'],'a') as f: "
        "f.write(json.dumps(sys.argv[1:])+'\\n')\n"
        "raise SystemExit(int(os.environ.get('HOOK_CHECK_EXIT','0')))\n"
    )
    fake.chmod(0o755)
    env = dict(os.environ, PATH=str(bin_dir) + os.pathsep + os.environ["PATH"])
    env["HOOK_CALL_LOG"] = str(log)

    def run(code=0):
        return subprocess.run(
            ["bash", str(root / ".githooks/pre-push")],
            cwd=root,
            env=dict(env, HOOK_CHECK_EXIT=str(code)),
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
    if not (root / "tools/hooks/pre-push-batch-v1.sh").is_file():
        return False, "tracked tools/hooks/pre-push-batch-v1.sh is absent"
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
    shutil.copy2(source_root / "tools/hooks/pre-push-batch-v1.sh", repo / "tools/hooks/pre-push-batch-v1.sh")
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
    assert "pre-push-batch-v1.sh is absent" in message

````


## zeo-org-batch-hook-final-gate-20260909.log

````text
FORMAT: NOT CONFIGURED — this stdlib corpus has no formatter configuration
LINT: NOT CONFIGURED — this stdlib corpus has no linter configuration
TYPECHECK: NOT CONFIGURED — this stdlib corpus has no typechecker configuration
........................................................................ [ 78%]
....................                                                     [100%]
92 passed in 2.07s
PASS generated-template
PASS truncated-echo
PASS bad-type
PASS abbrev-sha
PASS commentary-created-at
PASS binding-in-from
PASS supersedes-on-evidence
REFUSED: no-flag-SOW-1.md: no opt-in: zeo_mirror='' (must be literal 'true') — default is stays org/-only
REFUSED: RULING-999-should-never-mirror.md: HARD-BLOCK: genre='ruling' is never eligible for .zeo/ (RULING-321 §2(c)), regardless of any flag
MIRRORED: /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpmhp37usy/good-SOW-1.md -> /private/var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/tmpmhp37usy/work-repo/.zeo/work-repo/sow/some-stream/good-SOW-1.md  (opted in: zeo_mirror: true, genre not in the never-eligible set)
SELFTEST PASSED: 8/8 cases — opt-in default-deny holds, ruling/charter/intake hard-block holds, walk-up composes
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
COMMIT-CHECK-CORPUS: 0 ruling-number collisions across 374 ruling file(s), 0 SOW n-collisions across 2895 SOW file(s)
doctrine identity: canonical bridges, declared revisions, and cold-start mirrors are consistent
doctor: no changed SOW/ruling markdown
make verify GREEN: every configured corpus gate passed

````


## zeo-org-batch-hook-proof-20260909.log

````text
BRIEF-NUMBER-GATE: PASS (6 explicitly reconciled historical collision(s))
pre-push: validating changed sow/ruling files...
projects/ducktyper/sow/articulated-production/articulated-production-SOW-01-operator-delegated-implementation-charter.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-02-shared-resolution-and-draft-selection-progress.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-03-implementation-review-boundary-and-continuation.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-04-self-contained-source-dossier-and-review-correction.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-05-independent-review-counterexamples-and-repair-decision.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-06-review-fixes-and-corrected-commit-clearance.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-07-both-reviewers-clear-merged-foundation.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-08-verified-prepared-cel-consumption-and.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-09-verified-cel-consumer-delivered-with.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-10-episode-integration-requires-an-authored.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-11-cel-clearance-and-explicit-episode.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-12-direct-episode-coverage-counterexamples-require.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-13-episode-consumer-delivered-with-reproducible.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-14-episode-merge-and-review-publication.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-15-canonical-cast-sprite-commissioning-recon.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-16-elder-advice-and-first-mator-dispatch-policy.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-17-mator-live-pilot-and-part-boundary-failures.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-18-canonical-part-ownership-and-masked-fill-decision.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-19-canonical-parts-implementation-and-publication-receipts.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-20-cross-character-canonical-part-evaluation.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-21-cross-character-evaluation-publication-receipt.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-22-paper-mario-source-recon-and.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-23-three-noclip-implementations-and-paper.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-24-paper-performance-review-publication-receipt.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-25-paper-performance-implementation-and.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-26-paper-contracts-and-native-cast-evidence.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-27-paper-packet-published-and-image.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-28-governed-images-and-bound-speech.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-29-three-cast-speech-and-masked.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-30-published-speech-and-three-consumer.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-31-speech-connector-merged-and-evidence.md
projects/ducktyper/sow/articulated-production/articulated-production-SOW-32-operator-facial-feedback-and-component.md
projects/ducktyper/sow/creative-record-lineage/creative-record-lineage-SOW-01-phase-a-creative-records-and.md
projects/ducktyper/sow/ir-bible-recon/ir-bible-recon-SOW-01-sprite-h3-and-consolidated-review-bible.md
projects/ducktyper/sow/ir-bible-recon/ir-bible-recon-SOW-02-two-review-dispositions-and-bible-v2.md
projects/ducktyper/sow/ir-bible-recon/ir-bible-recon-SOW-03-narrow-round2-amendments-and-bible-v3.md
projects/ducktyper/sow/ir-bible-recon/ir-bible-recon-SOW-04-review-confirmation-and-scoped-fixture.md
projects/ducktyper/sow/ir-bible-recon/ir-bible-recon-SOW-05-final-confirmations-and-review-completion.md
projects/ducktyper/sow/principal-continuation/principal-continuation-SOW-01-dtp3-resume-and-continuation-receipt.md
projects/ducktyper/sow/rich-world-prop-asset-migration/rich-world-prop-asset-migration-SOW-02-rich-props-through-resolved-geometry.md
projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-07-fresh-release-absence-and-p0b.md
projects/emdash-reference/sow/cold-start/EMDASH-REFERENCE-COLD-START-SOW-01-ist-aufnahme-full.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-01-always-on-book-and-runtime.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-02-always-on-implementation-construction-checkpoint.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-03-review-repairs-and-real-failure.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-04-live-evaluation-and-opening-chapter.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-05-tools-and-owned-loop-chapters.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-06-sample-chapters-and-interoperability.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-07-stock-events-and-receiving.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-08-delegation-and-restore-contract.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-09-restored-account-recovery-and-next.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-10-memory-construction-and-review-checkpoint.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-11-skills-construction-and-linux-maintenance.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-12-maintenance-evidence-and-phone-construction.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-13-phone-construction-and-scheduling-findings.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-14-scheduling-construction-and-approval-policy.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-15-approval-construction-and-worker-recovery.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-16-ten-chapters-and-container-deadline.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-17-isolated-tools-and-evaluation-blind.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-18-evaluation-and-controlled-improvement-prototype.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-19-improvement-and-delegation-process-proof.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-20-delegation-durable-and-deployment-construction.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-21-sixteen-drafts-and-integrated-day.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-22-publication-source-and-two-edition.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-23-edition-bridge-and-git-isolation.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-24-review-package-and-remaining-acceptance.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-25-single-file-elders-review-delivery.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-26-returned-reviews-and-current-code.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-27-fresh-elder-defects-and-implementation.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-28-elder-repairs-and-immutable.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-29-educator-companion-and-lesson-truth.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-30-chapter-1-classroom-and-follow.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-31-resume-educator-implementation-after-classroom.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-32-educator-companions-delivered-for-external.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-33-implement-v5-safety-assessment-and.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-34-record-grounded-exercises-companion-architecture.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-35-adopt-zeocore-as-exercises-companion.md
projects/sovereign-agent/sow/always-on-book-recon/always-on-book-recon-SOW-36-zeotutorial-substrate-ticket-filed.md
projects/sovereign-agent/sow/cold-start/SOVEREIGN-AGENT-COLD-START-SOW-03-ist-aufnahme-full.md
projects/zeocore/sow/hubspot-marketing/hubspot-marketing-SOW-01-hubspot-marketing-automation-and-safe.md
projects/zeocore/sow/hubspot-marketing/hubspot-marketing-SOW-02-marketing-candidate-and-baseline-keychain.md
projects/zeocore/sow/hubspot-marketing/hubspot-marketing-SOW-03-implementation-committed-and-push-blocked.md
projects/zeocore/sow/hubspot-marketing/hubspot-marketing-SOW-04-reviewed-implementation-pushed-for-independent.md
projects/zeocore/sow/hubspot-marketing/hubspot-marketing-SOW-05-hosted-checks-passed-and-independent.md
projects/zeocore/sow/hubspot-marketing/hubspot-marketing-SOW-06-merged-implementation-and-postmerge.md
projects/zeocore/sow/integration-environments/integration-environments-SOW-01-explicit-test-and-production-integration.md
projects/zeocore/sow/integration-environments/integration-environments-SOW-02-implemented-account-tracks-and-isolated.md
projects/zeocore/sow/integration-environments/integration-environments-SOW-03-final-sdk-account-check-and.md
projects/zeocore/sow/integration-environments/integration-environments-SOW-04-merged-setup-and-final-credential.md
projects/zeocore/sow/kit-marketing/kit-marketing-SOW-01-kit-marketing-implementation-and-provider.md
projects/zeocore/sow/kit-marketing/kit-marketing-SOW-02-kit-candidate-verified-and-pushed.md
projects/zeocore/sow/kit-marketing/kit-marketing-SOW-03-hosted-gates-passed-and.md
projects/zeocore/sow/kit-marketing/kit-marketing-SOW-04-merged-code-and-flat-markdown.md
projects/zeocore/sow/kit-marketing/kit-marketing-SOW-05-elder-response-identity-findings-corrected.md
projects/zeocore/sow/kit-marketing/kit-marketing-SOW-06-steward-s1-workflow-identity-correction.md
projects/zero-employee/sow/operator-portfolio-provisioning/operator-portfolio-provisioning-SOW-03-remote-operator-implementation-in-progress.md
projects/zero-employee/sow/operator-portfolio-provisioning/operator-portfolio-provisioning-SOW-04-runtime-gateway-implementation-and-app.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-01-emdash-mechanisms-and-rod-operating.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-02-external-review-issue-publication-receipt.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-03-external-review-dispositions-and.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-04-reviewer-acceptance-and-execution-clarification.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-05-execution-delivered-and-protected-integration.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-06-postmerge-reviews-resolved-and-real.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-07-single-file-external-review-packet.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-08-elders-source-review-corrective-scope.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-09-actual-operator-launch-exposes-meeting.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-10-elders-corrections-preserved-actual-window.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-11-rev-7-published-window-acceptance.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-12-complete-actual-operator-window-and.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-13-actual-window-interaction-proved-sandbox.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-14-final-implementation-verified-and-single.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-15-rev-8-published-and-remotely.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-16-screenshot-authorization-resolved-and-strict.md
projects/zero-employee/sow/zeo-app-emdash-recon/zeo-app-emdash-recon-SOW-17-rev-9-screenshot-packet-published.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-01-operator-released-native-console-feasibility.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-02-native-operator-observation-feasibility-result.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-03-postmerge-review-and-real-session.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-04-postmerge-reviews-resolved-and-real.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-05-elders-source-review-corrective-scope.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-06-elders-corrections-preserved-actual-window.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-07-actual-signed-window-interaction-passed.md
projects/zero-employee/sow/zeo-console-app/zeo-console-app-SOW-08-four-actual-window-corners-captured.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-01-operator-released-bounded-transport-feasibility.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-02-read-only-transport-feasibility-result.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-03-postmerge-review-and-real-session.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-04-postmerge-reviews-resolved-and-real.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-05-elders-source-review-corrective-scope.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-06-elders-corrections-preserved-actual-window.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-07-uncertain-publication-recovery-verified-and.md
projects/zero-employee/sow/zeo-console-runtime/zeo-console-runtime-SOW-08-runtime-reverified-with-complete-screenshot.md
pre-push: one canonical batch for 130 governed files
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

WARN: projects/zeocore/sow/hubspot-marketing/hubspot-marketing-SOW-01-hubspot-marketing-automation-and-safe.md
    ⚠ [sow-repo-placeholder] sow_repo: 'example-org/org' is the packaged scaffold DEFAULT, not a real identity — this field was never filled in with the actual sows repo. Fix: set sow_repo to the real remote (e.g. from `git remote get-url origin`)

HINT: projects/ducktyper/sow/articulated-production/articulated-production-SOW-07-both-reviewers-clear-merged-foundation.md
    → [hint-missing-gate] ledger claim 'pr144-reviewed-geometric-draft-foundation-merged' has a check but no gate: naming the contract. Fix: add gate: "make verify" (or the contract this check satisfied)

130 passed · 0 failed · 0 cannot-grade

````
