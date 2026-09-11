"""PROVES: same-decider regrant cannot revive a stale native session projection.
PAID-FAILURE: canonical-only rebind plus raw-row promotion can restore old routing.
proven-at: PENDING isolated execution against the completed lifecycle implementation.
"""
from __future__ import annotations

import copy

import pytest

from zero_employee import relay
from zero_employee.scaffold import init_corpus


@pytest.mark.parametrize("stale_native", [None, "terminal-old"])
def test_same_decider_regrant_preserves_canonical_native_binding(tmp_path, monkeypatch, stale_native):
    root = tmp_path / "org"
    init_corpus(root)
    relay.bootstrap_principal_authority(
        root,
        instance_id="principal-one",
        runtime="claude",
        write_authority="workspace-write",
        confirmed_sole_binding=True,
        thread_id="original-thread",
    )
    relay.rebind_decider_native_session(
        root,
        "principal-one",
        expected_authority_generation=1,
        expected_prior_native_session_name=None,
        native_session_name="terminal-old",
    )
    rebound = relay.rebind_decider_native_session(
        root,
        "principal-one",
        expected_authority_generation=1,
        expected_prior_native_session_name="terminal-old",
        native_session_name="terminal-new",
    )
    bound_at = rebound["decider_native_session_bound_at"]
    assert bound_at is not None

    # Deliberate stale-projection fault at the storage read boundary.
    # The canonical authority record is untouched by this injection.
    raw_load = relay._load_instance_raw

    def stale_projection(corpus, instance_id):
        inst = raw_load(corpus, instance_id)
        if instance_id == "principal-one":
            return inst.model_copy(update={"native_session_name": stale_native})
        return inst

    with monkeypatch.context() as fault:
        fault.setattr(relay, "_load_instance_raw", stale_projection)
        relay.promote_principal_authority(
            root,
            instance_id="principal-one",
            write_authority="workspace-write",
            confirmed_reviewed_handoff=True,
        )

    current = relay._load_principal_authority_record(root)
    assert current["decider_instance_id"] == "principal-one"
    assert current["decider_native_session_name"] == "terminal-new"
    assert current["decider_native_session_bound_at"] == bound_at
    assert relay._decider_authority_generation(current) == 2
    assert relay.load_instance(root, "principal-one").native_session_name == "terminal-new"

    before = copy.deepcopy(current)
    with pytest.raises(relay.RelayError):
        relay.rebind_decider_native_session(
            root,
            "principal-one",
            expected_authority_generation=1,
            expected_prior_native_session_name="terminal-new",
            native_session_name="terminal-third",
        )
    assert relay._load_principal_authority_record(root) == before

    with pytest.raises(relay.RelayError):
        relay.rebind_decider_native_session(
            root,
            "principal-one",
            expected_authority_generation=2,
            expected_prior_native_session_name="terminal-old",
            native_session_name="terminal-third",
        )
    assert relay._load_principal_authority_record(root) == before


@pytest.mark.parametrize("invalid_native", ["", " ", "two names", "terminal\nnext", "terminal\tother"])
def test_bootstrap_rejects_invalid_native_before_authority_write(tmp_path, invalid_native):
    root = tmp_path / "org"
    init_corpus(root)
    before = copy.deepcopy(relay._load_principal_authority_record(root))
    with pytest.raises(relay.RelayError):
        relay.bootstrap_principal_authority(
            root,
            instance_id="principal-invalid",
            runtime="claude",
            write_authority="workspace-write",
            confirmed_sole_binding=True,
            thread_id="original-thread",
            native_session_name=invalid_native,
        )
    assert relay._load_principal_authority_record(root) == before
    assert all(row.instance_id != "principal-invalid" for row in relay.list_instances(root))


def test_list_reconstructs_current_native_binding_when_decider_row_is_unavailable(tmp_path, monkeypatch):
    root = tmp_path / "org"
    init_corpus(root)
    relay.bootstrap_principal_authority(
        root,
        instance_id="principal-one",
        runtime="claude",
        write_authority="workspace-write",
        confirmed_sole_binding=True,
        thread_id="original-thread",
    )
    rebound = relay.rebind_decider_native_session(
        root,
        "principal-one",
        expected_authority_generation=1,
        expected_prior_native_session_name=None,
        native_session_name="terminal-new",
    )
    raw_list = relay._list_instances_raw

    def missing_projection(corpus):
        return [row for row in raw_list(corpus) if row.instance_id != "principal-one"]

    monkeypatch.setattr(relay, "_list_instances_raw", missing_projection)
    rows = relay.list_instances(root)
    principals = [row for row in rows if row.instance_id == "principal-one"]
    assert len(principals) == 1
    assert principals[0].native_session_name == "terminal-new"
    assert principals[0].native_session_bound_at.isoformat() == rebound["decider_native_session_bound_at"]
    assert principals[0].write_authority == "workspace-write"
