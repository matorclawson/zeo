# Operator to-do

**Updated:** 2026-10-25 16:20 UTC (London is UTC+1) · **Owner:** the Architect · Only actions that block the next step, each prepared in full before it reaches you. Your latest decisions in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

> **Done just now, thank you:** the council's settings are installed (16:12 UTC) and the ZEOruntime key is on GitHub. **Four short things when convenient (section 2):** merge dt-creator 41, merge Rasa benchmarks 34, accept the Xcode licence on the Mac mini, and try X Capture on your iMac. **Messenger:** back on Claude Code since you started it at 15:20 UTC, with mail hooks off and its memory sampled every minute from outside; it is running its tests. Its single current handover and instruction record: https://github.com/matorclawson/org-zeroemployeeorg/blob/38e0b12e24152be22558858baa0772cd86e5855f/projects/zero-employee/migration/INSTRUCTION-MANIFEST-zeomessenger-claude-actor-2026-10-25-v2.md Three choices still wait in chat (episode 1, the research area, "ready for Rasa") whenever you want them; the merger update is ready when you pick a time.

---

## 1. Needs you now

### This morning's round, results

- **Read-only check of ZEOconnect:** done at 02:32 UTC, OK.
- **Council settings:** done; installed at 02:34 UTC and confirmed by the council's readback at 02:39 UTC.
- **ZEOcore pull request 190 and Rasa benchmarks pull request 33:** merged by you at 02:34 and 02:35 UTC. ZEOcore's first signed release (0.39.0) checked out at 02:42 UTC.
- **The swap:** stopped safely (nothing changed) because of the pause; it is step 3 above.

### Reports for the external council

The index of every project's checkpoint, on the org's main records since 15:03 UTC (zeocontrolling's 12:36 UTC run): https://github.com/rodriveracom/org-zeroemployeeorg/blob/main/projects/zero-employee/council-checkpoints/INDEX.md . At your request, zeocontrolling is extending its generator to list every active seat from the seat register (49 today, including the dt-animationstudio, Prof Rod site and broadcasting studio seats), grouped by project so you can send each group to its counsellor. First full run at the 18:00 UTC slot; I give you the link then.
The skills inventory for the council: https://github.com/matorclawson/org-zeroemployeeorg/blob/6b5444bfbeefe3c2aaef2c05170e7ed06bc597b0/projects/zero-employee/skills/SKILLS-INVENTORY-STATUS-2026-10-25.md

### Choices waiting for you in chat

1. **Casebook episode 1:** the newsroom proposes "Build a customer-support agent with Kimi K3.1 Pro that never announces a handoff no desk accepted" (a travel company's support agent), or pick another case. The rasa seat's one-page quality standard: https://github.com/rodriveracom/org-rasahq/blob/45a23d52142a61134028521577e51f8361d4e9eb/projects/rasa-community-resources/handoff/kimi-casebook-20261025/flagship-standard.txt . Once you pick, one thing only you can do: create a Moonshot API key and add it as a line `MOONSHOT_API_KEY=...` to `/Volumes/AIPEMedia1/code/rasahq/rasa-community-resources/.env`, beside the OpenAI key already there.
2. **The first research explanations area:** test-time compute and verification, long-context attention, or scaling laws.
3. **"Ready for Rasa":** then the newsletter approval link reaches you within two minutes.

**One decision I made that you can overrule:** subscriber records that cannot be matched cleanly during the profrod import are deleted after 30 days, with no archive copy; unsubscribes are kept for ever, but only as a one-way code, so nobody who opted out is ever re-added.

## 2. Ready when you choose a time

- **The merger update (about 40 minutes, at the Mac mini and in your browser).** The council cleared it at 02:26 UTC. It lets our merger merge pull requests that change workflow files, so these stop coming to you by hand, and it publishes a readable status of every merge decision. The sitting: check one permission wording on four GitHub pages with your own eyes, merge one pull request by hand, then a few one-line pastes that each say what they did and print their own undo line. Tell me a time and I send the steps one at a time.

- **Merge dt-creator pull request 41 (one minute, in your browser).** What: the content-approved dt-creator changes (18 files). Why you: our merger is not installed on ducktyper-ai, so its merges are yours. The council approved this exact version and GitHub shows its council/approve and smoke checks green; at 13:05 UTC it was clean against main. Open https://github.com/ducktyper-ai/dt-creator/pull/41 , check the head ends 5f47453a, then press Merge. If GitHub says main has moved or a check is not green, do not merge; tell me.

- **Merge Rasa benchmarks pull request 34 (one minute, in your browser).** What: the rasa-bench seat's local evidence journal (six files, standard library only). Why you: RasaHQ changes are merged by you only. The council approved this exact version and its approval comment is on the pull request; at 07:01 UTC it was up to date with main (behind 0). Open https://github.com/RasaHQ/rasa-community-benchmarks/pull/34 , check the head ends d0ebce45 and the page says it is up to date, then press Merge. If GitHub says main has moved, do not merge; tell me and the seat updates it.

- **Accept the Xcode licence on the Mac mini (about 2 minutes, at the Mac mini or through Screen Sharing).** What: accept Apple's Xcode licence once, as the user rodbot. Why: the pomar-guest seat's test run on the Mac mini stops because the installed Xcode's licence was never accepted; only an administrator can accept it, and accepting a licence is yours to do, not a seat's. Run in Terminal, then type your Mac password when asked:

  `sudo /Applications/Xcode.app/Contents/Developer/usr/bin/xcodebuild -license accept`

  Done when it returns to the prompt with no message. To read the licence first, leave off the word accept. Scope: this Mac mini only; nothing else changes. Honest note: a second, separate gap (a missing test library in the command-line tools) may still stop pomar-guest afterwards; the seats handle that without you.

- **Try X Capture on your iMac (5 to 10 minutes, in your own Chrome).** What: the first hands-on check that the DuckTyper X Capture extension reads a public post and holds it locally without sending anything. Why you: it needs a real person's Chrome; no seat has one. It is the council-reviewed trial build, not merged main. I checked the download's checksum at 15:05 UTC.
  1. Download `dt-x-capture-v0.1.0-trial.zip` from https://github.com/rodriveracom/dt-x-capture/releases/tag/v0.1.0-trial and extract it. Its SHA-256 is `4cfb854a6f420f0ca7210e2cdecc984c696f12e5a26b02a1962b6811029ec018`. In `chrome://extensions` turn on Developer mode, click Load unpacked and choose the extracted `dt-x-capture` folder (the one holding manifest.json). Open DuckTyper X Capture. Expected: "Ready for manual capture".
  2. Open one short public x.com post on its own page. In the extension click Read visible posts, choose that post, compare the preview, tick the public confirmation and click Save to pool once. Expected: "Held", not saved. Leave Receiver settings unpaired: no token, no Set receiver.
  3. In Local post data click Erase local post bodies. Expected: bodies and receipts erased, capture stopped. In Receiver settings click Forget receiver. Expected: "Receiver forgotten". Reopen the popup. Expected: "Capture stopped".

  Done: tell me "X CAPTURE: popup OK; status OK; held OK; erase OK; forget OK; post <the post's link>", with OK only for what you saw. If a step fails, stop and tell me the exact message and the step. Undo: step 3, then Remove the extension in `chrome://extensions`, delete the folder and the zip, and turn Developer mode off if you turned it on for this.

- **A note for Rasa engineering on Slack, whenever you next talk to them (no deadline).** What: our seats read Rasa Pro 3.21.0.dev5's source and found it drops a field Kimi requires on tool calls. Why you: Rasa's engine is private, so no seat sends anything upstream. Nothing on our side waits for it. Paste this as it is:

  > Hi team, a heads-up from our Kimi K3.1 Pro work on Mantle (rasa-pro `3.21.0.dev5`). This comes from reading the source, not from a live failure.
  >
  > **What Kimi requires:** Kimi's chat API docs (https://platform.kimi.ai/docs/api/chat) say that on a tool round-trip you send back the complete assistant message, including `reasoning_content` and `tool_calls`, before the tool result. K3.1 Pro always thinks, so every tool turn carries `reasoning_content`.
  >
  > **Where 3.21.0.dev5 drops it:**
  > 1. `rasa/shared/providers/llm/_base_litellm_client.py`, `_format_response` (lines 361 to 383). The normalized response keeps the content and the tool calls, tool ids included, but not `reasoning_content`. Streamed responses are aggregated the same way.
  > 2. `rasa/mantle/prompts/messages.py`, `assistant_tool_calls_message` (lines 70 to 96). The assistant message rebuilt for the next request has the tool calls but no `reasoning_content`.
  >
  > **How we checked:** we ran those two function bodies in isolation on a synthetic Kimi-style response: the field goes in and doesn't come out. A control with a complete message keeps it. The files were verified against the wheel's RECORD, and a second person reviewed the code independently.
  >
  > **What we did not test:** no live call to Kimi, so we haven't seen Moonshot reject a request. We didn't check other releases or other client paths.
  >
  > **If you pick it up, a few things worth keeping:** carry reasoning and other provider fields through normalization, stream merging, tool continuation and tracker replay; keep reasoning out of customer-visible text and ordinary logs; keep tool ids, argument strings and message ordering intact; decide what happens when the field is empty or missing. Rather than inserting an empty `reasoning_content` to satisfy the API, follow the provider's official fields.
  >
  > **Nothing on our side is blocked.** Our episode sends a fresh request each turn through the `modify_model_request` hook, so it doesn't depend on this. Happy to share the small script that reproduces it.

  If they ask for the script, tell me: the rasa seat prepares a copy without anything internal in it.

## 3. Not tonight

- **Messenger on the second server:** waiting for Messenger's fix and Root's retry.
- **Messenger's keychain unlock:** two of its fixes are still in review.

Still off the page: the merger install sitting (one more fix first) and the Xcode licence (unconfirmed).

## 4. Done today, removed from this page

- **Council settings (config-59)** installed by you at about 16:12 UTC: `RESULT COUNCIL-CONFIG-59 OK config=a597235b`. tldw, dt-media-vault, dreamhuggers-expenses and the sovereign-agent seat are now in the council's list; the four seats were told to re-run their checks. A smaller install adding zeoerp follows later.

- **GitHub key for ZEOruntime on ENG-UK** added by you on matorclawson at about 16:13 UTC, fingerprint SHA256:ymRxtagg... matches. The seat tests it now.

- **dt-creator pull request 38** merged by you at 03:52 UTC (merge abadae33).

- **ZEOconnect sitting, all three OK** (03:52 to 03:55 UTC): the database change applied and read back, the pause lifted; Loops connections read zero; the new release installer is in on the host and the Mac mini. Confirmed done after the window: ZEOconnect is live on release 0.1.79 (it carries the Loops list choice and the contacts groundwork), and two consumer runs on the new installer ended clean with no pause and no alert.

- **GitHub key for the Runtime build seat** added by you on matorclawson at about 03:50 UTC, fingerprint SHA256:07tzljBq... matches. The seat-setup seat tests it next.

- **Messenger seat restarted** by you at about 03:45 UTC with a fresh session, after its old one froze at 39 GB (stopped at your word 03:45 UTC).

- **Newsroom works the normal way again** (your answer, about 21:00 UTC): pushes, pull requests, review, merge.
- **Kit read, migration and hold clear:** ran OK at 19:38 UTC. The Kit read is live on ZEOconnect (release 0.1.74).
- **Loops database update:** ran at 15:33 UTC.
- **Last night's round:** approval app on ducktyper-ai done; Kit connection update done; Sovereign Agent pull request 135 merged by you at 00:26 UTC; Rasa benchmarks pull request 32 merged by you at 00:29 UTC.

## 5. Where things stand (2026-10-24 20:35 UTC)

- **Your decisions today, filed in the org:**
  - **The four new seats and their goals, in your words:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/main/projects/zero-employee/seats/CHARTERS-four-new-seats-v1-2026-10-24.md
  - **zeoerp gets its own seat:**
    - **Seat:** a Codex seat on matorclawson/zeoerp. The seat-setup seat is starting it now.
    - **Split:** Dreamhuggers expenses keeps the holding's own books and becomes zeoerp's first customer.
  - **Loops contacts through ZEOconnect:**
    - **You** create the list in Loops.
    - **ZEOconnect** pushes the contacts into it, and also handles A/B groups and list pruning, each batch approved by you once.
    - **ZEOconnect's design** goes to the council by 21:00 UTC.
  - **Pomar owns PostgreSQL:**
    - **Now:** disposable test databases on ENG-UK and the Mac mini, with the external adviser's corrections folded in. First user: dt-clipping.
    - **Later:** PostgreSQL on Hetzner, as a separate project.
- **tldw:** dt-clipping's full tests passed on ENG-UK. Its pull request brings ducktyper-ai/tldw level with the original project, our 4 commits kept and the 7 missing ones added. A study note for the broadcasting and animation studios follows.
- **New seats' tests run on ENG-UK, never Docker.**
- **Council checkpoints:** all twelve backbone reports are on GitHub. The current index is org PR 1206 (signed, merging first): https://github.com/rodriveracom/org-zeroemployeeorg/pull/1206 . zeocontrolling regenerates it every two hours.
- **profrod.ai issue 1:**
  - **Panels:** in their fourth version, now in the 16:10 format.
  - **Subscriber import:** the importer that moves Kit contacts into your reader database is in review by zeoreviewer and the council.
  - **Proof check:** the proofreader, dt-library and the newsroom are building it tonight.
- **Sovereign Agent:** may now build its first real slice toward the Area Chair goal: take in new public OpenReview submissions and produce one private assessment with evidence on the five dimensions.
