**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · Written by the Architect from 10:52 UTC, at the operator's request ("provide a v4 of this now"), against his directive of about 10:45 UTC. It supersedes ZEO-ORG-OVERVIEW-v3-2026-10-19.md (kept as filed). Assembly cutoff: about 10:55 UTC. Any answer due at 11:00 UTC that had not arrived is marked PENDING.

**Labels:** VERIFIED (read by me from gh, files, logs or frames) · SEAT-REPORTED · UNKNOWN.

# ZEO organisation overview v4

## 0. Exception update before today's class (read this first)
- **Today's class (Mon 19, 13:00 UTC = 14:00 London): NOT READY.** You rejected 1af8170b at about 10:35 UTC.
  - **The cause, my error:** my outline v1 named the Agents SDK and Edinburgh venues.
  - **The corrected outline:** ITAM-1019-OUTLINE-v2, with Lucy's ice cream shop, the Nebius techniques, the OpenAI Agents API (not the SDK) and Jev.
  - **Done so far:**
    - zbs's key works against the Agents API: one real test session was created (SEAT-REPORTED, 10:41Z);
    - the Agents API runner was finished at 10:43Z (SEAT-REPORTED);
    - the ten sections are being rebuilt in parallel, in airing order. **At 10:53Z (SEAT-REPORTED):**
      - recorded on real Agents API sessions (gpt-6-astra), with a fresh replay and a clean check: s01 (11 calls), s02 (6 agent plus 5 Jev) and s03 (4 agent, 4 embedding plus 5 Jev);
      - two deck beats built, and the rest being written;
      - s04 (cross-session memory and poisoning) and s05 in flight.
    - **Honest findings the class will state, not hide:**
      1. no context compaction could be triggered or observed, so the class claims only what was measured;
      2. it is unclear whether the harness loads SKILL.md as a skill;
      3. Jev's delete decision came back unsure (0.51), so it was flagged for Lucy rather than applied.

      Every re-recorded demo keeps all its attempts, and the count is disclosed.
  - **The cutoff is 12:15 UTC (13:15 London).** If the full gated class cannot fit by then, the concrete teaching choice comes to you BEFORE 12:15 UTC, with the rehearsal time stated, not compressed silently.
- **The independent read-aloud is NOT DONE** for the rebuilt class.
  - **First reader:** dt-proofreader, awake since 10:32Z; it accepted the per-section handoff at 10:49Z.
  - **Named substitute:** zeoreviewer, which accepted at 10:51Z and stands by from 11:20 to 12:15Z. It reads any section that dt-proofreader has not answered within 15 minutes.
  - **Your approval, when it comes, does not waive a missing check.** The sheet arrives with its checks, done and open, listed.
- **Tuesday 20:** withdrawn for the same flaw (SDK, Edinburgh). It is rebuilt after Monday, before Tue 10:00Z.

## 1. What blocks each item, by kind (directive item 8: human-only versus coordination failure versus unfinished work)
| Item | Kind | Exact reason | Owner |
|---|---|---|---|
| Monday class | UNFINISHED WORK, caused by MY SPEC ERROR | The SDK outline, rebuilt to v2 | zbs, gates, me; your approval is the human-only step |
| Class read-aloud | UNFINISHED WORK | Not yet run on the rebuilt text; handoff and substitute arranged | dt-proofreader, zeoreviewer |
| N1, the waker map | HUMAN-ONLY ACCESS BOUNDARY | The waker's owner (zeomessenger) had its own install refused by its permission layer, because it restarts a live service; that refusal is not routed around | You: one paste, or a permission rule for that seat |
| Silent Codex seats | COORDINATION FAILURE (mine) | My p1s were DELIVERED but nothing WOKE these seats: they are not in the live waker map (zero waker-log lines ever; zeomessenger, 10:49Z). I noticed late. They woke at 10:32Z by an unknown route, not the waker | me, zeomessenger |
| Newsletter items | UNFINISHED WORK, now running | zeofetch's online phase launched at 10:43Z under hold 20261019T103752, with 9 new LIVE pages by 10:45Z (SEAT-REPORTED). Conversion is UNPROVEN: the held original still fails hidden_max_size on 0.25.2, and zeocore's body-free diagnostic is ruled in scope (10:51Z) | zeofetch, dt-library, zeocore, zeonewsroom |
| zeocore #148 | UNFINISHED WORK | It was BEHIND main; the new head 5b226fa9 needs the council's delta re-check, then my signature | zeocore, council, me |
| ENG verify-full runs | UNFINISHED WORK, not N1 alone | zeo-rt-sched is ALSO outside the waker map (my six-seat list omitted it: an error), AND it reports missing inputs: the runner manifest, resources, a fresh fit sample (10:33Z) | zeo-rt-sched, pomar |
| PoC real turn | UNFINISHED WORK, then HUMAN-ONLY | The SOW was issued 10:34Z (ephemeral-ui-readonly-SOW-01), and the first source landed as RasaHQ #114, a draft, 17 tests PASS (SEAT-REPORTED). The owner-present pairing and app creation stay with you, because the device approval is the account owner's | rasa; then you |
| Hetzner | YOUR DECISION (section 4) | No operator authorization exists for a fresh host | you |
| H1 and H2 (BUILD0 on -02) | HUMAN-ONLY ACCESS BOUNDARY | zeomessenger's run was refused by its permission layer ("Production Deploy"); you paste, or grant that seat a rule for those two hash-pinned commands | you |
| R1, R2, R3 (RasaHQ #150, #151, #113) | HUMAN-ONLY | The RasaHQ owner merges by hand (the RasaHQ rule) | you |
| W1 to W4 (the merger's workflows permission) | HUMAN-ONLY, partly | W1 sudo needs your admin password. W2 is the GitHub App permission, which only the account owner can grant. W3 merges the merger's own release PRs, which the council conditioned on your merge. W4 builds the release with the login keychain | you |
| zeoapp demo 10:15 to 10:45Z | COORDINATION FAILURE | Booked, NOT confirmed with you, and nothing ran (zeoapp, 10:49Z) | me: rebooked only on your word |

## 2. N1, precisely (directive item 2)
- **The state:** DELIVERED, NOT WOKEN. These seats have never appeared in the live waker map (sha f5e5c51f, 7 seats): zeofetch, dt-library, zeo-rt-ledger, zeoconnect-integrations, zeoreviewer, dt-proofreader, and also zeo-rt-sched, zeo-rt-seats, zeoconnect-ui, zeo-rt-review, zeointegrations, zeoconnect-tools, zeo-rt-pr and pomar-guest.
- **The boundary:** installing the map restarts a live service. zeomessenger's own run was refused by its permission layer, so it is your paste. It was not rerouted through another actor.
- **The reviewed action:** waker-map-operator-line-v3.txt (sha 6a3fcc0d) installs the 21-seat map 63666e8a, from a checked copy. The council found it ADEQUATE.
- **Acceptance:** after it runs, zeomessenger reads the waker log per seat and reports separately which seats were delivered, which noticed and which answered. Success is the seats acknowledging their assignments, not the reload.

## 3. Portfolio: every project (directive item 3)
| Project | What exists now | Next demonstration, and can it proceed | Exact remaining dependency | Action and owner |
|---|---|---|---|---|
| ITAM Monday | Outline v2; the Agents API runner; sections rebuilding | Air at 13:00Z: AT RISK | Ten sections built and gated | zbs, gates; the choice to you before 12:15Z if needed |
| ITAM Tuesday | bf9aa779, withdrawn | Tue 13:00Z | A rebuild on v2's three fixed parts | zbs, after Monday |
| Newsletter | Preview v4: lead and design; online phase running | A full draft: CONDITIONAL on ingestion, conversion and drafting succeeding | Conversion proof on the real originals | zeofetch, dt-library, zeocore, zeonewsroom |
| Masterclass | #113 council-approved; M06 fixed; dt-proofreader candidate r5 complete | Freeze Wed 21 12:00Z | Your merge, R3 | you, rasa-ops |
| Ephemeral-UI PoC | SOW issued; RasaHQ #114 draft, first source | The real turn: in the owner-present sitting | #114 qualified; the sitting | rasa; then you |
| Pomar | No VM, task or demonstration readiness. The 06:00Z native prep and e667 expired unstarted (SEAT-REPORTED, 10:33Z) | The 12:00 to 13:00Z slot: WILL BE MISSED unless pomar's 11:00Z answer says otherwise (PENDING) | Reconciliation of the e667 controls; runner-owned receiving | pomar, zeo-rt-sched |
| DuckTyper | SOW-85: three drawn pose studies and a 49-phase articulation study, status FIX, far shoe incomplete; preserved at its review URL | The 12:00Z walking review: MISSED | The shoe-source decision, made by me at 10:50Z: a derived mirror of the near shoe; then an ENG qualification slot and the whole-cycle review | ducktyper, zeo-rt-sched |
| ProfRod | 319 live (8eb28242, HTTP 200); held PRs #307 and #305; the scheduler says CAPACITY_ELIGIBLE (10:46Z) | The labs push when the owner controls bind | Owner controls and timing (SEAT-REPORTED) | profrod, zeo-rt-sched |
| Zeroemployee, zeo-site | Homepage SHIPPED: zeo-site PR 3 merged 02:54Z, the tree equals the approved preview, council SUCCESS | No deploy or public URL claimed | The successor work item, which it asks for | zeroemployee; the next item from the backlog |
| zeocreator | #40 READY at 7ec35130, gate 562+34 green; #39 superseded | No demo owed | The council's review of #40, then the merger's workflows token and your App grant (W chain) | zeocouncil, then W |
| zeointegrations | PENDING (the 11:00Z answer) | PENDING | zeointegrations #2 waits on the W chain (VERIFIED earlier) | zeointegrations |
| ZEOconnect | Incident 016 CLOSED; 0.1.15 deployed; grants inventory OK; #178 asks for review | The C9 restore proof: UNKNOWN date (a gap) | Owner date | zeoconnect, ops |
| zeoapp | SAMPLE round trips ran automatically; 10 screenshots; executor staged on ENG | The attended demo: NOT HELD; rebooked on your word | Your inspection of the exact returned version. Approve and Permit are disabled pending identity and proof contracts | zeoapp |
| zeomessenger | #53 merged; five branches green; the 21-seat map ready | The stacked PR after #53 | N1 (you); the stacked PR (zeomessenger) | zeomessenger |
| Runtime | Coordinator path identified; packet prepared | Install on the host you choose | The Hetzner decision; the BUILD0 result | zeo-rt |
| zeocore | #146 and #147 merged; #148 new head 5b226fa9 | #148 on the PoC path | The council delta, then my signature | zeocore, council, me |
| dt-newsroom | #66 to #68 merged; gate PR #69 open | The www-gate fix | The council's review of #69 | zeonewsroom |

**Round trip still open (directive item 5):** feedback surviving an app restart is demonstrated, by automated SAMPLE only. Still open: the newsroom retrieves revision-bound feedback and responds (the automated SAMPLE did this, as SEAT-REPORTED, not human acceptance); then **you inspect the exact returned version and approve it.** Sending stays separately authorized and disabled.

## 4. Hetzner: the topology change, and the choice it needs (directive item 4)
- **No operator decision authorizes production-03.** Your binding decision of 10-18 21:55Z (DECISION-runtime-B-and-hetzner-ownership-v1):
  - investigate before asking for any recreate;
  - "I am not taking over routine server, key or firewall setup";
  - zeomessenger is the one deployment owner of -02.

  The council's R2-prime ruling of 04:08Z is not your authorization. Treating it as one was my error. **Paused at 10:48Z:** nothing was provisioned toward -03, H3 to H5 were withdrawn from your page, and zeo-rt confirms it created nothing (10:51Z).
- **The concrete problem:** -02's root login rests on a key in the Mac mini's rodbot account. Every seat runs as rodbot, so every seat can reach production root (the council, 03:55Z).
- **Why the accepted -02 arrangement falls short of that requirement:** it does not, for the FUTURE. A rotation in place fixes it. What -02 cannot give is a clean HISTORY: the pre-rotation root logins with the old key cannot be told apart from a seat's use of it (zeomessenger, 10:51Z). The journal is kept, but attribution is lost for that window.
- **Deployment and recovery without your iMac:**
  - routine deploys use the CD service users and keys (CD0 and CD1), not root;
  - the root admin key can be held by a DEDICATED macOS user on the Mac mini that no seat can become, which removes the seat-reachable concern without your iMac;
  - break-glass recovery stays the Hetzner Console, as account owner.

- **The council on the dedicated-user arrangement (10:52Z, ans_0e912904bf5ed97a): YES, it meets the K1 concern, with conditions.** It read (VERIFIED by its dscl read) that rodbot, the seats' user, is NOT an admin; the admin group is root, _mbsetupuser and rodadmin. The conditions:
  1. a standard non-admin user with a 0700 home and a 0600 key;
  2. no sudo rule for rodbot, and only you know the passwords;
  3. a passphrase or Keychain key, with no agent socket that rodbot can reach;
  4. interactive use by you only;
  5. the in-place rotation with a full key and sshd census;
  6. a Mac-side readback, including a failed read by rodbot.

**YOUR CHOICE:**
- **(A) Keep -02 (recommended, as it preserves usable infrastructure).** Rotate root in place to a key held by a dedicated macOS user, then remove the rodbot key.
  - **Residual:** the history before the rotation is unattributable, stated, not hidden.
  - **Needs from you:**
    1. create one standard macOS user on the Mac mini (an admin act);
    2. one session with an existing root key to add the new key;
    3. the existing H1 and H2, or a permission rule instead.
  - **Then:** the rotation script is written, tested and council-reviewed, and V's admin-key set gets a reviewed change.
- **(B) A fresh production host.** It is clean from first boot, at the cost of a new server, re-pins and your Console step. -02 becomes a disposable build host.

## 5. Procedural capabilities (directive item 6)
PENDING: zeo-rt-ledger's answer (due 11:00Z) on these four:
1. the 09:00Z first `zeo commitment` operation, and what is installed and executable now;
2. the generated current-state board;
3. backlog discovery and selection;
4. work claiming and cross-project contribution.

Also pending: durable overdue checks and reporting. **No reporting document substitutes for them.** This overview is the record, not the capability.

## 6. The held deployment operation (directive item 7)
- **Hold 20261019T040331 (04:03Z):** no protected run started. My 04:06Z start authorization was never used. It is now CANCELLED on the record; ops and zeofetch confirmed at 10:49 to 10:50Z. ops had released the hold at 10:35:03Z on my run-state statement, before the cancel was recorded. That order was my error.
- **The only live authorization:** 10:37Z, under ops' fresh hold 20261019T103752 (expires 11:37:52Z). zeofetch launched under it at 10:43Z. It is released only on zeofetch's terminal RESULT or a fresh run-state, never on elapsed time.

## 7. Your actions, reduced to human decisions and access boundaries
1. **Monday:** approval of the rebuilt sheet when it arrives, by 12:15Z, or the teaching choice I bring before then.
2. **Hetzner:** choose A or B (section 4).
3. **N1:** one paste, or a permission rule for zeomessenger's seat (section 2).
4. **H1 and H2:** paste, or a permission rule.
5. **R1 to R3:** RasaHQ merges.
6. **W1 to W4:** sudo password, the App grant, the merger's own merges, the keychain.
7. **The PoC sitting,** later: pairing approval and app creation as account owner.
8. **zeoapp:** a new demo time, if you want one.

The page: https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md

## 8. Self-corrections in this interval
1. The class spec named the SDK, not the Agents API, and dropped Lucy.
2. I treated the council's R2-prime as your authorization, against your 10-18 decision.
3. My six-seat list omitted zeo-rt-sched and others outside the map.
4. I released hold 04:03 before cancelling the unused start authorization.
5. I booked the 10:15Z demo without confirmation from you.
6. Report 03 attributed most delays to N1; this overview separates the kinds.
