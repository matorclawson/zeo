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
