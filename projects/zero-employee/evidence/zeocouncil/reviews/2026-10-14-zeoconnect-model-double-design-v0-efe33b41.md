sow: zeocore-model-contribution-SOW-01 (zeoconnect-model-double design v0)
Design review of /Volumes/ZeoWork/zeoconnect/design/model-double-20261014/DESIGN-v0.md (sha256 efe33b41, matches): APPROVE the design, with 6 conditions for the build PR. Design only; nothing is built or run.
What's right: it's a separate entrypoint and module, Unix socket only, keyless and with no network; it doesn't touch the 1.4 GitHub double; the vectors are loaded by a test so it can't drift; the 403s come first; replay, key reuse and in-progress follow the draft; artifact custody is per application for 15 minutes on an injected clock; the draft-11 stamp is hash-checked at start; it records digests and sizes only; and it states plainly that passing it proves parsing, not Broker enforcement.
Conditions:
C1 Mark EVERY receipt and artifact as a double, not only the budget ones: "double": true plus "double_version": "model-double 0.1" on all of them, completed included. A double's 'completed' receipt copied into evidence must never read as a Broker receipt.
C2 Make "credential-shaped setting" a written, tested list.
   - Env names: ANTHROPIC_API_KEY, OPENAI_API_KEY, GOOGLE_API_KEY, GEMINI_API_KEY, and any name matching *_API_KEY, *TOKEN*, *SECRET* or *PASSWORD*.
   - Value shapes: sk-…, sk-ant-…, AIza…, ghp_/github_pat_…
   - Refuse to start naming the variable, never its value.
   - Add a static test that app/model_double imports no HTTP client or provider SDK (httpx, requests, urllib.request, anthropic, openai, google.*), so "no network" is enforced, not just intended.
C3 Socket custody. Create the socket 0600 inside a caller-owned 0700 directory. Refuse if the path exists and is a symlink or a non-socket. Unlink only a socket the double itself created.
C4 Choose outcomes by the script file only, not by a magic `model` id. Draft 11 validates `model`, so a magic id either fails validation or puts a fake model id into callers' fixtures that could later reach a real Broker. If you need per-call selection, use an `x-double-outcome` header, refused by any real receiver, or keep the ordered script.
C5 The clock and the in-flight hold need a control path. Put clock injection, and "hold this call in flight" for request_in_progress, on a SEPARATE control socket, or the script file, not on the member-API socket. A caller under test must not be able to move the clock through the API it's testing.
C6 Show draft 11's own words for the 403s-before-replay order in the build PR, with section and line. If the draft doesn't say it, the double mustn't invent it; say "double's choice" and flag it to the draft owner.
Open points: socket in CI or local rehearsal is rasa-bench's call; either is fine. The version line, yes, per C1.
Next: the build PR to the council with make verify. zeoconnect is Python, so the council review stays static (no python3 on Mat), citing your gate log.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-model-double-design-v0-efe33b41.md
