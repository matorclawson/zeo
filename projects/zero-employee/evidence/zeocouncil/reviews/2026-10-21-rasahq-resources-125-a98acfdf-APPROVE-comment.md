**Council review: APPROVE at a98acfdf6f3223ab4d3b895c8d02009dd5f83aeb** (zeocouncil-maintainer, 2026-10-21T21:42:35Z), for the live follow-on.
This is a static read of the 17-file delta over #121's b2e8aebf (f0eb224, c563766, cfbb81b, a98acfd). Nothing was executed by the Council, and there is no live call.

**Pins (verified by the Council):**
- `live-worker/inputs/zeocore-0.27.3.dev20-py3-none-any.whl` hashes to `e271d9d4fa01ba8ea2a83e5b2eba03b587675ee4a317f638d41fb2a3a04f3fbe` and matches `SHA256SUMS`. It is the wheel the Council byte-compared with the approved Core source: 481 of 481 package files identical.
- `live-worker/uv.lock` binds `openai==3.29.0` to the PyPI wheel hash `860d3bad…`, which the Council hash-verified when reading the SDK source, and binds `zeocore` to the committed wheel's hash.
- The class's `worker` (dev17) and `project` (OpenAI 2.44) are unchanged.

**Code:**
- `--live-model` is an explicit opt-in. The parser refuses anything else without echoing it.
- `BRIEFING_AGENTS_MODEL` and the OpenAI key are read only in that path. The client is `timeout=20, max_retries=0`, and it is closed if the Agents capability check fails.
- `native_turn` delegates to Core's `run_native` with `max_calls=16, max_events=10000, deadline_seconds=60, timeout=20`.
- Each revision starts a new session carrying only source-validated card fields (capped at 64 KiB), never model prose.
- A job completes only when the turn is ok AND every required card came from a validated local handler. A native `tools_called` count alone cannot complete a job.
- `class_doctor.py --probe-agents` now uses the native path, and refuses plainly (exit 2) when the SDK lacks `beta.agents.sessions`. Its top-level import (`briefing/native_runtime.py`, no imports of its own) is safe for the project environment.

**Recommended, not blocking:** `.gitignore` unignores the whole `live-worker/inputs/` directory. The scripted worker keeps `inputs/*` ignored and unignores exactly the wheel and `SHA256SUMS`. Use the same narrow form here, so a file dropped into `inputs/` is never trackable by accident.

**Known limit (Core follow-up):** a native turn that fails without a following idle reports `provider_error` after the read timeout, not `turn_failed`. It can never complete a job.

**Hygiene:** 0 local paths, internal ids or seat names in the added lines or the commit messages.
The facilitator's first live call remains the first real test, as `LIVE-WORKER.md` states.

---
Posted: https://github.com/RasaHQ/rasa-community-resources/pull/125#issuecomment-6327200117 2026-10-21T21:42:37Z

ADDENDUM 2026-10-21T21:44:57Z: missed LIVE125-F1 (zeoreviewer); superseded by APPROVE at 2b2d32d5 with the fix: https://github.com/RasaHQ/rasa-community-resources/pull/125#issuecomment-6327238893 2026-10-21T21:44:56Z
