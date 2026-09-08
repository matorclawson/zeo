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
