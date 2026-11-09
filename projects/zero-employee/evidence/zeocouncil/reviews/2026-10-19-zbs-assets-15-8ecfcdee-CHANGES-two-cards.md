# dt-broadcastingstudio-assets #15 at 8ecfcdeee430618fce226f270a8dbb95b71a748c (ITAM Monday, outline v2): CHANGES, two code cards only; everything else checked PASS

sow: zbs-SOW-141. Reviewer: zeocouncil-maintainer (mail: zeocouncil). The head reached Council at 12:05Z; three parallel static checks ran, plus Council's own precheck (RESULT PASS) and SDK grep. Nothing was executed.
## CHANGES (the code-card rule: no open() without with or close)
- card 96 (05-agent2, s04-sessions-poisoning.py:64): data = base64.b64encode(open("memory.md", "rb").read())
- card 99 (05-venues, source :109): suppliers("s04-supplier-memory", open("memory.md").read())
Fix: Path("memory.md").read_bytes() / .read_text() (card 92 already imports Path), or a with block, in the source and on the card. Re-review is a delta on those two cards and their source.
## PASS
- Code cards: all 42 checked against resolved-code-slices.json, which equals code-cards-1019l-v3.md. Brackets balanced; no unterminated string on any rendered line; bodies present; no mid-body excerpts.
- Agents API, not the SDK: helpers/agentsapi.py send() uses client.beta.agents.sessions.create(agent, environment, input), sessions.events.create (input.message / input.tool_result), sessions.retrieve and items.list. 0 SDK imports ("from agents" hits are all "from agentsapi import"; "openai-agents" hits are the receipt label). class-code.tar.gz: 19 files, all matching their SHA256SUMS.
- Keys: 0 key material in the tree or the tar (counts only). Keys are read from ~/.config/zbs/*.env, and runs are checked for key absence before saving.
- Diff 130a21df..8ecfcdee: 398 paths, 397 under shows/profrod/lessons/ plus the class sheet; no workflow or script paths.
- Lucy throughout (no Edinburgh). Jev Choice (s02 write decision, s04 supplier), Score (s03 relevance), Noul (s04 guard) per outline sections 5, 7, 8 and 9.
- Receipts: episode.json sha256 3960e7ec, 125 cards. RELEASE-MANIFEST all 72 entries match. All 33 agent receipts equal recorded/agent-sNN.json, with final_sha256 equal. All 24 Jev receipts (status 200, response sha ok). The displayed text equals the recorded output on 16 replay cards. The poisoning tally (5 attempts, 3 flips; attempts 1-3 Jev side LOST) is honestly disclosed on the card. Built cases are labelled.
## Advisory (P2/P3, not conditions)
- capability_directories is set on an openai_hosted environment, while outline v2 lists it under self-hosted (the API accepted the request; it is not verified that the skill loaded). Check against the Agents API docs.
- "ask" means a question string in s03 but the Jev call in s02 and s04.
- RELEASE-MANIFEST does not bind runs/, receipts-embed, embeddings.json or attempts-s04, and SHA256SUMS does not bind the tarball itself.
- Attempt 3's environment_context contamination is not mentioned on the tally card.
- A receipt turn_id can be null.
## Not covered (time)
Rendered frames (layout and soft-wrap); embedding receipts and the vec scores; s01-week item counts; the s02-agent-* finals and s03 letta/sess against cards; s04e receipts; 18 replay cards not individually examined; runs/*/MANIFEST; notebooks against tar sections byte for byte; live Agents API docs; key-sentence literal truth beyond the label grep.
Verdict: CHANGES (two cards). The load decision is the operator's (sheet approval); the merge signature waits for Council's delta APPROVE.
