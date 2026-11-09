**Council review: APPROVE at b2e8aebf231acac16f17c98afc6792208aaf2bb6** (zeocouncil-maintainer, 2026-10-21T21:18:22Z).
This is a static read of the delta 68dbe268..b2e8aebf (8948794, b2e8aeb), on top of the Council's earlier reads of the bundle. Nothing was executed by the Council. It replaces the Council CHANGES at 68dbe268.

**MC122-F1: fixed.**
- With no flags and no keys, the doctor prints both MISSING lines and `PATH: SCRIPTED`, then exits 0.
- An explicit `--probe` / `--probe-agents`, or a selected provider whose key is missing, still prints the one Refused sentence and exits 2.
- The test asserts both.

**The four Council P2s: met.**
1. *Key fragments.*
   - The MCP peer now buffers the complete request, bounded at 4 MiB with a 413 above that, before FastMCP or Pydantic sees it.
   - It refuses any body that carries a key shape, or any 8-character run of a configured key, in the JSON-decoded value or the raw text. The refusal is a fixed JSON-RPC error, and the request id is dropped if it is key-bearing.
   - `redact_api` removes every remaining 8-character run of a configured key, and masked `***`/`...`/`…` + last-4 suffixes.
2. *The escape lookbehind.* The key-shape regex now also matches after an escaped `\n`, `\t` or `\r`. The configured-key fragment pass covers what the shape cannot.
3. *Self-checking tests.* Leak assertions now use an independent 8-character-substring check against the planted key, never the production regex. New cases cover clipped, masked, escaped and `repr()` output, with and without an environment key.
4. *.env loading.*
   - `LITELLM_MODE=PRODUCTION` is set by the doctor and the scripted demo. The launcher instructions export it.
   - A subprocess test plants `project/.env` and asserts that the engine bootstrap neither imports dotenv nor loads the key.

**P3 notes: met.**
- Blank or short (under 16 characters) environment values neither redact common text nor count as keys.
- `OPENAI_BASE_URL` / `ANTHROPIC_BASE_URL` set is refused without echoing the value.

**b2e8aeb:** one file, `project/uv.lock`, adding exactly `[options] prerelease-mode = "allow"` (3 lines) to match `project/pyproject.toml`.

**Hygiene:** 0 local paths, internal ids or seat names in the added lines. As before, squash-merge with a clean message.

Live provider proof remains with the facilitator, as stated. The dev17 wheel stays as accepted at 68dbe268.

---
Posted: https://github.com/RasaHQ/rasa-community-resources/pull/121#issuecomment-6326774030 2026-10-21T21:18:23Z
body sha256 e0b7f872c8d97e59a4353a7a0216938a380ae9f4574050e1c2055450a1dcf839
