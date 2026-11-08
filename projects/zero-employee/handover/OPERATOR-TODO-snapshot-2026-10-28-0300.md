# Operator to-do

**Updated:** 2026-10-27 21:48 UTC (London is on UTC) · **Owner:** the Architect · Only what needs you, then what is coming to you and when. Your latest words in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

The full earlier version of this page (everything before 19:05 UTC today) is kept beside it as OPERATOR-TODO-snapshot-2026-10-27-1905.md.

## Where your goals stand (21:48 UTC)

1. **Thursday's ITAM class (29 Oct, 13:00 UTC): on track.** Both rounds of your outline feedback are applied and the notebook is being rebuilt. Wed 28 Oct (UTC): review packet 10:00, Colab checklist 10:30, your Colab run about 11:00, deck 14:00, reviews 16:00, class load on the studio 18:00. The deck that already passed stays as the fallback. All class notebooks move under `courses/` in profrodai-resources by Wed 09:00, as you asked.
2. **Rasa newsletter, issue 1: not before Wed 28 Oct evening; most likely Thu 29 Oct.** It is rebuilt to one fixed seven-section format (This week, The feature, Try this, From Rasa, From the community, Take part, Send something in). The lead is a thought piece on this week's developments, from the newsletters collected for you, and those can be quoted only once the runtime admits them. zeo-rt's estimate for that is Wed 28 Oct between 12:00 and 20:00 UTC; the writing and review passes follow, so tonight's 23:00 UTC copy is off. I put the reviewed copy here as soon as it passes; nothing goes into HubSpot until you approve.
3. **profrod.ai newsletter: being rebuilt to your 20:55 UTC review, and one thing you should know.** Loops is the platform and our own database is the single source of truth. But the site's code on main still sends every new sign-up to Kit after saving it in our database, and nothing in the site sends anything to Loops. ZEOconnect has a Loops contacts import (approval-gated) and draft-campaign writes, but whether the import ever ran for profrod.ai is not yet known. So the migration is not finished in code. By Wed 09:00 UTC: profrod-site-design scopes removing Kit from the sign-up path, and zeoconnect says whether the import ran and how new sign-ups reach Loops. The revised issue plan (Wed 09:00 UTC) states all of this; what you see next is one assembled issue as a Loops draft.
4. **Proofreader in the app: no honest date yet; being pulled forward from Saturday, as you asked.** The private review needs a separated work area on pomar's test machines. zeo-rt named its parts at 20:45 UTC, and zeo-rt-seats builds it from 21:00 UTC (4 to 6 hours). Its first test of the work area itself is aimed at 01:00 to 03:00 UTC, but only if a test machine is free for it, which zeo-rt has not yet confirmed. The proofreader's own first test comes after that; its date goes here once the work area passes. Your own steps are minutes and get booked as one short sitting.
5. **Mail on Hetzner: installed but switched off; the switch is not before tomorrow.** At 21:16 UTC zeo-rt installed the new mail program on the Hetzner machine, stopped, after the council read the pack; no line was needed from you, and nothing moved yet. Before the switch, one DNS record's cache time must be shortened: you get that as one prepared line for your own Cloudflare sign-in tomorrow morning, so no seat touches Cloudflare. The proper Cloudflare-in-ZEOconnect route is not live before Fri 30 Oct. Mail on the Mac mini has been healthy since 17:50 UTC.
6. **Studio's first publishes (HUD, comics, comic slides): MISSED today; not before Thu 29 Oct.** Its 19:09 UTC re-test failed in its own tests, and the council found a security gap in its review preview. ducktyper has written the fix; its test runs on ENG-UK after your recording. Nothing is served until it passes and the council reads it. The runtime registration is aimed at tomorrow 18:00 UTC; I set the publish time after it.
7. **Daily collection (zeoagenda): MISSED today; not before Thu 29 Oct.** First-run time after zeo-rt's checkpoint tomorrow 10:00 UTC.
8. **ZEOconnect application page: fixed and live (zeoconnect PR 285, version 0.1.108).** The page now shows the real creation dates, and any failure to load them is said plainly. Your 3-minute look is in section 1.
9. **Rasa agency series: the studio is ready for tonight's recording; only Ecamm is missing.** You restarted the studio on the new build and loaded the episode at 20:36 UTC (38 prompter cues, talking head only: no Prof Rod branding, no overlays, no thumbnails or covers). The bracketed notes in your script are hidden from the prompter and exported as the agency's list. The studio could not yet find Ecamm Live; your one remaining step is in section 1, and zbs is running its 15-minute check now.
10. **Prompter fix (your 19:06 UTC report): done (dt-broadcastingstudio PR 146).** The red banner is gone from the reading area (a small header chip stays), and freeze shows FROZEN from the button and Z. It reaches the live prompter with tonight's restart; please check both when you record.

## 1. Needs you now

- **Now, for the Rasa recording: open Ecamm Live in Record mode with Remote Control turned on.** The studio finds it by itself within about 30 seconds. Then record; zbs tells you in chat if anything else is wrong. The prompter is at "https://eng-uk-0006.tail29b7b0.ts.net:4397/prompter"; please check that the red banner is gone and that Z freezes the text.

  Only if the new build misbehaves, put the old build back (replace 63490 with Ecamm's port if it differs). The old build cannot play the agency episode, so there would be no recording on it tonight.

  `if cd /Volumes/ZeoWork/zeo-evidence/zbs/rasa-agency-restart-0108b9cb && [ "$(shasum -a 256 rollback-studio-old-build.sh | cut -c1-64)" = bc0df7f95dc5d2556be872dd7445ac5c53b8586b85268371da38b1942948f011 ]; then ssh rodbot@100.125.183.112 'bash -s -- 63490' < rollback-studio-old-build.sh; else echo "RESULT STOP: folder missing or rollback script hash differs; nothing was run"; fi`

- **One yes or no, for the mail move: may you run one prepared Cloudflare line yourself tomorrow morning?** Before mail switches to the Hetzner machine, the messenger.zeo.ac record's cache time must drop to 60 seconds, so a bad switch can be undone within a minute. Your Cloudflare direction says this waits for ZEOconnect, which is not before Fri 30 Oct. The interim is one line you run on the Mac mini with your own sign-in: it reads that one record, changes only its cache time, reads it back, sends no telemetry and prints no keys; an undo line restores the exact previous value; no seat touches Cloudflare. "Yes" puts it here for your morning once the council has read the fixed version; "no" means the mail switch waits for ZEOconnect, about Sat 31 Oct.

- **One decision for the profrod.ai newsletter: how do new sign-ups reach Loops?** Today nothing carries them: the site saves each sign-up in our database and then sends it to Kit, and ZEOconnect can only import a batch into Loops when a person approves that exact batch; it cannot record unsubscribes. My recommendation: once a day, ZEOconnect copies new sign-ups and our unsubscribes from our database to Loops, under a standing permission you grant once; unsubscribes made in Loops come back into our database, and our record always wins. Kit leaves the site at the same time. "Yes" starts it (zeoconnect builds it through the council); or tell me what you want instead.

- **3 minutes, any time: look at the ZEOconnect application page** ("https://connect.zeo.ac/applications"), open one application, and tell me whether it shows a creation time.

- **Tomorrow morning, 2 minutes on the iMac (council ADEQUATE 21:16 UTC): read which Loops connection profrod.ai has.** This only reads; it changes nothing and prints no key, address or name. It tells the newsletter plan whether a draft can be built in Loops. Stop at the first line that does not end with its expected RESULT and paste it to me.

  1. Check (does not sign in to the server): expect `RESULT HOST-CONNREPORT` with OK.

  `K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT HOST-CONNREPORT FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT HOST-CONNREPORT FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/host_connections_report_v3.sh "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "50d7c12c580793617e84662948c7592707dbeebeff23bf89ca3f010afd691549" ]; then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh --check); else echo "RESULT HOST-CONNREPORT FAIL: hash mismatch, not run"; fi; else echo "RESULT HOST-CONNREPORT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi`

  2. Read: expect the connection, its status, its operations, `allowed` or `not-allowed` for each application, and `RESULT HOST-CONNREPORT OK`. Paste me all of it.

  `K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT HOST-CONNREPORT FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT HOST-CONNREPORT FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/host_connections_report_v3.sh "$d/s.sh"; then h=$(shasum -a 256 < "$d/s.sh"); if [ "${h%% *}" = "50d7c12c580793617e84662948c7592707dbeebeff23bf89ca3f010afd691549" ]; then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT HOST-CONNREPORT FAIL: hash mismatch, not run"; fi; else echo "RESULT HOST-CONNREPORT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi`

- **Optional favour (about 10 minutes, by Wed 08:00 UTC): handwrite two of Lucy's questionnaires** (No. 002 and No. 005), so the class has real handwriting whose meaning matters.
  1. Print the blank forms (US Letter; on A4 choose "Fit to page"): https://github.com/matorclawson/org-zeroemployeeorg/blob/413fa9b4ef66e2cd52e671470612960672a6ee89/projects/profrod-site/itam-chunking-20261029/printable/lucy-blank-forms-P2-P5.pdf
  2. Copy the answers exactly, corrections and ticks included: https://github.com/matorclawson/org-zeroemployeeorg/blob/413fa9b4ef66e2cd52e671470612960672a6ee89/projects/profrod-site/itam-chunking-20261029/printable/lucy-answer-sheets-P2-P5.pdf
  3. Photograph each page flat, all corners visible, and save them into Downloads on the Mac mini as `survey-handwritten-P2.jpg` and `survey-handwritten-P5.jpg`; tell me the writer's name.

- **Two typos in your Rasa script, for you to accept ("yes" fixes both; nothing else changes):** "resaon" should be "reason" (in "for the same resaon as the labs' kits"), and "pretty  natural" has a double space.

- **dt-creator 0.6.1: one click left; its build passed at 21:31 UTC.** You added the tag rule and pushed v0.6.1 (21:18 UTC). Its Publish run is waiting for you: "https://github.com/ducktyper-ai/dt-creator/actions/runs/40585684846". Click Review deployments and approve pypi; PyPI then shows zeocreator 0.6.1. To stop it instead, reject the deployment: nothing is uploaded. (The separate Publish run you started by hand from main at 21:20 failed at its first check, as it should without a tag; nothing was uploaded.)

- **Optional, not for approval: a first look at the Rasa newsletter's new format (about 5 minutes, after your recording).** This is the fixed seven-section draft, so you can say early whether the shape is right. The lead and the news are still missing on purpose: they wait for this week's collected newsletters, so the proofreader marked it not ready to send. Draft and its review: "https://github.com/matorclawson/org-zeroemployeeorg/blob/266c88d465775f1b222013568a20446de8dfa3cb/shared/rasa-issue-1/r26/INDEX.md". Any feedback goes into the next version.

- **Still open from earlier (when you have a moment): the newsletter link for outside readers.** The reviewed reader copy sits in the private org repository. Either add your reviewers to it, or I publish each reviewed copy as an unlisted link that anyone with the link can open. Nothing goes outside until you say.

## 2. Coming to you, with times (UTC)

- **Tonight, about 20:55:** zbs's check of the studio for your recording.
- **Tonight, about 21:00:** the council's signing-service upgrade, after my full read.
- **Overnight:** the first test of the proofreader's work area; the proofreader's date goes in item 4 after it.
- **When its test run has passed:** the Rasa HubSpot "inspect a draft" change (two lines, then the permission set again in ZEOconnect). Not urgent; it is for the next newsletter.
- **Wed 28 Oct:** Thursday review packet 10:00; Colab checklist 10:30 and your Colab run about 11:00; the class load on the studio at 18:00 (the restart itself happens tonight).
- **Wed 28 Oct evening at the earliest:** the reviewed Rasa newsletter and its format page.

## 3. Done today (27 Oct)

- **21:20, you:** Cloudflare CLI installed on the Mac mini and signed in. As you asked, no seat uses it directly: zeoconnect builds Cloudflare into ZEOconnect with approvals (live not before Fri 30 Oct), and all 50 seats have the rule.
- **21:18, you:** dt-creator tag rule added and v0.6.1 tagged.
- **21:12, you:** the merger's daily key check is fixed. Your baseline read passed (app 5279341, mator-merger), the new schedule file is installed, and its first run since then exited cleanly (exit 0). Undo is kept in "/Library/Application Support/zeomerger/undo-keycheck-v1-20261027T211212Z".
- **20:36, you:** studio restarted on the new build 0108b9cb and the Rasa agency episode loaded (38 cues).
- **19:00, you:** merger update installed and confirmed. zeointegrations 16 and dt-creator 46 merged right after. Undo, only if the merger misbehaves (Mac mini, as rodadmin):

  `sudo /bin/bash --noprofile --norc -c 'set -eu; h=$(/usr/bin/shasum -a 256 < "/Library/Application Support/zeomerger/undo-v12-20261027T185927Z/install.sh" | /usr/bin/cut -d" " -f1); if test "$h" = "6a7381908ebbdec67458e52d859f04b6dc3b8a4d4330bef9df9e078ed802f106"; then :; else echo RESULT ZEOMERGER-INSTALL-V12 REFUSED reason=sha256-mismatch-in-the-undo-copy; exit 1; fi; exec /bin/bash --noprofile --norc "/Library/Application Support/zeomerger/undo-v12-20261027T185927Z/install.sh" undo "/Library/Application Support/zeomerger/undo-v12-20261027T185927Z" 00f77196511c982bd60082e41b48c3190119afe072944aaead28d126460466ba'`

- **18:58, you:** your ZEOconnect look (not clear yet, fix under way) and your /connections look (times are stored).
- **18:40, you:** keys-plan facts read (the vault add-on is present); the import table checked (absent, so nothing to delete); headless browser fetched on ENG-UK.
- **18:33, you:** Studio installer test on ENG-UK passed.
- **18:30, you:** RasaHQ rasa-community-resources PR 166 merged.
- **18:23, you:** ZEOconnect deploy pause cleared; server health read OK. ZEOconnect PRs 283 and 284 are live.
- **Your directions today, all recorded and sent to their owners:**
  - Thursday outline feedback (two rounds);
  - the Rasa newsletter lead and its fixed format;
  - profrod.ai foundation leads;
  - the duplicate Studio checkpoint;
  - the org chart review;
  - the GitHub test-Apps review;
  - Cloudflare by seats;
  - notebooks under `courses/`;
  - the proofreader before Saturday;
  - the Rasa agency series, recorded tonight.
- **Signed:** org records 1342 to 1385, dt-library 34, dt-media-vault 3, zeoconnect 283 to 285, zeomessenger 122, zeoapp 127 and 129, dt-broadcastingstudio 145 to 148, dt-broadcastingstudio-assets 23, dt-creator 47, profrodai-resources 72, pomar 157 and 160, org-ducktyper-ai 111 to 120.
- **ITAM class taught** from r12 at 14:04 UTC; it failed on preparation. Fixes: a day-before rehearsal rule, and the Ecamm port-follow merged.

## 4. Being carried out, nothing needed from you

- **Seats and wake-up evidence (your org-chart review):** zeo-rt-seats explains the not-wakeable seats by 20:00 UTC (zeoagenda, zeoerp, dt-creator and zeoarchitect-maintainer confirmed active) and shows one real wake-to-work cycle by 21:00 UTC. zeocontrolling fixes the chart's labels by 21:00 UTC. Durable collection was due 06:00 UTC today: MISSED; zeo-rt gives its time at 19:15 UTC.
- **GitHub test Apps:** not run as written. zeoconnect sends the first-step plan and the private-fork experiment's exact requests by tomorrow 12:00 UTC.
- **ZEOconnect network rules:** your Tailscale policy does not enforce ZEOconnect's own design; zeoconnect proposes the fix by tomorrow 12:00 UTC, and the council reads it before anything changes.
- **Keys plan:** zeoconnect folds pomar's vault facts in by tomorrow 12:00 UTC.
- **dreamhuggers expenses:** its finance run retries under the standard launcher after the Studio re-test.
- **For Rasa, when you next speak to them:** the NYC event page on rasa.com links a Luma page for a different programme. The newsletter links only Rasa's own page.
