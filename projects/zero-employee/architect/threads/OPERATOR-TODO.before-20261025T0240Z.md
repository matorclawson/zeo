# Operator to-do

**Updated:** 2026-10-25 02:00 UTC (London is UTC+1) · **Owner:** the Architect · Only actions that block the next step, each prepared in full before it reaches you. Your latest decisions in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

> **Morning round: two ZEOconnect steps and the council settings, each cleared, run one after the other; then two merges by hand.** Plus three choices in chat when you have a minute.

---

## 1. Needs you now

### Morning round (when you are up; about 20 minutes in all)

Steps A and B run on the **iMac, in Terminal, as yourself**, in this order. Neither touches the Kit connection, any customer data or any key.

**Step A: read-only check of ZEOconnect's settings (under a minute; nothing is changed).** It asks the live ZEOconnect server a few yes-or-no and count questions and prints them. It ends with a line starting `RESULT BROKER-FLAGS-READ OK`. Copy that line and everything above it back to me. If it prints FAIL, copy the whole output back and do nothing else.

```
K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT BROKER-FLAGS-READ FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT BROKER-FLAGS-READ FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/broker_flags_read_v2.sh "$d/s.sh"; then if [ "$(shasum -a 256 "$d/s.sh" | cut -c1-64)" = 5b80efc7af206ba6242c14f25307ca042c83e84423335ac315a6ef684249d39e ]; then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT BROKER-FLAGS-READ FAIL: hash mismatch, not run"; fi; else echo "RESULT BROKER-FLAGS-READ FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi
```

**Step B: the actuator swap (5 to 10 minutes). Only after step A has finished, and only when you can leave the iMac alone.** Do not press any key and do not close Terminal until it prints a RESULT line. It first prints `watchdog self-test OK`; if that fails it stops and nothing is changed. It ends with a line starting `RESULT ACTUATOR-SWAP OK`. If it prints `STOP`, `THE HOST UNDO FAILED` or a RESULT line beginning `FAIL`: do not run it again; copy the whole output back and stop. The worst case is that automatic deploys pause with an alert, and nothing is lost. It must be done before 27 October 00:00 UTC.

```
K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT ACTUATOR-SWAP FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT ACTUATOR-SWAP FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/actuator_swap_v5.sh "$d/s.sh"; then if [ "$(shasum -a 256 "$d/s.sh" | cut -c1-64)" = c6483b3a9e5eee0ec7bd9fdd5fec4bf12c1e07eb184c02cfad385385d9594a71 ]; then (cd "$d" && K1_KEY="$K1_KEY" /bin/bash s.sh msg-architect-architect-page-20261025-morning); else echo "RESULT ACTUATOR-SWAP FAIL: hash mismatch, not run"; fi; else echo "RESULT ACTUATOR-SWAP FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi
```

**Step C: the council's updated settings, second try (about three minutes; any time, on its own).** Last night's try restored the old settings by itself because its safety check was too strict. That check is fixed, and the independent reviewer has rechecked the fix. It lets the council approve pull requests for dt-creator (now on ducktyper-ai) and the x.com capture extension. On the **Mac mini**, in Terminal as **rodadmin** (as last night; rodbot cannot use sudo), paste this one line; it asks for the password once:

```
cd /Volumes/ZeoWork/zeo-evidence/zeocouncil/packets/council-config-55 && shasum -a 256 -c SHA256SUMS-v3 && sudo /bin/bash council-config-55-v3.sh
```

It checks the file fingerprints, swaps only the council's settings file, restarts the council and watches it for a few minutes. If anything fails, it puts the old settings back by itself and says so in plain words. Wait for its last line (it starts with RESULT) and send me that line; I report it done only after that line.

### Two merges by hand (any time; each one click)

Both change a GitHub workflow file, which our merger is not allowed to merge, so they need you.

1. **ZEOcore pull request 190: release signing.** Merging it also gives your permission for ZEOcore's release workflow to sign each release with GitHub's own identity, so anyone can check a release really came from us. No key of ours is involved. The council approved it at head d80f0c5d; after the next release ZEOcore proves the check works and reports back. https://github.com/zeroemployeeorg/zeocore/pull/190
2. **Rasa benchmarks pull request 33: lighter automatic check on pull requests.** Council approval is posted on the pull request at head f5a7c66a. Merge only while GitHub shows it is up to date with main; if main has moved, leave it and tell me. https://github.com/RasaHQ/rasa-community-benchmarks/pull/33

### Choices waiting for you in chat

1. **Casebook episode 1:** the newsroom proposes "Build a customer-support agent with Kimi K3.1 Pro that never announces a handoff no desk accepted" (a travel company's support agent), or pick another case. The rasa seat's one-page quality standard: https://github.com/rodriveracom/org-rasahq/blob/45a23d52142a61134028521577e51f8361d4e9eb/projects/rasa-community-resources/handoff/kimi-casebook-20261025/flagship-standard.txt . Once you pick, one thing only you can do: create a Moonshot API key and add it as a line `MOONSHOT_API_KEY=...` to `/Volumes/AIPEMedia1/code/rasahq/rasa-community-resources/.env`, beside the OpenAI key already there.
2. **The first research explanations area:** test-time compute and verification, long-context attention, or scaling laws.
3. **"Ready for Rasa":** then the newsletter approval link reaches you within two minutes.

**One decision I made that you can overrule:** subscriber records that cannot be matched cleanly during the profrod import are deleted after 30 days, with no archive copy; unsubscribes are kept for ever, but only as a one-way code, so nobody who opted out is ever re-added.

## 2. Not tonight

- **Messenger on the second server:** waiting for Messenger's fix and Root's retry.
- **Messenger's keychain unlock:** two of its fixes are still in review.

Still off the page: the merger install sitting (one more fix first) and the Xcode licence (unconfirmed).

## 3. Done today, removed from this page

- **Newsroom works the normal way again** (your answer, about 21:00 UTC): pushes, pull requests, review, merge.
- **Kit read, migration and hold clear:** ran OK at 19:38 UTC. The Kit read is live on ZEOconnect (release 0.1.74).
- **Loops database update:** ran at 15:33 UTC.
- **Last night's round:** approval app on ducktyper-ai done; Kit connection update done; Sovereign Agent pull request 135 merged by you at 00:26 UTC; Rasa benchmarks pull request 32 merged by you at 00:29 UTC.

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
