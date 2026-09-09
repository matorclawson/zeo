"""Run the actual CI governance shell step against disposable repositories."""

import importlib.util
import json
import os
from pathlib import Path
import subprocess
import textwrap

import pytest


SOURCE = Path(__file__).resolve().parents[2]
SPEC = importlib.util.spec_from_file_location(
    "hook_test_support", SOURCE / "tools/hooks/test_pre_push_batch.py"
)
SUPPORT = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(SUPPORT)


def setup_ci(tmp_path):
    root, first, git, _, log = SUPPORT.setup_repo(tmp_path)
    uv = tmp_path / "bin/uv"
    uv.write_text('#!/bin/bash\nshift 5\nexec zeo "$@"\n')
    uv.chmod(0o755)
    workflow = (SOURCE / ".github/workflows/zeo.yml").read_text()
    marker = "      - name: Required changed-governance gate\n"
    assert workflow.count(marker) == 1
    step = textwrap.dedent(workflow.split(marker)[1].split("        run: |\n", 1)[1])
    base = git("rev-parse", "origin/main").stdout.strip()

    def run(code=0, legacy=False):
        head = git("rev-parse", "HEAD").stdout.strip()
        values = {
            "github.event_name": "pull_request",
            "github.event.pull_request.base.sha": base,
            "github.event.pull_request.head.sha": head,
            "github.event.before": base,
            "github.sha": head,
        }
        script = step
        for key, value in values.items():
            script = script.replace("${{ " + key + " }}", value)
        assert "${{" not in script
        return subprocess.run(
            ["bash", "-c", script], cwd=root, capture_output=True, text=True,
            env=dict(os.environ, PATH=str(tmp_path / "bin") + os.pathsep + os.environ["PATH"],
                     HOOK_CALL_LOG=str(log), HOOK_CHECK_EXIT=str(code),
                     HOOK_LEGACY="1" if legacy else ""), timeout=10,
        )

    return root, first, git, run, log


@pytest.mark.parametrize("legacy", [False, True])
@pytest.mark.parametrize("code", [0, 2])
def test_ci_checks_all_paths_and_propagates_failure(tmp_path, legacy, code):
    root, first, git, run, log = setup_ci(tmp_path)
    first.write_text("changed\n")
    second = root / "projects/p/ruling/second.md"
    second.parent.mkdir()
    second.write_text("new ruling\n")
    git("add", ".")
    git("commit", "-m", "Two governed changes")
    result = run(code, legacy)
    assert (result.returncode == 0) == (code == 0), result.stdout + result.stderr
    paths = [str(second.relative_to(root)), str(first.relative_to(root))]
    calls = [json.loads(line) for line in log.read_text().splitlines()]
    expected = [["--commit-check", path] for path in paths] if legacy else [["--commit-check", *paths]]
    assert sorted(calls) == sorted(expected)


def test_ci_still_rejects_history_deletion_before_calling_validator(tmp_path):
    _, first, git, run, log = setup_ci(tmp_path)
    first.unlink()
    git("add", ".")
    git("commit", "-m", "Deleted history")
    result = run()
    assert result.returncode != 0
    assert "append-only governance violations" in result.stderr
    assert not log.exists()


def test_ci_exempts_only_exact_paths_and_handles_empty_selection(tmp_path):
    root, first, git, run, log = setup_ci(tmp_path)
    first.write_text("changed\n")
    exemption = root / ".github/zeo-ci-known-debt-ruling366.txt"
    exemption.parent.mkdir()
    exemption.write_text(str(first.relative_to(root)) + "\n")
    git("add", ".")
    git("commit", "-m", "Explicit exemption")
    assert run().returncode == 0
    assert not log.exists()
    second = first.with_name("unexempt.md")
    second.write_text("must validate\n")
    git("add", ".")
    git("commit", "-m", "Unexempt record")
    assert run(2).returncode != 0
    assert json.loads(log.read_text()) == ["--commit-check", str(second.relative_to(root))]


def test_ci_empty_change_set_does_not_call_validator(tmp_path):
    _, _, _, run, log = setup_ci(tmp_path)
    assert run().returncode == 0
    assert not log.exists()
