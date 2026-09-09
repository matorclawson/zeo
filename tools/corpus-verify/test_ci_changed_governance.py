import importlib.util
from pathlib import Path

import pytest

spec = importlib.util.spec_from_file_location("gate", Path(__file__).with_name("ci_changed_governance_v1.py"))
gate = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gate)


def test_paths_preserve_spaces_and_batch_once():
    assert gate.changed_paths(b"A\0projects/a/sow/one file.md\0M\0README.md\0M\0ruling/two.md\0") == ["projects/a/sow/one file.md", "ruling/two.md"]


@pytest.mark.parametrize("raw", [b"D\0ruling/old.md\0", b"R100\0sow/old.md\0docs/new.md\0", b"R100\0docs/old.md\0sow/new.md\0", b"A\0missing-terminator"])
def test_destructive_and_incomplete_input_refuses(raw):
    with pytest.raises(ValueError):
        gate.changed_paths(raw)


def test_empty_and_ordinary_rename_are_valid():
    assert gate.changed_paths(b"") == []
    assert gate.changed_paths(b"R100\0docs/old.md\0docs/new.md\0") == []
