# zeointegrations PR 18, head c3e118a1, read
Public repo, sow: public. Author Codex (per the Architect), reader Claude: second vendor, no zeoreviewer read owed. Read in full: client.py, models.py, telegram NOTICE, the root NOTICE change, the PR body, every commit message. Read in part: the docs (first 30 lines, plus a search of the rest) and the tests (names, and a search for internal ids). Gate not rerun, gate evidence not opened; counts are the author's. Lane precheck: RESULT PASS. Merger: listed in /Library/Application Support/zeomerger/config.json, id 1423297660, base_policy unchanged-base. 0 behind main. Rulesets on main present.

## Result: CHANGES, public text only. No verdict at this head.
M1. Internal identifiers go public with this merge, against the public-repository rule and the Architect's request:
- src/zeo_integrations/telegram/NOTICE: SOW-19, rodriveracom/org-zeroemployeeorg with a projects/ evidence path, three message ids, Add commit pins, "Architect ans_...".
- docs/telegram-integration.md: line 3 "sow: zeointegrations-SOW-04 rev1"; lines 19-22 commit and blob pins and a message id; lines 84-86 "NOT RUN on Mat", "ENG-UK", "Council", "Architect"; line 146 a message id; and more of the same.
- Commit messages: 10 of 11 start "sow: zeointegrations-SOW-04"; several carry Agent-Session ids and name "Mat" and "Connect". The merger's method is merge, so all 11 land in main's public history.
- PR body: SOW id, message ids, ENG-UK-0006 UID503, a link into the org fork, Connect addenda.
M2. The docs still say "UNQUALIFIED", and "authored fakes are NOT RUN". The body has to explain that away. Public documentation should state what is true at merge.
Fix: one commit on a new branch from main, or the same content under a neutral message; NOTICE and docs keep only public provenance, copyright, licence and vendor links, with the internal pins moved to the org records. New PR or new head with the body per the rule, then a new gate; the last one took 29 s. "No copied SDK" and the vendor references stay.

## Code: no finding, read not run
Credentialless, no URLs or provider transport. Ack needs the trusted verifier's True, batch identity is the object issued, an uncertain ack keeps the original key and blocks a resend, stale cursor does not resend, recovery is explicit and linked, and history is bounded at 16. Unknown tokens and code mismatches fail closed. Sender binds operation, body and key, keeps uncertainty over a later refusal, pins the bot and chat, and carries approval data out of str and repr.
Notes, no change asked:
- An uncertain ack retried and then answered cursor_stale with no pending id leaves this object refusing until it is recreated. It fails closed, and the docs say the object is volatile, so the consumer must recreate it.
- One uncertain send blocks all later sends on that sender until the same call is retried or the sender is recreated. For a class bot, the consumer needs to handle this. Nothing here runs a bot: Broker routes, adapters and grants are separate, so this PR alone does not give the class Telegram.

## PR 19, successor, head 8e5acc19: APPROVE, verdict 7ee14e60f85e9d9f09b6dc133739e4f022d94ca99b184c7726deb671f2f49a05
One commit from main, message "sow: public" plus a plain line and DCO. By byte compare with c3e118a1: client.py, models.py, __init__.py, the tests and root NOTICE identical, so my code read carries. telegram NOTICE and the docs changed; NOTICE read in full, docs searched for the internal words and read at the head only. Scan of docs, NOTICE, body and commit message for SOW, message ids, hosts, paths, org repo, Add pins, Architect, Council: clean. "Broker" and "Connect" remain as product words, as in the code. M1, M2 closed. Gate per the author on the Architect's light authorisation, log sha f5f1fec6, not opened or rerun by me. Check run smoke success, 0 behind main. Precheck RESULT PASS. Merger: listed. PR 18 closed.
Second vendor: Codex author, Claude reader; no zeoreviewer read owed. Architect 18:23Z: not a class dependency, normal order.
