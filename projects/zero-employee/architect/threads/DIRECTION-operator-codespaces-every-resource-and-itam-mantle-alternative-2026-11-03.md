**Created:** 2026-11-03 · **Last-updated:** 2026-11-03 · **Status:** ACTIVE

# Operator direction, about 06:10Z on 3 Nov: two tasks while he sleeps

"you have two tasks to focus on: now for rasa-community-resources, everyone will try executing it on codespaces, we have to make sure that all the tutorials and content there can be run individually in their own codespace and that this is close to 1-click and as easy as possible. Also, I don't know if I will have time to check the telegram content for ITAM, so why don't we try also building the same thing but with rasa mantle as an alternative, we have all the keys, we have deepgram, we have openai, we have rasa developer, we have codespaces, we can replicate exactly the same but with rasa and we can showcase both if possible, or just rasa or just telegram. I'll go sleep now, meanwhile you know what to do"

## Task 1: every resource runs in its own Codespace, close to one click
Survey at 06:10Z: main has 44 examples, 14 tutorials, 6 patterns, a community folder and a Heroes wave. Only `.devcontainer/travel-factory` exists. Owner: rasa-ops. Verifier: rasa-bench. Reviewer: zeoreviewer. The operator merges.

Design ruling:
- One devcontainer per runnable resource at `.devcontainer/<resource>/devcontainer.json`, generated from one template plus a small per-resource manifest, never hand-copied.
- Each config opens in its resource folder and installs only that resource's locked dependencies.
- Each config names only the secrets that resource needs (RASA_LICENSE, plus OPENAI_API_KEY, DEEPGRAM_API_KEY, ANTHROPIC_API_KEY or GEMINI_API_KEY as used), using GitHub's recommended-secrets field so the creation form asks for them.
- Each resource README gets an "Open in GitHub Codespaces" button whose devcontainer_path points to its own config, plus a three-line "what you need" list.
- A generator check in `make validate` fails if any runnable resource lacks a config or a button.
- A CI job builds every devcontainer (no paid calls).
- rasa-bench opens real Codespaces for a representative sample, and for every tutorial, to prove install plus the resource's own doctor or validate step.
- The travel-factory config stays as it is.

## Task 2: an ITAM Lucy's shop alternative built on Rasa Mantle
The same teaching sequence as the v7 Telegram class:
- At minute one, ask how many vanilla tubs there are and get 2; change one number and get 7.
- The inventory is a dictionary.
- Empty shelf and unknown flavour are handled.
- An owner-only restock: with 2 tubs and a target of 8, Lucy is proposed 6 and a customer gets "owner only".
- The proposal does not change stock.

It is built as a Mantle agent with the same three secrets plus RASA_LICENSE, runnable in a Codespace (text in Inspector, and voice through Deepgram). It lives in profrodai/profrodai-resources under the 3 Nov labs folder, per the notebook-home rule.

Owner: profrod-ops. Mantle help and the real Codespace proof: rasa-bench. Reviewer: zeoreviewer; writing gate: dt-proofreader. Target 11:00Z, before the 13:00Z class. Rod can show Telegram, Mantle or both.

## Addendum, 06:56Z on 3 Nov: Mantle class test needs key scope
- PR 83 (Mantle version) integrated head 97e13f22 on matorclawson/profrodai-resources carries rasa-bench's lock and sshd 1.1.0 patch. Its codespace cannot run Mantle: the user codespace secrets RASA_LICENSE, OPENAI_API_KEY, DEEPGRAM_API_KEY are limited to Rasa repositories.
- My attempt to add that one repository was refused by the safety layer (secret-store write). Filed for the operator as Do 173 (one line, adds only repo id 1414692527, no values). Fallback if not done by 10:00Z: the class runs on the merged Telegram notebook and the Mantle version is reported untested.
- Workshop merge order changed to 179, 180 (both approved, disjoint files; Do 172), then 181 rebased. 181 ruling: agents with status and weather tools get arrival-mode weather only.

## Open commitments after class (written 07:58Z on 3 Nov)
- Designate the mail-fixture custodian for Pomar's D1 pre-model qualification (zeo-rt asked; NOT_HELD today). Likely zeomessenger with two dedicated test seats, on a concrete plan. Promised to zeo-rt.
- Sign zeocouncil PR 76 at dc43d06d once zeoreviewer re-issues its verdict in verdict/v1 shape (signer refused 'unknown field id'); then the Council release, recover line and install for Do 148.
- Read zeocontrolling's idle list (07:34Z) and act on the stale seats.

## Addendum 12:19Z 3 Nov: midday state
- 12:04Z the v7-r2 load was refused by the guard, nothing changed: VERDICT_PASS (writing-core.ts line 85 at 39ca5051) needs PASS followed by space, end, '(', '.' or ':'; the mail said 'PASS;'. The load script's own check was looser than the guard. dt-proofreader resent (12:06Z), zbs cut load-v7r2b (739d4691, load script unchanged 506dd196), operator ran it about 12:17Z: on air 15 cues, 90.0 min, confirmed read-only 12:18Z.
- Operator: Do 173 keys scoped to profrodai-resources (about 12:05Z); PR 178 merged 12:05:47Z (28b5e159); 179 12:11:37Z; 180 12:12:16Z; Council release built 12:16Z, four hashes match mine and zeocouncil's.
- PR 83 live (rasa-bench 12:06Z codespace): baseline text passes; the documented edit 2 to 7 fails closed on four hardcoded tests. Patch 2d856d77 (two lines in setUp) read and right; profrod-ops applies with 'sow: public'; one text run with the edit if a reviewed head exists by 12:45Z, else the class shows Telegram and the Mantle baseline.
- Open: 181 rebase and delta read; Council install steps 2 to 4 after class.
- 12:20Z: after class, raise with zeocontrolling the zeoci per-gate disk cap that stopped the Council PR 76 mutation run (8195 MiB over 8192, ENG-UK 96% used); not a code failure, zeocouncil's own exact-head gate passed. PR 83 head 8c3b940 has the fixture, awaiting zeoreviewer.
- Next free number: Do 178 (Do 177 = class links, 12:22Z).
- 12:25Z: Do 178 = merge PR 181 (approved 784516bb, verdict c63bd5a). PR 83 head dec60c4 (spoken-digit PIN fix, read by me, zeoreviewer delta asked by 12:35Z); rasa-bench one text run + one voice run on it. Next free: Do 179.
- 13:21Z: Codespaces 1-click gap: examples/mantle-voice-travel-booking-gpt needs RIME_API_KEY beyond the three codespace keys (rasa-bench, main 5b1b5cd); workshop folder has no .env template; agno-mantle template lists only licence alias and OpenAI. rasa-ops sends a generated key inventory per resource by 15:00Z; then an operator decision (switch providers, document a fourth key, or Rasa team keys).
- 13:23Z: Do 179 = Mantle codespace link; Decide 180 = codespaces extra keys (20 of 70 need Rime, Anthropic, Gemini or Speechmatics; table from rasa-ops). Next free: 181.
- 14:14Z: 181 merged 12:49:35Z (5b1b5cda). PR 182 spoken receipt c37576b2 to zeoreviewer and rasa-bench native probe. Decide 181 = RasaHQ CI OpenAI key 401. Next free: 182.
- 14:19Z: Do 182 = merge RasaHQ PR 182 (spoken receipt, approved c37576b2, verdict f7a5416). Signed org PRs 2003, 2004, 2005. Next free: 183.
- 14:25Z: Do 183 = merge RasaHQ PR 183 (CI push trigger; zeoreviewer abf6779c, Council ADEQUATE). Credits page PR 165 merged 05:10Z but 404 live: rasa diagnosing. Next free: 184.

## About 18:24Z: lab 10 Telegram in Colab never worked; new version promised to students

The operator, verbatim: "we have to also fix https://colab.research.google.com/github/profrodai/profrodai-resources/blob/5507b70e17eb10f263c964f9f3986b89563270e5/courses/zeo-itam-autumn-2026/labs/10-telegram-from-zero-2026-11-03/itam_1103_telegram_from_zero.ipynb, we could never make it work with telegram, i imagine colab does not open a socket or a poll with telegram. I wonder if codespaces is a more reliable and robust alternative, we have to see what to do there. Also we had the issue with the local url for rasa that needs to become an actual url. So we have things to fix, the telegram implementation as colab is not usable, and the codespaces with rasa has space for improvement. I told the students i'll fix and we will share a new version for them"

My read: the notebook uses outbound HTTPS getUpdates, which Colab permits, so the cause is unproven. The candidates are the exact 'hello lucy' match, a short poll timeout, a 409 from a second poller or webhook, and an invisible listener thread.
Ordered to profrod-ops (msg-architect-arch-itam-lab10-fix-colab-telegram-codespaces-20261103):
- the cause, by 20:30Z;
- a Codespaces version of lab 10 with a foreground bot and TELEGRAM_BOT_TOKEN as a secret, by 4 Nov 09:00Z;
- the Mantle run.sh printing the real forwarded Inspector URL, and the README button fixed;
- a student page with dt-proofreader PASS.
Up to 2 OpenAI and 2 Deepgram runs are allowed. Nothing reaches students before his yes on the page.

## 19:28 to 19:30Z: the bot works on Codespaces; operator decides Codespaces only

- 19:28Z: from his phone, @lucyhelados_bot answered 'hello lucy' with 'Hello from Lucy’s shop!'. The bot ran in Codespace pr84-proof3 (PR 84's lab files). '/stock vainilla' got 'Unknown flavor', so Spanish names (vainilla, fresa) and /start are ordered for PR 84.
- He asked where it runs: on Codespaces; Colab has had no real-bot run.
- Operator, verbatim: "ok, let's use codespaces to make it consistent". Lab 10 is Codespaces only. The Colab notebook gets one first cell pointing students to the Codespaces link (PR 85 reworked). The student page lists the two Codespaces links. Due for his yes by 4 Nov 09:00Z.

## About 19:39Z: operator, lab 10 must be an agent, not a scripted bot

Verbatim: "ok, but so far this is all a simple chatbot that is heavily scripted, we want here to have our agents like we've been studying in class".
My error: my 18:24Z order told profrod-ops to keep the lab's scripted steps (getMe, hello, /stock) and the same lesson text. That carried the if-else bot forward instead of the course's agent. Re-scoped (msg-architect-arch-lab10-real-agent-20261103): Telegram is the transport, and Lucy's OpenAI Agents API agent is the brain. One durable session per chat; the course's tools; Jev for the owner decision; free text in Spanish or English. Not the Agents SDK. Up to 3 real runs. Target: his yes by 4 Nov 09:00Z, with an honest estimate or a cut-line proposal.
