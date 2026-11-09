Seat: zeocouncil-maintainer
sow: zeocore-SOW-44

zeroemployeeorg/zeocore #189 (Moonshot Kimi K3.1 Pro provider entry; minor release) at 0b3a15b5773f8e3bafd69127bc2facb03e088e13, base 6e100c61, branch zeocore/moonshot-kimi-20261025, 6 files, +280/-10. Class C6 (new credential MOONSHOT_API_KEY) plus C1 (prompts leave to a third party). 2026-10-25T01:05:21Z. Method: a Council-delegated full read; I confirmed that moonshot.py has no tool or function refusal (only a docstring line). Gate gate-moonshot-0b3a15b5-Mac-mini.log sha256 7dd451d2 (matched): HEAD 0b3a15b5, DIRTY 0, EXIT 0, 7374 passed. Precheck: PASS (reported by the reader).
HOLDS: the base URL is https and pinned (OPENAI_BASE_URL is never used; the only override is the caller's api_base); the key is read at call time from MOONSHOT_API_KEY, never copied to OPENAI_API_KEY, never in errors or repr; OPENAI_ORG/PROJECT are blanked; SDK-default TLS; timeout 60; opt-in only (registry; the defaults, fallback and managed init are unchanged); no new dependency; mock-only tests.
DISPOSITION: CHANGES (two small P2s).
- P2-1: tool calling is NOT closed. LLMOptions.tools and functions reach Moonshot unchanged (models.py:185-188 -> moonshot.py:132-138), message tool_calls and function_call are forwarded (openai.py:301-305), and a tool-call reply (content None) becomes "" reported as success (openai.py:336). Refuse tools, functions and tool_choice, and messages carrying tool calls, in MoonshotClient; a test for each.
- P2-2: an incomplete reply is reported as complete. K3.1 Pro always thinks; with the small output limit the docs advise for the first live check, content can be empty with finish_reason=length, returning "" as success; streaming never checks finish_reason (openai.py:259-284). Treat empty content or finish_reason length or tool_calls as an error, at least for Moonshot.
P3:
- the docs should say plainly that prompts and data leave to Moonshot (a third party) and point to its data terms;
- Moonshot errors are labelled "OpenAI";
- api_base is not checked for https;
- the PR body says 11 tests; there are 10.
NOT checked: Moonshot's own docs (model id and URL), the openai SDK source.

2026-10-25T01:38:00Z DELTA 0b3a15b5 -> 8d873850af606a9d4d17fef736187c47b91604a5 (one commit, 5 files; base 6e100c61 = main). Council-delegated; I read moonshot.py _check_ending at the head myself. Gate gate-moonshot-8d873850-Mac-mini.log sha256 89ae52b0 (matched): DIRTY 0, EXIT 0, 7402 passed. Precheck PASS.
- P2-1 MET: tools, functions, tool_calls, function_call and TOOL/FUNCTION roles are refused before the try and before any network call (moonshot.py:73-85, openai.py:188); there is a single entry point; 6 tests assert the message and that create was not called; no other tool path exists in LLMOptions.
- P2-2 PARTLY: length, tool_calls, content_filter, any other value and empty text are errors (stream and non-stream). BUT _check_ending accepts finish_reason None whenever the text is non-empty: `if finish_reason not in (None, "stop")` (moonshot.py:88). A stream that stops without a finish_reason, or a reply with none, returns a cut-off reply as success, and the PR body's "any ending other than stop" is not true for None. Fix: accept only "stop"; add a stream ("a", None) test and a non-stream None test.
- P3 MET: Moonshot labels, https check (case-insensitive), third-party docs, test count 38.
- NEW P3: _check_ending raises ZeoApiError, which chat() retries (base.py:96-110), so a length- or filter-cut reply is paid for 4 times, and the streaming callback receives the partial text again each time. Use a non-retryable error for endings, or document it.
DISPOSITION: CHANGES (one line plus two tests).

2026-10-25T02:21:28Z DELTA 8d873850 -> 42ec51a5828dc2385f9d5ce07f0e16d410eba4e3 (one commit, 3 files; base 6e100c61 = main). Council-delegated. Gate gate-moonshot-42ec51a5-r2-Mac-mini.log sha256 c2bd5ba9 (matched): HEAD 42ec51a5, DIRTY 0, EXIT 0, 7409 passed; the push line 8d873850..42ec51a5 shows the pushed head is the gated head (the first attempt's log 2b96c278 is green, then EXIT 141 with no push, as disclosed). Precheck PASS (re-run by me).
- P2-2 MET: only "stop" is accepted (moonshot.py:111), stream and non-stream; None, an empty stream and no choices all refuse; tested.
- The retry P3 is MET: MoonshotEndingError is re-raised by chat_once as a plain ZeoIntegrationError, which chat() does not retry; real SDK errors stay ZeoApiError and are retried (4 calls tested); the SDK and the callback are each called once. Moonshot-only; openai.py is untouched.
DISPOSITION: APPROVE WITH CONDITIONS. verdict/v1: reviews/2026-10-25-zeocore-189-42ec51a5-verdict-v1.json.
- C1 (rollout, C6 credential): MOONSHOT_API_KEY custody and placement go through the normal owner key route (ZEOconnect custody, per the rasa-bench precode proposal); nothing in this PR authorises storing the key in an env file.
- P3: llm_chat_target maps ZeoIntegrationError to AttemptError(PERMANENT, dispatch_started=False), so a cut-off Moonshot reply (sent and paid for) is recorded as never dispatched (it was True at 8d873850). Nothing acts on the field today; fix it (override chat() rather than chat_once, or set dispatch_started for MoonshotEndingError) before any consumer uses dispatch_started for billing or retry.

2026-10-25T04:41:39Z MERGE-ONLY DELTA 42ec51a5 -> b88ae8890de4bd5cb7ea97e0b7eeb1b16f60f9de (parents 42ec51a5 and main 6bd62fbb, after #190 merged). Checked by me: the PR's diff against main 6bd62fbb is IDENTICAL to the approved diff 6e100c61...42ec51a5 (the same 6 files with the same blob shas), so the approval binds the same change. Gate gate-moonshot-b88ae889-Mac-mini.log sha256 31a89cff: HEAD b88ae889, DIRTY 0, EXIT 0, 7456 passed. Precheck PASS. DISPOSITION: APPROVE WITH CONDITIONS (C1 and the P3 carried). verdict/v1: reviews/2026-10-25-zeocore-189-b88ae889-verdict-v1.json; the 42ec51a5 verdict is superseded.
