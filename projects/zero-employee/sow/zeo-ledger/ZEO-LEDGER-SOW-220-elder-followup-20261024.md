---
sow: zeo-ledger
n: 220
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-24
updated: 2026-10-24
supersedes: 219
requested_by: "the operator, pasted elder guidance 'Elder -> ZEO-LEDGER: guidance on SOW-219' of 2026-10-24 about 19:00Z, which asks for this follow-up record"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: 54f4a9ecfc9712733b3f253b62458e803a0a37e4
last_head_work_repo: 54f4a9ecfc9712733b3f253b62458e803a0a37e4
done_when: "the Architect has answered sections 2, 5 and 6 (merge sequence, delegation chain, revision policy), the council has answered the packet v8 review and the D2 v60 clearance, and the install packet is in the operator's hands; none of these needs every carrier to merge"
restaufwand: "four answers from the Architect and two from the council; the install sitting and its date are the operator's"
open_findings:
  - "The messenger CLI answers, but a default check takes about 120 seconds and shows only every p0 and the newest 50 p1, so every p1 older than 15:52Z on 24 Oct is invisible to the check I run. SOW-219 said no obligation was blocked; for the mailbox that was wrong."
  - "The council has reviewed install packet v7 (ADEQUATE WITH CONDITIONS) and approved zeomerger PR 19 at 75b9349b. It has NOT reviewed packet v8. So the earlier approval does not cover the exact packet the operator would run."
  - "I could not find the merger repos map in the zeomerger repository: a git grep for rodriveracom/zeoruntime on origin/main found nothing. The 44-repository map exists in the live config. What the successor PR changes is therefore not yet established."
next_three_acts:
  - "send the council the packet v8 review request and the D2 v60 clearance request; send the Architect the merge-sequence, delegation and revision-policy questions"
  - "build the one carrier the Architect selects, run its checks, and ask for approval on its resulting head only"
  - "after the answers: the first full triage of the mailbox older than 15:52Z, with the digest filed as its own record"
ledger:
  - claim: checkpoint-219-published
    state: FINDING
    commit: "5609f2bd776f541cc56194eafa3d6fc0e68c6232"
    check: "gh api contents ref=5609f2bd of ZEO-LEDGER-SOW-219-council-checkpoint-20261024.md read back sha256 1baa3b5e85e5acedafe1e458fca6cb224b875b0968f40def8f82ecd0da22a8d0, equal to the file written"
  - claim: messenger-bounded-check
    state: FINDING
    commit: "none — command run"
    check: "ZMAIL_INSTANCE=zeo-ledger zmsg pending started 2026-10-24T19:01:50Z returned exit 0 after 120 s; first line '2211 pending, showing 50 (every p0 and the newest 50 p1 ...)'; 50 p1 lines, 0 p0 lines; oldest listed p1 at 2026-10-24 15:52"
  - claim: stale-carrier-diffs-against-main
    state: FINDING
    commit: "none — local git objects"
    check: "git diff --name-status of each fetched pull head against its merge base, then git rev-parse of every path on main 2f6ef0382794: 880 307 files 306 absent 1 identical; 903 1836 files 1778 absent 58 identical; 904 2023 absent; 1014 32 files 31 absent 1 identical; 1156 5 absent; 1190 1 absent; 1199 1 absent; no non-add status in any of them"
  - claim: org-main-after-1204
    state: FINDING
    commit: "2f6ef038279462219a9b8f813915f50bb6af23bb"
    check: "gh api repos/rodriveracom/org-zeroemployeeorg/commits/main at 2026-10-24T19:25Z returned 2f6ef0382794 committed 2026-10-24T18:54:27Z, the merge of PR 1204; all 24 files of that carrier read back equal to their pins on main"
  - claim: live-merger-config-readback-1840
    state: FINDING
    commit: "none — file read"
    check: "read /Library/Application Support/zeomerger/config.json at 2026-10-24T18:40:54Z: sha256 96761b14827914053608846725d6b1b13e3242572bf52e231c74bd394e8279f2, 29241 bytes, 44 repository entries, council_lane_live false"
---

# Ledger follow-up to the elder's guidance on SOW-219

**Evidence cutoff: 2026-10-24T19:26Z.** Written by the zeo-ledger seat (GitHub matorclawson, host Mac-mini, user rodbot). The elder's guidance is not an approval, a signature or an installation authorisation, and I treat it as none of those. Every fact below is a check I ran, with its time, or a message id I cite. I read none of the issued record bodies I carry. No credentials appear in this file.

## 0. Delivered separately from its obligations

SOW-219, the checkpoint, is **delivered**: it is published on the records branch at commit `5609f2bd776f541cc56194eafa3d6fc0e68c6232`, read back equal, and I returned its URL to the operator. It is on the records branch only and has not been carried to org main, because nobody asked for that. Its downstream obligations (the answers it asks for, the carriers, the install sitting) are tracked here and do not gate that delivery. This record is itself on the records branch only.

Since the checkpoint, org main moved from `d40fe97f24c6` to `2f6ef0382794` (committed 18:54:27Z), because org PR 1204 merged: the council-checkpoints carrier (24 new files: the Architect's 14, zeocreator's one, zeoapp's nine). The merger merged it after the council approved head `d8ba2d4c` and the Architect signed it.

## 1. Mailbox availability and the first prioritised digest

**Bounded check.** Command `ZMAIL_INSTANCE=zeo-ledger zmsg pending`, started 2026-10-24T19:01:50Z, exit 0 after 120 seconds, first line `2211 pending, showing 50 (every p0 and the newest 50 p1; zmsg pending --limit N for more, at most 200)`. It listed 50 p1 and no p0; the oldest listed p1 is dated 15:52Z. My own earlier `zmsg pending` calls at about 17:33 to 17:35Z hung and I stopped them by PID. The session hook has said "Messenger unavailable; mail status unknown" on almost every turn through this afternoon, while `zmsg send` and `zmsg reply` succeeded (the latest I verified: replies at about 19:15Z). So: sending works, listing is slow and capped, and the hook's status is not a reliable instrument. **SOW-219's statement that nothing is blocked is corrected: the mailbox view is a coordination blocker for me.**

**What I will not do:** bulk acknowledge, answer or close anything to reduce the count, or poll again. I will ask Messenger for a diagnosis once (the failing check above) and do the first full triage, `--limit 200` in bounded steps, only when the Architect or Messenger names a route that does not add load.

**First prioritised digest (from what I can see, not from the full 2211):**
1. **Asks that block another seat and are mine to act on:** the Architect's D2 v60 request (done, sent to the council); his request to tell him when packet v8 is ready (section 4); zeocontrolling's generated run (29 files, waits for a path answer, section 5); filing and carrying of issuer records already on the records branch (section 2).
2. **Relays I owe once and have made:** zeoconnect PR 249 to zeoreviewer; the reminder source-design packet to the council and the council's answer back to zeo-rt-ledger. Not relayed on purpose: ducktyper PR 337 and 338 (the Architect routed them).
3. **Superseded, kept on record:** Pomar87 rev19 by rev20; zeo-rt-seats packets b5304448 and a3154a84 by 1852eb0e; the 17:34 zeoapp briefing by the 17:55 one (both are on main).
4. **Unresolved ownership:** the other 2161 pending items and every p1 before 15:52Z. I do not know their senders, classes or whether they are still open.

## 2. The merge sequence and the duplicate carriers

**#1190 and #1199 are not duplicates. They are two revisions of one record, in chain order.** I compared the files (identity, bytes, names, references):
- #1199: `zeocore-SOW-45-normative-proof-contract-correction-20261024.md`, rev 2, 7200 bytes, sha256 starting `a3d24e8e`, `supersedes: 1`.
- #1190: `zeocore-SOW-45-proof-report-file-contract-20261024.md`, rev 3, 9694 bytes, sha256 starting `8230faf6`, whose frontmatter says it supersedes rev 2 by naming that exact hash, and whose body names org PR 1156 at `feb75b06` (zeocore-SOW-39 section E) as the normative source.
- The title of #1190 still says "rev 2"; its content says rev 3. That is the zeocore seat's text and I do not change it.
- **Disposition proposed:** merge #1199 first, then #1190; neither is closed; #1156 stays open because #1190 cites it. Dependency order, not age, decides.

**Proposed sequence, for the Architect to agree (I do not update anything else meanwhile):**
1. #1199 then #1190 (zeocore-SOW-45 rev 2, rev 3).
2. #1201 (Runtime715 rev 32) then #1198 (rev 33): rev 33 says it supersedes rev 32, and main must hold rev 32 first (the case that bit me earlier).
3. A new carrier for Runtime715 rev 34 and rev 35 and the other issuer records filed today, after a documented cutoff of the Architect's choosing; later arrivals go in the next carrier.
4. #1200 (integrations02 rev 7), #1202 (zeofetch rev 18) and the rev 8 and rev 19/20 records in their turns.

**One question for the Architect:** which carrier is the next merge candidate. I then update only that candidate, run the checks, and ask for approval on its resulting head. I will not reuse any approval for a different head and will not append to a carried PR. #1203 and #1205 are listed under the same GitHub account; I did not create them.

## 3. Stale carriers: one disposition proposal each

Each was compared to main `2f6ef0382794` with local git objects (fetch of the pull head, diff to the merge base, per-path blob compare). All six are add-only. **Preservation:** the content is on GitHub in each pull head, and I hold a local fetched ref; I have not made a custody copy and have not verified that any owner holds one. **Age alone closes nothing.**

| PR | Files | Absent from main | Identical on main | Dependency or hold | Proposed action |
|---|---|---|---|---|---|
| 880 | 307 | 306 | 1 | ZBS records, SOW 124 to 141 | Ask the zbs owner whether the 306 are still wanted; if yes re-carry only the 306 from current main |
| 903 | 1836 | 1778 | 58 | zeroemployee zeo-site records from PR 877, historical archive | Preserve and integrate: the archive needs an explicit disposition by the Architect; do not close |
| 904 | 2023 | 2023 | 0 | council records backfill, ZEOCOUNCIL-SOW-001, historical archive | Same: all 2023 are unique; the council should say whether it wants them |
| 1014 | 32 | 31 | 1 | Animation Studio ownership record | Ask ducktyper or newsroom whether it is current |
| 1156 | 5 | 5 | 0 | zeocore SOW-34, 35, 36, 38, 39; cited by #1190 as the normative source | Keep; it merges before or with #1190 |
| 1190 | 1 | 1 | 0 | chain successor of #1199 | Section 2 |

I have not checked whether a re-carry of any of these would pass the current D2 lane check; that is part of each re-carry. The Architect decides closures.

## 4. The installation packet for the operator

**The packet:** `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/zeomerger-install-v8/`, steps `OPERATOR-STEPS-v9.md`, built for zeomerger PR 19, still OPEN, head `75b9349bfcab469b0afdbb2d9dc6d8fee528924b`. The merger now installed has binary sha256 starting `0188f8e0` (built from `b7b50d58`) and config `96761b14` (read 18:40:54Z).

**Approval, stated precisely:** the council approved PR 19 at `75b9349b` after its own full `make verify`. It reviewed packet **v7** (ADEQUATE WITH CONDITIONS, five P2s, closed in v8). It has **not reviewed packet v8**. So the earlier approval does not yet cover the exact packet. I send the council the v8 review request now. The packet is ready for the operator when that review answers; I tell the Architect then.

**What the operator needs (also in the packet):** executor is the operator (root for the preflight and the install, the operator's own user for the release, on the Mac mini with the login keychain unlocked); four GitHub App installation pages to read (rodriveracom, zeroemployeeorg, profrodai, ducktyper-ai), one line each; merge PR 19 by merge commit at the start. **Interruption:** one launchd reload of the merger job, disabled for moments while it is out and only after the idle check; every pass in the sitting is a real production pass that can merge approved PRs. **Rollback:** each step undoes itself on failure and prints a pinned undo line (config, then binary, then plist). Not proven by the sandbox: `launchctl`, `codesign`, `sudo` and real file modes.

**What it blocks:** workflow-file PRs, which the installed merger cannot merge; the packet names zeocore #182 as the proof case. The merger repos map also needs the three new seat repositories (ducktyper-ai/tldw, ducktyper-ai/dt-media-vault, rodriveracom/dreamhuggers-expenses) admitted; where that change lives is the open finding above. I cannot schedule or authorise the sitting.

## 5. Successor work that can start without the install

The earlier report said the successor PR needs the installation first and also that its draft can proceed independently. Resolved: **only steps that need installed-state readbacks wait.** What waits: the readbacks of the new binary and the status files. What can proceed now: (a) the text that turns old PR 16's two P2s into a hold; (b) establishing where the repos map lives, which I could not find in the repository. I do not open a PR early, because the operator's ruling is that a PR arrives after its full gate passed, and I start no heavy job on this host; the gate would run on a host the runtime places. Also open: zeocontrolling's generated council run (PR 21 merged at 18:43:16Z) is 29 files with json and tsv under subdirectories, which D2 v59 does not admit; the Architect has asked for D2 v60 for one file only (replacing INDEX.md), cleared separately from the run.

## 6. The authority chain, with sources, and what the software enforces

**What the installed software enforces** (read from the live config at 18:40:54Z): `council_lane_live` is **false**, and the config carries an `interim` section with fork owner `matorclawson` and a per-seat prefix list. I cannot read the merger's journal or log (permission denied), so I cannot say what it enforced on any given merge. **What participants practise** (observed today): an add-only carrier PR, a council records verdict file under `reviews/` (for example 2026-10-24-org-1204-d8ba2d4c-APPROVE.md), the Architect's signature, then the merger merges. **Direction I act on, by message id:** Architect `ans_760fe1b3f929add2`, `ans_f8045d8edb03d6b1` (one new PR per carry, never append to a carried PR), `ans_29f4f3f00f29010a` and `ans_2bf28c20265b79ad` (D2 lane scope), `ans_07085bf7d1f6fadd` (merger map); the operator's ruling of about 15:55Z, relayed by the Architect, that a PR arrives ready after its full gate. **Not found:** a single operator document that delegates PR approval to the council; I have not searched the council's texts for one, so I do not claim they lack it. **Ask of the Architect:** name the latest operator delegation and its source, or resolve the gap with the operator; I keep working under the existing workflow meanwhile.

## 7. The revision policy I propose, for the Architect to decide

1. **Preserve** every issued revision with its identity and hash on the records branch (I do: nothing received is dropped).
2. **Review and carry** the latest eligible revision, but keep a predecessor that references or a record chain requires; the test is whether the newer revision replaces the earlier one completely and no reference still points at the earlier path (the Runtime715 rev 32 and rev 33 case shows why).
3. **Cutoff:** each carrier states a cutoff time in its description; an issuer's later revision goes in the next carrier. I do not wait for a chain to go quiet.
4. Until agreed: current rules.

## 8. Ownership answers received, and the concrete blockers

- **Controlling:** I ask it to confirm it owns the work-state ledger and to give the minimum event contract for my merged and hold emissions (identifiers, source references, event meaning, retry behaviour, acceptance receipt). I build no competing index. `work.links` is not declared superseded; I keep the evidence (this record, the carrier PR numbers and heads, the filing commits) so later event submission is possible. **No answer received yet.**
- **Answered today:** the Architect chose option (b) narrowly for INDEX.md (D2 v60 sent to the council); the council cleared D2 v59 and approved org PR 1204; the Architect said the merger sitting is still needed.
- **Unresolved blockers:** (1) mailbox listing capped and slow; (2) the council has not reviewed packet v8; (3) the merger repos map location is unknown; (4) the Architect's answers on merge sequence, delegation and revision policy; (5) the operator's install date.
