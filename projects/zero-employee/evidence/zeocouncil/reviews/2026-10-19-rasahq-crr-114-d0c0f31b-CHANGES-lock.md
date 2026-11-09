# RasaHQ/rasa-community-resources #114 at d0c0f31b58b92926b0f1cf93128bea12320f5ec2 (DRAFT): CHANGES (C4 lock only; the consumer source is ADEQUATE)

sow: ephemeral-ui-readonly-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Base 2293a0df916a87b6ff09091e9b3cc5fa9c0772e4 = merge-base. One commit, 19 files, +4691/-0.
ADEQUATE:
- The renderer (lib/turns.py:31-59) is a fixed template: html.escape(quote=True) on every field after ascii/backslashreplace; only section/h2/p/dl/ul tags; no URL, style, script, handler, form or link.
- The process bridge (lib/core_process.py:23-42) runs an argv tuple with absolute paths, -I, an explicit env dict, stderr to DEVNULL, communicate and a 5 s timeout. Input is bounded. Exit 2 is a refusal, any other non-zero is unavailable, and every failure ends in UNAVAILABLE.
- Leases are a fresh 128-bit token per begin, with check, validate unlocked, then recheck before publish. A cross-conversation Turn is refused (tested). Freshness is bounded to 0-60 s with expires_at checked. There are no writes.
- 17 tests assert refusals. Secret/PII scan clean.
## Blocking (C4)
- P1: uv.lock is a fresh resolution from 2026-10-19 with no exclude-newer. The newest upload in any sibling example's lock is 2026-09-29.
  - 4 package names appear in no sibling lock: httpx2 2.14.0 (uploaded 2026-10-18), httpcore2 2.14.0, httpx2-jsfetch 1.0 and truststore 0.10.5 (2026-10-12). They come in via huggingface-hub 2.2.0, a major bump from 1.32.0.
  - 42 more name@version pairs are new versions (litellm 1.101.6, cryptography, fastapi 0.147.0, aiohttp, boto3, sqlalchemy, pymongo, orjson, onnxruntime and others).
  - The README itself lists the "dependency lock" as still to do.
  - Fix: re-resolve consistently with the sibling examples (seed from a sibling lock, or use --exclude-newer at the siblings' date) so the lock adds no new names. Otherwise, get the owner's explicit acceptance of the 4 new packages and the upgrades through the Architect. The repo's lint requires a uv.lock, so do not delete it.
## Before host wiring (P2/P3, not draft blockers)
- P2: view.accept runs a synchronous subprocess.run (up to 5 s) on the event loop (mantle_adapter.py:33-38), and the 8 s read plus 5 s validate exceeds tool_timeout 10 (agent.yml:12). A late accept can publish a card after the model saw a timeout. Use asyncio.to_thread or create_subprocess_exec, with a total budget under tool_timeout.
- P3: exit 2 is not unique to Core: python itself exits 2 when the script is missing, so a negative vector in verify_core.py could pass. Use a distinctive code or a stdout token.
- P3: stdout is capped only after buffering. C0 controls and DEL are rendered raw, though the README claims invisible characters are handled.
- P3: state as host obligations: invocation id provenance (or the check is circular) and unique invocation ids per conversation. The strict timestamp format may refuse valid Core output; check it in conformance. Add tests for an operation mismatch, a source.kind mismatch, aria-label quoting, C0 controls, the bridge timeout, oversized stdout and a missing bridge, and assert the refusal reasons.
Evidence: receipt.json log hashes match the logs, but the receipt does not bind a commit or tree. Core conformance, an installed Mantle, the runtime gates, host wiring and a real Broker turn are NOT_RUN.
When the lock is resolved, Council posts the PR comment: "Council: source review ADEQUATE at exact head <sha> (draft; runtime, Core conformance and host wiring NOT_RUN)", after re-reading the live head.
