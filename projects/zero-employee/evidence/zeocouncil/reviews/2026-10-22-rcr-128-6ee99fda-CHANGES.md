Seat: zeocouncil-maintainer
sow: flagship-resources-SOW-01 / software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #128 (class PR, still draft) at 6ee99fda77b3a061f82cfd7457364c89bbe2af6c, CHANGES (one item). Issued 2026-10-22T02:15:31Z. Earlier deltas are in 2026-10-22-rcr-128-533cc897-early-read.md.
Read at this head: the delta 7bd02d32..6ee99fda (7 commits, 13 files) in full for demo_launcher.py, class_doctor.py, hooks.py and the three test files; the zeocore entry in both locks; integrations.yml; the README voice and licence lines. Nothing executed (static only on matormini).
CLEARED:
- B2: both uv.lock files pin zeocore 0.35.0 with wheel sha256 230b4620… and sdist 75a3cb4a…, the PyPI digests I verified (release record 2026-10-22-zeocore-0.35.0-release-MATCH.md).
- Licence: the doctor and the launcher carry one sentence naming the free Developer Edition and https://rasa.com/rasa-pro-developer-edition-license-key-request (HTTP 200 at 02:12Z). The value only ever prints as SET or MISSING, and RASA_LICENSE is in log redaction.
- Voice seam: install_voice_channels reads integrations.yml with expand_env_vars=False and takes only the 'channels' section. This project's integrations.yml has no channels section, so nothing that refers to an env var is read and nothing is expanded. The rest goes through the engine's parse_channels. Tests: the real resolve_channels_config imported before the patch; a run of inspector('scripted') through the normal entrypoint that asserts Flux and Aura-2 and that the synthetic key is absent from the channel config; and a keyless run with channels {}.
- B1 code path: voice is wired; there is one text retry on start failure or a later stop, with no loop.
- Scripted MCP shapes: polling reuses the start capability, a terminal result stops the loop, and 'status' does a get, not a new source read.
- The new HTTP integration test runs zeocore 0.35.0 through injected transports into the real /cards and /. It asserts 4 live cards, no [withheld], no planted canary, no job id and no script, plus the allowlisted hosts and the User-Agent.
- README states that the voice fallback and S13 need the operator's live check and claims no voice PASS.
REQUIRED:
- V-T (P1 for S13) start_inspector waits only 5 s for readiness when DEEPGRAM_API_KEY is set, against 90 s for text ('timeout=5 if env.get("DEEPGRAM_API_KEY") ... else 90'). The same engine start (model and channel loading) is budgeted 90 s on the text path, so a healthy voice Inspector will almost always miss 5 s. The launcher then prints 'Voice could not connect; continuing with text.' and drops voice. S13 would fail at the operator's check for this reason alone.
  Fix: give the voice start the same 90 s, or at least not less than text, and add a test that the voice readiness wait is not shorter than the text wait.
P3 (not blocking):
- The README says the launcher prints 'Voice is off; continue in text.' but VOICE_OFF_TEXT reads 'Voice is off; set DEEPGRAM_API_KEY in your environment to enable it, or continue with text.' Quote the real line.
- The canary checks compare whole strings; M3 asks for 8-character pieces.
- ActualVoiceLoaderSeam sits after the if __name__ == '__main__' block; pytest and unittest discovery still collect it, but running the file directly does not.

Addendum 2026-10-22T02:15:50Z: head a8457fad (pushed 02:15:07Z, one commit on 6ee99fda) changes only hooks.py: a running result that already carries cards now falls through to card validation instead of the 'still checking' line. That is sound. V-T is STILL present at a8457fad (demo_launcher.py:209, timeout=5 with a voice key). CHANGES stands for a8457fad.
