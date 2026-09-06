from __future__ import annotations

import pathlib

from check_doctrine import findings


def _corpus(tmp_path: pathlib.Path) -> pathlib.Path:
    canonical = tmp_path / "claude-md" / "CLAUDE.md"
    canonical.parent.mkdir()
    canonical.write_text("<!-- (Rev 17) -->\n", encoding="utf-8")
    for name in ("CLAUDE.md", "GEMINI.md", "AGENTS.md"):
        (tmp_path / name).symlink_to("claude-md/CLAUDE.md")
    authoring = tmp_path / "authoring"
    authoring.mkdir()
    (authoring / "sow-authoring-SKILL.md").write_text("> Teaches CLAUDE.md Rev 17\n", encoding="utf-8")
    claude = tmp_path / ".claude/skills/zeo-cold-start/SKILL.md"
    codex = tmp_path / ".codex/skills/zeo-cold-start/SKILL.md"
    claude.parent.mkdir(parents=True)
    codex.parent.mkdir(parents=True)
    claude.write_text("same\n", encoding="utf-8")
    codex.write_text("same\n", encoding="utf-8")
    return tmp_path


def test_consistent_doctrine_passes(tmp_path: pathlib.Path) -> None:
    assert findings(_corpus(tmp_path)) == []


def test_stale_declared_revision_fails(tmp_path: pathlib.Path) -> None:
    root = _corpus(tmp_path)
    (root / "authoring/sow-authoring-SKILL.md").write_text("> Teaches CLAUDE.md Rev 16\n", encoding="utf-8")
    assert any("stale doctrine declaration" in problem for problem in findings(root))


def test_cold_start_mirror_drift_fails(tmp_path: pathlib.Path) -> None:
    root = _corpus(tmp_path)
    (root / ".codex/skills/zeo-cold-start/SKILL.md").write_text("different\n", encoding="utf-8")
    assert any("cold-start skill mirrors differ" in problem for problem in findings(root))


def test_wrong_bridge_target_fails(tmp_path: pathlib.Path) -> None:
    root = _corpus(tmp_path)
    (root / "other.md").write_text("other\n", encoding="utf-8")
    (root / "AGENTS.md").unlink()
    (root / "AGENTS.md").symlink_to("other.md")
    assert any("AGENTS.md" in problem for problem in findings(root))
