# Operator to-do

**Updated:** 2026-10-28 19:17 UTC (London is on UTC) · **Owner:** the Architect · Only what needs you, then what is coming to you and when. Your latest words in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

The full page as it stood at 03:00 UTC is kept beside it as OPERATOR-TODO-snapshot-2026-10-28-0300.md.

## Mail backup: storage box set up (you ran it at about 19:30 UTC)

Daily snapshots kept 7 days, delete protection on, two locked sub-accounts (mail backup, recovery copies). Next: zeo-rt's upload keys are installed (one more short line for you on the Mac mini, because the Mac mini's safety check stops seats from changing Hetzner resources), then the first encrypted upload.

## Work drives, services and mail: where things stand (18:19 UTC)

- **Drive postmortem (version 2, with the first numbers):** "https://github.com/rodriveracom/org-zeroemployeeorg/blob/e56110d8a385d923888067ae6b972163280a7ab2/projects/zero-employee/handover/postmortem-work-drives-20261028-1815.md"
- **Default is now wipe (your 17:36 ruling).** Every seat moves anything that is the only copy, and anything it runs from the old drives, by 20:00. At 20:00 zeo-rt checks every code folder there for unpushed work. The wipe then waits for your go.
- **What blocks the wipe is running sessions, not data:** about 40 seats start with their temporary files on ZeoWork, and several Codex seats work in folders there. zeo-rt sends by 19:00 how zeoruntime restarts each seat on the new volume at a pause. You type nothing.
- **Services off the Mac mini (your 17:45 direction):** zeo-rt sends by 19:00 the full list and where each goes (the two Hetzner servers; CI to ENG-UK). Measured: zeoruntime is tiny (at most 0.04 seconds of processor per minute, 30 MB).
- **The mail had no backup on Hetzner** since the 15:20 switch. A council-checked stopgap backup runs tonight; the permanent hourly and nightly backup arrives about 21:00.
- **Mail rebuild:** the external council's advice is binding; revised plan with dates at 19:00. Today: mail uses 1.5 of the server's 2 processors; the slow walk through history is gone (75,000 files, 1.5 seconds), the waste is not yet.
- **My part:** I did not chase your 13 Oct database request or the 27 Oct drive move. Both are now owned with times.

## Today's goals (your direction at about 13:35 UTC), with owners

**The mail postmortem, ready to share with the external council (latest version, 17:05 UTC): "https://github.com/matorclawson/org-zeroemployeeorg/blob/9d19ff1900a32fed8b33852a050ac665443ad9e4/projects/zeomessenger/briefings/postmortem-mail-20261028.md".** Section 7 is new and written for outside readers: why mail allows only 16 requests at a time (no recorded reason for the number was found, and it says so), what happened today after the move, what each request costs and why the server's 2 processors are the real limit, the fix in progress, and six questions for the council. Estimates and unknowns are labelled as such. New section 7.6 answers your question "why do these small programs need so many resources": messages are under 0.1 a second, but the seats ask the server about 2.7 times a second, mostly to check for mail, and every request starts programs; the redesign (one running program, a small database, tell seats about new mail instead of polling) is proposed by 19:00 UTC.

1. **Hetzner fully live for zeomessenger: DONE at 15:20 UTC.** Mail runs on Hetzner and every seat reaches it at messenger.zeo.ac. You ran each step; every check passed; a test message reached all 50 seats; RESUME went out through the new server at 15:20. The old Mac mail store is read-only history. Known gaps, owners on them: pomar's wake program on ENG-UK (a reviewed fix now), and three seats with no wake program yet (zeoagenda, zeoerp, zeoconnect-tools).
2. **zeoruntime on the mail server, no new machines (your 17:10 direction).** zeoruntime goes on the existing Hetzner server beside the mail, under its own user, deployed automatically. The mail program is being fixed so both fit: one program that keeps running and tells seats about new mail instead of being asked 2.7 times a second. zeomessenger starts building it tonight; the council checks it; dated times by 19:00. zeo-rt sends the zeoruntime plan for the same server with its measured size by 17:45.
3. **Tweets: not tonight.** Your 16:00 correction is in force: the plugin captures every post of a list and exports it; no picking by you; the newsroom chooses per audience. dt-x-capture and dt-library are agreeing the export format by 17:00; the first whole list captured and in the library has no honest time yet, and it will not be today.
4. **Both newsletters: your decision on tweets is in section 1.** profrod.ai issue 1: text v3 done with your review applied; figures drawn 16:50, comic 17:20; Loops test email about 19:00 once your Loops step 2 is done. rasa.community r28 (HubSpot): due 18:00 with your "Understand the foundations" text; pictures need the Rasa brand profile approval (section 1).
5. **Loops for profrod.ai**: connected 14:17; step 1 (application page) and step 2 (one line) are in section 1.
6. **Comic slides at 16:10**: the four "Mator's word mixer" slides are written and checked against the worked example; drawn in the 17:20 window.
7. **Social accounts of the frontier labs on profrod.ai**: scope agreed (site-design writes, ProfRod owns the data, zeofetch reads each lab's own footer); after the newsletters. The researchers' handles proposal v2 is out; the final note comes tomorrow 12:00 with your choices (pilot lab, contact, staffing).
8. **zeofetch sources (your 16:13 list)**: 27 sources on, 3 off for robots.txt; plan by 17:00.

## Where your other goals stand (15:22 UTC)

**First, what went wrong this morning: the whole organisation stood still from 06:16 to 11:50 UTC.** Seats start work only when mail arrives. When the night's work ended about 06:00, every seat waited for mail, and no one sent any, me included. Nothing was broken: mail ran the whole time. So nothing due at 08:00, 09:00, 10:00 or 11:00 was started, apart from what was already finished. The failure is mine. I restarted every owner at 11:52; they answered within minutes, and their new times are below. The lasting fix goes into the recurring-jobs proposal: each due time wakes its owner by itself, so the organisation never again depends on one more message.

2. **Thursday's ITAM class (29 Oct, 13:00 UTC): on track.** The deck is done: 30 cards, built at 12:19 and passed by the independent proofreader at 12:35 after three wording fixes. The corrected class notebook ran cleanly at 12:34 and ProfRod accepted it at 12:43; your Colab run is in section 1. The class load on the studio stays at 18:00.
3. **Rasa newsletter, issue 1: r27 is written to your 02:20 UTC review and its proofread PASSED.** Read it here: "https://github.com/matorclawson/org-zeroemployeeorg/blob/f0a2953a9d5d59c8444a3eb094a7edc2bdaae455/shared/rasa-issue-1/r27/INDEX.md". Its two pictures are withdrawn (brand incident below); it reads complete without them. Rasa-styled pictures come only after you approve a Rasa brand profile (section 1).
4. **profrod.ai newsletter: issue 1 is ready to read (12:47), hours early.** Read it here: "https://github.com/matorclawson/org-zeroemployeeorg/blob/43e73d98b068f2cd345b828b17d60ca2d3fa602e/shared/profrod-issue-1/v2/INDEX.md". The opening article explains how matrix multiplication shapes a transformer layer, with a worked example; six research link notes follow. ProfRod checked every claim against the papers, and one note was corrected. It is written without a first-person "I", since "I checked" would claim work you did not do. Still to do before sending: the From line (your decision, section 1), the opportunities section and a fresh check of every link. Nothing goes into Loops before you connect it. **Two facts you should know.** Loops is not yet connected in ZEOconnect (your 02:20 read showed 0 connections), and the site still sends sign-ups to Kit. Your steps and one decision are in section 1.
5. **Rasa agency video: recorded (23:03 to 23:31 UTC); a voice-cleaned copy is in the Mac mini's Downloads.** Your fan-noise direction: the chain now detects and removes the light's fan automatically on every recording; the change is approved and signed (dt-broadcastingstudio PR 150) and applies to every recording after its merge. Nothing goes to the agency until you have listened.
6. **Proofreader in the app: no date yet.** Its work area was being built when mail went down; building resumed at 02:48 UTC. The date goes here once its first test passes.
7. **Studio's first publishes (HUD, comics, comic slides): not before Thu 29 Oct.** The security fix's test failed on a setup mistake by ducktyper; it re-runs after the proofreader's tests.
8. **Recording hotkey: done (dt-broadcastingstudio PR 149).** R starts recording with the countdown, R twice within 3 seconds stops, nothing auto-starts, and the studio refuses to go live while nothing records unless you confirm. It reaches the studio at your next restart.
9. **Brand incident (RasaHQ PR 161): pulled down; the cause is being fixed.** The PR is closed and retitled Withdrawn, our four comments are deleted, you deleted its branch. Cause: the picture engine had the Prof Rod look hard-wired and no Rasa brand profile, and the council and I approved without checking the brand; that part is mine. Since 03:07 UTC no seat may open, push or comment anything in RasaHQ or any outside organisation; ducktyper is making a destination brand profile mandatory, with no fallback; the council audits every earlier PR of ours in RasaHQ by 08:00 UTC. The council's audit (03:38 UTC) found no other Prof Rod pictures in the 330 live images, but internal text in RasaHQ: our comments on 9 open outside PRs, about 100 PR descriptions, live files in all three repos, 68 Prof Rod lines; rasa-ops prepares the clean-up by 06:00 UTC and nothing changes in RasaHQ until you say yes (section 1). Removing the PR from GitHub entirely needs GitHub Support through a RasaHQ admin; I can draft that request if you want it. One more fork branch carries the same pictures (rasa-ops/wip/newsletter-r24-redraw-candidate); I recommend deleting it.
10. **The mail postmortem: at the top of this page, latest version.** "https://github.com/matorclawson/org-zeroemployeeorg/blob/9d19ff1900a32fed8b33852a050ac665443ad9e4/projects/zeomessenger/briefings/postmortem-mail-20261028.md". The short version: about 6,850 messages a day (9,942 on 27 Oct), and about 4 mail commands for every message. Mail did not fail from volume. It failed because about 183 waiting programs re-read a folder of 126,762 files from a drive that had just come back. On 26 Oct half of the mail service's requests were refused reads, repeated all day. The lasting fix is a database on Hetzner instead of 232,000 small files.
11. **Why ZeoWork holds 34.7 million files: counted (05:31 UTC).** 30.7 million of them are ordinary files, and three quarters sit in five folders. Most are throw-away copies, not live data: build and integration runs that each copy the whole organisation repository again (zeo-ledger, 8.0 million), scratch folders (7.0 million), Rasa test copies (1.9 million) and old mail-store copies (2.4 million). Nothing was deleted; ZeoWork stays as it is, unused.

## 1. Needs you now

- **RasaHQ clean-up: four decisions left.** Your 13:45 word settled the rest: zeocore stays, and links to profrod.ai are fine; only Prof Rod brand assets are not. rasa-ops prepared it overnight; nothing is pushed or posted. Two repos are ready and council-approved: resources (12:15) and the community site (12:37); benchmarks waits for decision 5. The community site's review records stay in it: four of its checks need them. My recommendation is in brackets.
  1. Your GitHub handle rodriveracom in MAINTAINERS and the code of conduct: keep or replace. (Keep: you are a maintainer.)
  2. The Prof Rod lines: links and plain mentions of profrod.ai stay or come back; Prof Rod brand promotion goes. One wrong profrod.ai link on a community member's profile stays removed. (Agree?)
  3. Edit 261 comments and reviews and 263 PR descriptions on our own RasaHQ PRs to remove council, work-order and session text. (Yes.)
  4. Benchmarks: rewrite 7,238 archived files or drop the archives from the RasaHQ copy. (Drop: a rewrite also breaks the evidence that the files are original.)
  5. The community site cannot go live while it has no reviewed article queued for 29 Oct to 4 Nov: its own check refuses, and it fails on the live site too. Allow this one clean-up through, with the missing days staying visible? (Yes. Separately: rasa.community's daily articles stopped after 25 Oct; rasa has seven drafts, none reviewed, and brings you a plan.)
  What no change can fix: 1,394 old commit messages, 75 branch names with seat names, the 6 PRs from the account profrod-sparring, older image versions.
- **About 30 minutes, today: your Colab run of Thursday's class notebook.** ProfRod accepted this notebook at 12:43.
  1. Download the student notebook (sign in to GitHub): "https://github.com/matorclawson/org-profrodai/blob/d4e3eba8fa3d31333106a8fd68a687a40db7c0d3/projects/profrod-site/evidence/profrod-ops/itam-colab-notebook-20261028/survey-lab.ipynb" (507,678 bytes).
  2. Follow the checklist, cell by cell: "https://github.com/matorclawson/org-profrodai/blob/36c006aca1c860038e58ded4365a97b006d7d552/projects/profrod-site/evidence/profrod/itam-maintainer-review-20261028/OPERATOR-COLAB-CHECKLIST-V9C-RETAINED.md". Upload it to Colab on a fresh CPU runtime and run it in order; the setup step installs packages, so it needs internet.
  3. Expected and correct: Colab says "No compatible recording ... It is not used" for the recorded page readings, because Colab draws the pages slightly differently.
  4. Tell me PASS, or the first cell that failed and its error; also whether the text is readable on screen.

- **Listen and choose (about 5 minutes): the Rasa take with the fan removed.** zbs found the light's fan automatically in your pauses and removed it before the volume step (fan band 17.7 dB lower; the voice measured unchanged). It is in the Mac mini's Downloads beside the first pass: "rasa-agency_agent-frameworks-compared-mantle_take-2026-10-27T23-03-49_voice-pass-v2-fan.mov". Tell me which pass goes to the agency, or what to change.

- **Decision now: tonight's newsletters without tweets?** The tweet capture will not be ready today. (1) Send both tonight without tweets and add tweets from issue 2 (my recommendation); or (2) hold both until tweets are in, tomorrow at the earliest.

- **Now, about 2 minutes: Loops step 1, give the connection to the newsroom application (browser).**
  1. Open "https://connect.zeo.ac/applications" with profrodai selected, and open newsroom-profrodai.
  2. Under "Connections it may use", tick the Loops line ("Foundations of Modern AI") and press Save.
  3. Under "What it may ask for", tick eleven Loops actions and leave loops.contacts.import_chunk unticked (it adds contacts; it waits until unsubscribes can come back), then press Save.
  4. Under assigned devices, check that the seat's approved device is listed.
  Step 2, council ADEQUATE (15:34): allow the Loops actions on the ZEOconnect server, on the iMac. It restarts the Broker once. Your check line passed at about 15:40; now the run line, which must end with `RESULT HOST-ALLOWLIST-LOOPS-ADD OK: the twelve Loops operation names are allowed`:

  `K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/host_allowlist_loops_add_v1.sh "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "35789d3c72d2311a8f7829b0353eb8957795858ca5b97d9f8c8471d1d45bc858" ]; then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: hash mismatch, not run"; fi; else echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi`

  (The check line, if you want to rerun it: `K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/host_allowlist_loops_add_v1.sh "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "35789d3c72d2311a8f7829b0353eb8957795858ca5b97d9f8c8471d1d45bc858" ]; then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh --check); else echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: hash mismatch, not run"; fi; else echo "RESULT HOST-ALLOWLIST-LOOPS-ADD FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi`) A seat can use Loops only after both steps. The page that made you paste the key twice now warns about the mailing list above the paste box (a reviewed change is on its way).

- **Four decisions, about 5 minutes: the first recurring job (profrod.ai sign-ups).** The proposal, read and approved by the council: "https://github.com/matorclawson/org-zeroemployeeorg/blob/0b5c9820142b1b8c7b39b471960ba8804e210bd2/projects/zero-employee/migration/cleanup-receiving-20261025-2150/recurring-jobs-operator-proposal-20261028/PROPOSAL-DRAFT-v4.md". In short: every due time starts its job on a timer on Hetzner, never by a message, and a missed run alerts the owner and me within three minutes (the fix for this morning). The first job takes new profrod.ai sign-ups to Loops and brings unsubscribes back from Loops to our own database first, so our database always wins. My recommendation is in brackets.
  1. The first job: approve or decline. (Approve.)
  2. On 19 Oct you stopped work on carrying consent and unsubscribe state. Allow it narrowly, only so that unsubscribes come back from Loops? (Yes: without it, someone who unsubscribes could be sent mail again.)
  3. Limits: at most every 5 minutes, 100 contacts and 120 seconds per run. Accept or change. (Accept.)
  4. The job's owner. (profrod-ops, which runs profrod.ai; ProfRod owns the data.)
  Nothing runs yet. Three pieces are still to be built and checked: the timer start, the read of unsubscribes from Loops, and your Loops connection (your steps below). The first run on Hetzner only counts and shows you the numbers.

- **Small decision: who profrod.ai issues come from.** "Prof Rod" or "Rod Rivera" (the Rasa issue used Rod Rivera)? (Prof Rod: profrod.ai is that brand.)

- **Decision, today: approve the Rasa brand profile for pictures (my recommendation: approve as written).** Until you do, no Rasa picture is made; ducktyper's fix that makes a brand profile mandatory is submitted for review about 17:15. The profile, from Rasa's own brand files:
  1. Pictures only for the rasa.community newsletter.
  2. Rasa's own colours (ink, cream, pink accent).
  3. Free fonts only (Inter, Newsreader, JetBrains Mono), not the paid STK Bureau fonts.
  4. Flat, simple diagrams on plain cream backgrounds: no chalkboard, paper, classroom or Prof Rod elements.
  5. No logo at first.
  6. The public files carry only the picture, its size and a description, with no internal text.
  Say "approve" or tell me what to change.

- **Optional (about 25 minutes): the GitHub test-Apps experiment, run and clean up.** Council ADEQUATE; the lines are staged on the Mac mini. Page: "https://github.com/matorclawson/org-zeroemployeeorg/blob/1b850ed8e1ff6fef60df52637f6559b79d5503eb/projects/zeoconnect/evidence/zeoconnect-seat/zeoconnect-seat-SOW-19/github-test-apps-script-v3-20261028/RUN-AND-CLEANUP-V3.md".

- **Optional: remove the old PyPI publisher for zeocreator.** dt-creator published 0.6.1 itself (22:41 UTC), so the old zeroemployeeorg publisher on PyPI is no longer needed. zeocreator sends the exact click path if you want it.

- **Still open from earlier: the newsletter link for outside readers.** The reviewed copy sits in the private org repository. Either add your reviewers to it, or I publish each reviewed copy as an unlisted link. Nothing goes outside until you say.

## 2. Coming to you, with times (UTC, 28 Oct)

- **16:00:** dated plans from every owner of today's goals (zeoruntime on Hetzner, tweets, both newsletters, comic slides) and your two Loops steps.
- **16:30:** the owners' times for the lab social accounts.
- **Done at 13:02, late:** the recurring-jobs proposal (section 1). It was due 12:00 but never started at first: I had given it to zeoagenda, a seat I had parked yesterday and which nothing wakes. My error; zeo-rt then led it, and zeoagenda gets its waker after the mail switch.
- **About 17:15:** ducktyper's brand-profile fix submitted for review.
- **18:00:** the Thursday class loaded on the studio and rehearsed.

## 3. Done (27 to 28 Oct)

- **13:40 to 15:20, you:** the mail switch to Hetzner, every line passed; mail live on Hetzner at messenger.zeo.ac; RESUME 15:20. **14:17, you:** Loops connected for profrod.ai.
- **06:02:** the mail postmortem (goal 10). **05:31:** the ZeoWork file count (goal 11).
- **About 03:08, you:** messenger.zeo.ac cache time set from 1 (automatic) to 60 seconds; nothing else changed. Undo, only if needed (Mac mini, rodbot): `d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT MESSENGER-TTL FAIL: no temp dir, not run"; else if cp "$HOME/zeo-sitting/messenger_ttl_cf_v2.sh" "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "ade08b6c712d1b32831744cdfd215173dededdaedb2bcce8314c0fc140d308b3" ]; then (cd "$d" && CF_SEND_TELEMETRY=false NO_COLOR=1 sh s.sh undo 1); else echo "RESULT MESSENGER-TTL FAIL: hash mismatch, not run"; fi; else echo "RESULT MESSENGER-TTL FAIL: copy failed, not run"; fi; rm -rf "$d"; fi`
- **About 03:10, your directions:** ZeoWork is legacy (no copy; new work only on ZeoWorkCS or Hetzner; all 50 seats told); how ZeoWork came to hold 34.7 million files is being counted folder by folder (zeocontrolling, 10:00); recurring jobs such as the profrod.ai sign-up sync are designed jointly by zeoagenda, zeoconnect, zeo-rt and the council, proposal on this page at 12:00.
- **02:24, you:** made ZeoWorkCS writable; the mail store moved onto it at 02:33.
- **01:10 to 01:40, you:** replugged ZeoWork, granted the mail program disk access, restarted it twice. The real cause was 183 mail waiters rescanning a 126,762-file folder; I stopped them on your order and paused everyone until mail was back.
- **About 02:20, you:** the Loops readback (profrod.ai has no Loops connection yet).
- **22:41, you:** approved dt-creator 0.6.1; PyPI shows zeocreator 0.6.1.
- **23:03 to 23:31, you:** recorded the Rasa agency video on the new Mantle script, rewritten by rasa within 20 minutes of your ask.
- **21:20, you:** Cloudflare CLI installed and signed in; no seat uses it; Cloudflare is being built into ZEOconnect with approvals.
- **21:12, you:** the merger's daily key check is fixed.
- **Your directions tonight, all recorded and sent to their owners:** Rasa script on Mantle; the recording hotkey; automatic fan removal; Hetzner now; the ZeoWork move and the 72-hour mail store; Cloudflare through ZEOconnect; the profrod.ai newsletter v2; Rasa issue 1 r27.
- **Signed since 21:00:** org records 1380 to 1394, org-ducktyper-ai 119 to 122, zeomessenger 123 (Hetzner answers to messenger.zeo.ac), dt-broadcastingstudio 149 and 150 (automatic fan removal), dt-creator 48 (documentation).
