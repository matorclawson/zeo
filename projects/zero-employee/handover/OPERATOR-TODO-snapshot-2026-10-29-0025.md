# Operator to-do

**Updated:** 2026-10-29 00:18 UTC (London is on UTC) · **Owner:** the Architect · Only what needs you, then what is coming and when. Your latest words in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

The previous long page is kept beside it as OPERATOR-TODO-snapshot-2026-10-28-2040.md.

## 1. Needs you now, most urgent first

1. **Issue-1 figures, final: please take one look (2 minutes) and say yes or what to change.** Your decisions are in:
   - chalk font only, numerals and titles included;
   - small text enlarged so it reads on a phone;
   - on the third figure, the labels on the right are gone and the signs have room.

   Each picture shows the new figure on the left and a profrod.ai site figure on the right. I checked the brand and the arithmetic; two other seats checked them independently.
   - "https://github.com/rodriveracom/org-zeroemployeeorg/blob/a51d942dfefa814f4aa21b343477986bbda44555/projects/ducktyper/profrod-site-figure-rebuild-20261028/final/matrix-shapes-beside-site-reference.png"
   - "https://github.com/rodriveracom/org-zeroemployeeorg/blob/a51d942dfefa814f4aa21b343477986bbda44555/projects/ducktyper/profrod-site-figure-rebuild-20261028/final/matrix-entry-beside-site-reference.png"
   - "https://github.com/rodriveracom/org-zeroemployeeorg/blob/a51d942dfefa814f4aa21b343477986bbda44555/projects/ducktyper/profrod-site-figure-rebuild-20261028/final/matrix-transformation-beside-site-reference.png"

   They are already in the issue-1 draft (v4); nothing is sent before your yes. The test email still waits on the comic slides and your Loops browser step (item 6).
2. **Keychain unlock, second try (my mistake, 1 minute).** Your 23:14 unlock worked, but in the wrong place. The seats run inside their own tmux server, and only an unlock typed inside it reaches them. I had this recorded from 23 Oct and did not use it. On the iMac, Terminal:
   1. Open the waiting keychain window on the Mac mini:

   `ssh -t rodbot@mac-mini.tail29b7b0.ts.net /opt/homebrew/bin/tmux -L zeo2 attach -t util-keychain`

   2. In that window type the line below and press Enter. It asks for the Mac mini's rodbot password and prints nothing when it works.

   `security unlock-keychain ~/Library/Keychains/login.keychain-db`

   3. Leave the window with Ctrl-b, then d. Tell me "unlocked"; I check it, zeomessenger signs and locks it again.
3. **Tweet capture: your 22:00 run reached me, thank you. It scrolled the list for 2 minutes and saw 173 posts, but saved none.** The cause is in the extension, not in anything you did: it judged every post as not fully on screen, and it would also refuse every account with a verified badge. The page's HTML you pasted is only X's empty shell before the posts appear, so no need to send that again. The capture seat sends a fix by 01:00 UTC. Then one step here: reload the extension and run it once more; that run also says exactly which check failed, if any.
4. **Thursday's class (29 Oct, 13:00 UTC): your Colab run of the corrected notebook, about 10 minutes, any time before 11:00.** The council found two lines of our internal text inside the notebook's stored sample data (a job ID and an internal file name). They are removed now, and the council passed the fix. The class file and the public file are the same. The ENG-UK test passed again at 23:33: no errors, a blank student passes nothing, and with the model answers every exercise passes (9 of 9, 9 of 9, 6 of 6). So you only test what only Colab can show.
   1. Download the corrected notebook (sign in to GitHub, then the download button): "https://github.com/rodriveracom/org-zeroemployeeorg/blob/feaaa7779166dc56e25ad64aad31e7a1d1729914/projects/profrod-ops/itam-frozen-20261028/Lucy-survey-self-paced-agent-lab-frozen-v2.ipynb"
   2. Check it in Terminal on the iMac; it must print HASH-OK:

   `h=$(shasum -a 256 < ~/Downloads/Lucy-survey-self-paced-agent-lab-frozen-v2.ipynb); if [ "${h%% *}" = "8331640ef14170cf085d46b4ec530c22cd0c4df71eb949634c76740e678e6cdc" ]; then echo HASH-OK; else echo HASH-DIFFERENT; fi`

   3. In "https://colab.research.google.com" choose File, Upload notebook, then Runtime, Change runtime type: Python 3, CPU.
   4. Run the five cells under "Prepare the survey desk" in order. If Colab asks to restart, restart and run the setup cell again.
   5. Type no answers, then Runtime, Run all. Expected: no cell stops with an error; the three coding exercises print "incomplete; 0 of N required cases pass"; the last cell starts with "Checks you completed: none yet".
   6. Send me three lines as text: the one starting "install step:", the one starting "tesseract:", and the last cell's output. Or send the first error with its cell number; do not fix anything in the notebook.

   The deck follows the notebook's seven stops (to zbs by 09:00, rehearsal report by 11:00). The notebook goes into the public profrodai-resources repo for the students' link (ready for review by 10:00).
5. **Studio for Thursday: one line on the Mac mini (10 seconds), tonight or in your morning. This replaces the earlier line; do not run that one.** The new class deck, built around the notebook, passed the proofreader at 23:40. The studio's safety check will not let zbs record that approval itself, so you run this line. It reads the proofreader's real approval from mail, refuses unless it names this deck and its exact text, and writes only two small files in the studio on ENG-UK. I read the script; it differs from the earlier one only in copying the one wording exception the proofreader accepted. It should print lines starting "accepted hit", "OK" and "wrote"; send me the output:

   `f=/Volumes/ZeoWorkCS/zbs/guard-channel/write-guard-channel-v2.sh; h=$(shasum -a 256 < "$f"); if [ "${h%% *}" = "7f29fefb7ad8af1a153d9dd228bfb4906b8a5c1ce0c9b42b22544430cb538931" ]; then bash "$f" write profrod/2026-10-29-memory-from-documents 43378dea8ebbd3a84c5d0d8d7edcc4cc7cfdf77a1af3507898c7e92c760c4cef ans_e7f9a117622a1613; else echo "RESULT GUARD-CHANNEL FAIL: script hash mismatch, not run"; fi`

   zbs then loads the deck, checks Ecamm and walks through it, and sends the rehearsal report.
6. **Loops for profrod.ai, so the issue-1 test email can go out.** Your iMac line at about 22:15 printed OK: the Loops operations were already allowed, nothing changed. One step left, unless you did it already (then tell me): Step 1 (browser, about 2 minutes): open "https://connect.zeo.ac/applications" with profrodai selected, open newsroom-profrodai, tick the Loops connection ("Foundations of Modern AI"), tick eleven Loops actions (leave loops.contacts.import_chunk unticked), Save, and check the seat's device is listed.
7. **Your decisions at about 22:15, recorded and sent to the seats:** issues come from **Prof Rod**; the Rasa brand profile is **approved**, and each newsletter is entirely its own brand (Rasa for Rasa, Prof Rod for Foundations of Modern AI); the Rasa agency video is **finished**.
   - **RasaHQ clean-up: the precise list is here (rasa-ops, 22:19).** The full list of every file and comment: "https://github.com/rodriveracom/org-zeroemployeeorg/blob/aefc8f7d77748d9db6b4c08ffe6a5a51dcee4183/projects/rasa-ops/rasahq-cleanup-itemised-20261028/RASAHQ-CLEANUP-ITEMISED-2026-10-28.md" Nothing has been pushed or posted. In short, per Rasa repository:
     - **Community website (rasa-community):** 130 of our internal work files are **removed**: 103 review receipts, 14 history notes, 12 internal notes and 1 script. 195 files are **changed**, only to replace internal words such as our drive paths, work-order numbers and seat names, for example `/Users/rodbot/...` becomes `<local-path>`. The other 1,617 files **stay** untouched, including plain profrod.ai links.
     - **Tutorials and tools (rasa-community-resources):** 22 files are **removed**, one example project (mantle-ephemeral-ui-readonly) built on our internal tooling. 73 files are **changed** the same way, for example a code comment loses its work-order number. 5,104 files **stay**, including the zeocore package name and plain profrod.ai links.
     - **Benchmarks (rasa-community-benchmarks): what the "archives" are.** Two folders, `archive/2026-10-09` (21,875 files), plus 6,143 run records, are a frozen byte-for-byte copy of our benchmark work as of 9 Oct, kept as evidence. They are full of our paths, tool names and process lines because our workflow produced them.
       - **Drop:** deletes those folders from the Rasa copy only. The reports, scripts, tests and README stay, and our own private copy (matorclawson/rasa-community-benchmarks) keeps the archives; I checked.
       - **Rewrite:** edits 7,238 files. The evidence then no longer matches the original, and 7 of the repository's own checks still fail.
     - **On GitHub itself (not in the files):**
       - 263 of our PR descriptions lose only their internal lines, such as Claude session links, "Architect review" notes and work-order lines. Everything else is kept, and 3 titles are reworded.
       - 261 of our own comments are mostly "council-approved, sow:" notes.
       - On 9 outside contributors' PRs, our 19 review comments keep their technical text word for word; only the internal lines go.
     - **Cannot be changed by anyone:** 1,394 old commit messages, 75 branch names such as `rasa-ops/ideas-and-draft-20261012`, the 6 PRs opened by the profrod-sparring account, and old image versions.

     **Your choices (my recommendation in brackets):**
     1. Your GitHub name rodriveracom in MAINTAINERS.md and CODE_OF_CONDUCT.md of the tutorials repository. (Keep: you are a maintainer.)
     2. The 13 Prof Rod lines on the website and in the tutorials.
        - Website author page: remove the Prof Rod promotion box (6 lines), keep your byline. (Remove the box.)
        - Website author bios: remove the course and book promotion text, keep your name and role (2 lines). (Remove the promotion text.)
        - Tutorials MAINTAINERS and README: keep your maintainer credit with your site link (5 lines). (Keep.)
     3. Our 261 comments: delete the ones that are only internal notes, and edit out the internal lines from the rest. (Yes.)
     4. Benchmarks archives. (Drop: nothing of ours is lost, and the evidence stays original in our copy.)
     5. The website has no reviewed article queued for 29 Oct to 4 Nov, so its own check refuses the clean-up. Let it through anyway? (Yes.)
   - **Still open:** the first recurring job (profrod.ai sign-ups to Loops, unsubscribes first; every 5 minutes, at most 100 contacts, 120 seconds; owner profrod-ops). Proposal: "https://github.com/matorclawson/org-zeroemployeeorg/blob/0b5c9820142b1b8c7b39b471960ba8804e210bd2/projects/zero-employee/migration/cleanup-receiving-20261025-2150/recurring-jobs-operator-proposal-20261028/PROPOSAL-DRAFT-v4.md" (my recommendation: approve all four points).
8. **Doorbells: decided at about 23:00, one question left.**
   - **Decided by you:** the name is doorbells; one repository covering all properties and projects; zeo is the way in; every command names an action and its outcome, and hides which system does it (`zeo send message`, not zmsg); aiproduct.engineer gets its own seat.
   - **My answer to "what works best for agents":** a short, flat list of verbs, each followed by a thing, never deeper: `zeo <verb> <thing>`, plus `--for profrod` on branded work.
     - **The verbs:** `zeo` alone lists them.
       - make: newsletter, diagram, comic slides, episode, HUD, article, note, course
       - send: message, test email
       - review: proofread, brand check, council
       - publish: approved items only
       - find: paper, source, record, message
       - file: a decision or report into the org
       - status: where something is
     - **Every command:** shows one example in its help, asks for missing fields, can show its steps without doing them, and when it refuses, says what to do next.
     - **Why:** agents choose well from a short list they can read, and "make newsletter --for rasa-community" works the same way as "--for profrod". A tree of properties times deliverables gets deep, and deep is where agents get lost.
     - Yes to these seven verbs, or change the list?
   - **Next:** the 15 seats' inventory (12 already in) becomes the map by 29 Oct 18:00. ducktyper and zeoruntime then design the repository and the first commands for your yes by 30 Oct 10:00.
9. **The code folder clean-up: approved by you at about 23:26, under way, nothing needed from you.** The layout is `code/<organisation>/<project>/main/` plus `code/<organisation>/<project>/worktrees/<seat>-<topic>/`, with only the six organisations at the top.
   - **Tonight, moves only, nothing deleted:** every folder that no running seat uses and that no job, wake-up or registry points to. The first plan arrived at 23:58, but it moved nothing: it treated unknown owners and unreadable window information as reasons to hold everything. I ruled that moving needs only proof that nobody uses a folder, not a known owner. A plan with real moves is due 01:00; the council reviews it, and then it runs. Each moved checkout is checked before and after, so no work changes. Folders that are not code go to a quarantine folder for sorting.
   - **29 Oct:** the duplicates are deleted once their owners confirm nothing is lost. Unsaved work is pushed to GitHub first.
   - **After Thursday's class:** the 26 folders where seats are working right now (mine included) move one seat at a time: stop, move, fix its paths, restart. The class seats move only after 13:00.
10. **zeoagenda, "Sunsama for the seats": approved by you at about 23:33, nothing needed from you.**
   - **What zeoagenda-maintainer built (merged 24 Oct):** a careful engine that stores dated obligations and survives crashes, restarts and clock changes, well tested. But it has no users. Its service answers only "are you alive"; adding, listing and completing items are switched off until seats can log in; it sends no reminders and is installed nowhere. The seat has done nothing since 24 Oct: it is one of the six seats that cannot be woken (the fix waits on your keychain unlock).
   - **My plan:** every seat gets a dated todo list and calendar through the doorbells:
     - `zeo todo add "<what>" --due <time>`; with `--for <seat>` to give it to another seat, who must accept;
     - `zeo today`: due, upcoming and late;
     - `zeo todo done` and `zeo todo move`, a move needing a reason;
     - `zeo overdue` for the whole org.
   - **Enforcement:** at the due time the owner gets a dated mail, which wakes a seat. If an item is 15 minutes late, it comes to me. A daily list feeds your page. Any promise with a time written in mail becomes a todo automatically. It runs on Hetzner, not the Mac mini, and seats log in with their mail identity.
   - **When:** proposal by 29 Oct 15:00 (once the seat can be woken, about 09:00); first working version by 31 Oct, with me as the first user. Until then I set a timer for every time I promise tonight (00:00, 00:30, 01:00, 06:00, 09:00); Those timers die if my session ends, so they are a stopgap.
11. **aiproduct.engineer: your repository is already in the new layout (code/aipengineer/aipengineer-site/main). Its seat starts once it is registered, per your register-first rule; aim 03:00. Nothing needed from you.**
   - **Seat:** aipengineer-site-maintainer, on Claude Code, which has fewer seats (15 against 32 on Codex).
   - **Home:** your repository, which becomes the first project in the new folder layout.
   - **Its orders, from your words:**
     - first, read and understand the site (today a Next.js site), report three hours after it starts (it starts once it is registered, aim 03:00);
     - then a plan to move it onto the shared Astro platform that the zeo-site seat leads for profrod.ai, rasa.community and zeroemployee.org, with Revolut payments, social sign-in through ZEOconnect, and a cleaner aiproduct.engineer brand and layout. The plan comes to you by 29 Oct 14:00.

     The brand comes only from the site's own assets, never another property's.
   - **Honest state of the shared platform (zeo-site, 23:43):** today it is only shared tooling for page metadata, sitemaps and image checks. No site runs on it yet (not even profrod.ai), and it has no payments and no sign-in. So moving aiproduct.engineer means building those parts of the platform too, and the plan will show that full size.
12. **Coming later (not tonight): one short line on the Mac mini** to switch on the storage box logins with zeo-rt's upload keys. The backup change that makes those keys was sent back at 22:08 for two fixes (a failed run could leave a broken file and block later uploads, and a copy that failed its restore test could still be shipped); the new version is due 01:00 (the Mac mini's safety check stops seats from changing Hetzner). It appears here when the keys exist. To spare you such lines, you can allow zeoconnect-ops to run storage box commands once in its session.

## 2. Tonight in short (20:40 UTC)

- **Mail:** the fix that cuts the "busy" refusals is live since 20:15 (answers kept 90 seconds, identity cached 5 seconds, mail first for the processor). The first 30-minute measurement ends at 20:45. The rebuild (a real database, seats told about new mail instead of polling) follows the external council's advice; its first part is ready 29 Oct 06:00 and goes in after the class. Gap found: a merged mail change does not install itself yet; zeomessenger and zeo-rt send the fix plan by 29 Oct 12:00. Postmortem: "https://github.com/matorclawson/org-zeroemployeeorg/blob/9d19ff1900a32fed8b33852a050ac665443ad9e4/projects/zeomessenger/briefings/postmortem-mail-20261028.md"
- **Mail backup:** a verified backup exists on the mail server since 18:59 (77,879 files, restore tested). Off the server: the storage box is set up (you, 19:30); no encryption for now (your 19:55 choice); the first upload waits on zeomessenger's backup change, which creates the upload account and keys, then your one line.
- **zeoruntime on the mail server:** no-go until a proper Linux build exists and the mail measurement is good. zeoruntime itself is tiny (about 30 MB, near zero processor).
- **Work drives (your plan: preserve, detach, prove independence, then erase on your go):** 35 of 49 seats have sent preservation receipts; zeocontrolling checks them and lists the missing ones, which I chase. What blocks the wipe is running seats, not data: about 40 seats keep their temporary files on ZeoWork, and zeoruntime is building the piece that restarts a seat in its new folder (review tonight, then a three-seat pilot). Postmortem, third version: "https://github.com/rodriveracom/org-zeroemployeeorg/blob/8cc1b8554f3ea94ac00cc23366f6e02008a1359f/projects/zero-employee/handover/postmortem-work-drives-20261028-2030.md"
- **Services off the Mac mini:** the council signer and zeomerger move to Hetzner, CI to ENG-UK, each with a test before the Mac copy stops. Plan: "https://github.com/matorclawson/org-zeroemployeeorg/blob/7bd32d377f05647caa589cf40438ab0947af9f0e/projects/zero-employee/migration/cleanup-receiving-20261025-2150/placement-execution-20261028-1900/PLAN.md"
- **profrod.ai issue 1:** text v3 done; figures await your verdict (section 1); comic slides follow the figures; the test email needs Loops (section 1).
- **Tweets:** the capture and the tweet store are in their test runs tonight; the first real captured list follows, then your one-time extension install on your iMac (a few clicks, here when ready).
- **The 27 news sources:** dt-library and zeofetch, first pull of all 27 expected around midnight.
- **paperswithcode (your 21:48 direction):** a read-only study of what zeofetch, dt-library, the newsroom and pomar can adopt from it (Apache-2.0), one note by 29 Oct 10:00, zeofetch leading.
- **Figure module (your 20:58 direction):** it lives in the DuckTyper engine; the site's existing renderer is moved there unchanged; proposal 29 Oct 12:00 with the council's six checks.
- **Security findings:** our private network has a rule letting every device reach every other; zeoconnect writes its removal with dates by 29 Oct 12:00. The Hetzner access token sits in the Mac mini's shared account; it moves to its own account by 30 Oct.

## 3. Done today (28 Oct)

- **15:20:** mail live on Hetzner (you ran each step). **20:15:** the mail "busy" fix installed and verified.
- **18:59:** first verified mail backup (on the server). **19:30, you:** storage box set up with snapshots, delete protection and two locked sub-accounts.
- **17:55:** my signing tool and your page's working copy moved off ZeoWork.
- **Decisions recorded:** no new machines (17:10); the external council's mail design binding (17:20); wipe by default with receipts, then the external council's placement plan (17:36, 18:37); services off the Mac mini (17:45); no backup encryption for now (19:55).
- **Signed today:** org records PRs up to 1427; zeomessenger 124; org-ducktyper-ai 125 to 129; zeoconnect 287; dt-broadcastingstudio 151 and 152; zeocontrolling 46.
