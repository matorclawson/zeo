"""Isolated-worker fault proof for canonical Principal binding and recovery."""
import datetime
import json
import multiprocessing as mp
import os
import pathlib
import signal
import tempfile
from zero_employee import relay
from zero_employee.scaffold import init_corpus

OWNER = "principal-proof-owner"
THREAD = "thread-approved-owner"
CONVERSATION = "conversation-approved-owner"

def fresh(base, name):
    root = base / name
    init_corpus(root)
    return root

def bind(root):
    return relay.bootstrap_principal_authority(
        root, instance_id=OWNER, runtime="codex", thread_id=THREAD,
        conversation_id=CONVERSATION, write_authority="workspace-write",
        confirmed_sole_binding=True)

def crash_after_authority(root):
    commit = relay._save_principal_authority_record
    def kill_after_commit(corpus, record):
        commit(corpus, record)
        os.kill(os.getpid(), signal.SIGKILL)
    relay._save_principal_authority_record = kill_after_commit
    bind(root)

def expect_binding(row):
    assert (row.instance_id, row.runtime, row.runtime_address, row.conversation_id) == (
        OWNER, "codex", THREAD, CONVERSATION), row

def crash_recovery(root):
    child = mp.Process(target=crash_after_authority, args=(root,))
    child.start()
    child.join(15)
    if child.is_alive():
        child.terminate()
        child.join(5)
    assert child.exitcode == -signal.SIGKILL, child.exitcode
    # Exercise default lookup BEFORE id-specific lookup can repair a row.
    before_lookup = datetime.datetime.now(datetime.timezone.utc)
    rows = relay.resolve(root, seat="principal")
    assert len(rows) == 1, ("missing canonical owner in default resolve", rows)
    expect_binding(rows[0])
    listed = relay.list_instances(root)
    assert len(listed) == 1, listed
    expect_binding(listed[0])
    loaded = relay.load_instance(root, OWNER)
    expect_binding(loaded)
    assert loaded.last_heartbeat is None or loaded.last_heartbeat < before_lookup, "reader fabricated a fresh provider heartbeat"

def retired_row_loss(root):
    bind(root)
    retired = relay.retire(root, OWNER)
    assert retired.status == "retired"
    relay.instance_path(root, OWNER).unlink()
    try:
        rows = relay.resolve(root, seat="principal")
    except relay.RelayError:
        rows = []
    assert not any(r.instance_id == OWNER and r.status == "active" for r in rows), rows
    try:
        row = relay.load_instance(root, OWNER)
    except relay.RelayError:
        return
    assert row.status == "retired", ("lost retired row rebuilt active", row.status)
    assert row.last_heartbeat is None or row.last_heartbeat <= retired.last_heartbeat, "read fabricated liveness after retirement"

def reject_redirect(root):
    bind(root)
    relay.instance_path(root, OWNER).unlink()
    try:
        relay.register(root, seat="principal", instance_id=OWNER, runtime="claude",
                       thread_id="thread-unapproved", conversation_id="conversation-unapproved",
                       write_authority="none")
    except relay.RelayError:
        pass
    else:
        raise AssertionError("missing owner projection allowed a new runtime to inherit its identity")
    expect_binding(relay.load_instance(root, OWNER))

def present_row_mismatch(root):
    bind(root)
    path = relay.instance_path(root, OWNER)
    row = json.loads(path.read_text())
    row["runtime_address"] = "thread-unapproved"
    path.write_text(json.dumps(row))
    failures = []
    for name, reader in [
        ("load", lambda: [relay.load_instance(root, OWNER)]),
        ("list", lambda: relay.list_instances(root)),
        ("resolve", lambda: relay.resolve(root, seat="principal")),
    ]:
        try:
            result = reader()
        except relay.RelayError:
            print(json.dumps({"reader": name, "mismatch": "refused"}), flush=True)
            continue
        errors = []
        for item in result:
            if item.instance_id == OWNER:
                try:
                    expect_binding(item)
                except AssertionError as exc:
                    errors.append(repr(exc))
        print(json.dumps({"reader": name, "binding_errors": errors}), flush=True)
        failures.extend((name, error) for error in errors)
    assert not failures, failures


def present_row_role_mismatch(root):
    bind(root)
    path = relay.instance_path(root, OWNER)
    row = json.loads(path.read_text())
    row["seat_type"] = "master"
    path.write_text(json.dumps(row))
    failures = []
    for name, reader in [
        ("load", lambda: [relay.load_instance(root, OWNER)]),
        ("list", lambda: relay.list_instances(root)),
        ("resolve", lambda: relay.resolve(root, seat="principal")),
    ]:
        try:
            rows = reader()
        except relay.RelayError:
            print(json.dumps({"reader": name, "role_mismatch": "refused"}), flush=True)
            continue
        owners = [item for item in rows if item.instance_id == OWNER]
        if not owners:
            failures.append((name, "canonical owner silently missing"))
        for item in owners:
            if item.seat_type != "principal":
                failures.append((name, "canonical owner returned with projection role", item.seat_type))
        print(json.dumps({"reader": name, "owner_roles": [item.seat_type for item in owners]}), flush=True)
    try:
        wrong_seat_rows = relay.resolve(root, seat="master")
    except relay.RelayError:
        wrong_seat_rows = []
    incorrect_matches = [item.instance_id for item in wrong_seat_rows if item.instance_id == OWNER]
    print(json.dumps({"reader": "resolve_master", "incorrect_owner_matches": incorrect_matches}), flush=True)
    failures.extend(("resolve_master", "canonical principal returned as master", item) for item in incorrect_matches)
    assert not failures, failures


def canonical_retirement_failure(root):
    bind(root)
    original = relay._save_principal_authority_record
    def fail(corpus, record):
        raise OSError("injected canonical retirement commit failure")
    relay._save_principal_authority_record = fail
    refused = False
    try:
        relay.retire(root, OWNER)
    except Exception:
        refused = True
    finally:
        relay._save_principal_authority_record = original
    assert refused, "retirement silently succeeded after its canonical lifecycle write failed"

def retirement_projection_failure(root):
    bind(root)
    original = relay.save_instance
    def fail(corpus, instance):
        if instance.instance_id == OWNER and instance.status == "retired":
            raise OSError("injected retired projection write failure")
        return original(corpus, instance)
    relay.save_instance = fail
    try:
        relay.retire(root, OWNER)
    except Exception:
        pass
    finally:
        relay.save_instance = original
    failures = []
    for name, reader in [
        ("load", lambda: [relay.load_instance(root, OWNER)]),
        ("list", lambda: relay.list_instances(root)),
        ("resolve", lambda: relay.resolve(root, seat="principal")),
    ]:
        try:
            rows = reader()
        except relay.RelayError:
            print(json.dumps({"reader": name, "retired_projection_failure": "refused"}), flush=True)
            continue
        statuses = [row.status for row in rows if row.instance_id == OWNER]
        print(json.dumps({"reader": name, "post_retirement_statuses": statuses}), flush=True)
        failures.extend((name, status) for status in statuses if status != "retired")
    assert not failures, ("public reader returns a non-retired owner after canonical retirement and failed projection", failures)

if __name__ == "__main__":
    mp.set_start_method("fork")
    failed = []
    with tempfile.TemporaryDirectory(prefix="zeo-principal-recovery-proof-") as temp:
        base = pathlib.Path(temp)
        for name, check in [
            ("crash_after_canonical_commit", crash_recovery),
            ("retired_projection_loss", retired_row_loss),
            ("missing_projection_redirect", reject_redirect),
            ("present_projection_mismatch", present_row_mismatch),
            ("present_projection_role_mismatch", present_row_role_mismatch),
            ("canonical_retirement_failure", canonical_retirement_failure),
            ("retirement_projection_failure", retirement_projection_failure),
        ]:
            try:
                check(fresh(base, name))
                print(json.dumps({"check": name, "state": "PASS"}), flush=True)
            except Exception as exc:
                failed.append(name)
                print(json.dumps({"check": name, "state": "FAIL", "error": repr(exc)}), flush=True)
    raise SystemExit(1 if failed else 0)
