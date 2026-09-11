"""Container-only independent Principal process checks; no live corpus is read."""
import json
import multiprocessing as mp
import os
import pathlib
import tempfile
from zero_employee import relay
from zero_employee.scaffold import init_corpus

def fresh(base, name):
    root = base / name
    init_corpus(root)
    return root

def bootstrap(root, instance_id):
    return relay.bootstrap_principal_authority(
        root, instance_id=instance_id, runtime="codex", thread_id="thread-" + instance_id,
        conversation_id="conversation-" + instance_id, write_authority="workspace-write",
        confirmed_sole_binding=True)

def race_child(root, instance_id, mode, ready, start, out):
    ready.put(instance_id)
    if not start.wait(10):
        raise RuntimeError("race start timeout")
    try:
        if mode == "bootstrap":
            bootstrap(root, instance_id)
        else:
            relay.promote_principal_authority(
                root, instance_id=instance_id, write_authority="workspace-write",
                confirmed_reviewed_handoff=True, supersedes_instance_id="principal-original")
        out.put((instance_id, "won"))
    except relay.RelayError as exc:
        out.put((instance_id, "refused", str(exc)))

def run_race(root, names, mode):
    ready, out, start = mp.Queue(), mp.Queue(), mp.Event()
    children = [mp.Process(target=race_child, args=(root, name, mode, ready, start, out)) for name in names]
    for child in children:
        child.start()
    for _ in children:
        ready.get(timeout=10)
    start.set()
    results = [out.get(timeout=15) for _ in children]
    for child in children:
        child.join(10)
        assert child.exitcode == 0, ("child exit", child.pid, child.exitcode)
    winners = [row[0] for row in results if row[1] == "won"]
    assert len(winners) == 1, results
    by_load = relay.load_instance(root, winners[0])
    by_list = [row for row in relay.list_instances(root) if row.write_authority != "none"]
    by_resolve = [row for row in relay.resolve(root, seat="principal") if row.write_authority != "none"]
    assert by_load.write_authority == "workspace-write"
    assert [row.instance_id for row in by_list] == winners, (results, by_list)
    assert [row.instance_id for row in by_resolve] == winners, (results, by_resolve)
    print(json.dumps({"check": mode + "_across_real_processes", "state": "PASS", "results": results}), flush=True)

def paused_heartbeat(root, loaded, release):
    real_save = relay.save_instance
    def delayed_save(corpus, instance):
        loaded.set()
        if not release.wait(15):
            raise RuntimeError("heartbeat release timeout")
        return real_save(corpus, instance)
    relay.save_instance = delayed_save
    relay.heartbeat(root, "principal-heartbeat")

def retire_child(root, done):
    relay.retire(root, "principal-heartbeat")
    done.set()

def heartbeat_retirement(root):
    bootstrap(root, "principal-heartbeat")
    loaded, release, retired_done = mp.Event(), mp.Event(), mp.Event()
    child = mp.Process(target=paused_heartbeat, args=(root, loaded, release))
    retire_process = mp.Process(target=retire_child, args=(root, retired_done))
    child.start()
    try:
        assert loaded.wait(10), "heartbeat did not reach save boundary"
        retire_process.start()
        # A correctly serialized retirement may block until the heartbeat
        # releases its lock. A non-serialized retirement completes first.
        # Both schedules must finish retired after both calls return.
        retired_first = retired_done.wait(2)
        release.set()
        child.join(10)
        retire_process.join(10)
        assert child.exitcode == 0, ("heartbeat child", child.exitcode)
        assert retire_process.exitcode == 0, ("retirement child", retire_process.exitcode)
        after = relay.load_instance(root, "principal-heartbeat")
        assert after.status == "retired", (
            "retired instance was resurrected by a heartbeat that read before retirement",
            after.status, {"retirement_completed_before_heartbeat_release": retired_first})
    finally:
        release.set()
        for proc in [child, retire_process]:
            if proc.pid and proc.is_alive():
                proc.terminate()
                proc.join(5)
    print(json.dumps({"check": "heartbeat_cannot_undo_completed_retirement", "state": "PASS"}), flush=True)

if __name__ == "__main__":
    mp.set_start_method("fork")
    failures = []
    with tempfile.TemporaryDirectory(prefix="zeo-principal-process-proof-") as temp:
        base = pathlib.Path(temp)
        for name, check in [
            ("bootstrap", lambda: run_race(fresh(base, "bootstrap"), ["principal-a", "principal-b", "principal-c"], "bootstrap")),
            ("promotion", None),
            ("heartbeat_retirement", lambda: heartbeat_retirement(fresh(base, "retirement"))),
        ]:
            try:
                if name == "promotion":
                    root = fresh(base, "promotion")
                    bootstrap(root, "principal-original")
                    for candidate in ["principal-d", "principal-e"]:
                        relay.register(root, seat="principal", instance_id=candidate, runtime="claude", thread_id="thread-" + candidate, write_authority="none")
                    run_race(root, ["principal-d", "principal-e"], "promotion")
                else:
                    check()
            except Exception as exc:
                failures.append(name)
                print(json.dumps({"check": name, "state": "FAIL", "error": repr(exc)}), flush=True)
    raise SystemExit(1 if failures else 0)
