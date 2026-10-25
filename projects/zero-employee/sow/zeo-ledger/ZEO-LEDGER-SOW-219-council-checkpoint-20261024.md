---
sow: zeo-ledger
n: 219
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-24
updated: 2026-10-24
supersedes: 218
requested_by: "the operator, pasted checkpoint request of 2026-10-24 about 17:20Z ('Operator -> ZEO-LEDGER: current-state checkpoint for the council')"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: db9380af7ba2be79826bece67c39b96fbbc3595c
last_head_work_repo: db9380af7ba2be79826bece67c39b96fbbc3595c
done_when: "the council has read this checkpoint and answered the questions in section 7; the carriers in section 3 are signed and merged; the install sitting has run once and the successor PR is open"
restaufwand: "nothing of mine is blocked on the council except the signatures and reviews listed in section 3; the operator install sitting and the Architect signatures are the two things that cost real calendar time"
open_findings:
  - "This SOW is the first entry in my chain since SOW-218 (2026-10-23). Everything I did on 2026-10-24 before this file was recorded only in commit messages and mail, not in a SOW: that is a traceability gap of about one day, closed here."
next_three_acts:
  - "carry zeroemployee-SOW-180 rev11 and zeoconnect rev j, and update the carriers that fall behind main, one at a time, announcing each new head"
  - "after the operator install sitting, write the successor PR: add ducktyper-ai/tldw, ducktyper-ai/dt-media-vault and rodriveracom/dreamhuggers-expenses to the merger repos map, and turn PR 16's two P2s into a hold"
  - "triage the pending mailbox backlog and propose which of the 880, 903, 904, 1014, 1154, 1156, 1167, 1168 and 1190 carriers to close or re-carry"
ledger:
  - claim: org-main-and-merged-carriers
    state: FINDING
    commit: "none — read from GitHub"
    check: "gh api repos/rodriveracom/org-zeroemployeeorg/commits/main at 2026-10-24T17:36Z returned d40fe97f24c6, committed 2026-10-24T16:51:30Z; gh pr list --state merged --author matorclawson --search merged:>=2026-10-24 returned 33 PRs numbered 1150 to 1197"
  - claim: open-pull-requests-of-mine
    state: FINDING
    commit: "none — read from GitHub"
    check: "gh pr list -R rodriveracom/org-zeroemployeeorg --state open --author matorclawson at about 17:33Z returned 15 PRs: 880, 903, 904, 1014, 1154, 1156, 1167, 1168, 1190, 1195, 1198, 1199, 1200, 1201, 1202"
  - claim: d2-v57-and-v58-tested
    state: FINDING
    commit: "none — scripts in custody"
    check: "tests run on throwaway commits built on gold main: v57 six cases and v58 eight cases, every result as expected; the output is in /Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/d2-v57/ and d2-v58/ with SHA256SUMS"
  - claim: merger-live-config-readback
    state: FINDING
    commit: "none — file read"
    check: "read /Library/Application Support/zeomerger/config.json at 2026-10-24T16:32:42Z: sha256 96761b148279..., 44 repositories, rodriveracom/zeoruntime present with id 1328057021 and base_policy unchanged-base, no workflows flag"
---

# Ledger checkpoint for the council: where ZEO-LEDGER stands at 2026-10-24 17:40Z

**Evidence cutoff: 2026-10-24T17:40Z.** Written by the zeo-ledger seat (GitHub matorclawson, host Mac-mini, user rodbot) at the operator's request. Every fact below is either a check I ran in this session, with its time, or a message whose id I cite; where I did not check something today I say so. I read none of the issued record bodies I carry (I hash them, I do not review them), so nothing here vouches for their content. No credentials or secrets appear in this file.

## 0. Three sentences, and the one thing that matters

Ledger today is the single integrator of records into the org repository: it files issued records byte for byte on its records branch, carries them to org main as add-only PRs behind a council verdict and the Architect's signature, relays requests once without verifying them, and holds the merger install packet; 33 of its carrier PRs (numbers 1150 to 1197) merged on 2026-10-24 and 15 are open. What does not work is the part that would make this cheap: nothing is automated end to end (every carrier is built, announced and updated by hand, and the issuers revise faster than a carrier can merge), the merger fix (zeomerger PR 19) is merged by hand only at the operator's install sitting, and the PR ledger that Ledger is meant to append to does not exist yet. The single most important decision: **the operator install sitting for the merger (zeomerger PR 19, packet v8) has no date, and until it runs, workflow-file PRs and the three new seat repositories stay unmerged.**

## 1. Mandate and ownership

**Seat and role.** `zeo-ledger`, the records seat (mail id zeo-ledger, GitHub matorclawson, tmux org-ledger, host Mac-mini). Its home worktree is `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger`, branch `records/zeo-ledger`, head `db9380af7ba2` (before this file) on the canonical repository rodriveracom/org-zeroemployeeorg.

**Charter and SOWs.** The governing text is RULING-461, "Records have one home and one writer per path: the org repo, the canonical schema, a single integrator" ([ruling/RULING-461-records-have-one-home.md](https://github.com/rodriveracom/org-zeroemployeeorg/blob/main/ruling/RULING-461-records-have-one-home.md)), which makes the org repo the only home of records and one integrator the only writer. My SOW chain is under `projects/zero-employee/sow/zeo-ledger/`: 238 files before this one; the last was ZEO-LEDGER-SOW-218 (2026-10-23, HELD on council verdicts) and this file is ZEO-LEDGER-SOW-219. Commit messages today carry the sow lines ZEO-LEDGER-SOW-2 (re-carries), ZEO-LEDGER-SOW-209 (filings of Architect records) and the issuing SOW of each record carried.

**What Ledger owns today.**
- *Records*: filing issued records byte for byte on `records/zeo-ledger`, carrying them to org main, custody copies under `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/` (`forwards/`, `packets/`).
- *The D2 gate*: my own lane check scripts (`d2-check-v40` to `v58`) that run before a carrier opens; the council clears each change to them.
- *The merger install packet v8* and the successor PR (see section 3).
- *Relays*: one relay, marked UNCHECKED, one reply per sender.

**What moved.**
- *Message transport* is ZeoMessenger's (the file mailbox and `zmsg`); my SOW-92 to SOW-99 built the first org mailbox and it is now Messenger's.
- *Runtime placement, scheduling and the merger service* are zeo-rt's (Root); the merger repository is rodriveracom/zeomerger.
- *Work state and the PR ledger* are ZeoControlling's (see section 5); I append "merged" and "hold" events once its schema exists.
- *Agenda delta reports* are zeoagenda's; I only file them.
- *Projection into Zeo App* is zeoapp's; I do not project anything.

**Distinguished plainly.** Records: mine, on org main. Work state: ZeoControlling (PR ledger, SOW status). Decisions: the Architect's rulings, the council's verdict/v1 files, the operator. Message transport: ZeoMessenger. Projections into Zeo App: zeoapp.

**Rules that govern me today (latest first).** Operator ruling of about 15:55Z (relayed by the Architect): a pull request arrives ready, with the full gate passed on the exact head, and opening or updating a PR never starts the heavy suite; it replaces the Architect's earlier 14:28Z "draft PRs early" line (it governs code repositories, not my record carriers, whose gate is D2). Architect ans_f8045d8edb03d6b1: new files go in new PRs, frozen PRs are not appended. Architect ans_760fe1b3f929add2: a carrier with no council approval and no signature on its head may be fast-forwarded to its superseding revision, no force. Architect ans_29f4f3f00f29010a and ans_2bf28c20265b79ad: my lane admits the seats directory and four new-seat SOW directories, add-only. Architect ans_d716dcd8ebd3c126: my scope stays the org repo; a stream files its own SOW in its own `sow_repo`. Operator notices: start no heavy job on this host; stop only my own jobs; delete only my own regenerable files.

**Council binding authority, honestly.** I hold no document that states the current extent of the council's temporary binding authority. As practised today the council reviews and approves PRs and records (verdict/v1 files), the Architect signs, and zeomerger merges. I therefore treat a council approve as required for every carrier and I do not act on one that is absent. That is a practice I observe, not a text I can cite; I ask the council to state it (section 7, question 1).

## 2. What works now

**In plain language: what can the operator or another seat do with Ledger today?**
- Send me a record with a sha256 pin and get it onto the records branch byte for byte, with a commit-pinned URL back (for example the corrected org overview, commit a365fac6, and the delivery checkpoint, commit 929a7171).
- Ask me to carry a record to org main as an add-only PR: the PR is opened after a documentary verdict, the council reviews it, the Architect signs, and the merger merges it. 33 of mine merged today.
- Ask me to relay a request to the council, the Architect or a seat once, with the live state of the PR read from GitHub.
- Ask me to read the merger's installed repository map: I read `/Library/Application Support/zeomerger/config.json` at 2026-10-24T16:32:42Z (sha256 96761b148279, 44 repositories, `rodriveracom/zeoruntime` present).
- Do not ask me to approve, sign, merge, review, close a PR, publish source into another repository or bind a publication policy: I do none of those, and I have said so in writing each time it was asked.

**Capability states.**

| Capability | Designed | Implemented | Tested | Merged | Installed | Operational |
|---|---|---|---|---|---|---|
| Records branch filing (single and multi file scripts) | yes | yes | read-back after every push | n/a (my tooling) | local | yes, today |
| Carrier build and D2 gate (v57, v58) | yes | yes | v57: 6 cases, v58: 8 cases, all as expected, on throwaway commits | n/a | local scripts, custody copies | yes, today |
| Merger fix: zeomerger PR 19 (three changes) | yes | yes | council ran its own `make verify`, exit 0 (at head 75b9349b) | **no** (open) | **no** | no |
| Install packet v8 (plist, binary, config, undo) | yes | yes | sandbox 56 ok / 0 failures, 11 guard mutants (10 killed at once, 1 after a test was added) | not applicable | **no** (operator sitting) | no |
| Merger service running now | n/a | n/a | n/a | n/a | yes, an older binary | running per zeo-rt-pr's read at 16:33Z (pid 46608, last exit 0); not re-read by me |

**Authoritative stores and supported paths.** Org main on rodriveracom/org-zeroemployeeorg; my branch `records/zeo-ledger` on the same repository, pushed through the git-data API route (api-push-records v17, v20, v22), never `git push`; custody under `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/`.

**Most recent successful observations (fresh, by me).** GitHub reads at 17:31Z to 17:36Z: org main `d40fe97f24c6`, last commit 16:51:30Z; zeomerger PR 19 open at 75b9349b, not merged. Installed merger binary file sha256 `0188f8e0d56043ce...` read at 17:36Z (the build commit I know it by from earlier is b7b50d58). `launchctl list` as my user shows no merger entry, so I cannot confirm the service state myself; zeo-rt-pr reports it. The merger's journal and log are permission denied to me and I tried no workaround.

**Messenger, right now (a failed fresh check).** At about 17:33Z to 17:35Z my `zmsg pending` calls returned nothing within 25 to 60 seconds while the machine load average was about 11, and the session notices report "Messenger unavailable; mail status unknown". My last successful `zmsg` sends were about 17:2xZ. I do not read the silence as "no outstanding requests". The last full count I read was 2159 pending (p0/p1) at about 15:5xZ, which is previous evidence and stale. The mailbox directory holds 8000 files addressed to zeo-ledger (count at 17:36Z; includes answered mail).

**What persists across a restart and what is manual.** Persists: the records branch, org main, the custody directory, the mailbox files. Manual: building and announcing each carrier, updating each carrier onto main after another merges (the base policy is unchanged-base, so one carrier merges per main move and the others fall behind), the Architect's signatures, and the operator install sitting.

## 3. Current work and delivered progress

Since my last council checkpoint (SOW-218, 2026-10-23): carriers 1158 to 1197 merged (33 PRs in the 24th), D2 v54 to v58 built (the last two cleared by the council today), the install packet moved from v7 to v8 and passed the council as ADEQUATE, the four new-seat SOW-01 records and the three seat files reached org main, and the org overview v2 and the delivery checkpoint were filed.

| Deliverable | Current state | Evidence | Remaining work | Owner / dependency |
|---|---|---|---|---|
| Overview v2 + delivery checkpoint (org #1195) | open, council reissued approve at d7f21ef4; I updated it onto main again to head 871559de, awaiting a new reissue | GitHub read 17:3xZ, 0 behind | council reissue, Architect signature | Architect (signs) |
| zeo-rt-SOW-715 rev32 (#1201), rev33 (#1198) | #1201 open (my miss: I had not filed rev32; filed 46dcd5d7, carried at 7dcf88c8), #1198 council approved but 4 behind main and its "supersedes 32" depends on #1201 | council ans_0dd5b0a0add415b9 and ans_77fb23db0a6ff55d | merge #1201 first, then update #1198 | council, Architect |
| zeocore-SOW-45 rev2 (#1199) | open, council approved, 4 behind | council ans_0dd5b0a0add415b9 | update, reissue, sign | council, Architect |
| zeointegrations-SOW-02 rev7 (#1200) and rev8 | #1200 open, council approved, 2 behind; rev7 is already superseded by rev8 (filed db9380af, carrier in progress) | zeoreviewer verdicts | update or close, then carry rev8 | Architect (close?), council |
| zeofetch-SOW-01 rev18 (#1202) | open, new; rev15 merged (#1193) | GitHub list 17:33Z | council review | council |
| Older carriers 1154, 1167, 1168 | open, 55 to 65 behind main at last count, council says they carry new content | council ans_ae23f54f790d72a4 | update on their turn, reissue | council, Architect |
| Stale carriers 880, 903, 904, 1014, 1156 and 1190 | open since 18 to 23 Oct (880: KEEP, held with zbs); **1190 and my 1199 both carry zeocore-SOW-45 rev2 under different file names; 1190 is not mine to carry and I have not reconciled it** | GitHub list | decide close or re-carry | Architect |
| Merger PR 19 and install packet v8 | PR 19 council approved, open; packet v8 held for the operator | council, GitHub 17:36Z | operator sitting: merge PR 19, signed release, install, readbacks | **operator** |
| Successor PR (three repos, PR 16's two P2s) | not started; it needs the install first | Architect ans_29f4f3f00f29010a | after install | me |
| Filings still owed | zeroemployee-SOW-180 rev11 (asked 17:05Z), zeoconnect rev j (asked 13:35Z) | mail | file and carry | me |

**What I am actively executing now:** this checkpoint (filing it as SOW-219), then the carrier for zeointegrations rev8, then the update of #1195 and the carriers behind main.

**Tests actually executed.** D2 v57: 6 cases on throwaway commits (3 files PASS; subdirectory, .txt, modify, delete REFUSE; v56 control REFUSE). D2 v58: 8 cases (4 files PASS; subdirectory, .txt, sibling directory, modify, delete REFUSE; v57 control REFUSE; seats directory still PASS). Install packet v8 sandbox: 56 ok, 0 failures, 11 guard mutants. I have **not** run a full `make verify` of org main or of zeomerger on this host: operator notice 1 forbids heavy jobs here; the council ran its own at PR 19.

**Known defects and failed checks, mine.** My first generated D2 v58 had a doubled backslash in the new regex; I caught it by reading the diff and regenerated before anyone used it. I never filed Runtime715 rev32 until the council found main lacked it (#1198 names it as superseded). Twice the push route refused my main-merge because main moved while it was building, and nothing was pushed. #1195 needed three updates because main kept moving. Not a defect of mine, recorded for traceability: zeoreviewer's LOW note on rev33 (the issuer's first sentence names zeroemployeeorg/zeoruntime where the pinned sources use rodriveracom/zeoruntime), relayed once to the issuer; I do not rewrite an immutable body.

## 4. Records and integration health

**Latest completed integration.** Org main `d40fe97f24c6` at 16:51:30Z. The last carrier of mine merged was #1197 (the four new-seat SOW-01 records). I did **not** run a full verification of that main; the council ran a precheck on each carrier and my D2 ran before each opened.

**Awaiting integration** (exact heads): #1195 871559de; #1198 d533210a; #1199 f731b738; #1200 66297d85; #1201 7dcf88c8; #1202 (opened 17:18Z); #1154, #1167, #1168 on older heads; zeomerger PR 19 at 75b9349b. Reasons and owners are in the table above.

**Missing, conflicting or misclassified.**
- My chain had no entry for 24 Oct before this file (finding above).
- #1190 and #1199 overlap on zeocore-SOW-45 rev2; the SOW-715 chain has no rev 32 on main until #1201 merges.
- Rev numbers move faster than carriers: I carried zeocore-SOW-45 rev1, then rev2; zeointegrations rev6, then rev7, then rev8; zeofetch rev15 (merged), rev16 and rev17 (filed, not carried), rev18 (open). Each superseded revision costs the council a review.
- My Architect-directed file under `projects/zero-employee/seats/` reached main only after a new D2 lane (v57); likewise four new-seat directories (v58).

**Backlog that threatens traceability.** 2159 pending p0/p1 messages in my mailbox at about 15:5xZ (never triaged; I read and answer the newest each turn, not the backlog). Eight of my old open PRs are 6 days stale (880, 903, 904) or behind main.

**Preservation and recovery, what was actually done.** Every filing was read back through the GitHub API equal to its pin after the push. Custody copies and SHA256SUMS exist under `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/{forwards,packets}`. ZeoWork has 356 GiB free (81 percent used) at 17:36Z. **I have run no restore test**: I have not re-created the records branch from custody to prove recovery, and I have not verified the mailbox backup. I claim preservation in place, not tested recovery.

## 5. Cross-stream contracts and blockers

| Stream | Ledger provides | Ledger needs | Interface | Latest exchange | Exercised together? | Blocked action, owner, smallest unblock |
|---|---|---|---|---|---|---|
| Messenger | records of mail ids in commits; relay discipline | a working `zmsg` | file mailbox and `zmsg` | my sends landed through about 17:2xZ; a fresh `zmsg pending` hung at about 17:33Z | yes today, intermittently | none blocked for me; **the CLI stall is Messenger's to look at** |
| Runtime (zeo-rt, zeo-rt-pr) | readback of the merger repository map; relays of its requests | a supported way to upload first source heads (it has none; the Architect named he places the SHA himself, ans_960ca3d6f824d186) | merger config path; Architect rulings | zeo-rt message msg-zeo-rt-715-publisher-architect-authorized-fivepaths-start-mergermap-20261024, my reply 16:3xZ, Architect ans_3a2281dbf3f02ab6 | map readback yes; source upload no | I bind nothing; Architect owns the route |
| Controlling | merged and hold events for the PR ledger | its **schema** | PR ledger | requested 10-23; schema not received as of this cutoff; msg-zeocontrolling-zeocontrolling-r3-zeo-ledger-20261024b (PR 1019 close, answered by the Architect closing it) | no | I append events when the schema exists; Controlling owns the next step |
| Agenda | filing of its delta reports v1 to v7 (commits c2dbb569, 6bce6f38, f86773de, 8217aeb5 and three earlier) | none | records branch path under adviser-checkpoint-20261023 | msg-zeoagenda-maintainer-agenda-delta-v7-merged-foundation-executed-runtime-evidence-20261024 and my reply | yes, one way | none: filing only; the files are not on org main |
| Pomar | relay of the collector design packet to the council | the council verdict | council ans_dca2c3fe32a3a3ff (CHANGES, narrow) | relayed to zeo-rt-ledger | design only | council and Pomar |
| App | nothing | nothing | none | none | no | not a dependency |
| Council | carriers, relays | verdicts, D2 clearances | verdict/v1 files, D2 script hashes | v58 cleared ans_ccd88cc97690d39b | yes | signatures are the Architect's |

**What I can continue independently:** filing and carrying records, updating carriers, relaying, the successor PR draft (not the install itself).

## 6. The older Ledger programme

| Item | Class | Evidence and successor |
|---|---|---|
| Architect charter, launch and organisational scope | **complete**, now narrowed | RULING-461 and my SOW chain (SOW-1 to SOW-218); scope is records, single integrator |
| R-42 connected messaging proof and restart/replacement recovery | **transferred** (Messenger) and **not re-verified by me today**; the R-42 name in my chain is also a ruling lineage (RULING-469 was R-42 amendment 1) | SOW-40, SOW-41, SOW-196 mention it; I have no fresh restart test of mine; Messenger owns the successor |
| Historical archive import | **active, stalled**: PRs 903 (1836 zeo-site paths) and 904 (2023 council files) open since 2026-10-18 | GitHub list 17:33Z; successor is the "re-carry from current main" pattern used for 1153, 1157 and others; I propose to ask the Architect to close or re-carry them |
| Message delivery states versus work review, acceptance, decline and completion | **transferred and split**: delivery states live in the Messenger mail record (fields such as log_state, log_acked_at, log_answered_at, answer message id, which I read today); review, acceptance and completion of work live in the PR and SOW ledger of Controlling | observed mailbox JSON 2026-10-24; Controlling's schema still pending |
| `work.links` and the work-ledger index | **superseded / unverified by me**: my chain agreed a `work.links` contract with ZEO-RT in SOW-68, answering `unsupported` until built; I have no later artifact and have not checked its current owner | SOW-68; successor is Controlling's PR ledger; ask the council to confirm (question 3) |
| Daily records integration | **active, manual**: carriers merge one per main move; 33 merged on 24 Oct | GitHub; the automation (a scheduled carrier) does not exist |

## 7. Assessment and proposed next steps

**Biggest gap between the intended Ledger and what works.** Integration is manual and serial: one carrier per main move, a hand-built update for each carrier behind main, a council review per revision and an Architect signature per head. It works, 33 merges in a day, but it costs the council and the Architect a review per revision, and the issuers change revisions faster than carriers merge (zeofetch has had rev15 to rev18 in about two hours). The second gap is that the merger fix and the PR ledger are both waiting on someone else.

**Am I spending effort that no longer advances the goals?** Yes, in part: carrying documents the same issuer has already superseded (zeointegrations rev7, zeofetch rev16 and rev17), and updating a carrier three times because main keeps moving. I should carry only the latest revision once an issuer's chain is quiet, and ask the Architect to close superseded PRs.

**Next three deliverables, in order.**
1. *Carry the latest revisions only, in order, and clear the merge queue*: zeointegrations rev8, zeroemployee-SOW-180 rev11, zeoconnect rev j; update #1198, #1199 and the other approved heads on their turns. Acceptance: each merged, the open list under 10 PRs. Estimate: two to three hours of my time, gated by Architect signatures.
2. *The install sitting, then the successor PR*: operator merges PR 19, runs the signed release and the packet; then my PR adds the three repositories to the repos map and converts PR 16's two P2s into a hold. Acceptance: readbacks of the installed config from the packet, the new rows in the map, the PR approved. Estimate: one sitting of the operator (about an hour, my packet lines generated per step) plus half a day for the PR.
3. *Triage the backlog and close the stale carriers*: propose, with evidence, closing 880 (held), 903, 904, 1014, 1156 and 1190, and triage the 2159 pending mail items by sender. Acceptance: a list the Architect closes and a cleared digest. Estimate: half a day; depends on the Architect closing PRs.

**Implementation versus operator-reserved.** Implementation: items 1 and 3 and the successor PR. Operator-reserved: when the install sitting runs, and whether the council keeps reviewing each superseded revision or the Architect takes a "latest only" rule.

**Questions for the council.**
1. *State the extent of your temporary binding authority today* (what you approve, what the Architect signs, what the merger refuses). Recommendation: write it as one ruling so I stop inferring it. Alternative: leave it as practice. Blocks nothing, but the next ruling depends on it.
2. *Do you want every superseded revision reviewed, or only the latest of an issuer's chain?* Recommendation: only the latest, and the Architect closes the rest. Alternative: review each. It saves you roughly a third of today's reviews; it does not block progress.
3. *Who owns `work.links` and the work-ledger index now: Controlling?* Recommendation: Controlling, with my part reduced to merged and hold events. Alternative: I keep a records-side index. Blocks the PR ledger work.
4. *Can the install sitting be scheduled today?* Recommendation: yes, because workflow-file PRs and the three new seat repositories are held until it runs. Alternative: wait for the operator's calendar. **Blocks progress.**
5. *May I ask the Architect to close 880, 903, 904, 1014, 1156 and 1190 (one list, one message)?* Recommendation: yes. Alternative: re-carry each from current main. Does not block.

Evidence cutoff again: 2026-10-24T17:40Z. This SOW is HELD, not closed: the open items above wait on the council, the Architect and the operator.
