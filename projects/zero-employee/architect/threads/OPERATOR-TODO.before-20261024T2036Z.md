# Operator to-do

**Updated:** 2026-10-24 19:37 UTC (London is UTC+1) · **Owner:** the Architect · Only actions that block the next step, each prepared in full before it reaches you. Your latest decisions in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

> **GO: step 1.** One paste, about five minutes.

---

## 1. Needs you now

**Step 1, again, about five minutes (corrected): read the profrod.ai Kit account and switch on the Kit read in ZEOconnect.** This starts moving your Kit contacts into your own reader database (Kit, then Supabase, then Loops, never vendor to vendor). On the **Mac mini**, logged in as **rodbot**, open Terminal and paste this one line. It runs three reviewed steps in order:

1. It reads which Kit account the profrod.ai connection points at. No contacts are read.
2. It applies one ZEOconnect database change, which lets the new Kit read be used. A recovery point is saved first.
3. It clears the release hold.

Your first run at 19:16 UTC stopped safely and changed nothing, because the read expected the account ID in a different format. This corrected version accepts every format ZEOconnect uses, and if it still stops it shows the format it found, never the value. The council approved it, and zeoconnect tested it on a copy of the database. It ends with one line starting `RESULT KIT-READ-APPLY-AND-CLEAR`. Send the Architect that last line. If it stops, it says why, and nothing is changed by a step that did not finish.

```
d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT KIT-READ-APPLY-AND-CLEAR FAIL: no temp dir, not run"; else if cp "$HOME/zeo-sitting/kit_read_apply_and_clear_v2.sh" "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh" | cut -c1-64)" = 6e01c48552db591cfad4c21fb09da7ef64dc510e9244e2d78305db02c17f73c7 ]; then (cd "$d" && /bin/bash s.sh operator-todo-20261024-kit2); else echo "RESULT KIT-READ-APPLY-AND-CLEAR FAIL: hash mismatch, not run"; fi; else echo "RESULT KIT-READ-APPLY-AND-CLEAR FAIL: copy failed, not run"; fi; rm -rf "$d"; fi
```

After your OK line, zeoconnect binds the connection to the account the read found, which takes about an hour. That needs one more short paste, which comes to you in tonight's batched round below.

## 2. Coming tonight, one batched round (no steps yet; they appear here with the GO)

- **Kit connection update:** one more short paste, after step 1.
- **Messenger's keychain unlock (two minutes):** it installs three council-approved Messenger fixes. It waits for the last two of them to pass their full tests, about 20:10 and 20:45 UTC.
- **The council's own config update (two minutes):** it lets the council review the x.com capture extension, whose fix is approved and signed except for this.

Being checked before they come back here, so they are off the page for now: the Xcode licence on the Mac mini, and the merger install sitting. The Architect asked their owners at 18:50 UTC whether they are still needed.

Done today and removed: the Loops database update (ran 15:33 UTC).

## 3. Where things stand (18:55 UTC)

- **Council checkpoints:** all twelve backbone projects have a report on GitHub. Single entry point: https://github.com/matorclawson/org-zeroemployeeorg/blob/18affb099a629b6f1f729e5832b6f35e41001de7/projects/zero-employee/council-checkpoints/INDEX.md . zeocontrolling generated its first index automatically at 18:21 UTC; from 20:00 UTC it runs every two hours. zeoapp shows it in the cockpit once its private web address exists.
- **profrod.ai issue 1:** the panels are in their fourth version. The council asked for a hero that shows the issue's idea, and fewer repeated labels. They come to you once the council accepts them.
- **Kit to Supabase to Loops:**
  - ZEOconnect's Kit read is merged.
  - profrod's holding table is accepted with six small fixes.
  - Nothing reaches your reader database or Loops until the importer has its own review. That review proves a Kit contact can never bring back anyone who unsubscribed, bounced, complained or was deleted.
- **Runtime:** Root's push block is lifted (its recovery commit is on its backup branch); its fix comes through the normal review next.
