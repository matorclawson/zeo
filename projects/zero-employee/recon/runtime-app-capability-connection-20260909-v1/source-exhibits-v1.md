# Hard-byte exhibits for the runtime app capability connection

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Every excerpt is read with `git show <full-SHA>:<path>` from the immutable local object database. Line numbers refer to that blob, not a moving worktree. Full file hashes and object IDs are in `source-exhibits-v1.json`. These excerpts are evidence, not implementation approval.

<a id="e01"></a>

## E01 — Canonical Zeocore capability contract

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/contracts/capabilities/manifest.py` · Git blob `5b7bf60af42adac9f6804d7ff33acaa44093c21c`

```text
19: from zeo_core.contracts.common.versions import CAPABILITY_MANIFEST_SCHEMA_VERSION
20: 
21: 
22: class CapabilityManifest(BaseModel):
23:     """
24:     Discovery document for a capability.
25: 
26:     Availability is evaluated against runner-supplied context and is never a
27:     permanent property of this manifest.
28:     """
29: 
30:     model_config = ConfigDict(frozen=True, extra="forbid")
31: 
32:     schema_version: str = CAPABILITY_MANIFEST_SCHEMA_VERSION
33:     id: CapabilityId
34:     description: str
35:     request_schema: dict[str, Any]
36:     response_schema: dict[str, Any]
37:     examples: tuple[CapabilityExample, ...]
38:     error_codes: frozenset[str]
39:     effects: CapabilityEffects
40:     requirements: CapabilityRequirements
41:     tags: frozenset[str]
42:     metadata: Mapping[str, JsonValue]
43:     deprecation: CapabilityDeprecation
44:     projection_name: str | None = None
45: 
46:     @classmethod
47:     def from_definition(cls, definition: CapabilityDefinition) -> CapabilityManifest:
48:         return cls(
49:             schema_version=CAPABILITY_MANIFEST_SCHEMA_VERSION,
50:             id=definition.id,
51:             description=definition.description,
52:             request_schema=definition.request_schema,
53:             response_schema=definition.response_schema,
54:             examples=definition.examples,
55:             error_codes=definition.error_codes,
56:             effects=definition.effects,
57:             requirements=definition.requirements,
58:             tags=definition.tags,
59:             metadata=dict(definition.metadata),
60:             deprecation=definition.deprecation,
61:             projection_name=definition.projection_name,
62:         )
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/contracts/capabilities/metadata.py` · Git blob `8007c96a754b087c7575d431772ec08245764efe`

```text
61: 
62:     @field_validator("kinds")
63:     @classmethod
64:     def _non_empty_kinds(cls, value: frozenset[EffectKind]) -> frozenset[EffectKind]:
65:         if not value:
66:             raise ValueError("effects.kinds must declare at least one EffectKind")
67:         return value
68: 
69:     @model_validator(mode="after")
70:     def _resource_keys_match_mode(self) -> CapabilityEffects:
71:         if (
72:             self.concurrency == ConcurrencyMode.SERIAL_PER_RESOURCE
73:             and not self.resource_key_fields
74:         ):
75:             raise ValueError(
76:                 "SERIAL_PER_RESOURCE requires resource_key_fields over validated input"
77:             )
78:         if (
79:             self.concurrency != ConcurrencyMode.SERIAL_PER_RESOURCE
80:             and self.resource_key_fields
81:         ):
82:             raise ValueError(
83:                 "resource_key_fields are only valid with SERIAL_PER_RESOURCE"
84:             )
85:         return self
86: 
87: 
88: class NetworkRequirement(BaseModel):
89:     """Network need without host secrets or ambient probing."""
90: 
91:     model_config = ConfigDict(frozen=True, extra="forbid")
92: 
93:     required: bool = False
94:     hosts: frozenset[str] = frozenset()
95: 
96: 
97: class FilesystemRequirement(BaseModel):
98:     """Filesystem need declared as roles, not ambient host paths."""
99: 
100:     model_config = ConfigDict(frozen=True, extra="forbid")
101: 
102:     read: bool = False
103:     write: bool = False
104:     roles: tuple[str, ...] = ()
105: 
106: 
107: class CapabilityRequirements(BaseModel):
108:     """Inspectable dependencies. Credential names only — never secret values."""
109: 
110:     model_config = ConfigDict(frozen=True, extra="forbid")
111: 
112:     services: frozenset[str] = frozenset()
113:     credentials: frozenset[str] = frozenset()
114:     binaries: frozenset[str] = frozenset()
115:     network: NetworkRequirement = Field(default_factory=NetworkRequirement)
116:     filesystem: FilesystemRequirement = Field(default_factory=FilesystemRequirement)
117: 
118: 
119: class CapabilityDeprecation(BaseModel):
120:     """Optional deprecation status on a definition/manifest."""
121: 
122:     model_config = ConfigDict(frozen=True, extra="forbid")
123: 
124:     deprecated: bool = False
125:     successor: str | None = None
126:     note: str | None = None
127: 
128:     @model_validator(mode="after")
129:     def _successor_only_when_deprecated(self) -> CapabilityDeprecation:
130:         if not self.deprecated and (self.successor or self.note):
131:             raise ValueError("successor/note require deprecated=True")
132:         return self
133: 
134: 
135: def unique_examples(
136:     examples: tuple[CapabilityExample, ...],
137: ) -> tuple[CapabilityExample, ...]:
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/contracts/capabilities/identity.py` · Git blob `a29eda3ece4b5b85b9f3467ac7cb26588a5454f8`

```text
1: """
2: Capability identity: immutable namespace, name, and semantic version.
3: 
4: Canonical string form: <namespace>.<name>@<version>
5: Example: google.calendar.event.create@1.0.0
6: """
7: 
```

```text
72:         """Parse a canonical identity string."""
73:         match = _CANONICAL_RE.match(value)
74:         if match is None:
75:             raise ValueError(
76:                 f"capability id must look like 'namespace.name@1.0.0', got {value!r}"
77:             )
78:         version = match.group("version")
79:         if not _SEMVER_RE.match(version):
80:             raise ValueError(f"version must be a semantic version, got {version!r}")
```

<a id="e02"></a>

## E02 — Invocation and receipt are distinct from authority

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/tools/invoke.py` · Git blob `48394d79c816607ef869644e5c8d2773fb32bb25`

```text
161:             outcome=CapabilityOutcome.guard_rejected,
162:         )
163:     return CapabilityResult.fail(
164:         msg=f"Unexpected {type(exc).__name__}: {exc}",
165:         code="ZEO_CAP_UNEXPECTED",
166:         exception=exc if isinstance(exc, Exception) else None,
167:         outcome=CapabilityOutcome.unexpected_exception,
168:     )
169: 
170: 
171: def invoke_sync(
172:     capability: BoundCapability, request: BaseModel, ctx: ToolContext
173: ) -> CapabilityResult[Any]:
174:     if context_cancellation(ctx).is_cancelled():
175:         return CapabilityResult.fail(
176:             msg="Caller cancellation observed",
177:             code="ZEO_CAP_CANCELLED",
178:             outcome=CapabilityOutcome.cancelled,
179:         )
180:     if not isinstance(request, capability.request_model):
181:         try:
182:             request = capability.request_model.model_validate(
183:                 request if isinstance(request, dict) else request
184:             )
185:         except ValidationError as exc:
186:             return _exception_result(exc)
187: 
188:     guard = _run_guards(capability, request)
189:     if not guard.ok:
190:         return CapabilityResult.fail(
191:             msg=guard.message or "Request rejected by guard",
192:             code=guard.code or "ZEO_CAP_GUARD_REJECTED",
193:             outcome=CapabilityOutcome.guard_rejected,
194:             metadata={"issues": [i.model_dump() for i in guard.issues]},
195:         )
196: 
197:     if not capability.is_available(ctx):
198:         missing = missing_requirements(capability.definition, ctx)
199:         return CapabilityResult.unavailable(
200:             reason=(
201:                 "Capability unavailable; missing: " + (", ".join(missing) or "unknown")
202:             ),
203:         )
204: 
205:     try:
206:         raw = capability._fn(request, ctx)
207:         if inspect.isawaitable(raw):
208:             return CapabilityResult.fail(
209:                 msg="Async capability invoked with invoke_sync",
210:                 code="ZEO_CAP_INVALID_RETURN",
211:                 outcome=CapabilityOutcome.invalid_return,
212:             )
213:         return _normalize_return(
214:             raw, cancelled=context_cancellation(ctx).is_cancelled()
215:         )
216:     except BaseException as exc:  # noqa: BLE001 -- convert to structured result
217:         if context_cancellation(ctx).is_cancelled():
218:             return CapabilityResult.fail(
219:                 msg="Caller cancellation observed",
220:                 code="ZEO_CAP_CANCELLED",
221:                 exception=exc if isinstance(exc, Exception) else None,
222:                 outcome=CapabilityOutcome.cancelled,
223:             )
224:         return _exception_result(exc)
225: 
226: 
227: async def invoke_async(
228:     capability: BoundCapability, request: BaseModel, ctx: ToolContext
```

```text
286: ) -> CapabilityInvocationRecord:
287:     extra = ctx.get_service(SERVICE_REDACTION_PATHS)
288:     extra_paths = (
289:         frozenset(extra)
290:         if isinstance(extra, (set, frozenset, list, tuple))
291:         else frozenset()
292:     )
293:     dumped = request.model_dump(mode="json")
294:     redacted_request, request_redactions = redact_value(dumped, extra_paths=extra_paths)
295:     result_dump = result.model_dump(mode="json")
296:     redacted_result, result_redactions = redact_value(
297:         result_dump, extra_paths=extra_paths
298:     )
299:     sink = context_artifacts(ctx)
300:     refs = tuple(sink.refs) if isinstance(sink, RecordingArtifactSink) else ()
301:     from datetime import datetime
302: 
303:     return CapabilityInvocationRecord(
304:         invocation_id=invocation_id,
305:         capability_id=capability.definition.id,
306:         request_digest=digest_payload(redacted_request),
307:         started_at=started_at
308:         if isinstance(started_at, datetime)
309:         else context_clock(ctx).now(),
310:         ended_at=ended_at
311:         if isinstance(ended_at, datetime)
312:         else context_clock(ctx).now(),
313:         outcome=result.outcome or CapabilityOutcome.integration_failure,
314:         status=result.status,
315:         error_code=result.machine_message,
316:         artifact_refs=refs,
317:         result_digest=digest_payload(redacted_result),
318:         redactions=request_redactions + result_redactions,
319:     )
320: 
321: 
322: def resource_coordination_key(
323:     capability: BoundCapability, request: BaseModel
324: ) -> str | None:
325:     return coordination_key(request, capability.definition.effects.resource_key_fields)
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/contracts/capabilities/invocation.py` · Git blob `582fa118f48ce3862fe34ab0d73c33245c8052dd`

```text
24:     "authorization",
25:     "cookie",
26:     "credential",
27:     "oauth",
28: )
29: 
30: 
31: class CapabilityInvocationRecord(BaseModel):
32:     """
33:     Serializable evidence a runner may persist.
34: 
35:     Not an organizational execution receipt. Runners supply invocation_id,
36:     timestamps, authorization context, storage, and trace linkage.
37:     """
38: 
39:     model_config = ConfigDict(frozen=True, extra="forbid")
40: 
41:     invocation_id: str = Field(default_factory=generate_invocation_id)
42:     capability_id: CapabilityId
43:     request_digest: str
44:     started_at: datetime
45:     ended_at: datetime
46:     outcome: CapabilityOutcome
47:     status: CapabilityStatus
48:     error_code: str | None = None
49:     artifact_refs: tuple[ArtifactRef, ...] = ()
50:     result_digest: str | None = None
51:     redactions: tuple[str, ...] = ()
52: 
53:     @field_validator("request_digest", "result_digest")
54:     @classmethod
55:     def _digest_format(cls, value: str | None) -> str | None:
56:         if value is None:
57:             return value
58:         if len(value) != 64 or any(c not in "0123456789abcdef" for c in value):
59:             raise ValueError("digests must be lowercase hex SHA-256")
60:         return value
61: 
62: 
63: def canonical_json(value: object) -> str:
64:     """Deterministic JSON for digests (sorted keys, compact)."""
65:     return json.dumps(value, sort_keys=True, separators=(",", ":"), default=str)
66: 
67: 
68: def digest_payload(value: object) -> str:
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/contracts/envelopes/result.py` · Git blob `69d8b90c255c1898e775d97f284e5e1cc897dc75`

```text
24: OUTCOME_TO_STATUS: dict[CapabilityOutcome, CapabilityStatus] = {
25:     CapabilityOutcome.success: CapabilityStatus.success,
26:     CapabilityOutcome.policy_skipped: CapabilityStatus.skipped,
27:     CapabilityOutcome.unavailable: CapabilityStatus.skipped,
28:     CapabilityOutcome.guard_rejected: CapabilityStatus.error,
29:     CapabilityOutcome.integration_failure: CapabilityStatus.error,
30:     CapabilityOutcome.invalid_return: CapabilityStatus.error,
31:     CapabilityOutcome.unexpected_exception: CapabilityStatus.error,
32:     CapabilityOutcome.cancelled: CapabilityStatus.error,
33: }
```

<a id="e03"></a>

## E03 — Existing HTTP and MCP use one explicit registry

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/tools/operations.py` · Git blob `404c2ad406854010218890339a796ed4acfa5e3b`

```text
1: """Bind a BoundCapability into OperationRegistry for HTTP/MCP adapters."""
2: 
3: from __future__ import annotations
4: 
5: from typing import Any
6: 
7: from pydantic import BaseModel
8: 
9: from zeo_core.core.registry import OperationRegistry
10: from zeo_core.tools.context import ToolContext
11: from zeo_core.tools.invoke import BoundCapability, invoke_async, invoke_sync
12: 
13: 
14: def register_capability_operation(
15:     capability: BoundCapability,
16:     *,
17:     registry: OperationRegistry,
18:     context_factory: Any,  # noqa: ANN401 -- runner-supplied ToolContext factory
19:     name: str | None = None,
20:     description: str | None = None,
21:     tags: list[str] | None = None,
22: ) -> str:
23:     """
24:     Expose one capability as an Operation.
25: 
26:     The request model is the capability's Pydantic model — not a second
27:     handwritten schema. HTTP and MCP both read OperationRegistry.
28:     """
29:     op_name = name or capability.definition.id.canonical()
30:     request_model = capability.request_model
31: 
32:     async def _invoke(request: BaseModel) -> dict[str, Any]:
33:         ctx = context_factory(capability)
34:         if not isinstance(ctx, ToolContext):
35:             raise TypeError("context_factory must return ToolContext")
36:         if capability.is_async:
37:             result = await invoke_async(capability, request, ctx)
38:         else:
39:             result = invoke_sync(capability, request, ctx)
40:         return result.model_dump(mode="json")
41: 
42:     registry.register(
43:         name=op_name,
44:         callable_=_invoke,
45:         request_model=request_model,
46:         response_model=None,
47:         description=description or capability.definition.description,
48:         tags=tags or sorted(capability.definition.tags),
49:     )
50:     return op_name
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/adapters/http/routes/operations.py` · Git blob `a23a47ca3f68c2a97730c99d95874445c4fa436d`

```text
21: 
22: @router.get("", dependencies=[Depends(require_auth)])
23: def list_operations(
24:     registry: Annotated[OperationRegistry, Depends(get_registry)],
25:     tags: list[str] | None = None,
26: ) -> dict[str, Any]:
27:     """
28:     List all registered _ops.
29: 
30:     Args:
31:         registry: Operation registry (injected)
32:         tags: Optional tags to filter by
33: 
34:     Returns:
35:         List of operation names and metadata
36:     """
37:     op_names = registry.list_operations(tags=tags)
38: 
39:     operations = []
40:     for name in op_names:
41:         op = registry.get(name)
42:         if op:
43:             operations.append(
44:                 {
45:                     "name": op.name,
46:                     "description": op.description,
47:                     "tags": op.tags,
48:                 }
49:             )
50: 
```

```text
92: 
93:     except ValidationError as e:
94:         # Pydantic validation errors
95:         raise HTTPException(
96:             status_code=400,
97:             detail={
98:                 "error": {
99:                     "code": "VALIDATION_ERROR",
100:                     "message": "Request validation failed",
101:                     "details": e.errors(),
102:                 }
103:             },
104:         ) from e
105: 
106:     except Exception as e:
107:         # All other errors
108:         raise HTTPException(
109:             status_code=500,
110:             detail={
111:                 "error": {
112:                     "code": "OPERATION_FAILED",
113:                     "message": f"Operation execution failed: {str(e)}",
114:                     "details": {
115:                         "op_name": op_name,
116:                         "error_type": type(e).__name__,
117:                     },
118:                 }
119:             },
120:         ) from e
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/adapters/mcp/server.py` · Git blob `eff218f078ba821e010eaa6a272c79ab8ab30375`

```text
1: """
2: MCP server that exposes zeo_core.core.registry.OperationRegistry as MCP tools.
3: 
4: Mirrors adapters/http/routes/operations.py's own list-and-invoke shape:
5: that route lists registered operations at GET /ops and invokes one at
6: POST /ops/{op_name}; this module lists them via MCP's list_tools and
7: invokes one via MCP's call_tool. Both read the SAME OperationRegistry --
8: no parallel registration mechanism, per the operator's own directive.
9: 
10: Like adapters/http, the registry this server reads is empty by default.
11: Register operations into it first (directly via
12: zeo_core.core.registry.OperationRegistry.register, or mechanically for any
13: BaseZeoTool via zeo_core.adapters.mcp.register_tool) before create_server()
14: has anything to expose.
15: """
16: 
17: from __future__ import annotations
18: 
```

```text
92: def create_server(
93:     registry: OperationRegistry | None = None,
94:     *,
95:     name: str = "zeocore",
96:     version: str = _zeo_core_version,
97: ) -> MCPServer:
98:     """
99:     Create an MCP server exposing every operation currently in the registry.
100: 
101:     Args:
102:         registry: Registry to expose. Defaults to the global registry
103:             (get_registry()), same default adapters/http uses.
104:         name: MCP server name advertised to clients.
105:         version: MCP server version advertised to clients.
106: 
107:     Returns:
108:         A configured MCPServer with one MCP tool per registered operation,
109:         named after the operation (dots replaced with underscores, since
110:         MCP tool names are conventionally identifier-shaped).
111: 
112:     Note:
113:         This snapshots the registry's operations at call time. Register
114:         operations (directly, or via adapters.mcp.register_tool) BEFORE
115:         calling create_server(), the same ordering adapters/http's
116:         create_app() -> lifespan requires for its own registry read.
117:     """
118:     reg = registry if registry is not None else get_registry()
119:     server: MCPServer = MCPServer(name, version=version)
120: 
121:     for op_name in reg.list_operations():
122:         op = reg.get_or_error(op_name)
123:         server.add_tool(
124:             _make_tool_function(op),
125:             name=op.name.replace(".", "_"),
126:             description=op.description or f"Invoke the '{op.name}' zeocore operation.",
127:         )
128: 
129:     logger.info(
130:         f"MCP server '{name}' created with {len(reg.list_operations())} tool(s)"
131:     )
132:     return server
133: 
134: 
135: def run(
136:     registry: OperationRegistry | None = None,
137:     *,
138:     name: str = "zeocore",
139:     version: str = _zeo_core_version,
140: ) -> None:
141:     """
142:     Create a server from the registry and run it over stdio.
143: 
144:     stdio is the transport Claude Code, Cursor, and most MCP-native coding
145:     agents speak by default -- this is the zero-config path for "point an
146:     agent at zeocore's tools". For HTTP/SSE transports, build the server
147:     with create_server() and call its own run_streamable_http_async() /
148:     run_sse_async() directly; this convenience wrapper only covers stdio.
149:     """
150:     server = create_server(registry, name=name, version=version)
151:     server.run()
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/adapters/http/app.py` · Git blob `13b6617d4f90a519b0eb035abc165103cfce4722`

```text
39:     """
40:     Lifespan context manager for startup/shutdown.
41: 
42:     Handles initialization and cleanup of resources like job runners.
43:     Skips initialization if dependencies already injected (for testing).
44:     """
45:     logger.info("Starting HTTP adapter")
46: 
47:     # Check if dependencies already injected (test mode)
48:     if not hasattr(app.state, "registry"):
49:         # Initialize job system
50:         cfg: HttpAdapterConfig = app.state.cfg
51:         registry = get_registry()
52:         store = InMemoryJobStore()
53:         runner = ThreadPoolJobRunner(
54:             registry=registry,
55:             store=store,
56:             max_workers=cfg.max_workers,
57:             hmac_secret=cfg.hmac_secret,
58:         )
59: 
60:         # Store in app state
61:         app.state.job_store = store
62:         app.state.job_runner = runner
```

<a id="e04"></a>

## E04 — Creator packaging, 29 capabilities and discovery-only CLI

`creator@d5313c6eb378f811064dde1b2aee24e5c88e5417` · `pyproject.toml` · Git blob `42663a10b4772d48ee8a3846f0239bac15281b75`

```text
5: [project]
6: name = "zeocreator"
7: version = "0.5.3"
8: description = "Provider-neutral continuous editorial and creator operations built on Zeocore"
9: readme = "README.md"
10: requires-python = ">=3.14"
11: license = "MIT"
12: authors = [{ name = "ProfRodAI" }]
13: maintainers = [{ name = "ProfRodAI" }]
14: keywords = ["creator-operations", "editorial-operations", "newsroom", "zeocore", "pydantic"]
15: classifiers = [
16:   "Development Status :: 3 - Alpha",
17:   "License :: OSI Approved :: MIT License",
18:   "Programming Language :: Python :: 3",
19:   "Programming Language :: Python :: 3.14",
20:   "Typing :: Typed",
21: ]
22: dependencies = [
23:   "zeocore==0.9.0",
24:   "pydantic>=2.6.0",
25:   "rfc8785==0.1.4",
26:   "rich>=13.8.0",
27:   "typer>=0.27.1",
28: ]
29: 
30: [project.urls]
31: Homepage = "https://github.com/profrodai/zeocreator"
32: Repository = "https://github.com/profrodai/zeocreator"
33: Documentation = "https://profrodai.github.io/zeocreator/"
34: Issues = "https://github.com/profrodai/zeocreator/issues"
35: 
36: [project.scripts]
37: zeo-creator = "zeo_creator.cli:main"
38: 
39: [dependency-groups]
40: dev = [
41:   "mkdocs-material>=9.7.2",
42:   "mkdocstrings[python]>=1.0.4",
43:   "pytest>=7.0.0",
```

`creator@d5313c6eb378f811064dde1b2aee24e5c88e5417` · `src/zeo_creator/registry.py` · Git blob `b9a1c86f3bf125e7c08ec6afe40e69542c765c58`

```text
1: """Explicit capability discovery catalog for any controlling runner."""
2: 
3: from zeo_core.adapters.llm_tools import OpenAIFunctionTool, project_openai_tool
4: from zeo_core.contracts import CapabilityManifest
5: from zeo_core.tools import BoundCapability, CapabilityRegistry, bound_capability_of
6: 
7: from zeo_creator.capabilities import (
8:     assess_email_program,
9:     assess_performance,
10:     build_story_dossier,
11:     compose_commentary,
```

```text
39: CAPABILITIES: tuple[BoundCapability, ...] = tuple(
40:     bound_capability_of(item)
41:     for item in (
42:         research_synthesis,
43:         extract_editorial_signals,
44:         update_story_revisions,
45:         build_story_dossier,
46:         plan_editorial_agenda,
47:         plan_edition,
48:         identify_engagement_opportunities,
49:         compose_commentary,
50:         review_commentary,
51:         plan_newsletter_issue,
52:         compose_newsletter_issue,
53:         review_newsletter_issue,
54:         compose_news_article,
55:         review_news_article,
56:         prepare_correction,
57:         plan_content_portfolio,
58:         create_content_brief,
59:         validate_delivery,
60:         prepare_distribution,
61:         assess_performance,
62:         plan_email_campaign,
63:         plan_email_sequence,
64:         plan_email_message,
65:         compose_email_message,
66:         review_email_message,
67:         prepare_email_delivery,
68:         finalize_email_campaign,
69:         propose_email_operation,
70:         assess_email_program,
71:     )
72: )
73: 
74: 
75: def capability_registry() -> CapabilityRegistry:
76:     registry = CapabilityRegistry()
77:     for item in CAPABILITIES:
78:         registry.register(item)
79:     return registry
80: 
81: 
82: def capability_manifests() -> tuple[CapabilityManifest, ...]:
83:     return tuple(capability_registry().manifests())
84: 
85: 
86: def openai_tool_projections() -> tuple[OpenAIFunctionTool, ...]:
87:     projections: list[OpenAIFunctionTool] = []
88:     for manifest in capability_manifests():
89:         result = project_openai_tool(manifest)
90:         if not result.ok or result.tool is None:
91:             detail = result.incompatibility or "unknown incompatibility"
92:             raise ValueError(f"Cannot project {manifest.id.canonical()}: {detail}")
93:         projections.append(result.tool)
94:     return tuple(projections)
95: 
96: 
97: __all__ = [
98:     "CAPABILITIES",
99:     "capability_manifests",
100:     "capability_registry",
101:     "openai_tool_projections",
102: ]
```

`creator@d5313c6eb378f811064dde1b2aee24e5c88e5417` · `src/zeo_creator/cli.py` · Git blob `f683a1719b5440ac3f529083fa3e1e86b2bf1c54`

```text
1: """Diagnostics and discovery only; workflow orchestration belongs to a runner."""
2: 
3: import importlib.metadata
4: import json
5: import sys
6: from enum import StrEnum
7: from pathlib import Path
8: 
9: import typer
10: from rich.console import Console
11: from rich.table import Table
12: 
13: from zeo_creator import __version__
14: from zeo_creator.contract_schemas import (
15:     export_contract_schemas,
16:     list_contract_schemas,
17:     read_contract_schema,
18: )
19: from zeo_creator.registry import capability_manifests, openai_tool_projections
20: 
21: app = typer.Typer(
22:     name="zeo-creator",
23:     help="Inspect ZEO Creator contracts and local compatibility.",
24:     no_args_is_help=True,
25: )
26: console = Console()
27: contracts_app = typer.Typer(help="Discover and export packaged public contract schemas.")
28: app.add_typer(contracts_app, name="contracts")
```

```text
55: @app.command()
56: def capabilities(
57:     projection: ProjectionFormat = typer.Option(
58:         ProjectionFormat.MANIFEST,
59:         "--projection",
60:         help="Render canonical manifests or OpenAI-compatible function tools.",
61:     ),
62:     json_output: bool = typer.Option(False, "--json", help="Emit machine-readable JSON."),
63: ) -> None:
64:     """List the stable continuous editorial and creator capabilities."""
65:     if projection == ProjectionFormat.OPENAI:
66:         rows = [item.model_dump(mode="json") for item in openai_tool_projections()]
67:         typer.echo(json.dumps(rows, indent=2))
68:         return
69:     manifests = capability_manifests()
70:     if json_output:
71:         typer.echo(json.dumps([item.model_dump(mode="json") for item in manifests], indent=2))
72:         return
73:     table = Table(title="ZEO Creator capabilities")
74:     table.add_column("Capability ID")
75:     table.add_column("Effects")
76:     table.add_column("Required services")
77:     for manifest in manifests:
78:         table.add_row(
79:             manifest.id.canonical(),
80:             ", ".join(sorted(item.value for item in manifest.effects.kinds)),
81:             ", ".join(sorted(manifest.requirements.services)) or "none",
82:         )
83:     console.print(table)
84: 
```

```text
137: @app.command()
138: def doctor(json_output: bool = typer.Option(False, "--json")) -> None:
139:     """Check the declared Python, Zeocore, manifest, and projection boundary."""
140:     zeocore_version = importlib.metadata.version("zeocore")
141:     checks = {
142:         "python_3_14_or_newer": sys.version_info >= (3, 14),
143:         "zeocore_0_9_0": zeocore_version == "0.9.0",
144:         "twenty_nine_manifests": len(capability_manifests()) == 29,
145:         "twenty_nine_openai_projections": len(openai_tool_projections()) == 29,
146:     }
147:     payload = {
148:         "ok": all(checks.values()),
149:         "python": ".".join(str(item) for item in sys.version_info[:3]),
150:         "zeocore": zeocore_version,
151:         "checks": checks,
152:     }
153:     if json_output:
154:         typer.echo(json.dumps(payload, indent=2))
155:     else:
156:         for name, passed in checks.items():
157:             console.print(f"{'ready' if passed else 'failed':>6}  {name}")
158:     if not payload["ok"]:
159:         raise typer.Exit(1)
160: 
161: 
162: def main() -> None:
163:     app()
164: 
165: 
166: if __name__ == "__main__":
167:     main()
```

<a id="e05"></a>

## E05 — Real pure Creator capability to domain service

`creator@d5313c6eb378f811064dde1b2aee24e5c88e5417` · `src/zeo_creator/capabilities/plan_content_portfolio.py` · Git blob `ab4a813be486c8e4bbf432cf9cdb2784565f6a2e`

```text
53: @capability(
54:     id="creator.plan_content_portfolio@1.0.0",
55:     description="Create a publication-isolated, evidence-backed content portfolio for a planning window.",
56:     effects={EffectKind.READ},
57:     examples=(CapabilityExample(name="one-publication", request=plan_request()),),
58:     error_codes=(
59:         "ZEO_CREATOR_DUPLICATE_PUBLICATION",
60:         "ZEO_CREATOR_INSUFFICIENT_NOVEL_TOPICS",
61:         "ZEO_CREATOR_SCOPE_MISMATCH",
62:         "ZEO_CREATOR_STALE_INPUT",
63:     ),
64:     tags=("creator", "editorial", "pure"),
65:     metadata={"execution": "pure-deterministic"},
66:     projection_name="creator_plan_content_portfolio",
67: )
68: def plan_content_portfolio(
69:     request: PlanContentPortfolioRequest,
70:     ctx: ToolContext,
71: ) -> CapabilityResult[PlanContentPortfolioResponse]:
72:     del ctx
73:     try:
74:         if request.editorial_agendas:
75:             plan = plan_portfolio_from_agendas(
76:                 organization_id=request.organization_id,
77:                 profiles=request.profiles,
78:                 agendas=request.editorial_agendas,
79:                 dossiers=request.story_dossiers,
80:                 content_history=request.content_history,
81:                 objectives=request.objectives,
82:                 planning_window=request.planning_window,
83:                 due_at=request.due_at,
84:                 created_at=request.created_at,
85:                 revision=request.revision,
86:             )
87:         else:
88:             plan = plan_portfolio(
89:                 organization_id=request.organization_id,
90:                 profiles=request.profiles,
91:                 syntheses=request.syntheses,
92:                 content_history=request.content_history,
93:                 objectives=request.objectives,
94:                 constraints=request.constraints,
95:                 planning_window=request.planning_window,
96:                 due_at=request.due_at,
97:                 created_at=request.created_at,
98:                 revision=request.revision,
99:             )
100:     except CreatorDomainError as exc:
101:         return CapabilityResult.fail(msg=str(exc), code=exc.code, exception=exc)
102:     return CapabilityResult.ok(
103:         data=PlanContentPortfolioResponse(plan=plan),
104:         msg=f"Planned {len(plan.assignments)} editorial assignments",
105:     )
```

`creator@d5313c6eb378f811064dde1b2aee24e5c88e5417` · `src/zeo_creator/runtime.py` · Git blob `cdcc87d47cb01d9b56dd73f529880fc779087155`

```text
1: """Small context constructor for examples and tests; production runners own this."""
2: 
3: import logging
4: from collections.abc import Mapping
5: from pathlib import Path
6: from typing import Any
7: 
8: from zeo_core.tools import ToolContext
9: 
10: 
11: def make_context(
12:     *,
13:     capability_name: str,
14:     services: Mapping[str, Any] | None = None,
15:     work_dir: Path | str = ".",
16: ) -> ToolContext:
17:     """Construct a bounded local context without credentials or workflow state."""
18:     root = Path(work_dir).resolve()
19:     return ToolContext(
20:         run_id=f"example-{capability_name}",
21:         tool_name=capability_name,
22:         tool_version="1.0.0",
23:         logger=logging.getLogger(f"zeo_creator.{capability_name}"),
24:         fs=None,
25:         work_dir=str(root),
26:         output_dir=str(root),
27:         services=services or {},
28:     )
```

<a id="e06"></a>

## E06 — Creator runtime evidence is a fake test boundary

`creator@d5313c6eb378f811064dde1b2aee24e5c88e5417` · `tests/test_runner_boundaries.py` · Git blob `3eec7a990f9249006472290f0711c8d2fa3d9cf4`

```text
1: """Proofs for Sovereign-style invocation and a fake governed runtime boundary."""
2: 
3: from dataclasses import dataclass, field
4: 
5: import pytest
6: from zeo_core.contracts import EffectKind
7: 
8: from tests.fixtures.reference import NOW, build_reference_snapshot
9: from zeo_creator.contracts.common import stable_id
10: from zeo_creator.contracts.distribution import (
11:     ProposedPublicationOperation,
12:     PublicationReceipt,
13:     ReconciliationState,
14: )
15: 
16: 
17: @dataclass
18: class FakeZeoRuntime:
19:     """Test-only authority holder; no provider API is contacted."""
20: 
21:     authorized_approval_digests: set[str] = field(default_factory=set)
22: 
23:     def authorize(self, operation: ProposedPublicationOperation) -> None:
24:         assert operation.required_effects == (
25:             EffectKind.WRITE,
26:             EffectKind.EXTERNAL_COMMUNICATION,
27:         )
28:         self.authorized_approval_digests.add(operation.approval_digest)
29: 
30:     def execute_with_fake_connector(
31:         self, operation: ProposedPublicationOperation
32:     ) -> PublicationReceipt:
33:         if operation.approval_digest not in self.authorized_approval_digests:
34:             raise PermissionError("exact approval digest has not been authorized")
35:         return PublicationReceipt(
36:             receipt_id=stable_id("receipt", operation.operation_id),
37:             created_at=NOW,
38:             organization_id=operation.organization_id,
39:             publication_id=operation.publication_id,
40:             input_refs=(operation.operation_id,),
41:             operation_id=operation.operation_id,
42:             provider_kind=operation.destination.provider_kind,
43:             connection_ref=operation.destination.connection_ref,
44:             provider_operation_ref=stable_id("provider", operation.operation_id),
45:             executed_at=NOW,
46:             outcome="accepted by fake connector",
47:             reconciliation_state=ReconciliationState.CONFIRMED,
48:         )
49: 
50: 
51: def test_bounded_reference_workflow_produces_complete_chain() -> None:
52:     snapshot = build_reference_snapshot()
53: 
54:     assert len(snapshot.briefs) == 8
55:     assert len(snapshot.assessments) == 2
56:     assert all(review.ready_for_approval for review in snapshot.reviews)
57: 
58: 
59: def test_fake_runtime_owns_approval_and_effect_execution() -> None:
60:     operation = build_reference_snapshot().operations[0]
61:     runtime = FakeZeoRuntime()
62: 
63:     with pytest.raises(PermissionError):
64:         runtime.execute_with_fake_connector(operation)
65:     runtime.authorize(operation)
66:     receipt = runtime.execute_with_fake_connector(operation)
67: 
68:     assert receipt.operation_id == operation.operation_id
69:     assert receipt.publication_id == operation.publication_id
70:     assert "token" not in receipt.model_dump_json().lower()
```

<a id="e07"></a>

## E07 — Newsroom service API and explicit production refusal

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `pyproject.toml` · Git blob `0a1ccd5ead625d9300aaaa1e44b26bcda4df556e`

```text
5: [project]
6: name = "zeo-newsroom"
7: version = "0.1.0.dev0"
8: description = "Private continuous editorial intelligence and newsroom operations"
9: readme = "README.md"
10: requires-python = ">=3.14"
11: license = { text = "Proprietary" }
12: authors = [{ name = "Zero Employee" }]
13: dependencies = [
14:   "alembic==1.16.5",
15:   "httpx>=0.28,<1",
16:   "pydantic>=2.12.0",
17:   "pydantic-settings>=2.10,<3",
18:   "psycopg[binary]>=3.2,<4",
19:   "sqlalchemy==2.0.43",
20:   "typer>=0.27.1",
21:   "zeocore[http]==0.9.0",
22:   "zeo-creator @ git+https://github.com/profrodai/zeocreator.git@4e9f564e7739178de3877acdfbb105c9f479e91f",
23: ]
24: 
25: [project.scripts]
26: zeo-newsroom = "zeo_newsroom.cli:app"
27: 
28: [dependency-groups]
29: dev = [
30:   "mypy>=1.18.0",
31:   "pytest>=9.0.0",
32:   "pytest-cov>=7.0.0",
```

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `src/zeo_newsroom/api.py` · Git blob `ab4f5a708f80875e22b759d50c34884212cb7b15`

```text
36: 
37: def create_app(
38:     *,
39:     repository: NewsroomRepository,
40:     authorization_verifier: AuthorizationVerifier,
41:     auth_token: str | None,
42: ) -> FastAPI:
43:     """Create the private API; deployment supplies repositories and Runtime verifier."""
44:     queue = DurableJobQueue(repository)
45: 
46:     def context_factory(_: object) -> ToolContext:
47:         return _context(queue)
48: 
49:     registry = operation_registry(context_factory)
50:     @asynccontextmanager
51:     async def lifespan(_: FastAPI) -> AsyncIterator[None]:
52:         yield
53:         repository.close()
54: 
55:     app = FastAPI(
56:         title="ZEO Newsroom",
57:         version="1.0.0",
58:         description="Private Runtime-facing Zeocore editorial application",
59:         lifespan=lifespan,
60:     )
61:     app.state.cfg = HttpAdapterConfig(auth_token=auth_token)
62:     app.state.registry = registry
63:     app.include_router(operations.router, prefix="/ops", tags=["zeocore-capabilities"])
64: 
65:     @app.get("/healthz")
66:     def health() -> dict[str, bool]:
67:         return {"ok": True}
68: 
69:     @app.get("/readyz")
70:     def ready() -> dict[str, bool]:
71:         with repository.engine.connect() as connection:
72:             connection.exec_driver_sql("SELECT 1")
73:         return {"ok": True}
74: 
75:     @app.post(
76:         "/v1/collection-runs",
77:         response_model=CommandReceipt,
78:         status_code=status.HTTP_202_ACCEPTED,
79:         dependencies=[Depends(require_auth)],
80:     )
81:     def submit_collection(request: StartCollectionRunRequest) -> CommandReceipt:
82:         for grant in request.grants.values():
83:             authorization_verifier.verify_read(grant, request.requested_at)
84:         result = invoke_sync(bound_capability_of(start_collection), request, _context(queue))
85:         if result.data is None or not isinstance(result.data, CommandReceipt):
86:             raise HTTPException(status_code=409, detail="command admission failed")
87:         return result.data
88: 
89:     @app.post(
90:         "/v1/collection-runs/{run_id}/resume",
91:         response_model=CommandReceipt,
92:         status_code=status.HTTP_202_ACCEPTED,
93:         dependencies=[Depends(require_auth)],
94:     )
95:     def resume_collection(
96:         run_id: str, request: StartCollectionRunRequest
97:     ) -> CommandReceipt:
98:         if request.run_id != run_id:
99:             raise HTTPException(status_code=409, detail="run identity mismatch")
100:         return submit_collection(request)
101: 
102:     @app.get(
103:         "/v1/editorial-jobs/{operation_ref}",
104:         response_model=JobProjection,
105:         dependencies=[Depends(require_auth)],
106:     )
107:     def get_job(
108:         operation_ref: str,
109:         organization_id: Annotated[str, Header(alias="X-Organization-ID")],
110:         publication_id: Annotated[str, Header(alias="X-Publication-ID")],
111:     ) -> JobProjection:
112:         try:
113:             return queue.get_scoped(
114:                 operation_ref=operation_ref,
115:                 organization_id=organization_id,
116:                 publication_id=publication_id,
117:             )
118:         except KeyError as exc:
119:             raise HTTPException(status_code=404, detail="operation not found") from exc
120:         except PermissionError as exc:
121:             raise HTTPException(status_code=403, detail="operation scope mismatch") from exc
122: 
123:     return app
```

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `src/zeo_newsroom/cli.py` · Git blob `9dd9553fe98144a4cc84896245af66790df81b2e`

```text
42: def _require_role(settings: NewsroomSettings, expected: str) -> None:
43:     if settings.role.value != expected:
44:         raise typer.BadParameter(f"command requires NEWSROOM_ROLE={expected}")
45: 
46: 
47: @app.command()
48: def api(host: str = "0.0.0.0", port: int = 8080) -> None:
49:     """Run the private Runtime-facing Zeocore HTTP application."""
50:     settings = NewsroomSettings()
51:     _require_role(settings, "api")
52:     if settings.environment == "production":
53:         raise typer.BadParameter(
54:             "production Runtime signature verifier is not installed; startup refused"
55:         )
56:     repository = NewsroomRepository(settings.database_url.get_secret_value())
57:     application = create_app(
58:         repository=repository,
59:         authorization_verifier=FakeRuntimeAuthority(),
60:         auth_token=(
61:             settings.api_auth_token.get_secret_value()
62:             if settings.api_auth_token is not None
63:             else None
64:         ),
65:     )
66:     uvicorn.run(application, host=host, port=port)
67: 
68: 
69: @app.command()
70: def worker(once: bool = typer.Option(False, "--once")) -> None:
71:     """Run the lease-based worker role; hosted connector wiring fails closed for now."""
72:     settings = NewsroomSettings()
73:     _require_role(settings, "worker")
74:     if settings.connection_profile.value != "fake":
75:         raise typer.BadParameter(
76:             "hosted connector gateway is not yet installed; live execution is refused"
77:         )
78:     repository = NewsroomRepository(settings.database_url.get_secret_value())
79:     process = NewsroomWorker(
80:         repository=repository,
81:         collectors={},
82:         worker_id=settings.worker_id,
83:         collector_factory=deployed_fake_collectors,
84:     )
85:     try:
86:         while True:
87:             handled = process.run_once(now=datetime.now(UTC))
88:             if once:
89:                 return
90:             if not handled:
91:                 time.sleep(settings.poll_seconds)
92:     finally:
93:         repository.close()
94: 
```

<a id="e08"></a>

## E08 — Newsroom capability metadata, queue, worker and result

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `src/zeo_newsroom/capabilities.py` · Git blob `8af19e4fa400349db1607e17ae62506ac558c684`

```text
24: @capability(
25:     id="newsroom.start_collection@1.0.0",
26:     description="Accept one Runtime-authorized collection command into the durable Newsroom queue.",
27:     effects={EffectKind.WRITE},
28:     examples=(
29:         CapabilityExample(name="runtime-command", request={"command_id": "command_example"}),
30:     ),
31:     error_codes=("ZEO_NEWSROOM_IDEMPOTENCY_CONFLICT", "ZEO_NEWSROOM_AUTHORIZATION_DENIED"),
32:     tags=("newsroom", "command", "collection"),
33:     projection_name="newsroom_start_collection",
34: )
35: def start_collection(
36:     request: StartCollectionRunRequest, ctx: ToolContext
37: ) -> CapabilityResult[CommandReceipt]:
38:     queue = cast(DurableJobQueue, ctx.require_service("newsroom.job_queue"))
39:     try:
40:         projection = queue.enqueue(
41:             organization_id=request.portfolio.organization_id,
42:             publication_id=request.portfolio.publication_id,
43:             capability_id=COLLECT_CAPABILITY_ID,
44:             idempotency_key=request.idempotency_key,
45:             request_payload=request.model_dump(mode="json"),
46:             now=request.requested_at,
47:         )
48:     except ValueError:
49:         return CapabilityResult.fail(
50:             msg="The command idempotency key is already bound to different input.",
51:             code="ZEO_NEWSROOM_IDEMPOTENCY_CONFLICT",
52:         )
53:     return CapabilityResult.ok(
54:         data=CommandReceipt(
55:             command_id=request.command_id,
56:             operation_ref=projection.operation_ref,
57:             status=projection.status,
58:             organization_id=projection.organization_id,
59:             publication_id=projection.publication_id,
60:             accepted_at=projection.created_at,
61:             request_digest=canonical_digest(request.model_dump(mode="json")),
62:         ),
63:         msg="Collection command accepted",
64:     )
65: 
66: 
67: @capability(
68:     id=COLLECT_CAPABILITY_ID,
69:     description="Execute or resume one authorized source collection window from durable checkpoints.",
70:     effects={EffectKind.READ, EffectKind.WRITE},
71:     examples=(CapabilityExample(name="queued-command", request={"command_id": "command_example"}),),
72:     error_codes=("ZEO_NEWSROOM_COLLECTION_FAILED",),
73:     tags=("newsroom", "worker", "collection"),
74:     projection_name="newsroom_collect_source_page",
75: )
76: def collect_source_page(
77:     request: StartCollectionRunRequest, ctx: ToolContext
78: ) -> CapabilityResult[ExecuteCollectionRunResponse]:
79:     repository = cast(NewsroomRepository, ctx.require_service("newsroom.repository"))
80:     collectors = cast(
81:         Mapping[str, AuthorizedCollectorPort], ctx.require_service("newsroom.collectors")
82:     )
83:     try:
84:         run = collect_authorized_window(
85:             repository=repository,
86:             run_id=request.run_id,
87:             portfolio=request.portfolio,
88:             window=request.window,
89:             grants=request.grants,
90:             collectors=collectors,
91:             now=ctx.get_clock().now(),
92:         )
93:     except Exception:
94:         return CapabilityResult.fail(
95:             msg="Authorized collection failed; inspect the sanitized operation incident.",
96:             code="ZEO_NEWSROOM_COLLECTION_FAILED",
97:         )
98:     return CapabilityResult.ok(
99:         data=ExecuteCollectionRunResponse(operation_ref=request.command_id, run=run),
100:         msg=f"Collection run is {run.status.value}",
101:     )
```

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `src/zeo_newsroom/jobs.py` · Git blob `b13d206c8cef9b7234420439531ca25118693d35`

```text
14: 
15: class DurableJobQueue:
16:     def __init__(self, repository: NewsroomRepository) -> None:
17:         self.repository = repository
18: 
19:     def enqueue(
20:         self,
21:         *,
22:         organization_id: str,
23:         publication_id: str,
24:         capability_id: str,
25:         idempotency_key: str,
26:         request_payload: dict[str, Any],
27:         now: datetime,
28:     ) -> JobProjection:
29:         request_digest = canonical_digest(request_payload)
30:         with self.repository.session() as session:
31:             existing = session.scalar(
32:                 select(NewsroomJobRecord).where(
33:                     NewsroomJobRecord.organization_id == organization_id,
34:                     NewsroomJobRecord.idempotency_key == idempotency_key,
35:                 )
36:             )
37:             if existing is not None:
38:                 if existing.request_digest != request_digest:
39:                     raise ValueError("IDEMPOTENCY_CONFLICT")
40:                 return self._projection(existing)
41:             job_id = stable_id("newsroom_job", organization_id, idempotency_key)
42:             record = NewsroomJobRecord(
43:                 job_id=job_id,
44:                 organization_id=organization_id,
45:                 publication_id=publication_id,
46:                 capability_id=capability_id,
47:                 idempotency_key=idempotency_key,
48:                 request_digest=request_digest,
49:                 request_payload=request_payload,
50:                 status=JobStatus.QUEUED.value,
51:                 created_at=now,
52:                 updated_at=now,
53:             )
54:             session.add(record)
55:             session.add(
56:                 OutboxEventRecord(
57:                     event_id=stable_id("outbox", job_id, "accepted"),
58:                     organization_id=organization_id,
59:                     publication_id=publication_id,
60:                     event_kind="newsroom.command.accepted",
61:                     aggregate_ref=job_id,
62:                     payload={"operation_ref": job_id, "request_digest": request_digest},
```

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `src/zeo_newsroom/worker.py` · Git blob `a101eff89d6db87f351164fdb1f7204814b22e41`

```text
46:     def run_once(self, *, now: datetime, lease_seconds: int = 60) -> bool:
47:         projection = self.queue.claim(
48:             worker_id=self.worker_id,
49:             now=now,
50:             lease_seconds=lease_seconds,
51:         )
52:         if projection is None:
53:             return False
54:         capability_id, payload = self.queue.request_payload(
55:             operation_ref=projection.operation_ref,
56:             worker_id=self.worker_id,
57:             now=now,
58:         )
59:         capability = self.registry.get(capability_id)
60:         request = StartCollectionRunRequest.model_validate(payload)
61:         collectors = (
62:             self.collector_factory(request)
63:             if self.collector_factory is not None
64:             else self.collectors
65:         )
66:         context = ToolContext(
67:             run_id=projection.operation_ref,
68:             tool_name=capability_id,
69:             tool_version="1.0.0",
70:             logger=logging.getLogger("zeo_newsroom.worker"),
71:             fs=object(),
72:             work_dir="/tmp",
73:             output_dir="/tmp",
74:             services={
75:                 "clock": _FixedClock(now),
76:                 "newsroom.repository": self.repository,
77:                 "newsroom.collectors": collectors,
78:             },
79:         )
80:         result = invoke_sync(capability, request, context)
81:         serialized: dict[str, Any] = result.model_dump(mode="json")
82:         if result.data is None:
83:             self.queue.fail(
84:                 operation_ref=projection.operation_ref,
85:                 worker_id=self.worker_id,
86:                 code=str(serialized.get("error_code") or "ZEO_NEWSROOM_JOB_FAILED"),
87:                 summary="Newsroom capability failed; inspect the sanitized incident.",
88:                 now=now,
89:             )
90:         else:
91:             self.queue.complete(
92:                 operation_ref=projection.operation_ref,
93:                 worker_id=self.worker_id,
94:                 result=serialized,
95:                 now=now,
96:             )
97:         return True
```

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `src/zeo_newsroom/service_contracts.py` · Git blob `1dfaf39bffa8f871f1d0da6e4f5ac5bcdec57e5e`

```text
36:     FAILED = "FAILED"
37: 
38: 
39: class StartCollectionRunRequest(CreatorModel):
40:     command_id: str = Field(min_length=1)
41:     idempotency_key: str = Field(min_length=1)
42:     run_id: str = Field(min_length=1)
43:     portfolio: SourcePortfolio
44:     window: ResearchWindow
45:     grants: dict[str, AuthorizedReadEnvelope] = Field(min_length=1)
46:     requested_at: UtcDatetime
47: 
48:     @model_validator(mode="after")
49:     def grants_cover_exact_sources(self) -> StartCollectionRunRequest:
50:         expected = {item.source_id for item in self.portfolio.sources}
51:         if set(self.grants) != expected:
52:             raise ValueError("one Runtime read grant is required for every portfolio source")
53:         if any(item.run_id != self.run_id for item in self.grants.values()):
54:             raise ValueError("every Runtime grant must bind the requested run")
55:         return self
56: 
57: 
58: class CommandReceipt(CreatorModel):
59:     command_id: str
60:     operation_ref: str
61:     status: JobStatus
62:     organization_id: str
63:     publication_id: str
64:     accepted_at: UtcDatetime
65:     request_digest: str = Field(pattern=r"^sha256:[0-9a-f]{64}$")
66: 
67: 
68: class ExecuteCollectionRunResponse(CreatorModel):
69:     operation_ref: str
70:     run: CollectionRun
71: 
72: 
73: class JobProjection(CreatorModel):
74:     operation_ref: str
75:     capability_id: str
76:     organization_id: str
77:     publication_id: str
78:     status: JobStatus
79:     created_at: UtcDatetime
80:     updated_at: UtcDatetime
81:     attempt_count: int = Field(ge=0)
82:     result: dict[str, object] | None = None
83:     safe_error_code: str | None = None
84:     safe_error_summary: str | None = None
```

<a id="e09"></a>

## E09 — Newsroom actually invokes Creator

`newsroom@a301bc982175345453df43642de4c3690cf4eb37` · `src/zeo_newsroom/creator_bridge.py` · Git blob `81df151dbd93071b80927d524a76ed4279f893e6`

```text
68: from zeo_creator.contracts.production import AttestationRequirement, ContentBrief
69: from zeo_creator.contracts.publications import PublicationProfile
70: from zeo_creator.registry import capability_registry
71: from zeo_creator.runtime import make_context
72: 
73: from zeo_newsroom.contracts import RawCapture
74: from zeo_newsroom.storage import NewsroomRepository
75: 
76: 
77: def _result_data[ResponseT: BaseModel](
78:     result: CapabilityResult[Any], expected: type[ResponseT]
79: ) -> ResponseT:
80:     if result.status is not CapabilityStatus.success or not isinstance(result.data, expected):
81:         raise RuntimeError(result.human_message)
82:     return result.data
83: 
84: 
85: def _text(payload: dict[str, Any]) -> str | None:
86:     for field in ("extracted_text", "content", "body", "text", "summary", "title"):
87:         value = payload.get(field)
88:         if isinstance(value, str) and value.strip():
89:             return value.strip()
90:     return None
91: 
92: 
93: class CreatorBridge:
94:     """Bounded invocation façade; it owns neither scheduling nor persistence policy."""
95: 
96:     def __init__(self, repository: NewsroomRepository) -> None:
97:         self.repository = repository
98:         self.registry = capability_registry()
99: 
100:     def _invoke(self, capability_id: str, request: BaseModel) -> CapabilityResult[Any]:
101:         capability = self.registry.get(capability_id)
102:         return invoke_sync(
103:             capability,
104:             request,
105:             make_context(capability_name=capability_id),
106:         )
107: 
108:     def observations_for_run(
109:         self,
110:         run_id: str,
111:         organization_id: str,
```

<a id="e10"></a>

## E10 — Tutorial legacy pin, adaptation and swallowed execution error

`tutorial@9c6e07ee510058d90f5ef26a5a0b39b10b621eb9` · `pyproject.toml` · Git blob `7065ee63508e781a70a123cfb0209001f2d9748f`

```text
1: [build-system]
2: requires = ["hatchling"]
3: build-backend = "hatchling.build"
4: 
5: [project]
6: name = "quacktutorial"
7: version = "0.2.0"
8: description = "Long-form tutorial factory: transcript to SEO/GAO-ready lessons, notebooks, and brand-site markdown"
9: readme = "README.md"
10: requires-python = ">=3.13"
11: license = "MIT"
12: authors = [{ name = "Rod Rivera", email = "rod@aip.engineer" }]
13: dependencies = [
14:   "zeocore>=0.1.0,<0.2",
15:   "pydantic>=2.6.0",
16:   "pyyaml>=6.0.1",
17:   "rich>=13.8.0",
18:   "typer>=0.27.1",
19:   "jupytext>=1.16.0",
20:   "nbclient>=0.10.0",
21:   "nbformat>=5.10.0",
22:   "pillow>=10.0.0",
23: ]
24: 
25: [project.optional-dependencies]
26: images = []
27: llms = ["anthropic"]
28: 
29: [project.scripts]
30: quacktutorial = "quacktutorial.cli:main"
31: 
32: [project.urls]
33: Homepage = "https://github.com/ducktyper-ai/quacktutorial"
34: 
35: [dependency-groups]
36: dev = [
37:   "pytest>=8.0.0",
38:   "pytest-cov>=4.1.0",
39:   "ruff>=0.2.0",
40:   "mypy>=1.8.0",
41:   "types-PyYAML>=6.0.0",
42:   "ipykernel>=6.29.0",
43: ]
44: 
45: [tool.hatch.build.targets.wheel]
46: packages = ["quacktutorial"]
47: 
48: [tool.hatch.build.force-include]
49: "quacktutorial/data" = "quacktutorial/data"
50: 
51: [tool.uv]
52: default-groups = ["dev"]
```

`tutorial@9c6e07ee510058d90f5ef26a5a0b39b10b621eb9` · `quacktutorial/tools/core.py` · Git blob `bfcedee4b532dc848e8a20ebb4172de2c4e5d9e1`

```text
49: class IngestTool(BaseZeoTool):
50:     name = "ingest_transcript"
51:     version = "1.0.0"
52: 
53:     def run(self, request: IngestRequest, ctx: ToolContext) -> CapabilityResult[Any]:
54:         transcript = ingest(request.path)
55:         ctx.logger.info("ingested %s", request.path)
56:         return CapabilityResult.ok(data=transcript)
57: 
58: 
59: class BriefTool(BaseZeoTool):
60:     name = "brief_lint"
61:     version = "1.0.0"
62: 
63:     def run(self, request: BriefRequest, ctx: ToolContext) -> CapabilityResult[Any]:
64:         transcript = ingest(request.path)
65:         brand = load_brand(request.brand)
66:         try:
67:             brief = build_brief(transcript, brand, request.door, request.keyword, request.not_this)
68:         except BriefRefused as exc:
69:             return CapabilityResult.fail(msg=exc.reason, code="QT_BRIEF_REFUSED")
70:         write_json(Path(ctx.output_dir) / "brief.json", brief)
71:         return CapabilityResult.ok(data=brief)
72: 
73: 
74: class BuildTool(BaseZeoTool):
75:     name = "build_tutorial"
76:     version = "1.0.0"
77: 
78:     def run(self, request: BuildToolRequest, ctx: ToolContext) -> CapabilityResult[Any]:
79:         from quacktutorial.models import BuildRequest
80: 
81:         result = build(
82:             BuildRequest(
83:                 transcript=request.transcript,
84:                 brand=request.brand,
85:                 door=request.door,
86:                 keyword=request.keyword,
87:                 execute_notebook=request.execute_notebook,
88:                 render_images=request.render_images,
89:                 output_dir=request.output_dir or Path(ctx.output_dir),
90:             )
91:         )
92:         if result.manifest.refused:
93:             return CapabilityResult.fail(
94:                 msg=result.manifest.refuse_reason or "Brief refused",
95:                 code="QT_BRIEF_REFUSED",
96:             )
97:         return CapabilityResult.ok(data=result)
98: 
99: 
100: class ScoreTool(BaseZeoTool):
101:     name = "score_tutorial"
102:     version = "1.0.0"
103: 
104:     def run(self, request: ScoreRequest, ctx: ToolContext) -> CapabilityResult[Any]:
```

`tutorial@9c6e07ee510058d90f5ef26a5a0b39b10b621eb9` · `quacktutorial/notebook.py` · Git blob `8162e7c7ca7d669cf3b029b47c56617b25910f03`

```text
15: def write_notebook(bundle: TutorialBundle, path: Path, execute: bool = True) -> Path:
16:     path.parent.mkdir(parents=True, exist_ok=True)
17:     nb = jupytext.reads(render_myst(bundle), fmt="md:myst")
18:     if execute:
19:         nb = execute_notebook(nb, path.parent)
20:     path.write_text(jupytext.writes(nb, fmt="ipynb"), encoding="utf-8")
21:     return path
22: 
23: 
24: def execute_notebook(nb: NotebookNode, cwd: Path, timeout: int = 60) -> NotebookNode:
25:     client = NotebookClient(
26:         nb, timeout=timeout, kernel_name="python3", resources={"metadata": {"path": str(cwd)}}
27:     )
28:     try:
29:         return client.execute()
30:     except Exception:
31:         # Kernel missing in some CI-like sandboxes: still return the unevaluated notebook.
32:         return nb
```

`tutorial@9c6e07ee510058d90f5ef26a5a0b39b10b621eb9` · `quacktutorial/cli.py` · Git blob `75c60f308dc554801c7d0bcf82ae9809ea01d3fc`

```text
191:     ctx: typer.Context,
192:     transcript: Path | None = typer.Option(None, "--transcript", "-t"),
193:     brand: str | None = typer.Option(None, "--brand", "-b"),
194:     door: Door = typer.Option(Door.in_between, "--door"),
195:     keyword: str | None = typer.Option(None, "--keyword", "-k"),
196:     not_this: str | None = typer.Option(None, "--not-this"),
197:     out: Path | None = typer.Option(None, "--out", help="Runs directory."),
198:     skip_notebook: bool = typer.Option(False, "--skip-notebook"),
199:     skip_images: bool = typer.Option(False, "--skip-images"),
200: ) -> None:
201:     """Research, draft, score, images, notebook."""
202:     saved = _saved_new()
203:     transcript_path = transcript or (Path(str(saved["transcript"])) if saved.get("transcript") else None)
204:     brand_id = brand or (str(saved["brand"]) if saved.get("brand") else None)
205:     keyword = keyword or (str(saved["keyword"]) if saved.get("keyword") else None)
206:     not_this = not_this or (str(saved["not_this"]) if saved.get("not_this") else None)
207:     if saved.get("door") and door == Door.in_between:
208:         door = Door(str(saved["door"]))
209:     if transcript_path is None or brand_id is None:
210:         _die(
211:             "Need a transcript and a brand. Run `quacktutorial new` first, or pass --transcript and --brand."
212:         )
213:     if not _state(ctx).json_output:
214:         console.print("[bold]Building tutorial…[/bold] this encodes the SEO/GAO gates for you.")
215:     try:
216:         result = build(
217:             BuildRequest(
218:                 transcript=transcript_path,
219:                 brand=brand_id,
220:                 door=door,
221:                 keyword=keyword,
222:                 not_this=not_this,
223:                 output_dir=out,
224:                 execute_notebook=not skip_notebook,
225:                 render_images=not skip_images,
226:             )
227:         )
228:     except BrandError as exc:
229:         _die(str(exc))
230:     except Exception as exc:
231:         if _state(ctx).verbose:
232:             raise
233:         _die(str(exc))
234: 
235:     if result.manifest.refused:
236:         _die(result.manifest.refuse_reason or "Brief refused.")
237: 
238:     card = result.scorecard
239:     payload = result.model_dump(mode="json")
```

<a id="e11"></a>

## E11 — Video CLI verdict and direct legacy tool runner

`video@42a36dc989f8fd80f1fc4bf516abc655b138b7c7` · `pyproject.toml` · Git blob `d6671886116fca7b52be4def12bcf22c811f80e4`

```text
1: [project]
2: name = "quackvideo"
3: version = "0.2.0"
4: description = "Transcript-first content engine for podcasts, talking-head, tutorial, and social video packages."
5: readme = "README.md"
6: requires-python = ">=3.12"
7: license = "MIT"
8: authors = [{ name = "Rod Rivera", email = "rod@aiproduct.engineer" }]
9: keywords = ["ffmpeg", "content-creation", "podcast", "video", "transcription", "cli"]
10: dependencies = [
11:     "httpx>=0.27",
12:     "pydantic-settings>=2.2",
13:     "pydantic>=2.6",
14:     "pyyaml>=6.0.1",
15:     "rich>=13.6",
16:     "typer>=0.12",
17:     "zeocore>=0.1.0",
18: ]
19: 
20: [project.optional-dependencies]
21: dev = [
22:     "mypy>=1.8.0",
23:     "pytest-cov>=4.1.0",
24:     "pytest>=8.0.0",
25:     "ruff>=0.6.0",
26:     "types-pyyaml",
27: ]
28: llms = ["zeocore[llms]>=0.1.0"]
29: all = ["zeocore[llms]>=0.1.0"]
30: 
31: [project.scripts]
32: quackvideo = "quackvideo.cli:app"
33: 
34: [project.urls]
35: Homepage = "https://github.com/rodmtech/quackvideo"
36: 
37: [build-system]
38: requires = ["hatchling"]
39: build-backend = "hatchling.build"
40: 
41: [tool.pytest.ini_options]
42: testpaths = ["tests"]
43: pythonpath = ["src"]
44: addopts = "-q --strict-markers"
45: markers = [
46:     "requires_ffmpeg: needs ffmpeg and ffprobe on PATH",
47: ]
48: 
```

`video@42a36dc989f8fd80f1fc4bf516abc655b138b7c7` · `src/quackvideo/cli.py` · Git blob `fbe478e5e0661d9a76e0f7427bab668e39903d4f`

```text
47: def _emit(as_json: bool, payload: Any, message: str) -> None:
48:     if as_json:
49:         if hasattr(payload, "model_dump"):
50:             data = payload.model_dump(mode="json")
51:         else:
52:             data = payload
53:         console.print_json(json.dumps({"ok": True, "message": message, "data": data}, default=str))
54:     else:
55:         console.print(message)
56:         if payload is not None and not isinstance(payload, str):
57:             console.print(payload)
58: 
```

```text
136: @app.command()
137: def run(
138:     ctx: typer.Context,
139:     episode_id: str,
140:     until: PipelineStage = typer.Option(PipelineStage.ANALYZE, "--until"),
141:     workspace: Path | None = typer.Option(None, "--workspace"),
142:     force: bool = typer.Option(False, "--force"),
143: ) -> None:
144:     """Run the pipeline up to a stage. Stops at review until moments are approved."""
145:     runner = WorkflowRunner(_workspace(workspace))
146:     results = runner.run_until(episode_id, until, force=force)
147:     payload = [{"status": r.status, "message": r.human_message} for r in results]
148:     failed = any(r.status == "error" for r in results)
149:     _emit(ctx.obj["json"], payload, "pipeline")
150:     raise typer.Exit(1 if failed else 0)
151: 
152: 
153: @app.command()
154: def transcribe(
155:     ctx: typer.Context,
156:     episode_id: str,
157:     workspace: Path | None = typer.Option(None, "--workspace"),
158:     force: bool = typer.Option(False, "--force"),
159: ) -> None:
160:     runner = WorkflowRunner(_workspace(workspace))
161:     result = runner.run_stage(episode_id, PipelineStage.TRANSCRIBE, force=force)
162:     _emit(ctx.obj["json"], result.data, result.human_message)
163:     raise typer.Exit(0 if result.status != "error" else 1)
164: 
165: 
166: @app.command()
167: def analyze(
168:     ctx: typer.Context,
169:     episode_id: str,
170:     workspace: Path | None = typer.Option(None, "--workspace"),
171:     force: bool = typer.Option(False, "--force"),
172: ) -> None:
173:     runner = WorkflowRunner(_workspace(workspace))
174:     result = runner.run_stage(episode_id, PipelineStage.ANALYZE, force=force)
175:     _emit(ctx.obj["json"], result.data, result.human_message)
176:     raise typer.Exit(0 if result.status != "error" else 1)
177: 
```

`video@42a36dc989f8fd80f1fc4bf516abc655b138b7c7` · `src/quackvideo/capabilities/support.py` · Git blob `cee6f01a9f811b2963e2f38aceffcae102cd48e4`

```text
1: """Capability helpers."""
2: 
3: from __future__ import annotations
4: 
5: from pathlib import Path
6: from typing import Any
7: 
8: from pydantic import BaseModel
9: from zeo_core.contracts import CapabilityResult
10: from zeo_core.tools import BaseZeoTool
11: 
12: from quackvideo.runtime import build_context
13: 
14: 
15: class ToolRunner:
16:     def run(self, tool: BaseZeoTool, request: BaseModel, work_dir: Path) -> CapabilityResult[Any]:
17:         ctx = build_context(tool.name or tool.__class__.__name__, tool.version, work_dir, work_dir)
18:         init = tool.initialize(ctx)
19:         if init.status != "success":
20:             return init
21:         return tool.run(request, ctx)
22: 
23: 
24: def fail(message: str, code: str, exc: Exception | None = None) -> CapabilityResult[Any]:
25:     if exc is None:
26:         return CapabilityResult.fail(msg=message, code=code)
27:     return CapabilityResult.fail_from_exc(msg=message, code=code, exc=exc)
```

`video@42a36dc989f8fd80f1fc4bf516abc655b138b7c7` · `src/quackvideo/workflows/runner.py` · Git blob `9f024b60a72fbc682826d641ea0659a8386da4e7`

```text
50:         request = EpisodeRequest(episode_id=episode_id, workspace=self.workspace, force=force)
51:         mapping = {
52:             PipelineStage.NORMALIZE: NormalizeTool(),
53:             PipelineStage.TRANSCRIBE: TranscribeTool(),
54:             PipelineStage.ANALYZE: AnalyzeTool(),
55:             PipelineStage.COMPOSE: ComposeTool(),
56:             PipelineStage.PACKAGE: PackageTool(),
57:         }
58:         if stage == PipelineStage.REVIEW:
59:             payload = self.store.read_json(episode_id, PipelineStage.REVIEW, "review.json")
60:             review = ReviewManifest.model_validate(payload)
61:             approved = sum(1 for m in review.moments if m.status == MomentStatus.APPROVED)
62:             if approved == 0:
63:                 return CapabilityResult.skip(
64:                     reason="Human approval required before compose",
65:                     code="QC_REVIEW_REQUIRED",
66:                 )
67:             return CapabilityResult.ok(data=review, msg=f"{approved} moments approved")
68:         tool = mapping.get(stage)
69:         if tool is None:
70:             return CapabilityResult.fail(msg=f"Cannot run stage {stage}", code="QC_BAD_STAGE")
71:         return self.tools.run(tool, request, self.workspace)
72: 
73:     def run_until(self, episode_id: str, until: PipelineStage, force: bool = False) -> list[CapabilityResult[Any]]:
74:         results: list[CapabilityResult[Any]] = []
75:         for stage in STAGE_ORDER:
76:             if stage == PipelineStage.INGEST:
77:                 continue
78:             result = self.run_stage(episode_id, stage, force=force)
79:             results.append(result)
80:             if result.status == "error":
81:                 break
82:             if stage == until:
83:                 break
84:             if stage == PipelineStage.REVIEW and result.status == "skipped":
85:                 break
86:         return results
```

`video@42a36dc989f8fd80f1fc4bf516abc655b138b7c7` · `src/quackvideo/capabilities/pipeline.py` · Git blob `91718002e287206e48d4c7f83ec941dafa6d4c5e`

```text
137: class NormalizeTool(BaseZeoTool):
138:     name = "normalize"
139:     version = "1.0.0"
140: 
141:     def run(self, request: EpisodeRequest, ctx: ToolContext) -> CapabilityResult[dict[str, str]]:
142:         store = _store(request.workspace)
143:         state = store.load_state(request.episode_id)
144:         if not state.source:
145:             return CapabilityResult.fail(msg="Episode has no source", code="QC_NO_SOURCE")
```

```text
281: class ComposeTool(BaseZeoTool):
282:     name = "compose"
283:     version = "1.0.0"
284: 
285:     def run(self, request: EpisodeRequest, ctx: ToolContext) -> CapabilityResult[dict[str, Any]]:
286:         store = _store(request.workspace)
287:         state = store.load_state(request.episode_id)
288:         review = ReviewManifest.model_validate(store.read_json(state.episode_id, PipelineStage.REVIEW, "review.json"))
289:         approved = [m for m in review.moments if m.status == MomentStatus.APPROVED]
290:         if not approved:
291:             return CapabilityResult.skip(reason="No approved moments", code="QC_REVIEW_REQUIRED")
292:         if not state.source:
```

```text
336: class PackageTool(BaseZeoTool):
337:     name = "package"
338:     version = "1.0.0"
339: 
340:     def run(self, request: EpisodeRequest, ctx: ToolContext) -> CapabilityResult[dict[str, Any]]:
341:         store = _store(request.workspace)
342:         state = store.load_state(request.episode_id)
343:         review = ReviewManifest.model_validate(store.read_json(state.episode_id, PipelineStage.REVIEW, "review.json"))
344:         approved = [m for m in review.moments if m.status == MomentStatus.APPROVED]
```

<a id="e12"></a>

## E12 — Sovereign Agent dispatch and actual example integration

`sa@3bcc7395d0a7591d5c3b71e053047719875f02d2` · `pyproject.toml` · Git blob `019830c575068433578ad381cd30fde6acf17999`

```text
1: [project]
2: name = "sovereign-agent"
3: version = "1.4.0"
4: description = "An executable textbook for learning Zero-Employee Organizations"
5: readme = "README.md"
6: requires-python = ">=3.14"
7: license = "Apache-2.0"
8: license-files = ["LICENSE", "NOTICE"]
9: authors = [{ name = "Rod Rivera" }]
10: keywords = ["agents", "governance", "education", "zero-employee-organization"]
11: classifiers = [
12:   "Development Status :: 4 - Beta",
13:   "Intended Audience :: Education",
14:   "Operating System :: OS Independent",
15:   "Programming Language :: Python :: 3",
16:   "Programming Language :: Python :: 3.14",
17:   "Topic :: Education",
18:   "Typing :: Typed",
19: ]
20: dependencies = ["pydantic>=2,<3"]
21: 
22: [project.scripts]
23: sovereign-agent = "sovereign_agent.cli:main"
24: 
25: [project.urls]
26: Homepage = "https://github.com/profrodai/sovereign-agent"
27: Documentation = "https://github.com/profrodai/sovereign-agent/tree/main/book"
28: Repository = "https://github.com/profrodai/sovereign-agent"
29: Issues = "https://github.com/profrodai/sovereign-agent/issues"
30: Changelog = "https://github.com/profrodai/sovereign-agent/blob/main/CHANGELOG.md"
31: 
32: [dependency-groups]
33: authoring = [
34:     "ipykernel==7.3.0",
35:     "jupytext==1.19.5",
36:     "nbclient==0.11.0",
37:     "nbformat==5.11.1",
38: ]
39: dev = [
40:   "build>=1.3",
41:   "mypy>=1.18",
42:   "pytest>=8",
43:   "ruff>=0.13",
44: ]
45: 
46: [build-system]
47: requires = ["setuptools>=80", "wheel"]
48: build-backend = "setuptools.build_meta"
```

`sa@3bcc7395d0a7591d5c3b71e053047719875f02d2` · `src/sovereign_agent/tool_dispatch.py` · Git blob `4517363e84fd6cbafa2f9ced0d3ab16681c8cff9`

```text
14: 
15: 
16: @dataclass(frozen=True)
17: class ExecutableTool:
18:     name: str
19:     description: str
20:     arguments: type[BaseModel]
21:     handler: Callable[[Any], Any]
22:     consequential: bool = False
23: 
24:     def schema(self) -> dict[str, Any]:
25:         return {
26:             "type": "function",
27:             "function": {
28:                 "name": self.name,
29:                 "description": self.description,
30:                 "parameters": self.arguments.model_json_schema(),
31:             },
32:         }
33: 
34: 
35: class Dispatcher:
36:     def __init__(
37:         self,
38:         tools: list[ExecutableTool],
39:         *,
40:         allowed: frozenset[str],
41:         before_write: Callable[[ToolCall], None] | None = None,
42:         max_result_bytes: int = 16_384,
43:     ) -> None:
44:         self.tools = MappingProxyType({tool.name: tool for tool in tools})
45:         if len(self.tools) != len(tools):
46:             raise ValueError("tool names must be unique")
47:         if not 128 <= max_result_bytes <= 1_048_576:
48:             raise ValueError("invalid tool result byte limit")
49:         self.allowed, self.before_write = allowed, before_write
50:         self.max_result_bytes = max_result_bytes
51: 
52:     def schemas(self) -> list[dict[str, Any]]:
53:         return [tool.schema() for name, tool in sorted(self.tools.items()) if name in self.allowed]
54: 
55:     def invoke(self, call: ToolCall) -> dict[str, Any]:
56:         tool = self.tools.get(call.name)
57:         if tool is None or call.name not in self.allowed:
58:             return {"ok": False, "error": "tool_not_allowed"}
59:         try:
60:             arguments = tool.arguments.model_validate(call.arguments, strict=True)
61:         except ValidationError:
62:             # ValidationError strings can contain raw arguments and secrets.
63:             return {"ok": False, "error": "invalid_arguments"}
64:         if tool.consequential and self.before_write is None:
65:             return {"ok": False, "error": "write_authority_required"}
66:         try:
67:             if tool.consequential:
68:                 assert self.before_write is not None
69:                 self.before_write(call)
70:             value = tool.handler(arguments)
71:             encoded = json.dumps(value, allow_nan=False)
72:             if len(encoded.encode()) > self.max_result_bytes:
73:                 return {"ok": False, "error": "result_too_large"}
74:             return {"ok": True, "value": value}
75:         except ValueError, TypeError, KeyError, PermissionError, TimeoutError, OSError:
76:             return {"ok": False, "error": "tool_failed"}
```

`sa@3bcc7395d0a7591d5c3b71e053047719875f02d2` · `src/sovereign_agent/mcp_client.py` · Git blob `760b92f6cf55244c1468b2b914e5e19d374e1106`

```text
1: """A bounded POSIX stdio MCP client, pinned to protocol 2025-06-18.
2: 
3: Local operator-approved servers only. No HTTP, OAuth, sampling or subscriptions.
4: Starting a server grants that executable host access; MCP itself is not a sandbox.
5: """
6: 
7: from __future__ import annotations
8: 
9: import json
10: import os
11: import selectors
12: import signal
13: import subprocess
14: import time
15: from types import TracebackType
16: from typing import Any
17: 
18: 
19: class MCPClient:
20:     def __init__(
21:         self,
22:         command: list[str],
23:         *,
24:         allowed: frozenset[str],
25:         environment: dict[str, str],
26:         timeout: float = 5,
27:     ) -> None:
28:         if os.name != "posix" or not command or not 0 < timeout <= 60:
29:             raise ValueError("POSIX, explicit server command and bounded timeout required")
30:         self.allowed, self.timeout = allowed, timeout
31:         self.sequence = 0
32:         self.buffer = b""
33:         self.process = subprocess.Popen(
34:             command,
35:             stdin=subprocess.PIPE,
36:             stdout=subprocess.PIPE,
37:             stderr=subprocess.DEVNULL,
38:             env=environment,
39:             start_new_session=True,
40:         )
41:         assert self.process.stdin and self.process.stdout
42:         os.set_blocking(self.process.stdin.fileno(), False)
43:         os.set_blocking(self.process.stdout.fileno(), False)
44:         try:
45:             init = self.request(
46:                 "initialize",
47:                 {
48:                     "protocolVersion": "2025-06-18",
49:                     "capabilities": {},
50:                     "clientInfo": {"name": "sovereign-agent-teaching", "version": "1"},
51:                 },
52:             )
53:             if init.get("protocolVersion") != "2025-06-18" or "tools" not in init.get(
54:                 "capabilities", {}
55:             ):
56:                 raise ValueError("unsupported MCP version or missing tool capability")
57:             self._send(
58:                 {"jsonrpc": "2.0", "method": "notifications/initialized"},
59:                 time.monotonic() + timeout,
60:             )
61:             listing = self.request("tools/list", {})
62:             if listing.get("nextCursor"):
63:                 raise ValueError("teaching client requires a bounded unpaginated tool set")
64:             tools = listing.get("tools")
65:             if (
66:                 not isinstance(tools, list)
67:                 or len(tools) > 32
68:                 or any(
69:                     not isinstance(item, dict)
70:                     or not isinstance(item.get("name"), str)
71:                     or not item["name"]
72:                     for item in tools
73:                 )
74:             ):
75:                 raise ValueError("invalid MCP tool list")
76:             self.discovered = {item["name"] for item in tools}
77:             if len(self.discovered) != len(tools):
78:                 raise ValueError("duplicate MCP tool names")
79:         except BaseException:
80:             self.close()
```

`sa-resources@344435000b3b43f1a8f1674d0cd526bc7b58234e` · `examples/sovereign-agent-live-demo/demo_tool_calling.py` · Git blob `3dbc7253183b486123f71b20eeac665fe1f2c5a7`

```text
35: 
36: # --- ZeoCore (the framework the TOOL is built with) ---------------------------
37: from zeo_core.tools import ToolContext, bound_capability_of, capability
38: from zeo_core.tools.invoke import invoke_sync
39: from zeo_core.contracts import CapabilityResult
40: from zeo_core.contracts.common.enums import EffectKind
41: from zeo_core.contracts.capabilities.metadata import CapabilityExample
42: 
```

```text
102:             OLLAMA, data=json.dumps(req).encode(), headers={"Content-Type": "application/json"}
103:         ),
104:         timeout=600,
105:     )
106:     return json.load(r)["message"]
107: 
108: 
109: def run_actor(db_path: Path) -> tuple[int, list[str]]:
110:     """qwen, tool-calling, decides a restock quantity. Returns (units, transcript)."""
111:     ctx = ToolContext(
112:         run_id="live-demo",
113:         tool_name="inspect_inventory",
114:         tool_version="1.0.0",
115:         logger=logging.getLogger("live-demo"),
116:         fs=None,
117:         work_dir=str(db_path.parent),
118:         output_dir=str(db_path.parent),
119:         metadata={"db_path": str(db_path)},
120:     )
121:     tool_schema = {
122:         "type": "function",
123:         "function": {
124:             "name": "inspect_inventory",
125:             "description": CAP.definition.description,
126:             "parameters": CAP.request_model.model_json_schema(),
127:         },
128:     }
129:     messages = [
130:         {
131:             "role": "system",
132:             "content": (
133:                 "You are a Sovereign Agent ice cream shop operator actor. You do NOT get to "
134:                 "commit anything; you PROPOSE. You MUST call inspect_inventory to learn "
135:                 "real stock before proposing. Goal: keep the SKU at or ABOVE its reorder "
136:                 "point. When ready, reply with exactly one line: RESTOCK_UNITS: <integer>."
137:             ),
138:         },
139:         {"role": "user", "content": "Keep SKU-VANILLA stocked at or above its reorder point. How many units should we order?"},
140:     ]
141:     transcript: list[str] = []
142:     for _turn in range(6):
143:         msg = ollama_chat(messages, [tool_schema])
144:         messages.append(msg)
145:         calls = msg.get("tool_calls") or []
146:         if calls:
147:             for call in calls:
148:                 fn = call["function"]
149:                 args = fn["arguments"]
150:                 if isinstance(args, str):
151:                     args = json.loads(args)
152:                 result = invoke_sync(CAP, InspectInventoryRequest(**args), ctx)
153:                 # CapabilityResult.ok is a CONSTRUCTOR, not a bool — key on data.
154:                 # (And CapabilityResult has no .msg attribute, so don't touch it.)
155:                 payload = (
156:                     result.data.model_dump()
157:                     if result.data is not None
158:                     else {"error": f"unknown sku {args.get('sku')!r}; the only valid sku is SKU-VANILLA"}
159:                 )
160:                 transcript.append(f"qwen CALLED zeocore tool inspect_inventory({args}) -> {payload}")
```

<a id="e13"></a>

## E13 — Go runtime has admission components but no generic Python app bridge

`runtime@b159412cb6e9bde30f90a94e8476bcf51e792c76` · `cmd/zeo/capability.go` · Git blob `f3892424d4c55ed3cf950d184e1c8bc2b0f6c1be`

```text
1: package main
2: 
3: import (
4: 	"encoding/json"
5: 	"errors"
6: 	"flag"
7: 	"github.com/zeroemployeeorg/zero-employee/internal/capabilities"
8: 	"os"
9: )
10: 
11: func capabilityCommand(args []string) error {
12: 	if len(args) < 1 {
13: 		return errors.New("usage: zeo capability <lease-create|lease-revoke>")
14: 	}
15: 	switch args[0] {
16: 	case "lease-create":
17: 		f := flag.NewFlagSet("capability lease-create", flag.ContinueOnError)
18: 		root := f.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
19: 		file := f.String("file", "", "lease JSON")
20: 		if err := f.Parse(args[1:]); err != nil {
21: 			return err
22: 		}
23: 		if *file == "" {
24: 			return errors.New("capability lease-create requires --file")
25: 		}
26: 		data, err := os.ReadFile(*file)
27: 		if err != nil {
28: 			return err
29: 		}
30: 		var lease capabilities.Lease
31: 		if err := json.Unmarshal(data, &lease); err != nil {
32: 			return err
33: 		}
34: 		return callActor(*root, "capability.lease.create", lease)
35: 	case "lease-revoke":
36: 		f := flag.NewFlagSet("capability lease-revoke", flag.ContinueOnError)
37: 		root := f.String("runtime-root", defaultRuntimeRoot(), "organization runtime root")
38: 		id := f.String("lease", "", "lease id")
39: 		if err := f.Parse(args[1:]); err != nil {
40: 			return err
41: 		}
42: 		if *id == "" {
43: 			return errors.New("capability lease-revoke requires --lease")
44: 		}
45: 		return callActor(*root, "capability.lease.revoke", map[string]any{"lease_id": *id})
46: 	default:
47: 		return errors.New("usage: zeo capability <lease-create|lease-revoke>")
48: 	}
49: }
```

`runtime@b159412cb6e9bde30f90a94e8476bcf51e792c76` · `internal/capabilities/capabilities.go` · Git blob `3764a2f2c1243ee159a418327b2868b49b53ba47`

```text
45: 	Operations   []string        `json:"operations"`
46: 	SchemaDigest string          `json:"schema_digest"`
47: 	Schema       json.RawMessage `json:"schema"`
48: 	Provenance   string          `json:"provenance"`
49: }
50: type Catalog struct{ Tools []Tool }
51: 
52: func (c Catalog) Search(query string, limit int) ([]Tool, error) {
53: 	if limit < 1 || limit > 20 {
54: 		return nil, errors.New("capabilities.discovery_limit_invalid")
55: 	}
56: 	q := strings.ToLower(strings.TrimSpace(query))
57: 	var out []Tool
58: 	for _, tool := range c.Tools {
59: 		if len(tool.Name) > 120 || len(tool.Description) > 256 || len(tool.Schema) > 16*1024 || tool.Provenance == "" {
60: 			return nil, errors.New("capabilities.tool_metadata_oversized")
61: 		}
62: 		if q == "" || strings.Contains(strings.ToLower(tool.Name+" "+tool.Description), q) {
63: 			out = append(out, tool)
64: 		}
65: 	}
66: 	sort.Slice(out, func(i, j int) bool { return out[i].Name < out[j].Name })
67: 	if len(out) > limit {
68: 		out = out[:limit]
69: 	}
70: 	return out, nil
71: }
72: 
73: type Lease struct {
74: 	LeaseID        string    `json:"lease_id"`
75: 	OrganizationID string    `json:"organization_id"`
76: 	ProjectID      string    `json:"project_id"`
77: 	AttemptID      string    `json:"attempt_id"`
78: 	Operations     []string  `json:"operations"`
79: 	Resources      []string  `json:"resources"`
80: 	ExpiresAt      time.Time `json:"expires_at"`
81: 	MaxEffects     int       `json:"max_effects"`
82: 	UsedEffects    int       `json:"used_effects"`
83: 	Revoked        bool      `json:"revoked"`
84: }
85: type Store struct {
86: 	mu      sync.Mutex
87: 	leases  map[string]Lease
```

`runtime@b159412cb6e9bde30f90a94e8476bcf51e792c76` · `internal/service/coordinator.go` · Git blob `f942efc283f443fb150f9358e591d858db61feba`

```text
571: 	case "meeting.capability.authorize":
572: 		var params meetings.InvocationAuthorization
573: 		if err := json.Unmarshal(request.Params, &params); err != nil {
574: 			return responseError("invalid_params", err)
575: 		}
576: 		authorization, err := c.meetings.AuthorizeInvocation(params)
577: 		if err != nil {
578: 			return responseError("meeting_capability_refused", err)
579: 		}
580: 		return ResponseEnvelope{Result: authorization}
581: 	case "meeting.capability.receipt.admit":
582: 		var params meetings.InvocationReceipt
583: 		if err := json.Unmarshal(request.Params, &params); err != nil {
584: 			return responseError("invalid_params", err)
585: 		}
586: 		if err := c.meetings.RecordInvocationReceipt(params); err != nil {
587: 			return responseError("meeting_capability_receipt_refused", err)
588: 		}
589: 		return ResponseEnvelope{Result: params}
590: 	case "meeting.capability.reconcile":
591: 		var params meetings.InvocationReconciliation
592: 		if err := json.Unmarshal(request.Params, &params); err != nil {
593: 			return responseError("invalid_params", err)
594: 		}
595: 		if err := c.meetings.ReconcileInvocation(params); err != nil {
596: 			return responseError("meeting_capability_reconciliation_refused", err)
597: 		}
598: 		return ResponseEnvelope{Result: params}
599: 	case "meeting.action.release":
600: 		var params meetings.ReleaseActionRequest
601: 		if err := json.Unmarshal(request.Params, &params); err != nil {
```

```text
1178: 	if !loop.Isolation.ReadyAt(time.Now().UTC()) {
1179: 		return "", errors.New("autonomy.isolation_not_enforced")
1180: 	}
1181: 	if err := d.capabilities.Authorize(loop.CapabilityLeaseID, loop.OrganizationID, loop.ProjectID, loop.LoopID, loop.RequiredOperation, loop.RequiredResource); err != nil {
1182: 		return "", err
1183: 	}
1184: 	endpoint, err := d.lifecycle.Store.Endpoint(loop.ExecutorEndpointID)
1185: 	if err != nil {
1186: 		return "", err
1187: 	}
1188: 	command := lifecycle.NewCommand(endpoint, lifecycle.CommandOutcomeOccurrence, loop.AuthorityRef, loop.Instruction+"\nOccurrence: "+occurrence.OccurrenceID+"\nIdempotency key: "+occurrence.IdempotencyKey, time.Now().UTC())
1189: 	command.CausationRef = occurrence.OccurrenceID
1190: 	status, err := d.lifecycle.Issue(command)
1191: 	if err != nil {
1192: 		return "", err
1193: 	}
1194: 	return status.Command.CommandID, nil
1195: }
1196: 
1197: func (c *Coordinator) reconcileOutcomeReceipts() {
1198: 	loops, err := c.autonomy.Store.Loops()
1199: 	if err != nil {
1200: 		return
1201: 	}
1202: 	for _, loop := range loops {
1203: 		occurrences, _ := c.autonomy.Store.Occurrences(loop.LoopID)
```

`runtime@b159412cb6e9bde30f90a94e8476bcf51e792c76` · `internal/meetings/store.go` · Git blob `242b6e00889a6cbb3e9fceb3aeb920899c13c60e`

```text
238: func (s *Store) AuthorizeInvocation(v InvocationAuthorization) (InvocationAuthorizationResult, error) {
239: 	s.mu.Lock()
240: 	defer s.mu.Unlock()
241: 	if err := validateInvocation(v); err != nil {
242: 		return InvocationAuthorizationResult{}, err
243: 	}
244: 	artifact, err := s.loadArtifactUnlocked(v.MeetingID)
245: 	if err != nil {
246: 		return InvocationAuthorizationResult{}, err
247: 	}
248: 	if artifact.OrganizationID != v.OrganizationID || artifact.ProjectID != v.ProjectID {
249: 		return InvocationAuthorizationResult{}, ErrInvalid
250: 	}
251: 	if v.ActionID != "" {
252: 		if domain.ValidateID(v.ActionID, "action") != nil {
253: 			return InvocationAuthorizationResult{}, ErrInvalid
254: 		}
255: 		decision, decisionErr := loadJSON[ActionDecision](filepath.Join(s.Root, "action-decisions", "by-action", v.ActionID+".json"))
256: 		if decisionErr != nil || decision.MeetingID != v.MeetingID || decision.State != ActionConfirmed {
257: 			return InvocationAuthorizationResult{}, ErrAuthorityRequired
258: 		}
259: 	}
260: 	keyPath := filepath.Join(s.Root, "invocation-keys", digestKey(v.OrganizationID, v.ProjectID, v.Operation, v.Resource, v.IdempotencyKey)+".json")
261: 	invocationPath := filepath.Join(s.Root, "invocations", v.InvocationID+".json")
262: 	if existing, err := loadJSON[InvocationAuthorization](invocationPath); err == nil {
263: 		if v.AuthorizedAt.IsZero() {
264: 			v.AuthorizedAt = existing.AuthorizedAt
265: 		}
266: 		if !equalJSON(existing, v) {
267: 			return InvocationAuthorizationResult{}, ErrConflict
268: 		}
269: 		if err := writeJSONIdempotent(keyPath, existing); err != nil {
270: 			return InvocationAuthorizationResult{}, err
271: 		}
272: 		return s.invocationReplayUnlocked(existing)
273: 	} else if !errors.Is(err, os.ErrNotExist) {
274: 		return InvocationAuthorizationResult{}, err
275: 	}
276: 	if existing, err := loadJSON[InvocationAuthorization](keyPath); err == nil {
277: 		if existing.RequestSHA256 != v.RequestSHA256 || existing.MeetingID != v.MeetingID {
278: 			return InvocationAuthorizationResult{}, ErrConflict
279: 		}
280: 		if err := writeJSONIdempotent(filepath.Join(s.Root, "invocations", existing.InvocationID+".json"), existing); err != nil {
281: 			return InvocationAuthorizationResult{}, err
282: 		}
283: 		return s.invocationReplayUnlocked(existing)
284: 	} else if !errors.Is(err, os.ErrNotExist) {
285: 		return InvocationAuthorizationResult{}, err
286: 	}
287: 	if s.Capabilities == nil {
288: 		return InvocationAuthorizationResult{}, errors.New("meetings.capability_store_unavailable")
289: 	}
290: 	if err := s.Capabilities.Authorize(v.LeaseID, v.OrganizationID, v.ProjectID, v.AttemptID, v.Operation, v.Resource); err != nil {
291: 		return InvocationAuthorizationResult{}, err
292: 	}
293: 	if v.AuthorizedAt.IsZero() {
294: 		v.AuthorizedAt = s.Now().UTC()
295: 	}
296: 	if err := writeJSONIdempotent(invocationPath, v); err != nil {
297: 		return InvocationAuthorizationResult{}, err
298: 	}
299: 	if err := writeJSONIdempotent(keyPath, v); err != nil {
300: 		return InvocationAuthorizationResult{}, err
301: 	}
302: 	return InvocationAuthorizationResult{Authorization: v, Disposition: InvocationExecute}, nil
303: }
304: 
```

```text
305: func (s *Store) RecordInvocationReceipt(v InvocationReceipt) error {
306: 	s.mu.Lock()
307: 	defer s.mu.Unlock()
308: 	if v.SchemaVersion != SchemaVersion || domain.ValidateID(v.ReceiptID, "receipt") != nil || v.InvocationID == "" || v.ObservedAt.IsZero() || (v.Outcome != InvocationSucceeded && v.Outcome != InvocationRefused && v.Outcome != InvocationAmbiguous) || (v.ResponseSHA256 != "" && !validSHA256(v.ResponseSHA256)) {
309: 		return ErrInvalid
310: 	}
311: 	auth, err := loadJSON[InvocationAuthorization](filepath.Join(s.Root, "invocations", v.InvocationID+".json"))
312: 	if err != nil {
313: 		return ErrNotFound
314: 	}
315: 	if auth.Operation != v.Operation || auth.Resource != v.Resource || auth.RequestSHA256 != v.RequestSHA256 {
316: 		return ErrConflict
317: 	}
318: 	if v.Outcome == InvocationSucceeded && strings.HasSuffix(v.Operation, ".create") && v.ProviderObjectID == "" {
319: 		return ErrInvalid
320: 	}
321: 	byInvocation := filepath.Join(s.Root, "invocation-receipts", "by-invocation", v.InvocationID+".json")
322: 	receiptPath := filepath.Join(s.Root, "invocation-receipts", v.ReceiptID+".json")
323: 	if existing, err := loadJSON[InvocationReceipt](receiptPath); err == nil {
324: 		if !equalJSON(existing, v) {
325: 			return ErrConflict
326: 		}
327: 		return writeJSONIdempotent(byInvocation, existing)
328: 	} else if !errors.Is(err, os.ErrNotExist) {
329: 		return err
330: 	}
```

<a id="e14"></a>

## E14 — Reuse execution and effect kernels; preserve different digest domains

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/execution/process.py` · Git blob `2f707ae0566166cdeab1dac72a6ce5dae3a485c4`

```text
23: @dataclass(frozen=True)
24: class SubprocessInvocation:
25:     """One shell-free child invocation whose request travels over stdin."""
26: 
27:     argv: tuple[str, ...]
28:     input_bytes: bytes = field(default=b"", repr=False)
29:     cwd: str | None = None
30:     env: Mapping[str, str] = field(default_factory=dict, repr=False)
31:     termination_grace_seconds: float = 0.5
32:     cancellation_poll_seconds: float = 0.1
33: 
34:     def __post_init__(self) -> None:
35:         if not self.argv:
36:             raise ValueError("argv must contain an executable")
37:         if not os.path.isabs(self.argv[0]):
38:             raise ValueError("argv[0] must be an absolute executable path")
39:         if self.termination_grace_seconds < 0:
40:             raise ValueError("termination_grace_seconds cannot be negative")
41:         if self.cancellation_poll_seconds <= 0:
42:             raise ValueError("cancellation_poll_seconds must be positive")
43: 
44: 
45: def _terminate_process_group(
46:     process: subprocess.Popen[bytes], grace_seconds: float
47: ) -> None:
48:     """Terminate and then kill the child group without retaining its output."""
49: 
50:     if process.poll() is not None:
51:         return
52:     try:
53:         if os.name == "posix":
54:             os.killpg(process.pid, signal.SIGTERM)
55:         else:
56:             process.terminate()
57:     except ProcessLookupError:
58:         return
59:     try:
60:         process.wait(timeout=grace_seconds)
61:         return
62:     except subprocess.TimeoutExpired:
63:         pass
64:     try:
65:         if os.name == "posix":
66:             os.killpg(process.pid, signal.SIGKILL)
67:         else:
68:             process.kill()
69:     except ProcessLookupError:
70:         return
71:     process.wait()
72: 
73: 
74: def _run_subprocess(
75:     context: AttemptContext,
76:     invocation: SubprocessInvocation,
77: ) -> bytes:
78:     started = time.monotonic()
79:     try:
80:         process = subprocess.Popen(  # noqa: S603 -- argv is explicit and shell is false
81:             invocation.argv,
82:             stdin=subprocess.PIPE,
83:             stdout=subprocess.PIPE,
84:             stderr=subprocess.PIPE,
85:             cwd=invocation.cwd,
86:             env=dict(invocation.env),
87:             shell=False,
88:             start_new_session=os.name == "posix",
89:         )
90:     except OSError as error:
91:         raise AttemptError(FailureKind.PERMANENT, dispatch_started=False) from error
92:     pending_input: bytes | None = invocation.input_bytes
93:     try:
94:         while True:
95:             if context.cancellation.is_cancelled():
96:                 _terminate_process_group(process, invocation.termination_grace_seconds)
97:                 raise AttemptError(FailureKind.CANCELLED)
98:             remaining = context.timeout_seconds - (time.monotonic() - started)
99:             if remaining <= 0:
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/execution/runner.py` · Git blob `ea802fee3d116fa409bfdcc544fd3aedad8f0364`

```text
112: 
113: def _validate_targets(
114:     policy: ExecutionPolicy,
115:     targets: Mapping[str, SyncExecutionTarget[Any] | AsyncExecutionTarget[Any]],
116: ) -> ResilientExecutionResult | None:
117:     if policy.operation_mode is OperationMode.EFFECTFUL:
118:         return _refused("ZEO_EXEC_EFFECTFUL_REQUIRES_PERSISTENCE")
119:     planned: list[SyncExecutionTarget[Any] | AsyncExecutionTarget[Any]] = []
120:     for target_id in policy.attempt_targets:
121:         target = targets.get(target_id)
122:         if target is None or target.target_id != target_id:
123:             return _refused("ZEO_EXEC_TARGET_UNAVAILABLE")
124:         if target.internal_max_attempts != 1:
125:             return _refused("ZEO_EXEC_NESTED_RETRIES")
126:         if (
127:             target.execution_mode is ExecutionMode.SIMULATED
128:             and not policy.allow_simulated
129:         ):
130:             return _refused("ZEO_EXEC_SIMULATION_NOT_ALLOWED")
131:         planned.append(target)
132:     response_type = planned[0].response_type
133:     if any(target.response_type is not response_type for target in planned[1:]):
134:         return _refused("ZEO_EXEC_RESPONSE_CONTRACT_MISMATCH")
135:     return None
136: 
137: 
```

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/connections/orchestration.py` · Git blob `a93605b0363dcc434dc6dd781450ba867e48d514`

```text
170:     def execute(
171:         self,
172:         *,
173:         organization_id: OrganizationId,
174:         connection_id: ConnectionId,
175:         connector_revision: ConnectorRevisionId,
176:         operation_id: OperationId,
177:         authorization: EffectAuthorization | None,
178:         execution_id: ExecutionId,
179:         request_body: bytes,
180:         dispatcher: EffectDispatcher,
181:         reconciler: EffectReconciler,
182:     ) -> EffectExecutionResult:
183:         """Perform at most one dispatch and reconcile any uncertain outcome."""
184: 
185:         if authorization is None:
186:             return EffectExecutionResult(
187:                 state=ExecutionState.REFUSED,
188:                 execution_id=None,
189:                 refusal_reason=AuthorizationRefusalReason.ABSENT,
190:             )
191:         request_digest = _digest(request_body)
192:         verdict = self._verifier.verify(
193:             authorization=authorization,
194:             organization_id=organization_id,
```

```text
219:         execution = self._new_execution(
220:             organization_id=organization_id,
221:             authorization=authorization,
222:             execution_id=execution_id,
223:             request_digest=request_digest,
224:         )
225:         execution, claimed = self._store.claim_execution(
226:             organization_id=organization_id,
227:             nonce=authorization.nonce,
228:             nonce_recorded_at=self._now(),
229:             execution=execution,
230:         )
231:         if not claimed:
232:             return EffectExecutionResult(execution.state, execution.execution_id)
233:         execution = self._advance(execution, ExecutionState.AUTHORIZATION_VERIFIED)
234:         execution = self._advance(execution, ExecutionState.PREPARED)
235:         execution = self._advance(execution, ExecutionState.DISPATCH_STARTED)
236:         dispatch_started_at = execution.updated_at
237:         request = EffectDispatchRequest(
238:             organization_id=organization_id,
239:             connection=connection,
240:             connector_revision=revision,
241:             operation_id=authorization.operation_id,
242:             execution_id=execution_id,
243:             idempotency_key=authorization.idempotency_key,
244:             request_digest=request_digest,
245:             request_body=request_body,
246:         )
247:         try:
248:             dispatch_result = dispatcher.dispatch(request)
249:         except Exception:
250:             return self._record_and_reconcile(
251:                 organization_id=organization_id,
252:                 execution=execution,
253:                 dispatch_started_at=dispatch_started_at,
254:                 request=request,
```

`creator@d5313c6eb378f811064dde1b2aee24e5c88e5417` · `src/zeo_creator/contracts/common.py` · Git blob `c6f97ea0922d8eb37f47b95223d021f938998d84`

```text
25: UtcDatetime = Annotated[datetime, AfterValidator(_utc_datetime)]
26: 
27: 
28: def _canonical_value(value: Any) -> Any:
29:     if isinstance(value, BaseModel):
30:         value = value.model_dump(mode="python", exclude={"content_digest"})
31:     if isinstance(value, datetime):
32:         return _utc_datetime(value).isoformat(timespec="microseconds").replace("+00:00", "Z")
33:     if isinstance(value, Enum):
34:         return value.value
35:     if isinstance(value, dict):
36:         return {str(key): _canonical_value(child) for key, child in value.items()}
37:     if isinstance(value, (list, tuple)):
38:         return [_canonical_value(child) for child in value]
39:     return value
40: 
41: 
42: def canonical_bytes(value: Any) -> bytes:
43:     """Serialize contract content with RFC 8785/JCS and UTC timestamps."""
44:     return rfc8785.dumps(_canonical_value(value))
45: 
46: 
47: def canonical_digest(value: Any) -> str:
48:     """Return an RFC 8785/JCS SHA-256 digest for contract content."""
49:     return f"sha256:{hashlib.sha256(canonical_bytes(value)).hexdigest()}"
50: 
```

<a id="e15"></a>

## E15 — Cached ZEOconnect service is a separate provider-effect broker

`connect-service@fc82b60c0d22c1e0cf4702142e4459f3ac28e198` · `app/api/application.py` · Git blob `a9aa80f99473f5e15ccdc96f50c17ae33fad5e06`

```text
155:     @app.get("/v1/connections", response_model=list[ConnectionSummary])
156:     def list_connections(
157:         grant: DeviceGrant = device_dependency,
158:     ) -> list[ConnectionSummary]:
159:         records = services.connections.list_for_account(
160:             organization_id=grant.organization_id,
161:             account_id=grant.account_id,
162:         )
163:         return [_connection_summary(record) for record in records]
164: 
165:     @app.post(
166:         "/v1/operations/{operation_id}:invoke",
167:         response_model=HostedOperationResponse,
168:     )
169:     def invoke_operation(
170:         operation_id: str,
171:         body: HostedOperationRequest,
172:         grant: DeviceGrant = device_dependency,
173:     ) -> HostedOperationResponse:
174:         if operation_id != body.operation_id:
175:             raise HTTPException(status_code=400, detail="operation binding mismatch")
176:         return services.broker.invoke(device=grant, request=body)
177: 
178:     @app.get("/v1/artifacts/{artifact_id}")
179:     def fetch_artifact(
180:         artifact_id: str,
```

`connect-service@fc82b60c0d22c1e0cf4702142e4459f3ac28e198` · `app/broker/member.py` · Git blob `4a372c837ee6aded1d82a436afe4ad8be53ffa34`

```text
506:     def _effect(
507:         self,
508:         *,
509:         device: DeviceGrant,
510:         request: HostedOperationRequest,
511:         request_body: bytes,
512:         request_digest: str,
513:     ) -> HostedOperationResponse:
514:         approval = self._approvals.for_request(
515:             organization_id=device.organization_id,
516:             account_id=device.account_id,
517:             request=request,
518:             now=self._clock(),
519:         )
520:         if approval is None:
521:             pending = self._approvals.create_or_get(
522:                 ApprovalRecord(
523:                     approval_id=f"apr_{uuid.uuid4()}",
524:                     organization_id=device.organization_id,
525:                     account_id=device.account_id,
526:                     connection_id=request.connection_id,
527:                     connector_revision=request.connector_revision,
528:                     operation_id=request.operation_id,
529:                     request_digest=request_digest,
530:                     idempotency_key=request.idempotency_key,
531:                     preview=_preview(request),
532:                     status=ApprovalStatus.PENDING,
533:                     issued_at=self._clock(),
534:                     expires_at=self._clock() + timedelta(minutes=5),
535:                 )
536:             )
537:             if pending.status is ApprovalStatus.REFUSED:
538:                 return HostedOperationResponse(
539:                     status=HostedOperationStatus.REFUSED,
540:                     execution_id=pending.approval_id,
541:                 )
542:             return HostedOperationResponse(
543:                 status=HostedOperationStatus.APPROVAL_REQUIRED,
544:                 execution_id=pending.approval_id,
545:                 approval_url=HttpUrl(
546:                     f"{self._approval_base_url}/approvals/{pending.approval_id}"
547:                 ),
548:             )
549:         if (
550:             approval.organization_id != device.organization_id
551:             or approval.account_id != device.account_id
552:             or approval.request_digest != request_digest
553:         ):
554:             raise MemberBrokerError("approval is unavailable")
555:         dispatcher = self._effect_dispatchers.get(request.operation_id)
556:         reconciler = self._effect_reconcilers.get(request.operation_id)
557:         if dispatcher is None or reconciler is None:
558:             raise MemberBrokerError("operation is unavailable")
559:         if approval.status is ApprovalStatus.APPROVED:
560:             self._approvals.consume(approval, now=self._clock())
561:         authorization = self._issuer.issue(
562:             organization_id=device.organization_id,
563:             device_id=device.device_id,
564:             connection_id=request.connection_id,
565:             connector_revision=request.connector_revision,
566:             operation_id=request.operation_id,
567:             request_digest=request_digest,
568:             idempotency_key=request.idempotency_key,
569:             approval_refs=(approval.approval_id,),
570:             now=self._clock(),
571:         )
572:         result = self._effects.execute(
573:             organization_id=authorization.organization_id,
574:             connection_id=authorization.connection_id,
575:             connector_revision=authorization.connector_revision,
576:             operation_id=authorization.operation_id,
577:             authorization=authorization,
578:             execution_id=ExecutionId(value=f"execution-{uuid.uuid4()}"),
579:             request_body=request_body,
580:             dispatcher=dispatcher,
581:             reconciler=reconciler,
582:         )
583:         statuses = {
```

<a id="e16"></a>

## E16 — Legacy class adapter requires a typed response, examples and effects

`core@75c0270396aaf1489396406d81f9e1159e88e048` · `src/zeo_core/tools/adapter.py` · Git blob `cfbcd00baf288b4d289665003eebea37a26aee05`

```text
33: 
34: def _request_and_response(
35:     tool: BaseZeoTool,
36: ) -> tuple[type[BaseModel], type[BaseModel]]:
37:     hints = _hints_for_run(tool)
38:     request_type = hints.get("request")
39:     if not (isinstance(request_type, type) and issubclass(request_type, BaseModel)):
40:         raise ToolAdapterError(
41:             f"{type(tool).__name__}.run() must annotate request with a BaseModel"
42:         )
43:     return_type = hints.get("return")
44:     origin = get_origin(return_type)
45:     args = get_args(return_type)
46:     inner: object
47:     if origin is CapabilityResult:
48:         inner = args[0] if args else None
49:     elif isinstance(return_type, type):
50:         meta = getattr(return_type, "__pydantic_generic_metadata__", None)
51:         if isinstance(meta, dict) and meta.get("origin") is CapabilityResult:
52:             inner = (meta.get("args") or (None,))[0]
53:         else:
54:             inner = None
55:     else:
56:         inner = None
57:     if not (isinstance(inner, type) and issubclass(inner, BaseModel)):
58:         raise ToolAdapterError(
59:             f"{type(tool).__name__}.run() must return CapabilityResult[ResponseModel]"
60:         )
61:     return request_type, inner
62: 
63: 
64: def tool_to_capability(  # noqa: C901 -- adapter collects many optional class attrs
65:     tool: BaseZeoTool,
66:     *,
67:     examples: Sequence[CapabilityExample] | None = None,
68:     effects: Sequence[EffectKind] | None = None,
69:     error_codes: Sequence[str] = (),
```

```text
87:     version = tool.version
88:     declared_id = getattr(tool, "capability_id", None)
89:     capability_id = declared_id or f"{namespace}.{name}@{version}"
90: 
91:     request_model, response_model = _request_and_response(tool)
92:     example_list = examples
93:     if example_list is None:
94:         example_list = tuple(getattr(tool, "capability_examples", ()) or ())
95:     if not example_list:
96:         raise ToolAdapterError(
97:             f"{type(tool).__name__} needs capability_examples (or examples=) "
98:             "to become a registered capability"
99:         )
100: 
101:     raw_doc = type(tool).__dict__.get("__doc__")
102:     resolved_description = (
103:         description
104:         or getattr(tool, "capability_description", None)
105:         or (inspect.cleandoc(raw_doc).splitlines()[0] if raw_doc else None)
106:     )
107:     if not resolved_description:
108:         raise ToolAdapterError(f"{type(tool).__name__} needs a description")
109: 
110:     declared_effects = effects or getattr(tool, "capability_effects", None)
111:     if not declared_effects:
112:         declared_effects = (EffectKind.READ,)
113: 
114:     definition = build_definition(
115:         capability_id=capability_id,
116:         description=resolved_description,
117:         request_model=request_model,
118:         response_model=response_model,
119:         effects=declared_effects,
120:         examples=example_list,
121:         error_codes=error_codes or getattr(tool, "capability_error_codes", ()),
122:         concurrency=getattr(tool, "capability_concurrency", concurrency),
123:         resource_key_fields=getattr(
124:             tool, "capability_resource_key_fields", resource_key_fields
125:         ),
126:         requirements=requirements or getattr(tool, "capability_requirements", None),
127:         tags=getattr(tool, "capability_tags", ()),
128:     )
129: 
130:     def _invoke(request: BaseModel, ctx: ToolContext) -> CapabilityResult[Any]:
131:         init_result = tool.initialize(ctx)
132:         if init_result.status != "success":
133:             return cast(CapabilityResult[Any], init_result)
134:         pre_run = getattr(tool, "pre_run", None)
135:         if callable(pre_run):
136:             pre_result = pre_run(request, ctx)
137:             if pre_result.status != "success":
138:                 return cast(CapabilityResult[Any], pre_result)
```

<a id="e17"></a>

## E17 — Adjacent packaging surfaces and the old Creator distribution

`quackdistro@bb55406e246b661abc33ad16df894ed68e961e6a` · `pyproject.toml` · Git blob `67a697e11798d854105d1b128772e3f00247490d`

```text
1: # pyproject.toml
2: [build-system]
3: requires = ["hatchling"]
4: build-backend = "hatchling.build"
5: 
6: [project]
7: name = "quackdistro"
8: version = "0.1.0"
9: description = "Podcast episode content generator with template processing"
10: readme = "README.md"
11: requires-python = ">=3.13"
12: license = { text = "MIT" }
13: authors = [
14:     { name = "Rod Rivera", email = "rod@aip.engineer" }
15: ]
16: classifiers = [
17:     "Development Status :: 3 - Alpha",
18:     "Intended Audience :: Developers",
19:     "License :: OSI Approved :: MIT License",
20:     "Programming Language :: Python :: 3",
21:     "Programming Language :: Python :: 3.13",
22: ]
23: dependencies = [
24:     "pydantic>=2.6.1",
25:     "rich>=13.0.0",
26:     "chevron>=0.14.0",
27:     "pyyaml>=6.0.1",
28:     "PyDrive2",
29:     "pydantic-settings",
30:     "python-docx",
31:     "markdown",
32:     "beautifulsoup4",
33:     "pypandoc",
34:     "typer>=0.9.0",
35: ]
36: 
37: [project.optional-dependencies]
38: dev = [
39:     "pytest>=8.0.0",
40:     "pytest-cov>=4.1.0",
41:     "pytest-watch>=4.2.0",
42:     "ruff>=0.2.1",
43:     "black>=23.0.0",
44:     "mypy>=1.0.0",
45:     "isort",
46:     "hatchling"
47: ]
48: 
49: [project.urls]
50: "Homepage" = "https://github.com/aipengineer/quackdistro"
51: "Bug Tracker" = "https://github.com/aipengineer/quackdistro/issues"
52: 
53: [project.scripts]
54: quackdistro = "quackdistro.cli:main"
55: 
56: [tool.setuptools]
57: package-dir = {"" = "src"}
58: 
59: [tool.isort]
60: profile = "black"
61: line_length = 88
62: 
63: [tool.ruff]
64: line-length = 88
65: target-version = "py313"
```

`quackimage@e2d219f070ac6d90ea991e13c06115f90444bd72` · `pyproject.toml` · Git blob `9d5a770022745923e848c815d93c10b49e80a4ea`

```text
1: [build-system]
2: requires = ["hatchling"]
3: build-backend = "hatchling.build"
4: 
5: [project]
6: name = "quackimage"
7: version = "0.2.0"
8: description = "Standalone visual engine: branded stills, Kandinsky backgrounds, fractal-glass textures"
9: readme = "README.md"
10: requires-python = ">=3.13"
11: license = "MIT"
12: authors = [{ name = "Rod Rivera", email = "rod@aip.engineer" }]
13: dependencies = [
14:   "zeocore>=0.1.0,<0.2",
15:   "pydantic>=2.6.0",
16:   "pyyaml>=6.0.1",
17:   "rich>=13.8.0",
18:   "typer>=0.27.1",
19:   "pillow>=10.0.0",
20:   "numpy>=1.26.0",
21:   "scipy>=1.12.0",
22: ]
23: 
24: [project.optional-dependencies]
25: capture = ["playwright>=1.40.0"]
26: 
27: [project.scripts]
28: quackimage = "quackimage.cli:main"
29: 
30: [project.urls]
31: Homepage = "https://github.com/ducktyper-ai/quackimage"
32: 
33: [dependency-groups]
34: dev = [
35:   "pytest>=8.0.0",
36:   "pytest-cov>=4.1.0",
37:   "ruff>=0.2.0",
38:   "mypy>=1.8.0",
39:   "types-PyYAML>=6.0.0",
40: ]
41: 
42: [tool.hatch.build.targets.wheel]
43: packages = ["quackimage"]
44: 
45: [tool.hatch.build.force-include]
46: "quackimage/kits" = "quackimage/kits"
47: 
48: [tool.uv]
49: default-groups = ["dev"]
50: package = true
51: 
52: [tool.ruff]
53: line-length = 100
```

`quackresearch@fa398061ab5f473a814d825f365b69e1d8d52e9e` · `pyproject.toml` · Git blob `ebe2f9a2f17b61d2212d10e38fc2a7e8d60ffd8d`

```text
1: [build-system]
2: requires = ["hatchling"]
3: build-backend = "hatchling.build"
4: 
5: [project]
6: name = "zeo-creator"
7: version = "0.2.0.dev0"
8: description = "Provider-neutral continuous editorial and creator operations built on Zeocore"
9: readme = "README.md"
10: requires-python = ">=3.14"
11: license = "MIT"
12: authors = [{ name = "ProfRodAI" }]
13: maintainers = [{ name = "ProfRodAI" }]
14: keywords = ["creator-operations", "editorial-operations", "newsroom", "zeocore", "pydantic"]
15: classifiers = [
16:   "Development Status :: 3 - Alpha",
17:   "License :: OSI Approved :: MIT License",
18:   "Programming Language :: Python :: 3",
19:   "Programming Language :: Python :: 3.14",
20:   "Typing :: Typed",
21: ]
22: dependencies = [
23:   "zeocore==0.6.0",
24:   "pydantic>=2.6.0",
25:   "rfc8785==0.1.4",
26:   "rich>=13.8.0",
27:   "typer>=0.27.1",
28: ]
29: 
30: [project.urls]
31: Homepage = "https://github.com/profrodai/zeocreator"
32: Repository = "https://github.com/profrodai/zeocreator"
33: Documentation = "https://profrodai.github.io/zeocreator/"
34: Issues = "https://github.com/profrodai/zeocreator/issues"
35: 
36: [project.scripts]
37: zeo-creator = "zeo_creator.cli:main"
38: 
39: [dependency-groups]
40: dev = [
41:   "mkdocs-material>=9.7.2",
42:   "mkdocstrings[python]>=1.0.4",
43:   "pytest>=7.0.0",
44:   "pytest-cov>=4.1.0",
45:   "ruff>=0.2.0",
46:   "mypy>=1.18.0",
47: ]
```

`quackslides@db9797d42995abdd882fcc9463a715d2ecbd0e2d` · `pyproject.toml` · Git blob `680ece61126e1e6a6d55073b6f99e0535ff877d0`

```text
1: # === QV-LLM:BEGIN ===
2: # path: pyproject.toml
3: # role: module
4: # ring: B — Tool (Worker)
5: # depends_on: quack-core
6: # === QV-LLM:END ===
7: 
8: [build-system]
9: requires = ["hatchling>=1.18.0"]
10: build-backend = "hatchling.build"
11: 
12: [project]
13: name = "quackslides"
14: version = "0.1.0"
15: description = "QuackVerse Ring-B tool — slides, notebooks, and MDX content from markdown"
16: readme = "README.md"
17: requires-python = ">=3.12"
18: license = { text = "BUSL-1.1" }
19: authors = [{ name = "Rod Rivera", email = "rod@aiproduct.engineer" }]
20: keywords = ["slides", "marp", "notebooks", "jupytext", "mdx", "quackverse"]
21: 
22: dependencies = [
23:     # QuackVerse kernel — install from monorepo:
24:     #   uv pip install -e ../quack-core
25:     # Pydantic (used directly and by quack-core)
26:     "pydantic>=2.0",
27:     # Notebook conversion
28:     "jupytext>=1.16.0",
29:     "nbformat>=5.10.0",
30:     # Content / MDX
31:     "python-frontmatter>=1.1.0",
32:     "pyyaml>=6.0",
33:     # CLI
34:     "typer>=0.12.0",
35:     "rich>=13.0.0",
36: ]
37: 
38: [project.optional-dependencies]
39: dev = [
40:     "pytest>=8.0.0",
41:     "pytest-cov>=5.0.0",
42:     "pytest-asyncio>=0.23.0",
43:     "ruff>=0.4.0",
44:     "mypy>=1.10.0",
45:     "isort>=5.13.0",
46: ]
47: 
48: [project.scripts]
49: quack = "quackslides.cli.main:app"
50: 
51: [project.urls]
52: Homepage    = "https://github.com/ducktyper-ai/quackslides"
```
