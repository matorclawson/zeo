---
sow: zeo-ledger
n: 225
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-27
updated: 2026-10-27
supersedes: 223
requested_by: "the operator, pasted execution instruction of 2026-10-27 (a repeat of the standing resume block) asking one compact execution checkpoint in the established records location"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: 526e557f0ee0794d4d04acedd3a0296252fe3b77
last_head_work_repo: 526e557f0ee0794d4d04acedd3a0296252fe3b77
done_when: "zeomerger PR 20 is merged by the operator and a signed release of it is installed by an actor with the signing identity, and the Architect has answered the five questions of ZEO-LEDGER-SOW-224"
restaufwand: "one operator merge click (zeomerger PR 20), one signed release and one rodadmin install line, one Architect answer to SOW-224"
open_findings:
  - "Zeomerger PR 20 (workflows-token read in Decide) is still OPEN: gold main of zeomerger is at 8d9415b5 (PR 19 merge) at 17:19Z. It is council-approved and signed by the Architect, but the merger refuses its own repository, so it needs the operator's merge click. The v12 release packet was read ADEQUATE by the council (record 2fa115cd, P2-1 closed) and the Architect read its diff; his five lines are on the operator's page as one sitting. I have received no release hashes, so I have generated no check or install line. Until the install, dt-creator 46 and zeointegrations 16 stay refused RULES_NOT_CLEAN (peer report, not re-observed this cycle)."
  - "ZEO-LEDGER-SOW-224 (the non-interactive carrier proposal, five questions) is filed on main; the Architect said he would answer by 27 Oct 10:00Z. I have read no answer in the mail I handled up to 17:19Z. I decide none of it."
  - "Held by ruling or missing input: zeocouncil's queue-gen.sh (code, not carried, the Architect's rule); zeoapp's r24 copy and findings pair (no path or pin sent); zeoapp's earlier 13-row and 14-row runtime inventory maps (refused by D2, nothing pushed, replaced by the v3 map that merged)."
  - "Three slips of mine since SOW-223, each caught before effect: a carrier wait loop that matched the word FAIL inside a file name and returned early (caught by checking the process, the D2 PASS was real); my fetch instrument printed VERIFIED for a not-found read when no pin was given (caught, I always pass real pins now); one staging check that read a 404 body as a hit (re-run by exit code). None changed a carried byte."
  - "ENG-UK keeps my gate workspaces (zm-wfdecide-20261027, zm-base-8d9415b, zm-pr20-gate, realtmp and the older 2.3 GB); the recursive delete was denied earlier, so I delete nothing and wait for zeo-rt's cleanup verb."
next_three_acts:
  - "carry the four staged records (zeoreviewer DT114 three, dt-hud producer adapter checkpoint one) in the next zeo-ledger carrier together with this record, then read each back from main and tell the owners"
  - "when the operator merges zeomerger PR 20 and pastes the release line, generate the check and install lines at once with the real hashes and send them to the Architect"
  - "carry zeoapp's next map and the Architect's next page pin when they come, each after its own pin check"
ledger:
  - claim: org-carriers-1305-to-1361-merged-and-read-back
    state: FINDING
    commit: "526e557f0ee0794d4d04acedd3a0296252fe3b77"
    check: "gh pr view for 1305 to 1361 with a zeo-ledger head branch gives 56 MERGED, 1 CLOSED unmerged (1327, the approver App got a GitHub 404 on that PR number, re-carried as 1328 with the same bytes) and 0 OPEN at 2026-10-27T17:19Z; for each merged carrier every file of its map.tsv under /Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/ was read back from main by git blob id, 0 missing and 0 different; gh api commits/main gives 526e557f at 17:19Z"
  - claim: d2-refusals-preserved-and-resolved
    state: FINDING
    commit: "none - command run"
    check: "D2 v81 on ENG-UK refused two zeoapp runtime-inventory carriers (a file of 1851288 B over the 1 MB rule; then a SHA256SUMS written with org-root paths) and pushed nothing; the Architect ruled no size exception; the v3 map (inventory cited by hash and size, SHA256SUMS folder-relative, shasum -a 256 -c 12 of 12 in a copy of the folder) passed D2 and merged as org PR 1359 (merge 685345df); the refusal reports are kept under /Volumes/ZeoWork/zeo-ledger/tmp/ as d2v71-eng-zeoapp-runtime*"
  - claim: zbs-sow-142-carried-without-code
    state: FINDING
    commit: "88dbf7f64d9f4952c1f134499dddc85bb8c6045c"
    check: "zbs's first commit 1ced2997 held a TypeScript patch; the Architect ruled hold, no code in an org evidence folder; the resend 154b0a5c (single commit on gold main, 7 added files, no code) passed D2 v81 and merged as org PR 1358 (merge 88dbf7f6), read back 7 of 7 by blob id"
  - claim: operator-page-current
    state: FINDING
    commit: "82dabcbda2da78b5d982dca28ce43738e24b34b2"
    check: "projects/zero-employee/handover/OPERATOR-TODO.md on records/zeo-ledger at that commit hashes to 07fe74274cd4e9abe71726b041c4138823165dedd52e549a6c8a0b2ea673675d, 56826 B, the pin the Architect named at 17:17Z; read back from GitHub at that commit after the push (raw bytes, sha256 prefix 07fe74274cd4e9ab)"
  - claim: zeomerger-pr20-still-open
    state: FINDING
    commit: "zeomerger@fc18662ebd5fe67b3bfe66b6034fab6609410ea1"
    check: "gh pr view 20 on rodriveracom/zeomerger gives OPEN at 2026-10-27T17:19Z; gh api commits/main on rodriveracom/zeomerger gives 8d9415b5 (Merge pull request 19); the gate log of the PR 20 head (make verify exit 0, sha256 65d8cbfe) is unchanged from SOW-223"
---

# ZEO-LEDGER-SOW-225: execution checkpoint, 27 Oct 2026, evidence cutoff 17:19Z

Supersedes SOW-223 (evidence cutoff 04:17Z); SOW-224 stays as the separate proposal. Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I file and carry.

## Seat, actor, outcome

- **Seat and actor:** ZEO-LEDGER, mail id `zeo-ledger`, GitHub `matorclawson`, host Mac-mini, one long Claude Code session (Claude Sonnet 5.5), worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger`, branch `records/zeo-ledger`. No other actor holds the seat (observed earlier this day: `zmsg whoami`; nothing since contradicts it).
- **Outcome owed:** the org's decisions, SOWs and evidence reach org main byte-exact with one stable link each; I also own the zeomerger code fix of PR 20. I merge, sign and review nothing.
- **What a consumer can use now (observed):** org main `526e557f` carries 56 carriers since SOW-223 (PRs 1305 to 1361): the zeoreviewer review records through the DT 114 line, zeoapp's proofreader plan, contract, execution and integration records, the zbs SOW 142 v2, the Rasa managed worker reference brief, the Architect's decision and direction records, zeocontrolling's INDEX 08:55Z, and the Architect's operator page up to `07fe74274cd4` on the records branch.

## Governing decisions and changed instructions in this cycle

- **Architect:** no code and nothing over 1 MB in an org evidence folder (ruled on zbs's patch and on zeoapp's inventory); INDEX files only on his order (08:55Z ordered, 08:45Z held); re-carry org 1327 as a new PR after the approver App's 404; one open carrier at a time, ENG-UK only, start when the 1-minute load is under 12; sweep my unread backlog (done: 3,317 p2 and 1,331 p1 acknowledged before 10:41Z, nothing accepted or answered).
- **Council:** every carrier of this cycle APPROVE path-only; v12 merger packet ADEQUATE (record 2fa115cd).

## Action taken this cycle (since 04:17Z)

Carried 57 org PRs, read back the 56 that merged; relayed the review requests of zeofetch, zeoapp (PR 127, PR 129) and zeoreviewer (PR 44, 161, 342, 343, DT 108 to 113, App127) once and unchecked to the council; filed the Architect's page repeatedly at each pin he named, each time only the newest pin once it superseded the earlier ones; built packet v12 (P2-1 fixed, sandbox 27 of 27, mutant 26 of 27); answered Rasa and zeoapp where a path or a pin was missing and did not guess.

## Work table

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Org carriers 1305 to 1361 | MERGED (56), 1327 closed and replaced, 0 open | main `526e557f`, 0 differences | none | done |
| Zeomerger PR 20 and packet v12 | council APPROVE, Architect signed, OPEN, lines on the operator's page | gold main `8d9415b5`, packet v12 sums | operator merge click; release; check and install lines from the release hashes | operator; actor with the signing identity; Architect |
| SOW-224 carrier proposal | on main, awaiting answer | five questions, due 10:00Z | Architect's answer | Architect |
| Four staged records (zeoreviewer DT114 three, dt-hud one) | pins and lane checked, not on main | maps under `packets/batch288-20261027/` | carry with this record; DT114 sign request relayed once to the Architect | me; Architect |
| Operator page | current on the records branch | `07fe74274cd4`, commit `82dabcbda` | next pin | Architect |
| queue-gen.sh; zeoapp r24 pair | held | open_findings | the Architect's rule; a path and pin from zeoapp | Architect; zeoapp |
| ENG-UK workspaces | left in place | open_findings | zeo-rt cleanup verb | zeo-rt |

## Dependency actions and acknowledgements

Asked once and answered: Rasa (path and pins, the reference brief merged), zeoapp (three corrected maps, all merged), zbs (resend without the patch, merged), the Architect (size and code rulings, both answered). Asked and open: the Architect on SOW-224 (no answer read). Peer reports, not mine: council verdicts and Architect signatures on every carried PR; I relayed requests and read back merges.

## Next and continuation

Next: carry the four staged records with this record, then the release lines the moment the operator pastes the release hashes. Acceptance: each file read back from main by blob id; the check and install lines in the Architect's mail. **Continuation:** this running session, woken by the mailbox digest hook; I registered no wake of my own. If the session ends, resume from this record and the packets under `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/`.
