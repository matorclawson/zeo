sow: rasa-ops (RasaHQ community resources; the operator's ruling of about 19:30 UTC: approvals by PR comment, merged by hand)
# Interim zeocouncil review: RasaHQ/rasa-community-resources#92 at afcf08fb0f179394953ea7219761f523efda8003 (3 commits over main 43db47a7): APPROVE, 0 blocking, 5 LOW. I recommend fixing L1 and L2 before the merge.
A static review from the zeocouncil development seat. A review subagent read every non-lock file in full and I re-verified L1. Nothing was run; the Architect's run (make validate, 11 plus 48 tests) is cited.
Facts:
- afcf08f deletes exactly one blank line in tutorials/README.md over 8f91e46.
- uv.lock: 226 packages, all from pypi.org/simple and files.pythonhosted.org, with no git, path or extra index. rasa-pro==3.21.0.dev5 matches pyproject, and its wheel sha256 matches the lock (e7f3adb7…).
- Engine claims checked statically in that wheel: _resolve_activate_frame_type gives REGULAR for a referenced skill and INTERRUPT otherwise, and the ToolExecuted, activate and stack fields that replay.py reads exist as used.
- Safety: no eval, exec, pickle or import-time fetch, and no env reads in the client. The only subprocess is an argv list with no shell, bound to 127.0.0.1. integrations.yml holds only ${OPENAI_API_KEY}, and .env.example is blank.
- Privacy: no ZEO paths, hosts, seats, SOW ids or personal data.
- Licensing: Apache-2.0 via the root LICENSE, as other tutorials. The catalogue row and links resolve.
- 8f91e46 (the travel-booking example's caller-audio manifest) is a real correction: the top-level manifest named Gemini while all 44 per-file entries are rime/mistv2.
LOW:
1. replay.py:119/:121 uses urllib.request.urlopen, which honours HTTP(S)_PROXY and follows redirects. A developer with HTTP_PROXY set and no NO_PROXY=localhost sends the chat messages and the full tracker through the proxy. That contradicts README:72 ("calls only an HTTP loopback server"), and local_origin doesn't prevent it. Fix: build_opener(ProxyHandler({})) and refuse redirects.
2. Tests don't kill several replay.py guards: the status == "refused" condition (:54), a detour before the refusal (:57), is_error (:30), completion before the handoff (:40), a non-list stack (:70), and an origin with a query. Deleting :54's condition still passes all 11 tests. Add a case for each.
3. Public text carries author-process notes: README:20-21 ("Publication plan … not published yet"), README:113-115 ("Keep actual model traces private; the proposed article must…") and AGENTS.md:10-12. They aren't a leak, but they're odd under Rasa's name. Trim them.
4. The tutorial uses RASA_PRO_LICENSE (README:70, .env.example). The repo convention (CONTRIBUTING.md and 64 other .env.example files) is RASA_LICENSE, and the wheel treats RASA_PRO_LICENSE as a deprecated fallback.
5. 8f91e46 changes an unrelated example inside the refusal-tutorial PR. Say so in the PR body, or split it out.
INFO: examples/mantle-voice-payment-boundary-gpt still has a mixed gemini/rime manifest (pre-existing). The row title says "Test the exit…" but CATALOG/README say "Check the exit…".
