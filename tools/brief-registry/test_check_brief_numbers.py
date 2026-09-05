from pathlib import Path

from check_brief_numbers import findings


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
