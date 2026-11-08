# Operator to-do

**Updated:** 2026-10-25 02:41 UTC (London is UTC+1) · **Owner:** the Architect · Only actions that block the next step, each prepared in full before it reaches you. Your latest decisions in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

> **Nothing needed right now.** This morning's round is done except the swap, which comes back with ZEOconnect's database update as one sitting. The merger update is ready when you pick a time, and three choices wait in chat.

---

## 1. Needs you now

### This morning's round

- **Step A, read-only check of ZEOconnect:** done at 02:32 UTC, OK. Results passed to ZEOconnect and Messenger.
- **Step B, the actuator swap:** stopped safely at about 02:33 UTC; nothing was changed. It refuses to run while ZEOconnect's new release is paused for its database update. Do not run it again now: it comes back to you together with that update, as one sitting, well before 27 October 00:00 UTC.
- **Step C, the council settings:** done. It installed at 02:34 UTC; the council read it back at 02:39 UTC, after the script's wait had ended: the new settings are in place, the council is running on them, and nothing was undone. dt-creator's pull requests can now get the council's approval.
- **ZEOcore pull request 190 and Rasa benchmarks pull request 33:** merged by you at 02:34 and 02:35 UTC.

### Choices waiting for you in chat

1. **Casebook episode 1:** the newsroom proposes "Build a customer-support agent with Kimi K3.1 Pro that never announces a handoff no desk accepted" (a travel company's support agent), or pick another case. The rasa seat's one-page quality standard: https://github.com/rodriveracom/org-rasahq/blob/45a23d52142a61134028521577e51f8361d4e9eb/projects/rasa-community-resources/handoff/kimi-casebook-20261025/flagship-standard.txt . Once you pick, one thing only you can do: create a Moonshot API key and add it as a line `MOONSHOT_API_KEY=...` to `/Volumes/AIPEMedia1/code/rasahq/rasa-community-resources/.env`, beside the OpenAI key already there.
2. **The first research explanations area:** test-time compute and verification, long-context attention, or scaling laws.
3. **"Ready for Rasa":** then the newsletter approval link reaches you within two minutes.

**One decision I made that you can overrule:** subscriber records that cannot be matched cleanly during the profrod import are deleted after 30 days, with no archive copy; unsubscribes are kept for ever, but only as a one-way code, so nobody who opted out is ever re-added.

## 2. Ready when you choose a time

- **The merger update (about 40 minutes, at the Mac mini and in your browser).** The council cleared it at 02:26 UTC. It lets our merger merge pull requests that change workflow files, so these stop coming to you by hand, and it publishes a readable status of every merge decision. The sitting: check one permission wording on four GitHub pages with your own eyes, merge one pull request by hand, then a few one-line pastes that each say what they did and print their own undo line. Tell me a time and I send the steps one at a time.

## 3. Not tonight

- **Messenger on the second server:** waiting for Messenger's fix and Root's retry.
- **Messenger's keychain unlock:** two of its fixes are still in review.

Still off the page: the merger install sitting (one more fix first) and the Xcode licence (unconfirmed).

## 4. Done today, removed from this page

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
