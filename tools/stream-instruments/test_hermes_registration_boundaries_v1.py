# PROVES: Direct plugin dispatch differs from agent policy; failed registration cleanup is not atomic publication.
# PAID-FAILURE: A registry cleanup precedent was at risk of being read as a universal admission boundary.
# proven-at: NousResearch/hermes-agent@95cfcba353a1f8955dee38e5005f51981e8ff05f
"""Offline counterexamples, run through Hermes scripts/run_tests.sh. No provider calls."""
import json
import sys
import threading
import types
from concurrent.futures import ThreadPoolExecutor

import pytest


@pytest.fixture(autouse=True)
def isolated_profile(tmp_path, monkeypatch):
    home = tmp_path / "profile"
    home.mkdir()
    (home / "config.yaml").write_text("{}\n")
    bundled = tmp_path / "empty-bundled"
    bundled.mkdir()
    monkeypatch.setenv("HERMES_HOME", str(home))
    monkeypatch.setenv("HERMES_BUNDLED_PLUGINS", str(bundled))
    monkeypatch.delenv("HERMES_ENABLE_PROJECT_PLUGINS", raising=False)


def test_direct_plugin_dispatch_ignores_schema_availability_and_agent_pre_hook():
    from hermes_cli.plugins import PluginContext, PluginManager, PluginManifest
    from tools.registry import registry

    manager = PluginManager()
    ctx = PluginContext(PluginManifest(name="audit-direct", source="user"), manager)
    seen, hooks = [], []
    name = "audit_direct_unavailable"
    ctx.register_tool(
        name=name, toolset="audit_direct",
        schema={"name": name, "parameters": {"type": "object", "properties": {}}},
        handler=lambda args, **kwargs: seen.append(args) or '{"ok":true}',
        check_fn=lambda: False,
    )
    ctx.register_hook("pre_tool_call", lambda **kwargs: hooks.append(kwargs) or {"block": True})
    try:
        assert registry.get_definitions([name]) == []
        assert json.loads(ctx.dispatch_tool(name, {"probe": True})) == {"ok": True}
        assert seen == [{"probe": True}]
        assert hooks == []
    finally:
        manager.unload()


def test_candidate_is_callable_before_registration_later_fails(tmp_path, monkeypatch):
    from hermes_cli.plugins import PluginManager, PluginManifest
    from tools.registry import registry

    ready, release = threading.Event(), threading.Event()
    support = types.ModuleType("zeo_audit_registration_sync")
    support.ready, support.release = ready, release
    monkeypatch.setitem(sys.modules, support.__name__, support)
    directory = tmp_path / "candidate"
    directory.mkdir()
    (directory / "__init__.py").write_text(
        "import zeo_audit_registration_sync as sync\n"
        "def register(ctx):\n"
        "    ctx.register_tool(name='audit_candidate', toolset='audit_candidate', "
        "schema={'name':'audit_candidate','parameters':{'type':'object','properties':{}}}, "
        "handler=lambda args, **kwargs: '{\"called\":true}')\n"
        "    sync.ready.set()\n"
        "    if not sync.release.wait(5): raise RuntimeError('probe coordination timeout')\n"
        "    raise RuntimeError('synthetic failure after registration')\n"
    )
    manager = PluginManager()
    manifest = PluginManifest(name="audit-candidate", source="user", path=str(directory))
    with ThreadPoolExecutor(max_workers=1) as pool:
        future = pool.submit(manager._load_plugin, manifest)
        try:
            assert ready.wait(5), "registration never reached the observation barrier"
            assert registry.get_entry("audit_candidate", scope=manager.scope_key) is not None
            assert json.loads(registry.dispatch("audit_candidate", {}, scope=manager.scope_key)) == {"called": True}
        finally:
            release.set()
            future.result(timeout=5)
            manager.unload()
    loaded = manager._plugins.get("audit-candidate")
    # unload may remove the diagnostic record; no executable contribution may remain.
    assert loaded is None or not loaded.enabled
    assert registry.get_entry("audit_candidate", scope=manager.scope_key) is None
