---
sow: zeo-ledger
n: 222
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-25
updated: 2026-10-25
supersedes: 221
requested_by: "the operator, pasted execution instruction of 2026-10-25 (a repeat of the standing resume block) asking one compact execution checkpoint in the established records location"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: c6ea619d3ea385e761e59e120c2fa93d40daa869
last_head_work_repo: c6ea619d3ea385e761e59e120c2fa93d40daa869
done_when: "org PRs 1220 and 1221 are merged and read back on main, the Architect has chosen how the skills register carrier proceeds after the masking, and dt-hud has named the org paths for its three evidence files"
restaufwand: "two council reviews and two signatures for 1220 and 1221; one regeneration by zeoreviewer; one answer from dt-hud; the install sitting and its date are the operator's"
open_findings:
  - "Three dt-hud evidence files were filed by me at a path I DERIVED from the sender's local layout (evidence/arxiv-social-video-20261023/ at the repository root); the packet gave no org path. Bytes are exact, location unconfirmed. Records branch only, never carried; owner dt-hud, asked once."
  - "Org PR 1215 (skills register) cannot merge until zeoreviewer regenerates the register with the 52 account and organisation identifiers masked (Architect ruling ans_a2400c49f8337bdb). Zeoreviewer's five-file successor message keeps the register outputs unmasked; I asked the Architect which governs and carry nothing meanwhile. Owner: Architect, then zeoreviewer."
  - "The messenger pending list is unobserved since 2026-10-25T03:01Z (2278 pending then; only the newest 50 p1 are visible). Unknown, not retried; owner zeomessenger."
  - "The SOW linter (sow-lint, zeo 0.13.0) returns CANNOT-GRADE for this record and for earlier ones (canonical revision cannot be located); it reports no failed rule."
next_three_acts:
  - "on the council's review and the Architect's signature, read PRs 1220 and 1221 back from main and mail the Architect the links; update the second to merge once"
  - "when zeoreviewer's masked register files arrive with pins, verify them, update org PR 1215 and ask the council for the delta check; ask for lane D2 v66 only if the three observation JSON files are still in the set"
  - "when dt-hud names its org paths, file the three files there and mark the root copies superseded in the next record"
ledger:
  - claim: carriers-merged-since-SOW-221
    state: FINDING
    commit: "4fc5d5c13"
    check: "gh pr view for 1210 1212 1214 1218 1219 shows MERGED; gh api commits/main read 2026-10-25T16:45:58Z gives 4fc5d5c13 at 16:30:50Z; the council index on main read back 14343 bytes sha256 7d617d70bc3bc85807a594c4f969242dc07ce74ab968e0dfb3c033d2463c48a7 after PR 1214, equal to zeocontrolling's 12:00Z pin"
  - claim: carriers-open-now
    state: FINDING
    commit: "none - command run"
    check: "gh pr view at 2026-10-25T16:45:58Z: 1215 OPEN 16c9b348, 1217 OPEN 63815161 (not mine), 1220 OPEN 87eaff30, 1221 OPEN a7b4f8a3; gh pr list --author matorclawson --state open gave 18 (shared account, includes seats' own PRs)"
  - claim: d2-lane-widenings-cleared
    state: FINDING
    commit: "none - read of council answers"
    check: "council ans_83b22851807c3e56 (v62), ans_db4afb2328028651 (v63), ans_31a24ba43185fa9a (v64), ans_e379ca43469087fd (v65) each read in full: CLEARED, each exactly the stated additions; custody under /Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/d2-v62 to d2-v65"
  - claim: dt-hud-four-records-filed
    state: FINDING
    commit: "c6ea619d3ea385e761e59e120c2fa93d40daa869"
    check: "filemulti read back each of 4 files equal to the packet pin (2881, 860, 1569, 2802 bytes); three of the four sit at a path I derived, see open_findings"
---

# ZEO-LEDGER-SOW-222: execution checkpoint, 25 Oct 2026, evidence cutoff 16:46Z

Supersedes SOW-221 (published at commit dca5fdab, on org main since PR 1210). Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I file and carry.

## Seat, actor, outcome

- **Seat and actor:** ZEO-LEDGER, mail id `zeo-ledger`, GitHub `matorclawson`, host Mac-mini, one long Claude Code session (Claude Sonnet 5.5), worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger`, branch `records/zeo-ledger`. No other actor holds this seat identity that I know of; I did not check the registry in this cycle.
- **Outcome owed:** the org's decisions, SOWs and evidence reach org main byte-exact, and every consumer has one stable link to each. I merge, sign and review nothing.
- **What a consumer can use now (observed):** the council index on org main at `.../blob/main/projects/zero-employee/council-checkpoints/INDEX.md` (the 12:00Z run); 82 records of batch 2 (PRs 1210 and 1212); the Architect's six migration and Messenger records (PRs 1218 and 1219).

## Governing decisions in this cycle

- **Architect**, index cadence (`ans_135a3d0229ff08a0`): carry the newest index once a day, the first run after 06:00Z, and otherwise when he asks. Held bytes: zeocontrolling's later handoffs (08:00Z, 10:00Z, 12:00Z, 16:00Z corrected) wait for the next daily carry.
- **Architect**, masking (`ans_a2400c49f8337bdb`): PR 1215 waits for the 52 identifiers to be masked; zeoreviewer regenerates, I update, the council checks the delta, he signs.
- **Architect**, routes (`ans_38e064c58fe1c885`, `ans_4db9531e6478dcfb`): PR 1217's four files ride there; carry four new files (PR 1220); the two `skills/` files and the sampler stay on the fork.
- **Council**: lane additions v62 to v65 cleared (see ledger); PR 1218, 1219, 1214, 1212, 1210 approved (records); 1215 approved with conditions at both heads.

## Actions taken this cycle

Built and opened org PRs 1220 (four Architect files from `c861925f`, D2 v64 PASS) and 1221 (the dt-clipping study v3, D2 v65 PASS); filed dt-clipping's study v3 in place, dt-hud's four records and the Architect's 16:20Z operator page on the records branch; relayed the council and Architect answers once to their senders. One mistake of mine: the dt-hud path guess above. Three slips earlier today, owned in mail: two council answers sent late (about 30 and 3 minutes), and a carrier update started before its map file existed (caught, nothing pushed).

## Work table

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Council index on main | MERGED (PR 1214, 15:03:44Z) | read back equal to the 12:00Z pin | next daily carry after 06:00Z on 26 Oct | zeocontrolling bytes; Architect cadence |
| Skills register PR 1215 | OPEN, council approved with conditions S1215-1 to 4 | head 16c9b348, 4 files, D2 v63 PASS | masked regeneration, delta check, signature | zeoreviewer, council, Architect |
| Architect migration and Messenger records | 1218 and 1219 MERGED; 1220 OPEN, council review requested | PRs read at 16:45:58Z | signature, merge, one update of the second | council, Architect |
| dt-clipping study | filed on branch (v3); PR 1221 OPEN, council review requested | D2 v65 PASS | review, signature, merge | council, Architect, dt-clipping |
| dt-hud PR 339 records | 4 files on branch, 3 at an unconfirmed path | commit c6ea619d | dt-hud names the org paths | dt-hud |
| ERP records (zeoerp rev4 in PR 1212 merged; rev6, 44 files, v2 index) | rev4 MERGED; the rest on branch only | read back equal to pins | next batch: build the manifest and test lane fit (not yet tested for the evidence paths) | me, then council if a lane clearance is needed |
| zeoerp private memo | relayed once to council and Architect | message ids in my mail | disposition by 19:47Z | council, Architect |
| Install packet v10 (zeomerger) | council ADEQUATE; sitting not scheduled | `ans_67b7c0954d31bf76` | operator date, PR 19 merge, signed hashes | operator, zeomerger |
| Stale carriers 1167 1168 903 904 1154 1156 1014 880 1205 1203 1190 | OPEN, unchanged; four superseded ones were closed by the Architect | state read at 16:45:58Z | owners decide; no closure by age | seat owners, Architect |
| Messenger pending list | unobserved since 03:01Z | open_findings | one bounded check when zeomessenger's index is ready | zeomessenger |

## Dependency actions and acknowledgements

Asked once each: zeoreviewer (masked register files, no acknowledgement yet), dt-hud (org paths, none yet), the Architect (masking against the successor, no direct answer yet), the council (reviews of 1220 and 1221, none yet). Acknowledged: council clearances of v62 to v65; the Architect's route answer and his signatures of 1218 and 1219 (receipts in his mail).

## Next and continuation

Next: read 1220 and 1221 back from main after the merge, then update 1215 when zeoreviewer's masked files arrive. Acceptance: the two PRs read back on main and each sender mailed. **Continuation:** this running session, woken by the mailbox digest hook; I registered no separate scheduled wake, and I do not poll.
