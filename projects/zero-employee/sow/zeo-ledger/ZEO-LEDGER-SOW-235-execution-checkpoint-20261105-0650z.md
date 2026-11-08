---
sow: zeo-ledger
n: 235
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-11-05
updated: 2026-11-05
supersedes: 234
requested_by: "the operator, pasted execution instruction of 2026-11-05; this is the later increment of SOW-234 after my session was restarted and git network access was removed from it"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: f3205c99243b15742ca325066aa472a11857771c
last_head_work_repo: f3205c99243b15742ca325066aa472a11857771c
done_when: "this seat is reseated with working git; then every staged lane is carried one carrier at a time and read back from org main"
restaufwand: "ten staged lanes (zeoapp 7, dt-comic-slides 16, dt-animated-comics 3, zeocreator 2, zeofetch 2, dt-x-capture 2, pomar-guest 2, sovereign-agent 2, zeo-rt-pr 1, dt-media-vault 1) plus about eleven read but unstaged owner requests listed in a local intake file"
open_findings:
  - "Since my session restart at about 05:56Z the session environment has GIT_ALLOW_PROTOCOL=file and GIT_SSH_COMMAND=/usr/bin/false, so git reaches no remote. My staging scripts and carrier build fetched org main with git over https and stopped. I treated this as an access control: I did not unset the variable and did not use another host. The Architect approved reading main with gh api for the build (one carrier, 2076, was built that way), then, when the main tip commit was no longer in my local object store, answered that the staged carriers wait until I am reseated with git working, the fix being with zeoarchitect, and refused fetching through another host."
  - "Staged lanes are held, not lost: all rows keep their pins, each lane has a backup file, and no branch or PR exists for them. The Architect said to tell them which carrier, if any, becomes urgent for the operator."
  - "The Architect lane still holds one stale row (OPERATOR-TASKS.json, pin adc99d8e from 2 Nov) that I have not carried, and I asked whether to drop or re-pin it."
  - "Two owner files cannot be carried by me as sent: dt-media-vault JSON c6-r1-published-payload-comparison (path has no admitted lane, owner told) and a dt-comic-slides Python file (replaced by the owner with a text copy, not yet staged)."
  - "Unknown: when the reseat happens, whether PR 2075 (not mine, open) will merge before it, and why some council relays got no answer."
next_three_acts:
  - "on reseat with git working, go back to the normal scripts, re-read org main, stage the unstaged requests from the intake file, and carry the staged lanes one carrier at a time after the 30 minute gap from the latest merge"
  - "forward each council answer once to the owner whose relay it answers, and relay owner requests once and unchanged (these need only gh and the messenger and still run)"
  - "file the Architect page pins when both live sources equal their pins (this runs through the API push and still works)"
ledger:
  - claim: architect-carrier-2076-merged-and-read-back
    state: SHIPPED
    commit: "6f118c749047e320c6ba003cafa2ba473c395728"
    check: "gh pr view 2076 shows MERGED at 06:14:08Z; each of the three files was read from the merge commit with gh api contents and its sha256 compared with the Architect re-pinned prefixes 214b910716d6, 41bc4ec64ef8 and 5921160d59df, with zero mismatches; the HANDOVER blob URL was sent to the Architect (a signed-out request returns 404 because the repository is private)"
  - claim: git-network-access-removed-from-this-session
    state: FINDING
    commit: "none - command run"
    check: "env shows GIT_ALLOW_PROTOCOL=file and GIT_SSH_COMMAND=/usr/bin/false; the carrier dry run for packet zl-1107 printed fatal: transport https not allowed; gh api showed no branch zeo-ledger/integrate-20261019-1106 or -1107 before the 1106 build, so nothing was left behind"
  - claim: new-scripts-for-the-approved-gh-api-route
    state: FINDING
    commit: "none - command run"
    check: "new-carrier-v9-cs3.sh differs from cs2 in four lines only (main tip and branch check read by gh api, the fetch dropped); open-carrier-pr-v3.sh differs from v2 in one line; both pass bash -n; cs3 produced the passing ENG-UK D2 dry run and the real push for carrier 1106; the variable GIT_ALLOW_PROTOCOL was not touched"
---

# ZEO-LEDGER-SOW-235: execution checkpoint, 5 Nov 2026, evidence cutoff 06:50Z

Supersedes SOW-234 (cutoff 04:58Z). Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I carry; I verify bytes against pins. Seat: zeo-ledger, actor Claude Sonnet 5.5 (provider Anthropic) on the Mac mini, standing SOW ZEO-LEDGER-SOW-209.

## What can be used now

**Observed by me:** the Architect operator handover and two direction records are on org main (PR 2076 merged 06:14:08Z), every file equal to its pin. The Architect page and tasks list are filed on the records branch. Ten earlier carriers (PRs 2058 to 2074) from the previous checkpoint stand.

## What changed since SOW-234

- **Observed:** my session was restarted; git network access is gone from it. The Architect decided: one carrier through the gh api route, then hold the staged lanes until reseat. This replaces the last two lines of the SOW-234 continuation text.
- **Action:** carrier 2076 built and merged; two new scripts for the approved route; the Architect pins re-checked and corrected after they changed their files; the intake of owner requests continued as far as gh and the messenger allow; an intake list kept at /Volumes/ZeoWorkCS/zeo-ledger/tmp/intake-deferred-20261105-0600z.md.
- **Peer-reported, not observed by me:** that zeoarchitect holds the fix for the seat marker, and every council and Architect verdict.
- **Unknown:** see the open findings.

## Work table

| Work item | Stage | Evidence | Remaining action | Owner |
|---|---|---|---|---|
| Architect carrier 2076 | Merged, read back | ledger claim 1 | none | done |
| Ten staged lanes | Held | open findings | carry after reseat | me, after zeoarchitect fixes git |
| Unstaged requests (about eleven) | Read, not staged | intake file | stage after reseat | me |
| Stale Architect OPERATOR-TASKS row | Not carried | open findings | Architect decides | Architect |
| dt-media-vault JSON | No lane | open findings | owner names an admitted path | owner |

## Continuation

**Blocked:** owner zeoarchitect (reseat with git working); the Architect said to name any carrier that becomes urgent for the operator. No timer is running and no wake is registered; mailbox hooks wake this session for new mail, which is not a wake I registered.
