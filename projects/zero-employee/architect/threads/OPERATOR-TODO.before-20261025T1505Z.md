# Operator to-do

**Updated:** 2026-10-25 13:09 UTC (London is UTC+1) · **Owner:** the Architect · Only actions that block the next step, each prepared in full before it reaches you. Your latest decisions in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

> **Five short things when convenient (section 2):** add one GitHub key, merge dt-creator 41, install the council's updated settings, merge Rasa benchmarks 34, and accept the Xcode licence on the Mac mini. Also: please start a fresh zeomessenger session (I ended the old one at 13:05 UTC on your word; report filed for the external council). Three choices still wait in chat (episode 1, the research area, "ready for Rasa") whenever you want them; the merger update is ready when you pick a time.

---

## 1. Needs you now

### This morning's round, results

- **Read-only check of ZEOconnect:** done at 02:32 UTC, OK.
- **Council settings:** done; installed at 02:34 UTC and confirmed by the council's readback at 02:39 UTC.
- **ZEOcore pull request 190 and Rasa benchmarks pull request 33:** merged by you at 02:34 and 02:35 UTC. ZEOcore's first signed release (0.39.0) checked out at 02:42 UTC.
- **The swap:** stopped safely (nothing changed) because of the pause; it is step 3 above.

### Reports for the external council

The current index of every project's checkpoint (02:27 UTC run): https://github.com/matorclawson/org-zeroemployeeorg/blob/732c6ff91240edd9e56f7443ec78738a102d70ae/projects/zeocontrolling/evidence/council-checkpoints/run-20261025T0227Z/INDEX.md . The stable link on the org's main records updates once its pull request merges (signed): https://github.com/rodriveracom/org-zeroemployeeorg/blob/main/projects/zero-employee/council-checkpoints/INDEX.md . Five projects were behind at 02:00 UTC and have been asked to answer the 04:00 UTC round.

### Choices waiting for you in chat

1. **Casebook episode 1:** the newsroom proposes "Build a customer-support agent with Kimi K3.1 Pro that never announces a handoff no desk accepted" (a travel company's support agent), or pick another case. The rasa seat's one-page quality standard: https://github.com/rodriveracom/org-rasahq/blob/45a23d52142a61134028521577e51f8361d4e9eb/projects/rasa-community-resources/handoff/kimi-casebook-20261025/flagship-standard.txt . Once you pick, one thing only you can do: create a Moonshot API key and add it as a line `MOONSHOT_API_KEY=...` to `/Volumes/AIPEMedia1/code/rasahq/rasa-community-resources/.env`, beside the OpenAI key already there.
2. **The first research explanations area:** test-time compute and verification, long-context attention, or scaling laws.
3. **"Ready for Rasa":** then the newsletter approval link reaches you within two minutes.

**One decision I made that you can overrule:** subscriber records that cannot be matched cleanly during the profrod import are deleted after 30 days, with no archive copy; unsubscribes are kept for ever, but only as a one-way code, so nobody who opted out is ever re-added.

## 2. Ready when you choose a time

- **The merger update (about 40 minutes, at the Mac mini and in your browser).** The council cleared it at 02:26 UTC. It lets our merger merge pull requests that change workflow files, so these stop coming to you by hand, and it publishes a readable status of every merge decision. The sitting: check one permission wording on four GitHub pages with your own eyes, merge one pull request by hand, then a few one-line pastes that each say what they did and print their own undo line. Tell me a time and I send the steps one at a time.

- **Add one GitHub key for ZEOruntime on ENG-UK (two minutes, in your browser).** What: a new key that lets the ZEOruntime seat on ENG-UK fetch its own repository; today GitHub refuses it, so its tests there cannot start. It acts as matorclawson, the same account every ENG-UK seat already uses. The private half never left ENG-UK; this is only the public half. Signed in to GitHub as matorclawson, open https://github.com/settings/ssh/new , Key type: Authentication Key, Title: `zeo-rt ENG-UK-0006 2026-10-25`, and paste exactly this one line as the key:

  `ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKfDN1BpYzpwosNgFItp+7EvcfUHlw3F5Rr5su4XZP5A zeo-rt@ENG-UK-0006 GitHub matorclawson 2026-10-25`

  Done when GitHub lists it with the fingerprint SHA256:ymRxtaggqtAIaNPfwu5emCHRzTn9jz4Pzz1a1/SKMmQ. Tell me and the seat tests it. Undo: delete that key on the same GitHub page.

- **Merge dt-creator pull request 41 (one minute, in your browser).** What: the content-approved dt-creator changes (18 files). Why you: our merger is not installed on ducktyper-ai, so its merges are yours. The council approved this exact version and GitHub shows its council/approve and smoke checks green; at 13:05 UTC it was clean against main. Open https://github.com/ducktyper-ai/dt-creator/pull/41 , check the head ends 5f47453a, then press Merge. If GitHub says main has moved or a check is not green, do not merge; tell me.

- **Install the council's updated settings (about 3 minutes, on the Mac mini as the admin account rodadmin, as on the morning of the 25th).** What: adds four repositories and seats to the council's list (tldw, dt-media-vault, dreamhuggers-expenses, and the sovereign-agent-maintainer seat), so their changes can be reviewed. org-reviewer cleared the packet and I re-checked its hashes at 13:05 UTC. Paste this one line in Terminal and type the rodadmin password when asked:

  `cd /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/council-config-59 && shasum -a 256 -c SHA256SUMS && sudo /bin/bash council-config-59-v1.sh`

  Done when the last line starts `RESULT COUNCIL-CONFIG-59 OK config=a597235b`. If any line says UNDONE or RESTORE-FAILED, stop and paste me the output: the script puts the old settings back by itself on failure. Undo later if ever needed: the script prints an undo folder, and the council has the one-line undo command.

- **Merge Rasa benchmarks pull request 34 (one minute, in your browser).** What: the rasa-bench seat's local evidence journal (six files, standard library only). Why you: RasaHQ changes are merged by you only. The council approved this exact version and its approval comment is on the pull request; at 07:01 UTC it was up to date with main (behind 0). Open https://github.com/RasaHQ/rasa-community-benchmarks/pull/34 , check the head ends d0ebce45 and the page says it is up to date, then press Merge. If GitHub says main has moved, do not merge; tell me and the seat updates it.

- **Accept the Xcode licence on the Mac mini (about 2 minutes, at the Mac mini or through Screen Sharing).** What: accept Apple's Xcode licence once, as the user rodbot. Why: the pomar-guest seat's test run on the Mac mini stops because the installed Xcode's licence was never accepted; only an administrator can accept it, and accepting a licence is yours to do, not a seat's. Run in Terminal, then type your Mac password when asked:

  `sudo /Applications/Xcode.app/Contents/Developer/usr/bin/xcodebuild -license accept`

  Done when it returns to the prompt with no message. To read the licence first, leave off the word accept. Scope: this Mac mini only; nothing else changes. Honest note: a second, separate gap (a missing test library in the command-line tools) may still stop pomar-guest afterwards; the seats handle that without you.

- **A one-line note for Rasa engineering, whenever you next talk to them (no deadline).** What: our seats read Rasa Pro 3.21.0.dev5's source and found it drops a field Kimi requires. Why: Rasa's engine is private, so no seat sends anything upstream; only you can pass it on. The line to send as it is: "Inspected rasa-pro3.21.0.dev5 provider normalization and reconstructed assistant tool history omit Kimi-required reasoning_content; source-boundary evidence only, no live failure observed." Nothing on our side waits for it; episode 1 is designed around it.

## 3. Not tonight

- **Messenger on the second server:** waiting for Messenger's fix and Root's retry.
- **Messenger's keychain unlock:** two of its fixes are still in review.

Still off the page: the merger install sitting (one more fix first) and the Xcode licence (unconfirmed).

## 4. Done today, removed from this page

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
