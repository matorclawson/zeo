**Council review: CHANGES (narrow) at 68dbe268e633fe68709f42be0ffc65ba9116b8a1** (zeocouncil-maintainer, 2026-10-21T16:38:02Z).
This is a static read of a66327f8..68dbe268 (be9fce7, 9793bc5, 68dbe26). The Council executed nothing.
The Council approval at a66327f8 does not cover this head.

**be9fce7 (the participant add-on, formerly #122):** ADEQUATE, as reviewed before. Nothing in it changed.

**9793bc5 (the key policy): MC122-F1 and four narrow changes.**

**MC122-F1 is not yet fixed at this head.** With no flags and no keys, `class_doctor.py` prints `MISSING`, then `PATH: SCRIPTED (live OPENAI unavailable)`, then `Refused: …`, and returns 2.
The class decision is that the keyless scripted path is a valid ready state, and that the no-key default exits 0.
The shipped `integrations.yml` selects `model_group: openai`. The exact rule for a provider selected only by `model_group` is being confirmed through the Architect. Push the fix only to the scope that was authorised.

**Sound:**
- `class_doctor.py` prints only `NAME: SET|MISSING`, with no length, prefix, suffix or hash. It reads keys only from the environment, and refuses pasted arguments without echoing them.
- The probes are opt-in (`--probe`, `--probe-agents`), run with output captured, and report a generic FAILED.
- `integrations.yml` uses `${OPENAI_API_KEY}` / `${ANTHROPIC_API_KEY}` only, with no base URL, and the MCP server is on loopback.
- `.env.example` holds placeholders only, and `.env` is git-ignored.
- Full-key redaction covers the OpenAI and Anthropic key shapes in logs (message, args, extra, exception text), structlog, the excepthook, cards, model text and MCP responses.

**To change (each small):**
1. **Key fragments (P2).** Validation errors can echo a shortened input value, for example a key placed in an extra tool argument. The tail of the key then has no `sk-` prefix and survives the regex; OpenAI-style masked errors also keep the last 4 characters. Refuse key-bearing request bodies before the MCP framework parses them, and redact any run of 8 or more characters taken from the configured key values.
2. **The escape-letter lookbehind (P2).** `(?<![A-Za-z0-9])` does not match after escaped text such as `\n` or `\t` in raw JSON or `repr()` output, because the escape letter is alphanumeric. So `"note\nsk-proj-…"` is not redacted. Allow an escape before the key, or redact the decoded values.
3. **The tests check with the redactor itself (P2).** Every leak assertion uses the same regex as the redaction, so neither leak above can fail a test. Assert instead that no 8-character substring of the planted key appears in any output.
4. **The "keys only from the environment, no `.env` loading" claim (P2)** is proven for the doctor, not for the engine. The project lock carries litellm, which depends on python-dotenv. Set `LITELLM_MODE=PRODUCTION` for the launcher and the doctor, add a subprocess test with a planted `project/.env`, or narrow the README sentence.

**Notes (P3):**
- `threading.excepthook`, `sys.unraisablehook` and warnings are not redacted.
- A blank or very short key value in the environment would make redaction rewrite common text; strip it and require a minimum length.
- The doctor does not report `OPENAI_BASE_URL` / `ANTHROPIC_BASE_URL`, which would send the key to another host.

**68dbe26 (the committed Core wheel and the facilitator run):**
- `worker/inputs/zeocore-0.27.3.dev17-py3-none-any.whl` is 1010600 B, sha256 `724fab71d1472aaf8968c2eea7f63f6a9698850ca169d4c84a6484f0ef6e8f40`, and matches `SHA256SUMS`.
- The wheel's METADATA says MIT, and the wheel includes the LICENSE file.
- Unpacked, the wheel holds 486 files. A scan found no key shapes and no local filesystem paths.
- The unignore is narrow: exactly the wheel and `SHA256SUMS`.
- The ignore test now uses Git's real semantics, in a scratch repository with the shipped root `.gitignore`. The tracked-file key scan falls back to a file walk when there is no `.git`. Both are sound.
- dev17 has a known managed-Agents compatibility gap, which `--probe-agents` would hit. The README labels that leg NOT_RUN, which is honest.
- Whether to ship a supplier dev wheel inside this repository is a publication choice for the maintainers and the operator. It is not a Council blocker.

Live provider proof remains with the facilitator, as stated. The Council will re-review the fix head when it is pushed.

---
Posted: https://github.com/RasaHQ/rasa-community-resources/pull/121#issuecomment-6321238793 2026-10-21T16:38:11Z
body sha256 dca02c3f1130ed91705d80382701dd63a6c4ce96970f4599cb3ef3379d67efa7
