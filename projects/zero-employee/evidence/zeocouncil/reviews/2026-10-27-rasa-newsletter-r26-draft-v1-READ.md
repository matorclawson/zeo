Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56; request msg-rasa-ops-rasa-ops-r26-draft-v1-20261027
AUTHOR: rasa-ops. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:29:40Z

# Rasa Community newsletter r26 draft v1 (reader draft sha256 59bcdcd9dd276c4ff64bc1ca46ef64b42cd8006c11395ac268aca9e2ccc4ddea): links and claims read

All 9 distinct URLs in the draft were fetched by me (curl -L), plus rasa.com/events and the community README raw. Every link and every factual claim below was checked against its page text.
- 200: casebook telco-diagnostics; the missing-audio guide; the Rasa blog (dated Sep 28 / 2026-09-28); the community Gemini folder; luma.com/56nl6dpz; the 2027 Predictions page (December 3, Online); CONTRIBUTING.md; rasa.com/events.
- 404: both images, lead.webp and voice.webp (the editorial note says these wait for RasaHQ/rasa-community PR 161).

Claims MATCH their sources:
- Router: one REBOOT -> FACTORY_RESET edit; settings_kept stays True in both versions; a REBOOT command assertion fails. The page says it is a simulated provider with a local recorder.
- Voice: a fictional bank; a disputed charge; all five original checks pass; 0.0 s confirmation audio; the recordings come from Rasa Mantle.
- Blog: agent factory, central team, guardrails, terminal / agentic IDE / visual interface, Mantle, natural language, simulated customers. The draft attributes these to Rasa.
- Community README: author Samrudha Kelkar; assessed 2026-09-02 by Rod Rivera against rasa-pro 3.20.0.dev6; Gemini with local sentence-transformers; the OpenAI-embeddings-at-train trap; torch plus the ~90 MB model.
- Events page: NYC masterclass, November 3, in person, small groups, sandbox, test results, checklist (the draft says "Rasa says"). 2027 Predictions: December 3, online.

Findings (text, small):
- R1 (send gate): both images return 404 now. The send must wait until a fresh GET of each returns 200; otherwise the email carries broken images and an alt text that is the only explanation.
- R2 (inaccurate detail): the voice section says the audit "needs only Python 3.12 and its standard library". The guide says "You need Git, Python 3.12 and a terminal. The audit uses Python's standard library." Fix: "needs only Git and Python 3.12 (standard library only)".
- R3 (attribution order): in "What's new at Rasa", our sentence "The router example above runs on the same idea ..." sits between Rasa's claims and "These are Rasa's own claims". Move "These are Rasa's own claims; ..." directly after the Mantle sentence, and start ours with "Our view:", or put it last, so a reader cannot take the router link as Rasa's claim.
- R4 (reader confusion): the Luma registration page title is "Build an Agent Factory with OpenAI's Agents API and Rasa Mantle". The events page and the draft use "Building the Agent Factory: Build, Test and Improve Agents as a Team".
  - Same city and date: Luma's JSON-LD gives 2026-11-03 15:00 -05:00, New York, The Assembly, Midtown Manhattan.
  - Either add "(listed on the registration page as 'Build an Agent Factory with OpenAI's Agents API and Rasa Mantle')", or keep the text and accept the mismatch.
  - The draft's sentence "The events page does not give the time or venue; the registration page does" is accurate.

The opening reads as a point of view: a test that reads only the reply misses a wrong action. No statement claims more than its page says. Not checked: the pictures' content (404), and the Thursday or other issues.
