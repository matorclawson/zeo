"""Execute the single hosted CI batch against disposable Git histories.

Supersedes the v4 shard tests; preserves failure, coverage and history guards.
"""
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import textwrap

import pytest

SOURCE = Path(__file__).resolve().parents[2]
SPEC = importlib.util.spec_from_file_location("hook_test_support", SOURCE / "tools/hooks/test_pre_push_batch.py")
SUPPORT = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(SUPPORT)


def setup_ci(tmp_path):
    root, first, git, _, log = SUPPORT.setup_repo(tmp_path)
    name = "tools/corpus-verify/ci_changed_governance_v2.py"
    target = root / name
    target.parent.mkdir(parents=True)
    shutil.copyfile(SOURCE / name, target)
    tool = tmp_path / "tools/zero-employee/bin"
    tool.mkdir(parents=True)
    (tool / "zeo").symlink_to(tmp_path / "bin/zeo")
    uv = tmp_path / "bin/uv"
    uv.write_text('#!/bin/bash\n[[ "$*" == "tool dir" ]] || exit 2\nprintf "%s\\n" "$CI_TEST_TOOL_DIR"\n')
    uv.chmod(0o755)
    workflow = (SOURCE / ".github/workflows/zeo.yml").read_text()
    marker = "      - name: Required changed-governance gate\n"
    assert workflow.count(marker) == 1
    step = textwrap.dedent(workflow.split(marker)[1].split("        run: |\n", 1)[1])

    def run(code=0, event="pull_request", legacy=False):
        base = git("rev-parse", "origin/main").stdout.strip()
        head = git("rev-parse", "HEAD").stdout.strip()
        values = {"github.event_name": event, "github.event.pull_request.base.sha": base,
                  "github.event.pull_request.head.sha": head, "github.event.before": base,
                  "github.sha": head}
        script = step
        for key, value in values.items():
            script = script.replace("${{ " + key + " }}", value)
        assert "${{" not in script
        return subprocess.run(["bash", "-c", script], cwd=root, capture_output=True, text=True,
            env=dict(os.environ, PATH=str(tmp_path / "bin") + os.pathsep + os.environ["PATH"],
                     HOOK_CALL_LOG=str(log), HOOK_CHECK_EXIT=str(code), HOOK_LEGACY="1" if legacy else "",
                     CI_TEST_TOOL_DIR=str(tmp_path / "tools")), timeout=10)
    return root, first, git, run, log


@pytest.mark.parametrize("legacy", [False, True])
@pytest.mark.parametrize("code", [0, 2])
@pytest.mark.parametrize("event", ["pull_request", "push"])
def test_all_paths_once_and_failure_propagation(tmp_path, code, event, legacy):
    root, first, git, run, log = setup_ci(tmp_path)
    first.write_text("changed\n")
    expected = [str(first.relative_to(root))]
    for name in ["second.md", "third space.md", "fourth.md", "fifth.md"]:
        path = first.with_name(name)
        path.write_text("new record\n")
        expected.append(str(path.relative_to(root)))
    git("add", ".")
    git("commit", "-m", "Five records")
    result = run(code, event, legacy)
    assert (result.returncode == 0) == (code == 0), result.stdout + result.stderr
    calls = [json.loads(line) for line in log.read_text().splitlines()]
    wanted = [["--commit-check", p] for p in sorted(expected)] if legacy else [["--commit-check", *sorted(expected)]]
    assert sorted(calls) == sorted(wanted)


def test_history_deletion_refuses_before_validator(tmp_path):
    _, first, git, run, log = setup_ci(tmp_path)
    first.unlink()
    git("add", ".")
    git("commit", "-m", "Deleted history")
    result = run()
    assert result.returncode != 0
    assert "append-only governance deletion or rename" in result.stderr
    assert not log.exists()


def test_candidate_cannot_add_own_exemption(tmp_path):
    root, first, git, run, log = setup_ci(tmp_path)
    first.write_text("changed\n")
    exemption = root / ".github/zeo-ci-known-debt-ruling366.txt"
    exemption.parent.mkdir()
    exemption.write_text(str(first.relative_to(root)) + "\n")
    git("add", ".")
    git("commit", "-m", "Candidate exemption")
    assert run(2).returncode != 0
    assert json.loads(log.read_text()) == ["--commit-check", str(first.relative_to(root))]


def test_base_exempts_only_exact_paths(tmp_path):
    root, first, git, run, log = setup_ci(tmp_path)
    exemption = root / ".github/zeo-ci-known-debt-ruling366.txt"
    exemption.parent.mkdir()
    exemption.write_text(str(first.relative_to(root)) + "\n")
    git("add", ".")
    git("commit", "-m", "Accepted base exemption")
    git("update-ref", "refs/remotes/origin/main", git("rev-parse", "HEAD").stdout.strip())
    first.write_text("exempt change\n")
    second = first.with_name("unexempt.md")
    second.write_text("validate\n")
    git("add", ".")
    git("commit", "-m", "Candidate changes")
    assert run(2).returncode != 0
    assert json.loads(log.read_text()) == ["--commit-check", str(second.relative_to(root))]


def test_empty_selection_does_not_call_validator(tmp_path):
    _, _, _, run, log = setup_ci(tmp_path)
    result = run()
    assert result.returncode == 0, result.stderr
    assert not log.exists()
