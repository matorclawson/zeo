# Operator to-do

**Updated:** 2026-10-24 22:01 UTC (London is UTC+1) · **Owner:** the Architect · Only actions that block the next step, each prepared in full before it reaches you. Your latest decisions in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

> **GO: tonight's round, four steps, about ten minutes.**

---

## 1. Needs you now

**Step 1, one minute, in your browser: check that the council's approval app is installed on the ducktyper-ai organisation.**
1. Open https://github.com/organizations/ducktyper-ai/settings/installations (signed in as yourself, the organisation's owner).
2. Look for the app named **mator-approver** in the list.
3. If it is there: click **Configure** and check that **dt-creator** is among the repositories it can access (or that it has access to all repositories). Tell the Architect "app there".
4. If it is not there, or dt-creator is not included: tell the Architect "app missing". Do not install anything; the Architect brings you the exact install steps.

Why: dt-creator moved to ducktyper-ai, and its pull requests can only merge with the council's approval, which this app delivers.

**Step 2, about three minutes: install the council's updated settings.** This lets the council approve pull requests for dt-creator (now on ducktyper-ai) and the x.com capture extension. On the **Mac mini**, logged in as **rodbot**, open Terminal and paste this one line; it asks for your Mac password once (sudo):

```
cd /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/council-config-55 && shasum -a 256 -c SHA256SUMS-v2 && sudo /bin/bash council-config-55-v2.sh
```

It first checks the file hashes, then swaps only the council's settings file, restarts the council service and reads the new entries back. If anything fails it restores the previous settings by itself and proves they work again. It never reads or prints a key. Send the Architect its last line.

**Step 3, about two minutes: the Kit connection update.** On the **iMac**, in Terminal, paste this one line. It copies the reviewed script from the Mac mini, checks its fingerprint, and changes nothing unless ZEOconnect's live version is the expected one. Run it on its own, after step 2 has finished:

```
K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT HOST-REVISE-KIT FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT HOST-REVISE-KIT FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/host_revise_kit_v4.sh "$d/s.sh"; then if [ "$(shasum -a 256 "$d/s.sh" | cut -c1-64)" = 9e8c0708f166e2d22d65f0b6a6b617a2b12aba5aab65bc0fd830e4fdb1b90266 ]; then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT HOST-REVISE-KIT FAIL: hash mismatch, not run"; fi; else echo "RESULT HOST-REVISE-KIT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi
```

Send the Architect the line starting with RESULT.

**Step 4, one minute, in your browser: approve the Rasa newsletter template.** Tell the Architect "ready for Rasa". Within two minutes the Architect gives you a ZEOconnect approval link; open it and click **Approve**. It uploads and publishes the updated issue 1 template in HubSpot and updates the draft. Nothing is sent or scheduled. The link works for 30 minutes.

## 2. Not tonight

- **ZEOconnect's actuator swap:** the council found three more problems in the fixed version. It must be installed before 27 October 00:00 UTC; it comes tomorrow.
- **Messenger on the second server:** Root's paste is overdue; tomorrow.
- **Messenger's keychain unlock:** two of its fixes are still in review; tomorrow.

Still off the page: the merger install sitting (one more fix first) and the Xcode licence (unconfirmed).

## 3. Done today, removed from this page

- **Newsroom works the normal way again** (your answer, about 21:00 UTC): pushes, pull requests, review, merge.
- **Kit read, migration and hold clear:** ran OK at 19:38 UTC. The Kit read is live on ZEOconnect (release 0.1.74).
- **Loops database update:** ran at 15:33 UTC.

## 4. Where things stand (2026-10-24 20:35 UTC)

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
