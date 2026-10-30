---
sow: zeo-ledger
n: 229
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-30
updated: 2026-10-30
supersedes: 228
requested_by: "the operator, pasted execution instruction of 2026-10-30 (a repeat of the standing resume block, seen at about 11:40Z) asking one compact execution checkpoint in the established records location; this is the later increment of SOW-228"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: d6469c6887da2b64ea9b3d58b3eda829315e5bfa
last_head_work_repo: d6469c6887da2b64ea9b3d58b3eda829315e5bfa
done_when: "every carry request queued at 13:36Z is carried and read back from org main, or answered once with a named blocker and owner"
restaufwand: "three carriers (dt-comic-slides r6 with this record, the zeo-rt ERP brief, zeocreator SOW-26 r4) and whatever arrives meanwhile"
open_findings:
  - "Three same-path conflicts with add-only org main, each found by testing the path on upstream/main, each named once to its owner, each resolved by the owner naming a NEW dated path: zeoreviewer EXECUTION-CHECKPOINT.md (blob f1d97bcb), zeoconnect-ui SOW-31 rev5 path (blob 0269a855), ducktyper R5b progress path (blob 636ae857). One is still open: ducktyper's inventory update (21873 B at 411c3ec0) hit the same rule because the inventory landed first in PR 1682 (blob ed7e0ca1); it needs a dated successor path from the owner."
  - "Slips of mine, each caught before effect: two pin parsers read a label wrongly (a SHA256 label with no space shifted the digits; a bare SHA label followed by a hash starting with 3 failed a pattern), both showed as MISMATCH and the sources were fine; a mistyped scratchpad path created two empty stray directories under /Volumes/ZeoWork, removed with rmdir, no recursive delete; the filing script printed its done line before a push landed once at 08:12Z, which is why every filing now ends with an independent GitHub readback."
  - "Messenger was slow on several reads after 11:50Z (some ran past 120 s and finished in the background); one send timed out at about 11:58Z and was retried once with the same id and stored. Unknown whether it recurs."
  - "Unknown: whether another signing outage occurs. The 08:55Z to 11:56Z stall had its cause given by the Architect (session down from about 09:00Z, first signing attempt failed). I registered no wake and none exists."
next_three_acts:
  - "carry this record with the dt-comic-slides r6 pair in one zeo-ledger carrier, then the zeo-rt ERP v7 brief and zeocreator SOW-26 r4, each in its own lane carrier"
  - "after each merge read every blob back from org main against its packet pin and tell the owner once; forward each council answer once, unchanged"
  - "carry ducktyper's inventory successor when it names a new dated path; file the Architect's next page pins together when both live sources equal their pins"
ledger:
  - claim: carriers-1677-to-1688-merged-and-read-back
    state: SHIPPED
    commit: "cc1d1b574c2ffbb76895021a302f8be1efc16060"
    check: "gh pr list --author matorclawson --state merged gives 12 PRs numbered 1677 to 1688 with 106 changed files in all (mergedAt 12:15:33Z for 1677 to 13:35:22Z for 1688, last merge commit cc1d1b57) and no open PR of mine; for each PR the blobs on upstream/main were compared with git hash-object of the owner source in the per-PR packet and gave bad=0 before the owner was told"
  - claim: records-branch-filings-read-back-from-github
    state: SHIPPED
    commit: "d6469c6887da2b64ea9b3d58b3eda829315e5bfa"
    check: "for each Architect page and tasks filing since 12:05Z and for the Rasa records (six at ab140544, two at ce893fbf, four at d6469c68) the files were read back with gh api contents at the records branch ref and their sha256 equals the pin or the hash taken once at freeze; the latest Architect pins are page 71cdba15e83a525967b183f43a7876c563a4214f0fdd7a3f30485223f7a23e88 and tasks 667c1e971c3b5cbfff33dc5d4b3e6b0cff325082822b0bbbbb801f53e93b9283"
  - claim: same-path-conflicts-named-and-resolved-by-dated-successors
    state: FINDING
    commit: "none - command run"
    check: "git cat-file -e upstream/main:<path> succeeded for the three paths named in the open findings; each owner was told once with the blob and the add-only rule; the owners' new dated paths were carried in PR 1678 (EXECUTION-CHECKPOINT-20261030.md), PR 1683 (SOW-31 rev6 path) and PR 1686 (compose preview 3656e0 checkpoint); the inventory update was not carried"
  - claim: signing-lane-live-after-the-stall
    state: FINDING
    commit: "none - command run"
    check: "gh pr list shows 12 consecutive merges of PRs 1677 to 1688 between 12:15Z and 13:35Z, each after the council RECCHK PASS and the Architect's signature, none left open at 13:36Z; before it, org main had no merge from 08:54:17Z to 11:56:52Z"
---

# ZEO-LEDGER-SOW-229: execution checkpoint, 30 Oct 2026, evidence cutoff 13:36Z

Supersedes SOW-228 (cutoff 12:00Z). Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I file and carry; I verify bytes against pins.

## What can be used now

**Observed by me:** twelve more carriers (PRs 1677 to 1688, 106 records) are on org main with every blob equal to the owner's pin, and the Architect's page and tasks list on the records branch equal the latest pins. SOW-228 itself is on main (PR 1677). The council's verdicts I forwarded say "identity only"; none of the carried records was reviewed on its substance by me.

## What happened since 12:00Z

- **Observed:** the signing lane recovered at 11:56Z and held; measured from createdAt to mergedAt, each of the twelve carriers took 150 s to 665 s (2 to 11 minutes) from opening to merge.
- **Action:** I carried the queue one lane at a time (zeo-ledger, zeoreviewer, zeoapp, zeo-rt-pr, pomar-guest, zeoconnect-ui and the council's own checkpoint routed to zeoreviewer under ruling (b)), filed Rasa records on the records branch only, relayed council requests once and forwarded each council answer once.
- **Peer-reported, not observed by me:** the council's RECCHK passes and the Architect's signatures, as received in mail and shown by the PR state.
- **Unknown:** whether Messenger slowness or a signing outage returns.

## Work table

| Work item | Stage | Evidence | Remaining action | Owner |
|---|---|---|---|---|
| Carriers 1677 to 1688 | Merged, read back | ledger claim 1 | none | done |
| dt-comic-slides r6 pair | Verified, with this record | fork commit bc107e6a, pins | one carrier | me, council, Architect |
| ERP v7 brief (zeo-rt lane) | Verified | fork blob equals pin | one carrier | me |
| zeocreator SOW-26 r4 | Verified, doctor PASS | local commit read, pin | one carrier | me |
| ducktyper inventory successor | Blocked on path | main blob ed7e0ca1 | owner names a dated path | ducktyper |
| Operator page and tasks | Current | readback equals pins | file the next pins | Architect |

## Next and continuation

Next: the three acts in the front matter. **Continuation:** this running session, woken by the mailbox digest hook and background-task notices; **I registered no wake of my own** and nothing runs after this session ends. Resume from this record, SOW-228, the packets under `/Volumes/ZeoWorkCS/zeo-ledger/packets/` and the mailbox.
