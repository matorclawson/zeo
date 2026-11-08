# Operator to-do

**Updated:** 2026-10-25 03:47 UTC (London is UTC+1) · **Owner:** the Architect · Only actions that block the next step, each prepared in full before it reaches you. Your latest decisions in chat take precedence over this page.

**Always open it through this link:** https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

> **When you are back: one merge by hand (dt-creator), one key added on GitHub (1 minute), then one ZEOconnect sitting, three pastes, about 15 minutes, all cleared by the council.** The merger update is ready when you pick a time, and three choices wait in chat.

---

## 1. Needs you now

### One key added on GitHub (1 minute)

- **What:** one SSH authentication key on the **matorclawson** GitHub account. It goes to GitHub only; ZEOconnect is not involved.
- **Why:** the Runtime build seat (zeroemployee) on ENG-UK-0006 cannot push its pull request branches, because GitHub refuses its access (`Permission denied (publickey)`).
- **Scope:** git over SSH as matorclawson, meaning the repositories matorclawson can already reach. ENG-UK already acts as matorclawson through the `gh` command, so this adds no wider access.
- **Where the private half lives:** only on ENG-UK, in the seat's own user (file mode 0600). It was never copied, and it is not on this page.
- **Undo:** delete the key at https://github.com/settings/keys at any time.
- **What happens after:** I tell the seat-setup seat, it tests the connection and reports, and the seat pushes.

1. Logged in as **matorclawson**, open https://github.com/settings/ssh/new
2. Title: `zeroemployee ENG-UK-0006 2026-10-25`, key type: Authentication Key.
3. Key, paste exactly:

```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA/lU2PohINL722hgt0dPwiEfsaBk9cnPKlS6okOaLnq zeroemployee@ENG-UK-0006 GitHub matorclawson 2026-10-25
```

4. Save. GitHub should then show fingerprint `SHA256:07tzljBqelF47gZxbt6KGz0HRvImYf29j8RJfUP72T4`.

### One merge by hand (one click)

**ducktyper-ai/dt-creator pull request 38**, "Cut PR CI to a public smoke job (format, lint, build)", head `5ff09f2d01bf4780dfc30f9b32c5d00600173405`, approved by the council at that exact head (council/approve success posted 02:59 UTC, signed by me). Merge only if the page's head still matches the pull request's head. It changes a GitHub workflow file, so our merger cannot merge it. It unblocks dt-creator's next steps: its second pull request, the ZEOcore pin, then the 0.6.0 release the newsroom waits for. https://github.com/ducktyper-ai/dt-creator/pull/38

### ZEOconnect sitting (when you are back; about 15 minutes; three pastes in this order)

This finishes what stopped this morning: ZEOconnect's newest release is paused until one database change is applied, and the swap refused to run while that pause is open. The database change is yours to approve because it widens what two of ZEOconnect's internal accounts may do (only for the Loops list choice the council approved). None of the three touches any key or customer data.

**Step 1, Mac mini, Terminal as rodbot: apply the database change and lift the pause (a few minutes).** It saves a recovery copy first, applies the change from a file checked by its fingerprint, then lifts the pause. **What it changes:** in ZEOconnect's production database, one column, two checks and two functions for the Loops list choice. Then it lifts the deploy pause, so release 0.1.76 can go out. **If it fails:** nothing after the failing step runs, the pause stays on, and the live service keeps running release 0.1.75. ZEOconnect's operations seat restores from the saved recovery copy through its own route; you do nothing further. Do not press keys until a RESULT line appears. It ends with `RESULT LLC-APPLY-AND-CLEAR OK`. If it prints FAIL, do not run it again; copy the whole output back.

```
d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT LLC-APPLY-AND-CLEAR FAIL: no temp dir, not run"; else if cp "$HOME/zeo-sitting/loops_list_choice_apply_and_clear_v3.sh" "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh" | cut -c1-64)" = 40b591b5fb3ea417013b5af58aab8d5cae35b91c6157f963694dc506a9d67eba ]; then (cd "$d" && /bin/bash s.sh msg-architect-architect-page-20261025-zcsitting); else echo "RESULT LLC-APPLY-AND-CLEAR FAIL: hash mismatch, not run"; fi; else echo "RESULT LLC-APPLY-AND-CLEAR FAIL: copy failed, not run"; fi; rm -rf "$d"; fi
```

**Step 2, Mac mini: read-only count of Loops connections (under a minute; changes nothing).** It ends with `RESULT LOOPS-CONN-COUNT OK-ZERO` (expected) or `OK-NONZERO`. OK-NONZERO is not an error: it means Loops connections exist, and ZEOconnect checks them before the next step. Nothing to recover: it only reads. Copy the RESULT line and the lines above it back.

```
d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT LOOPS-CONN-COUNT FAIL: no temp dir, not run"; else if cp "$HOME/zeo-sitting/loops_conn_count_read_v2.sh" "$d/s.sh"; then if [ "$(shasum -a 256 "$d/s.sh" | cut -c1-64)" = f5908e3508b3ae82f461ee911bcd6faf7b4f50a86c235f52f71e6b204a2dfcb5 ]; then (cd "$d" && REPO="$HOME/zeo-sitting/repo-a5cfe927" sh s.sh); else echo "RESULT LOOPS-CONN-COUNT FAIL: hash mismatch, not run"; fi; else echo "RESULT LOOPS-CONN-COUNT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi
```

**Step 3, iMac, Terminal as yourself: the actuator swap again (5 to 10 minutes), the same line as this morning.** Leave the iMac alone until it prints a RESULT line. **What it changes:** it swaps in ZEOconnect's new release installer on the host and the Mac mini, so releases can come from the new route before the old one expires on 27 October. It ends with `RESULT ACTUATOR-SWAP OK`. **If it fails:** it undoes itself on the host automatically and says so. Only the words THE HOST UNDO FAILED mean something is left half done; then stop and copy everything back. If it prints STOP, THE HOST UNDO FAILED or a RESULT line beginning FAIL, do not run it again; copy the whole output back. Due before 27 October 00:00 UTC.

```
K1_KEY=""; for f in "$HOME"/.ssh/*; do case "$f" in *.pub) continue ;; esac; if [ -f "$f" ]; then if grep -q "PRIVATE KEY" "$f" 2>/dev/null; then fp="$(ssh-keygen -lf "$f" 2>/dev/null | cut -d' ' -f2)"; if [ "$fp" = "SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0" ]; then K1_KEY="$f"; fi; fi; fi; done; if [ -z "$K1_KEY" ]; then echo "RESULT ACTUATOR-SWAP FAIL: K1 is not in ~/.ssh on this iMac, not run"; else d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT ACTUATOR-SWAP FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:zeo-sitting/actuator_swap_v5.sh "$d/s.sh"; then if [ "$(shasum -a 256 "$d/s.sh" | cut -c1-64)" = c6483b3a9e5eee0ec7bd9fdd5fec4bf12c1e07eb184c02cfad385385d9594a71 ]; then (cd "$d" && K1_KEY="$K1_KEY" /bin/bash s.sh msg-architect-architect-page-20261025-morning); else echo "RESULT ACTUATOR-SWAP FAIL: hash mismatch, not run"; fi; else echo "RESULT ACTUATOR-SWAP FAIL: copy failed, not run"; fi; rm -rf "$d"; fi; fi
```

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

## 3. Not tonight

- **Messenger on the second server:** waiting for Messenger's fix and Root's retry.
- **Messenger's keychain unlock:** two of its fixes are still in review.

Still off the page: the merger install sitting (one more fix first) and the Xcode licence (unconfirmed).

## 4. Done today, removed from this page

- **Messenger seat restarted** by you at about 04:00 UTC with a fresh session, after its old one froze at 39 GB (stopped at your word 03:45 UTC).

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
