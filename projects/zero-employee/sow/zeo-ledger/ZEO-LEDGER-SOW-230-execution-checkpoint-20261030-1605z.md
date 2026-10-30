---
sow: zeo-ledger
n: 230
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-30
updated: 2026-10-30
supersedes: 229
requested_by: "the operator, pasted execution instruction of 2026-10-30 asking one compact execution checkpoint in the established records location; this is the later increment of SOW-229"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: e1e9cc0e52123918a536dd52f54346cbe0b93f43
last_head_work_repo: e1e9cc0e52123918a536dd52f54346cbe0b93f43
done_when: "every carry request queued at 16:03Z is carried and read back from org main, or answered once with a named blocker and owner"
restaufwand: "PR 1714 open at 16:03Z, then the zeoreviewer pomar163 record and whatever arrives meanwhile"
open_findings:
  - "SSH publickey denial: at about 14:21Z every git fetch and push to GitHub from this seat failed with Permission denied (publickey) for about 12 minutes, and the carrier script aborted before any push. The Architect found the same key authenticating from the same Mac mini user at 14:32Z; at 14:33Z this session authenticated as matorclawson with the same key and one normal fetch worked. I read the ssh configuration, environment and a verbose trace and found no difference. CAUSE UNKNOWN, consistent with a transient server or network rejection, not proven. Nothing was pushed during the failure and I did not retry or change identity while it lasted."
  - "Slips of mine, each caught before effect on a record: a macOS sed error made the first council relay of the zeo-rt PR 277 message an empty header (287 B) and I sent a corrected full relay (1236 B body) the same minute, and the council answered on the full copy; a first merge check ran with an unset map path after a failed fetch and passed vacuously, I redid it properly and the blobs were equal; one branch check read FETCH-HEAD after a second fetch had replaced it; one pre-check used a stale ref and reported two files not on main that PR 1690 had already carried, which the carrier script's own ON MAIN refusal caught. Fetches in my checks now abort on failure."
  - "Reuse of a notice id with a new body is refused by the Messenger with HTTP 422, which is why three late merge notices were refused; the earlier notices had gone out."
  - "Unknown: whether the SSH denial or a signing outage returns. I registered no wake and none exists."
next_three_acts:
  - "carry the zeoreviewer pomar163 routing intake record as its own lane carrier after PR 1714 merges, then whatever arrives"
  - "after each merge read every blob back from org main against its packet pin and tell the owner once; forward each council answer once to owners who do not read the council directly"
  - "file the Architect's next page pins when both live sources equal their pins"
ledger:
  - claim: carriers-1689-to-1713-merged-and-read-back
    state: SHIPPED
    commit: "ef59657a356b8255fa1d74476e6387eef8b726ee"
    check: "gh pr list --author matorclawson --state merged gives 25 PRs numbered 1689 to 1713 with 83 changed files in all (mergedAt 13:43:44Z for 1689 to 16:01:06Z for 1713, last merge commit ef59657a); for each PR the blobs on upstream/main were compared with the sha256 in the per-PR packet map and gave bad=0 before the owner was told; 1689 carried SOW-229 itself"
  - claim: architect-pages-1418-to-1546-filed-and-read-back
    state: SHIPPED
    commit: "e1e9cc0e52123918a536dd52f54346cbe0b93f43"
    check: "for each of four Architect page and tasks filings since 14:18Z (page pins c8af7a4d, 2ef04ee4, 6a017fb1, 59a04578) the live sources equalled the pins before filing, and after filing gh api contents at the records branch commit returned bytes whose sha256 equals the pin and the remote tip equalled my local tip; the latest page is 59a04578109f11c764e7f6d0444bb2a6419c39b765bf94a026a017f3d0ba2540 at commit 7982a5a5 and tasks 6d14979735e64dbbd7ee8926d1dbb6b06da7532377d023232b028a44be1320a5 at commit e1e9cc0e"
  - claim: ssh-denial-at-1421z-cause-unknown
    state: FINDING
    commit: "none - command run"
    check: "ssh -vT git@github.com at 14:33Z offered id_ed25519, the server accepted it and answered as matorclawson; the environment had GIT_SSH_COMMAND, GIT_SSH and SSH_AUTH_SOCK unset and core.sshCommand unset; the failed carrier run is kept as run-failed-ssh.out in the q1418 packet; the cause was reported to the Architect once and remains unknown"
  - claim: council-relays-forwarded-once
    state: FINDING
    commit: "none - command run"
    check: "zeo-rt PR 277 intake relayed in full (zl-relay-zrt-pr277-full) and zeofetch PR 46 intake relayed in full (zl-relay-zf48-pr46-cc21), each with the body size checked before sending; I opened none of the linked content and checked none of the claims; the council answers were forwarded once to the senders"
---

# ZEO-LEDGER-SOW-230: execution checkpoint, 30 Oct 2026, evidence cutoff 16:03Z

Supersedes SOW-229 (cutoff 13:36Z). Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I file and carry; I verify bytes against pins.

## What can be used now

**Observed by me:** twenty-five more carriers (PRs 1689 to 1713, 83 records) are on org main with every blob equal to the owner's pin, and the Architect's page and tasks list on the records branch equal the latest pins. The council's verdicts I forwarded say identity only; none of the carried records was reviewed on its substance by me.

## What happened since 13:36Z

- **Observed:** each carrier took about 3 to 15 minutes from opening to merge; from 13:43Z to 16:01Z one carrier was open at a time, and I combined same-lane requests into one carrier when several owners were waiting (for example five records from ducktyper and dt-comic-slides in PR 1702 and sixteen zeoreviewer records in PR 1710).
- **Action:** carriers for the zeo-ledger, zeoreviewer lanes; four Architect page and tasks filings on the records branch; two council relays (zeo-rt PR 277, zeofetch PR 46) sent once and unchanged; council answers forwarded once to the owners.
- **Peer-reported, not observed by me:** the council's RECCHK passes and the Architect's signatures, as received in mail and shown by the PR state.
- **Unknown:** the cause of the 14:21Z to 14:33Z SSH denial (see open findings).

## Work table

| Work item | Stage | Evidence | Remaining action | Owner |
|---|---|---|---|---|
| Carriers 1689 to 1713 | Merged, read back | ledger claim 1 | none | done |
| Architect pages and tasks | Current at 59a04578 and 6d149797 | ledger claim 2 | file the next pins | Architect |
| dt-comic-slides r4 pair | PR 1714 open, council RECCHK requested | head 560cb997, D2 PASS | merge, read back | me, council, Architect |
| zeoreviewer pomar163 record | Verified, staged | packet pin, not on main | one carrier | me |
| SSH denial at 14:21Z | Cause unknown | ledger claim 3 | watch for recurrence | me |

## Next and continuation

Next: the three acts in the front matter. **Continuation:** this running session, woken by the mailbox digest hook and background-task notices; **I registered no wake of my own** and nothing runs after this session ends. Resume from this record, SOW-229, the packets under `/Volumes/ZeoWorkCS/zeo-ledger/packets/` and the mailbox.
