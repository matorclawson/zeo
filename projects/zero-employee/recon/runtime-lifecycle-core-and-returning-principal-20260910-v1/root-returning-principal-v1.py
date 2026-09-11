"""PROVES: returning principals never resurrect superseded terminal bindings.
PAID-FAILURE: non-current does not imply never previously current.
proven-at: PENDING isolated execution.
"""
import pytest

from zero_employee import relay
from zero_employee.scaffold import init_corpus


@pytest.mark.parametrize("departure", ["demotion", "successor"])
def test_returning_principal_does_not_resurrect_superseded_terminal(tmp_path, departure):
    root = tmp_path / "org"
    init_corpus(root)
    relay.bootstrap_principal_authority(
        root,
        instance_id="principal-a",
        runtime="codex",
        write_authority="workspace-write",
        confirmed_sole_binding=True,
        thread_id="thread-a",
        native_session_name="terminal-obsolete",
    )
    relay._rebind_decider_native_session_core(
        root,
        "principal-a",
        expected_authority_generation=1,
        expected_prior_native_session_name="terminal-obsolete",
        native_session_name="terminal-current",
    )
    if departure == "demotion":
        relay.promote_principal_authority(
            root, instance_id="principal-a", write_authority="none",
            confirmed_reviewed_handoff=True,
        )
        prior = None
    else:
        relay.register(root, seat="principal", instance_id="principal-b",
                       runtime="codex", thread_id="thread-b")
        relay.promote_principal_authority(
            root, instance_id="principal-b", write_authority="workspace-write",
            confirmed_reviewed_handoff=True, supersedes_instance_id="principal-a",
        )
        prior = "principal-b"
    relay.promote_principal_authority(
        root, instance_id="principal-a", write_authority="workspace-write",
        confirmed_reviewed_handoff=True, supersedes_instance_id=prior,
    )
    record = relay._load_principal_authority_record(root)
    assert record["decider_instance_id"] == "principal-a"
    assert record["decider_native_session_name"] != "terminal-obsolete", (
        "Returning authority silently revived a superseded routing value. "
        "Require an explicit fresh binding or preserve validated current evidence."
    )
