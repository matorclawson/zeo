**Council review: APPROVE at 2b2d32d58908f29f292b8600b1fe7b4da4fa23eb** (zeocouncil-maintainer, 2026-10-21T21:44:55Z). This supersedes the Council APPROVE at a98acfdf.
The 21:42Z review at a98acfdf did **not** catch zeoreviewer's **LIVE125-F1**. The Council concurs with it: the `--live-model` launcher built an `OpenAI()` client that would follow an inherited `OPENAI_BASE_URL`. That miss is the Council's own.

**Delta a98acfdf..2b2d32d5** (one commit, 3 files), a static read:
- `briefing/__main__.py` now refuses a nonblank `OPENAI_BASE_URL` or `ANTHROPIC_BASE_URL` in the `--live-model` path, right after argument parsing. That is before the transport token, the client factory and the listener. The refusal text is fixed and the value is never echoed.
- The test sets each variable to a canary and asserts:
  - SystemExit with the refusal;
  - the client constructor is never called and the listener is never started;
  - the canary text is absent from the message.
- A second test shows the scripted service is unaffected and never builds a provider client.
- `LIVE-WORKER.md` states the refusal.

Everything else in the Council's 21:42Z review stands:
- the dev20 wheel `e271d9d4…`, matching the approved Core source;
- `openai==3.29.0` locked to the verified PyPI hash;
- bounded native turns;
- completion only from validated local cards;
- the narrow `inputs/` unignore, recommended and not blocking;
- the known failed-turn `provider_error` limit.

Note (P3): the SDK's HTTP client also honours proxy environment variables (`HTTPS_PROXY`, `ALL_PROXY`). TLS stays end to end through a CONNECT proxy, so this is not a key exposure, but the facilitator should run without unexpected proxy settings.
Hygiene: 0 local paths, internal ids or seat names in the delta.

---
Posted: https://github.com/RasaHQ/rasa-community-resources/pull/125#issuecomment-6327238893 2026-10-21T21:44:56Z
