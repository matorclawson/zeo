# PROVES: Observes partial registration, shadow cleanup, duplicate entry points, and exposure separation on a pinned Core tree.
# PAID-FAILURE: A successful discovery or rollback summary can conceal changed registry state.
# proven-at: zeocore@57df48b8b361a7137b654ed1c00523cf5e5ab45d
"""Offline diagnostic; synthetic plugins, real Zeocore registries. Not a conformance PASS."""
import argparse
import hashlib
import importlib
import json
from pathlib import Path
import subprocess
import sys
from unittest.mock import patch

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--core-root", required=True, type=Path)
args = parser.parse_args()
root = args.core_root.resolve(strict=True)
sys.path.insert(0, str(root / "src"))
discovery = importlib.import_module("zeo_core.modules.discovery")
registry_module = importlib.import_module("zeo_core.modules.registry")
from zeo_core.modules.protocols import ZeoPluginMetadata
from zeo_core.core.registry import get_registry as get_operations

class Plugin:
    def __init__(self, identity, label=None, broken=False):
        self.plugin_id = identity
        self.name = label or identity
        self.broken = broken
    def get_metadata(self):
        return ZeoPluginMetadata(plugin_id=self.plugin_id, name=self.name,
                                 version="1.0.0", description="Offline probe")
    def list_commands(self):
        if self.broken:
            raise RuntimeError("synthetic command enumeration failure")
        return ["shared"]
    def get_command(self, name):
        return lambda: self.name
    def execute_command(self, name, *args, **kwargs):
        return self.name

class EntryPoint:
    group = "zeo_core.modules"
    def __init__(self, plugin):
        self.name = plugin.plugin_id
        self.value = "synthetic:" + plugin.name
        self.plugin = plugin
        self.calls = 0
    def load(self):
        self.calls += 1
        return lambda: self.plugin

observations = {}
reg = registry_module.PluginRegistry()
try:
    reg.register(Plugin("broken", broken=True))
except RuntimeError:
    pass
observations["failed_registration_remains_present"] = reg.get_plugin("broken") is not None
reg = registry_module.PluginRegistry()
reg.register(Plugin("first"))
reg.register(Plugin("second"))
assert reg.execute_command("shared") == "second"
reg.unregister("second")
try:
    reg.execute_command("shared")
except Exception:
    missing = True
else:
    missing = False
observations["shadow_cleanup_loses_prior_command"] = missing and reg.get_plugin("first") is not None

reg = registry_module.registry
reg.clear()
try:
    broken = EntryPoint(Plugin("broken", broken=True))
    with patch.object(discovery, "entry_points", return_value=[broken]):
        result = discovery.load_enabled_entry_points(["broken"], strict=True)
    observations["strict_failure_reports_empty_but_retains_plugin"] = (
        not result.success and result.loaded == [] and reg.get_plugin("broken") is not None
    )
    reg.clear()
    choices = [EntryPoint(Plugin("same", "first-source")), EntryPoint(Plugin("same", "last-source"))]
    with patch.object(discovery, "entry_points", return_value=choices):
        metadata = discovery.list_available_entry_points()
        assert all(ep.calls == 0 for ep in choices)
        result = discovery.load_enabled_entry_points(["same"], strict=True)
    observations["metadata_discovery_does_not_load"] = len(metadata) == 2
    observations["duplicate_entry_point_last_source_wins"] = (
        result.success and reg.get_plugin("same").name == "last-source"
        and choices[0].calls == 0 and choices[1].calls == 1
    )
    observations["module_registration_does_not_expose_operation"] = (
        reg.get_plugin("same") is not None and get_operations().list_operations() == []
    )
finally:
    reg.clear()
assert all(observations.values()), observations
files = ["src/zeo_core/modules/registry.py", "src/zeo_core/modules/discovery.py", "src/zeo_core/core/registry.py"]
print(json.dumps({
    "core_commit": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=root, text=True).strip(),
    "interpretation": "Six expected observations reproduced; four are legacy failure cases. No implementation fixed.",
    "observations": observations,
    "source_sha256": {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in files},
}, indent=2))
