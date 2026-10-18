# HANDOVER: Architect runtime seat, 2026-10-15 00:05 UTC (account switch)

**Created:** 2026-10-15 · **Last-updated:** 2026-10-15 · **Status:** HANDOVER · **Why:** the operator is switching Claude accounts because this session's tokens are running out. A fresh Architect session must be able to resume from this file, the threads folder and memory alone.

## Read first

- Memory index: `/Users/rodbot/.claude/projects/-Users-rodbot-code-zeroemployeeorg-org/memory/MEMORY.md`. The operator rules are there: one page, plain steps, org URLs only, no Artifacts.
- The operator's page (the only place his steps live): local draft `/Volumes/ZeoWork/zeo-evidence/architect/threads/OPERATOR-TODO.md`. zeo-ledger files each version byte-identical at https://github.com/rodriveracom/org-zeroemployeeorg/blob/records/zeo-ledger/projects/zero-employee/handover/OPERATOR-TODO.md (send it the path and sha256).
- Rulings and decisions written today: `/Volumes/ZeoWork/zeo-evidence/architect/threads/` (files dated 2026-10-14).
- Tools:
  - verdicts: `/Volumes/ZeoWork/zeo-evidence/architect/tools/mkv.sh` (open PRs) and `tools/wv.sh` (register withdrawals at an exact head; mkv.sh uses W= for gh-architect); sign with `zeocouncil verdict sign --key ~/.config/zeocouncil/architect-delegate-v2.seed --id architect-delegate-v2`, then `zeocouncil submit`. **The serve allows 30 decides a minute.**
  - GitHub reads: `/Volumes/ZeoWork/zeo-evidence/architect/stage-a-kit-v1/gh-architect-v7-readonly-ci-20261012.sh api ...`. My git is file-protocol only; the council fetches bundles to `/Volumes/ZeoWork/zeocouncil/handoff/`.
  - Each tick: `check-merges-v7.sh --dry-run` and `/Volumes/ZeoWork/zeo-evidence/architect/seat-health/seat-health-check-v5.sh` (Codex sandbox, zmsg doctor, mail backup age).
  - The tools and lists were copied out of the session scratchpad to /Volumes/ZeoWork/zeo-evidence/architect/tools/.

## 1. The merger, and why nothing merges (the top item)

- The merger has been live since 14:19 UTC on 10-14. The rules paste v8 (paste 5221b489, page `handover/MERGER-RULES-PASTE-v8.md` 51d0866f) is approved by the council and me, and passed its native ENG run (190/190).
- **The operator's run at about 21:30 UTC REFUSED safely** with `reason=surplus-or-unreadable-register-ready`, having made no change. The register holds stale ready rows: the serve writes no merged event (council issue #20).
- His read-only check listed 67 SURPLUS rows. I withdrew 38 with signed request_changes. **29 remain:** 23 closed PRs refused with not_open, and 6 repos without the approver App (RasaHQ benchmarks #17 and #18, resources #91, ducktyper #312, zeorecorder #11 and #12). Lists: `/Volumes/ZeoWork/zeo-evidence/architect/tools/notopen.txt`, `surplus-state.tsv`, `held.txt`. They're also in my 22:54Z message to the council and zeo-rt.
- **Waiting on:** the council's and zeo-rt's recommended safe path: a register-owner maintenance path, the issue #20 serve fix plus a reconcile, or a v9 gate scoped to the 18 repos and open PRs. Then do an exact read of the register (the operator runs the read-only command on the page), get 0 SURPLUS, and only then put the retry on his page.
- **Re-approve after his successful run:** profrod-site #289 at 42b9e815 and pomar #128 at 8f57c9f (both withdrawn as sequencing holds). zeomerger #4 needs a fresh review at ff3878fb.
- 26 approved PRs wait for the merger. zeocore merges one at a time (#129-#133, then #126-#128).

## 2. The pomar program (tmux replacement plus Codex in pomar)

- **The split (operator):** pomar-cc owns the session layer, criteria 1-4 and 12-14; pomar owns Codex in pomar, criteria 6-11. The acceptance now has 14 criteria (14 = remote health).
- **pomar #132** (Codex VM seats): my re-review of dc0e4e9 asked for N1 (a root-side liveness and writer fence), N2 and N3. pomar pushed **0c4fbaac** with the fixes. The re-review is pending: the bytes need the council bundle `pomar132-0c4fbaac.bundle`; resume the reviewer with the earlier findings.
- **The pomar-cc stack** (#128 plus 6 fork layers): REQUEST_CHANGES on parts A and B (a paste-breakout BLOCKER, H1-H3, part B's HIGHs, M4 lockout and more). pomar-cc has fixed the BLOCKER and H1-H3, M1, M3 and M5 **locally, unpushed**, because **pomar's `~/zeo/bin/pomar-remote-check` blocks every git network command** (a `no_push` pushurl in `~/zeo/code/pomar` is read as foreign). My ruling to pomar (21:28Z): fix the checker within 30 minutes. **pomar hasn't read it**: it's idle on ENG-UK, and the operator's attached ssh window blocks pomar-cc's guarded wake. The operator was asked to type the wake line himself.
- **The gold-push finding:** pomar-cc's credential could create branches on gold zeroemployeeorg/pomar. I ruled: delete the stray `pomar-cc/audit-bounds-v3` with a lease, and name the account. The operator then narrows it to read-only on gold (his page, once named).
- **Seat health:** REQUIREMENT 9bfd7754. Access is **B** (operator): zeoconnect issues short-lived passes. The council's A1 rule: probes run as a real tool call in the live sandbox, observed from outside.

## 3. Tomorrow's 10-15 ITAM class (zbs)

- **Review copy:** https://mac-mini.tail29b7b0.ts.net:4397/review/class-1015-f6576315/index.html (episode f6576315, 99 cards, 88 minutes). Notebook `lucy_always_on_agent.ipynb` (5d0ec0dd).
- **Waiting on the operator:** his yes; the start time and time zone; the ending choice (I recommended the integrated agent running one Lucy morning, and zbs is building it as an alternative); the Jev key in `/Users/rodbot/.config/zbs/jev.env` (one-line ssh command on his page; fallback after 03:00Z is the replayed 10-13 runs); his own Colab test run.
- Ecamm is the main recording (`~/Movies/Ecamm Live Recordings`), and he presses Record.

## 4. Newsletters

- **Rasa (HubSpot, Mondays):** issue 2. The Friday 16 Oct test is sent by him from HubSpot, and his edits come through me (no HubSpot editor this week), under ruling 4202b8d0. He still has to build the tier A list (steps on his page). HubSpot is Enterprise, so zeoconnect designs the send ops (council shape APPROVE). **Open question on his page:** "hubspot lists write: yes". Scopes: he adds crm.objects.contacts.read and checks content.
- The list policy v4.3 is approved (3ccb818b). Cap 200 = pruning send lists, no contact removal.
- **Prof Rod:** zeonewsroom owes a send-day recommendation (long-read format). The Kit question is still open on his page.

## 5. Prof Rod site

- Guiding star v4 (47679958): maths first, technology invisible, figure and formula linked, a 1950s classroom feel. House convention: 1-based indices.
- All 5 lecture texts are council-confirmed: convolution v7, attention v4, scaling v4, preference v4, MoE v4.
- The figure follow-ups M1-M3 and R1-R6 are in profrod's sequel. The maths records were re-issued (latest 1c9cc509). The hetzner controller in profrod's source needs its own source review; it creates nothing.

## 6. Other open threads

- **Mail backup:** the hung process 49745 was killed by me. zeomessenger checks the 03:17-local run at 02:25Z. If it parks again, the signed install plus a privacy grant becomes p1 on his page.
- **Codex wake-ups:** zmsg-codex-wake delivered nothing to Codex seats after the restarts (sessions attached in the operator's Terminal windows). I woke all 7 by hand at 00:04 local. zeomessenger owes the cause and a fix. **Until it's fixed, check Codex seats each tick** (`tmux -S /private/tmp/tmux-501/default capture-pane`), and wake idle ones with one send-keys line, only at the idle prompt.
- **The checkpoint order** went to all 14 Claude seats at 23:01Z: reply 'CHECKPOINTED <ref> <sha>'. **Collect the replies and chase the missing ones.**
- **CI inventory:** 19 of 22 are in, and zeo-rt's strategy is due. Missing: zeoapp, zeo-site, org-rasahq, ducktyper gold (chased 17:45Z).
- **Records:** zeo-ledger must consolidate 10 open org super PRs into 1 by 10-15 09:00Z.
- **RasaHQ resources:** 9 community PRs since September. rasa owes a triage by 10-15 12:00Z, and the accepts go on his page for a manual merge.
- **ducktyper and ducktyper-ops:** both were idle and asked for their next step (23:00Z).

## What I'd do first on resume

1. Read the council's and zeo-rt's answer on the 29 rows. Then drive the register clean, with an exact read by the operator.
2. Collect the CHECKPOINTED replies.
3. Check the operator's answers in chat (the class yes and time, the Jev key, hubspot lists write, Kit), and update his page.
4. Check that pomar is awake and has fixed pomar-remote-check, then review pomar #132 at 0c4fbaac.

## Addendum, 00:08 local (23:08 UTC)

- **Checkpoints received from 12 of 14 Claude seats.** The seats: ducktyper-ops, profrod-ops, zeocreator, zeoconnect, zeonewsroom, zeoarchitect, zeoconnect-ops, rasa-ops, zeocore, zeomessenger, zeo-ledger, plus rasa's reply. **Still missing: zbs, zeocouncil and pomar-cc** (chased at 23:07Z).
- **A promise I owe:** I promised on 10-12 to put the Prof Rod voice audit (rime/egbert, for ducktyper-ops' comic pilot) on the operator's page and never did. ducktyper-ops was asked for one packet: samples URL, audited voiceIds, the question, a recommendation. Put it on his page when it arrives. Never pick a voice ourselves.
- **zeo-rt recommends option 2** for the 29 register rows: an owner serve fix for issue #20, an exact-head reconciliation, and readiness scoped to the 18 repos as a separately reviewed predicate. I agreed. Waiting on the council's contract and zeo-rt's narrow delta.
- **RasaHQ resources triage done:** #40 accept, the other eight changes-needed. rasa posts the requests to the authors, and #40 goes to the council, then to the operator's page for a manual merge.

## Addendum 2, 00:02 UTC 10-15

- **The issue #20 fix is zeocouncil #21 (8aea3a0e), stacked on #19 (ab231226) on #18.** My independent review: **#19 APPROVE** (sign once it's out of draft). **#21 REQUEST_CHANGES**:
  - HIGH 1: a transient no-installation lookup terminally withdraws OPEN PRs repo-wide;
  - HIGH 2: a shared journal key means a later Withdraw posts no status;
  - MEDIUM 3: merged with a null sha reads as closed-unmerged;
  - MEDIUM 4: ruled that not-served repos are not withdrawn, only diagnostic.

  Full text in my 00:01Z message to the council; the review is in review-scratch/zeocouncil-21.
- **After the fix:** re-check the delta → the operator's one-time MANUAL merges #18, #19, #21 (bootstrap: the merger can't merge before the rules) → the serve install from merged #21 → the sweep with dry readbacks → then page v9 (98f24445, council APPROVE, paste 8768b572 with my voice, ENG 207 PASS) under the council's C1-C3 (C2 freezes in-scope approvals from the readback until the paste). **Don't sign new in-scope approvals during that window.**
