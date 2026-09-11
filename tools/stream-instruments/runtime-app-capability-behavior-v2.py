# PROVES: Pure capability invocation and bounded legacy or route-contract mismatches without provider effects.
# PAID-FAILURE: Package imports and JSON success wrappers were mistaken for governed runtime interoperability.
# proven-at: zeocreator@d5313c6eb378f811064dde1b2aee24e5c88e5417 and source-inventory-v1.json pinned peers
"""Bounded recon probes; synthetic inputs, no provider effects or live stores."""
import json
import sys
from pathlib import Path

mode = sys.argv[1]
root = Path(sys.argv[2]).resolve() if len(sys.argv) > 2 else Path(__file__).parent
out = {"probe": mode, "live_provider_effects": False}

if mode == "creator":
    from zeo_creator.registry import capability_registry
    from zeo_creator.runtime import make_context
    from zeo_core.tools import invoke_sync
    registry = capability_registry()
    cap = registry.get("creator.plan_content_portfolio@1.0.0")
    request = cap.request_model.model_validate(cap.definition.examples[0].request)
    result = invoke_sync(cap, request, make_context(capability_name=cap.definition.id.canonical()))
    invalid = request.model_dump(mode="json")
    invalid["profiles"] = []
    rejected = invoke_sync(cap, invalid, make_context(capability_name=cap.definition.id.canonical()))
    out.update(capabilities=len(registry.list_all()), valid_status=str(result.status.value),
               assignment_count=len(result.data.plan.assignments), invalid_status=rejected.status.value,
               invalid_outcome=rejected.outcome.value)
    assert out["capabilities"] == 29 and out["valid_status"] == "success"
    assert out["invalid_outcome"] == "guard_rejected"

elif mode == "tutorial":
    from quacktutorial.tools.core import IngestTool
    from quacktutorial import notebook
    from zeo_core.tools.adapter import tool_to_capability, ToolAdapterError
    try:
        tool_to_capability(IngestTool())
    except ToolAdapterError as exc:
        out["canonical_adaptation_refusal"] = str(exc)
    else:
        raise AssertionError("legacy Any response unexpectedly admitted")
    class FailingClient:
        def __init__(self, *args, **kwargs):
            pass
        def execute(self):
            raise RuntimeError("synthetic execution failure")
    notebook.NotebookClient = FailingClient
    value = notebook.NotebookNode(cells=[])
    returned = notebook.execute_notebook(value, root)
    out["execution_exception_returns_same_notebook"] = returned is value
    assert returned is value

elif mode == "video":
    from quackvideo import cli
    from zeo_core.contracts import CapabilityResult
    from typer.testing import CliRunner
    class Runner:
        result = CapabilityResult.skip(reason="Human approval required", code="QC_REVIEW_REQUIRED")
        def __init__(self, *args, **kwargs):
            pass
        def run_until(self, *args, **kwargs):
            return [self.result]
    cli.WorkflowRunner = Runner
    runner = CliRunner()
    results = []
    for result in [Runner.result, CapabilityResult.fail(msg="synthetic failure", code="QC_SYNTHETIC")]:
        Runner.result = result
        response = runner.invoke(cli.app, ["--json", "run", "episode_synthetic", "--workspace", str(root)])
        results.append({"domain_status":result.status.value, "exit":response.exit_code,
                        "stdout":json.loads(response.stdout)})
    out["results"] = results
    assert results[0]["exit"] == 0 and results[0]["stdout"]["ok"] is True
    assert results[1]["exit"] == 1 and results[1]["stdout"]["ok"] is True

elif mode == "newsroom":
    from tests.test_service import _request
    from tests.test_authorized_boundary import NOW, WINDOW, _portfolio, _read_grant
    from zeo_newsroom.api import create_app
    from zeo_newsroom.fake_integration import FakeRuntimeAuthority
    from zeo_newsroom.storage import NewsroomRepository
    from zeo_newsroom.service_contracts import StartCollectionRunRequest
    from zeo_newsroom.service_registry import capability_registry
    from pydantic import ValidationError
    from datetime import timedelta
    authority = FakeRuntimeAuthority()
    grant = _read_grant(authority, authorization_id="authorization_recon",
                        attempt_ref="attempt_recon", expires_at=NOW + timedelta(minutes=10))
    grant = grant.model_copy(update={"signature":"synthetic-invalid-signature"})
    command = StartCollectionRunRequest(command_id="command_recon", idempotency_key="recon:admission",
        run_id="run_authorized", portfolio=_portfolio(), window=WINDOW,
        grants={"source_wire":grant}, requested_at=NOW)
    repository = NewsroomRepository("sqlite+pysqlite:///:memory:")
    repository.create_schema()
    app = create_app(repository=repository, authorization_verifier=authority, auth_token="synthetic-test-token")
    try:
        _request(app, "POST", "/v1/collection-runs", headers={"Authorization":"Bearer synthetic-test-token"},
                 json=command.model_dump(mode="json"))
    except PermissionError:
        out["versioned_route_invalid_signature"] = "REFUSED"
    else:
        raise AssertionError("versioned route accepted synthetic invalid signature")
    response = _request(app, "POST", "/ops/newsroom.start_collection@1.0.0",
        headers={"Authorization":"Bearer synthetic-test-token"}, json=command.model_dump(mode="json"))
    out["generic_route_http"] = response.status_code
    out["generic_route_body"] = response.json()
    assert response.status_code == 200
    out["scope_of_observation"] = "Queue admission only; no worker or provider executed. Later collector validation is not bypassed by this probe."
    examples = []
    for cap in capability_registry().list_all():
        try:
            cap.request_model.model_validate(cap.definition.examples[0].request)
        except ValidationError:
            examples.append({"id":cap.definition.id.canonical(), "example_valid":False,
                             "declared_services":sorted(cap.definition.requirements.services)})
    out["examples"] = examples
    repository.close()

else:
    raise ValueError("unknown probe")

print(json.dumps(out, indent=2, default=str))
