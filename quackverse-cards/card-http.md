# QuackVerse Directory Card — adapters/http

**Documented by:** Claude · **Date:** 2026-06-30 · **Repo state:** branch `feat/9-make-setup-work`, commit `f4879df3` (from QV-LLM file headers)
**Completeness:** full — saw all 12 source files of `http/`, including the `routes/` sub-directory

> Scope note: this card covers `adapters/http/` only. Its sibling `adapters/mcp/` is an empty `__init__.py` stub (next door — not described here), and the parent `adapters/__init__.py` is empty.

## 1. What this directory is for
`adapters/http/` is the optional FastAPI-based HTTP adapter that exposes QuackCore's operation registry over REST. Its single job is transport and orchestration: mapping HTTP requests onto registered "_ops" — synchronous invocation plus an async job queue with status polling, idempotency, and optional callbacks — while delegating all real work to `core.registry` and `core.jobs`. It only imports when the `http` extra is installed.

## 2. What's inside
- `__init__.py` — package entry point and optional-dependency guard. Tries to import `create_app`, `HttpAdapterConfig`, and `run`; if FastAPI is missing it replaces all three with stubs that raise `ImportError` pointing at `pip install quack-core[http]`. Exports those three names either way.
- `app.py` — FastAPI application factory. `create_app(cfg, registry?, job_store?, job_runner?)` builds the app, adds CORS if configured, and mounts three routers (`/health`, `/jobs`, `/ops`). Also defines the `lifespan` context manager — which initializes the registry, an `InMemoryJobStore`, and a `ThreadPoolJobRunner`, then starts a periodic `cleanup_task` — and skips that init when dependencies are pre-injected (test mode). Exports `create_app`.
- `config.py` — `HttpAdapterConfig`, a pydantic model extending `QuackToolConfigModel`. Fields: `host` (`0.0.0.0`), `port` (`8080`), `cors_origins`, `auth_token`, `hmac_secret`, `public_base_url`, `job_ttl_seconds` (`3600`), `max_workers` (`4`), `request_timeout_seconds` (`900`).
- `auth.py` — auth helpers. `require_bearer(request, cfg)` enforces a `Bearer <token>` header against `cfg.auth_token` (no-ops when the token is unset). `sign_payload(payload, secret)` returns an HMAC-SHA256 signature as `sha256=<hex>` over sorted-key JSON.
- `dependencies.py` — FastAPI dependency providers that read from `app.state`: `get_cfg`, `get_registry`, `get_job_store`, `get_job_runner`, and `require_auth` (which delegates to `require_bearer`).
- `models.py` *(role: models)* — request/response schemas: `JobRequest` (op, params, callback_url, idempotency_key), `JobResponse` (job_id, status), `JobStatus` (job_id, status, result, error).
- `service.py` *(role: service)* — `run(cfg)` builds the app via `create_app` and serves it with `uvicorn.run(...)`.
- `util.py` — `post_callback(url, body, signature_header?, timeout=10)`: async httpx POST used to deliver job callbacks; sets `X-Quack-Signature` when a signature is supplied, and raises on HTTP error.
- `routes/` *(sub-directory)* — the actual endpoint definitions:
  - `health.py` — `GET /health/live` and `GET /health/ready`, both unauthenticated, both return `{"ok": true}`.
  - `jobs.py` — `POST /jobs` (`start_job`: looks up the op, validates params against its `request_model`, applies idempotency via `Idempotency-Key`, then creates and submits a job) and `GET /jobs/{job_id}` (`job_status`). Both require auth.
  - `operations.py` — `GET /ops` (`list_operations`) and `POST /ops/{op_name}` (`invoke_operation_route`: synchronous invoke through `invoke_operation`). Both require auth. A header comment notes this generic `_ops` interface replaced the older "quackmedia" routes.
  - `__init__.py` — empty package marker.

## 3. What it exposes to the rest of the codebase
The public surface is `http/__init__.py`, exporting `create_app`, `HttpAdapterConfig`, and `run`. `create_app(cfg, ...)` returns a configured `FastAPI` app (with optional registry/store/runner overrides for tests); `run(cfg)` is the entry point that serves that app under uvicorn; `HttpAdapterConfig` is the config model callers construct. Everything else (routers, dependencies, auth, models, util) is internal wiring reached through the app rather than an intended import surface. When the `http` extra is not installed, the same three names exist but raise `ImportError` on use.

## 4. What it depends on
- **Other QuackVerse directories:**
  - `quack_core.core.registry` — `OperationRegistry`, `get_registry`, `invoke_operation`
  - `quack_core.core.jobs` — `InMemoryJobStore`, `JobStore`, `JobRunner`, `ThreadPoolJobRunner`, `JobData`, `JobStatus`
  - `quack_core.core.logging` — `get_logger`
  - `quack_core.config.tooling.base` — `QuackToolConfigModel`
- **Third-party libraries:** `fastapi` (incl. `CORSMiddleware`), `pydantic`, `uvicorn`, `httpx`. Standard library: `asyncio`, `contextlib`, `hashlib`, `hmac`, `json`, `time`, `uuid`, `typing`, `collections.abc`.

## 5. Config & secrets (only what lives in this directory)
All configuration flows through `HttpAdapterConfig` in `config.py`. No hardcoded API keys, credentials, or absolute paths are present in this directory. Some default behaviors worth flagging:
- **Auth is disabled by default.** `auth_token` defaults to `None`, and `require_bearer` returns early when it's unset (`auth.py` / `config.py`), so endpoints are open unless a token is configured.
- **Binds all interfaces by default.** `host` defaults to `"0.0.0.0"` (`config.py`).
- **Non-constant-time token check.** `require_bearer` compares tokens with a plain `!=` (`auth.py`) — a minor timing side-channel.
- `hmac_secret` defaults to `None`. `sign_payload` is defined but I don't see it called inside this directory; signing likely happens in the `core.jobs` runner, since `ThreadPoolJobRunner` is constructed with `hmac_secret` — `UNVERIFIED`.

## 6. Tests
No test files were included in what I was given, so their location and coverage are `UNVERIFIED`; a mirrored path such as `quack-core/tests/.../adapters/http/` is the likely home. The code is clearly built to be tested, though: `create_app` accepts `registry`/`job_store`/`job_runner` overrides, and `lifespan` skips its initialization when `app.state.registry` is already set (`app.py`) — explicit seams for injecting fakes.

## 7. Maturity
In-progress, but the HTTP adapter itself looks essentially complete and coherent. Signs of completeness: full dependency injection, structured error envelopes (`{"error": {"code", "message", "details"}}`), idempotency handling, a lifespan-managed job runner with periodic cleanup, and no TODOs or stub functions inside `http/`. Signs it's still moving: a feature branch (`feat/9-make-setup-work`) and `operations.py`'s note that it replaced the older "quackmedia" routes (a recent refactor). The sibling `mcp/` adapter is only an empty `__init__.py`, so the wider `adapters/` layer is partly built — but that's next door, not here.

## 8. Summary
`adapters/http/` is QuackCore's optional REST front end. Install the `http` extra, build an `HttpAdapterConfig`, and call `run(cfg)` (or `create_app(cfg)` to embed in your own server) to expose the operation registry over HTTP: health probes under `/health`, a validated async job queue with idempotency and callbacks under `/jobs`, and synchronous operation listing and invocation under `/ops`. It is pure transport and orchestration — it owns request/response shapes, auth, CORS, job lifecycle, and error formatting, but hands all real work to `core.registry` and `core.jobs`. The structure is clean and test-seamed; the main thing to watch is that authentication is off unless `auth_token` is set.
