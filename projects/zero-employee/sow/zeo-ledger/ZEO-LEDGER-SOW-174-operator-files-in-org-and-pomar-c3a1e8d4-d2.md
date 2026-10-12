---
sow: zeo-ledger
n: 174
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the Architect, msg-architect-20261012T114708Z-edf326, msg-architect-20261012T114729Z-cc693e and msg-architect-20261012T115112Z-b5c418, carrying the operator's rule of about 11:48 UTC: if it is not in the org and with a url, it does not exist; and Pomar, ans_526b3812b1df7728: rerun D2 and the candidate on c3a1e8d4"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4a626ba6
last_head_work_repo: 4a626ba6
open_findings:
  - "FILED byte-identical at 4a626ba6, pushed and read back: the Rasa newsletter issue 1, all 11 files of its folder, SHA256SUMS ca2d9bef verified at the source and in the tree, issue digest sha256:8ca32452 in GATE.md and pipeline-summary.json, at projects/zeonewsroom/newsletter/2026-10-12-rasa-community-issue-1/"
  - "FILED byte-identical at 4a626ba6: zeoconnect's HubSpot go-live operator steps v1, sha256 a8f12100, at projects/zeoconnect/operator/GUIDE-hubspot-go-live-operator-steps-v1-2026-10-12.md; it carries the Broker host's address and Rasa's portal id, no key or token"
  - "FILED byte-identical at 4a626ba6: zeo-rt's role-account scripts as create-service-users-v3c.sh, sha256 9f34bf73, and undo-service-users-v3c.sh, sha256 1d3e9022, at projects/zero-employee/handover/scripts/, so guide v2 fetches them from the org"
  - "D2 PASS: Pomar c3a1e8d4 against main 7daa7a61, 44 files all added, lane-only; over ef20cff7 only SHA256SUMS, which verifies against the committed bytes, and EXTERNAL-ARTIFACTS.json, which binds the unsigned binary f1b9d7d8 outside the org"
  - "CANDIDATE clean: main 7daa7a61 plus Pomar d3d55cb5 plus c3a1e8d4, final tree 60c524fe; 10 added SOW and ruling files pass the per-file schema, corpus, brief-check and doctrine-check pass"
next_three_acts:
  - "Architect: approve Pomar c3a1e8d4 and zeo-rt 0211e05d, and review r17"
  - "ZEO-LEDGER: rebuild the single records super PR from main with d3d55cb5, c3a1e8d4 and zeo-rt f4a2a958 in place of a574b974, plus the other approved inputs"
  - "Architect: guide v2 fetching the v3c scripts from the org at 4a626ba6"
ledger:
  - claim: operator-files-filed-byte-identical
    state: FINDING
    commit: 4a626ba6
    check: "shasum -a 256 -c SHA256SUMS in the filed newsletter folder passes for all 10 entries; git show 4a626ba6 of SHA256SUMS hashes to ca2d9bef and of email-draft.json to cb062a27; the guide and both scripts hash to a8f12100, 9f34bf73 and 1d3e9022, equal to their sources; api-push-records-v17 printed PUSH VERIFIED with the ref read back at 4a626ba6"
  - claim: pomar-c3a1e8d4-d2-and-candidate
    state: FINDING
    commit: 4a626ba6
    check: "d2-check-v15 pomar c3a1e8d4 7daa7a61 exits 0 with result PASS, 44 added, no deletions, none outside the lane; build-candidate-v4 with d3d55cb5 and c3a1e8d4 exits 0, final tree 60c524fe, 10 passed 0 failed, exit 0 with 0 error lines; each SHA256SUMS line at c3a1e8d4 equals the sha256 of its committed file"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's approvals of Pomar c3a1e8d4 and zeo-rt 0211e05d · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-174: operator files in the org, and Pomar c3a1e8d4 through D2

## What was filed, and why

The operator said, at about 11:48 UTC: "this should not be in a tmp, it must be in the org and with a url, if it is not
in the org and with a url, it does not exist." The Architect asked for three things to be filed on this branch, with
blob URLs pinned to the commit. All three are in commit `4a626ba65440bf7563ca909ec8257064a5376b98`.

1. **The Rasa newsletter issue 1.** Every file of
   `/Volumes/ZeoWork/tmp/zeonewsroom-newsletter/2026-10-12-rasa-community-issue-1` is now at
   `projects/zeonewsroom/newsletter/2026-10-12-rasa-community-issue-1/`, 11 files.
   - The folder also held `create-draft-request.DRY-RUN.json`. The Architect's list didn't name it, but SHA256SUMS does,
     so it is filed too.
   - The Architect's later note (SHA256SUMS `ca2d9bef`, email-draft.json `cb062a27`) describes the folder exactly as
     filed. Both hashes were read back from the commit.
   - The issue digest the operator accepts is `sha256:8ca32452bd1d1876f14df48a25ca5c3fdec8baaf45ebe1830c224d3d7025dd27`.
2. **zeoconnect's HubSpot go-live operator steps**, from the Architect's scratchpad `opsteps-clean.txt`, filed as
   `projects/zeoconnect/operator/GUIDE-hubspot-go-live-operator-steps-v1-2026-10-12.md`. It is a `.md` name over the
   text's bytes, unchanged.
3. **zeo-rt's role-account scripts** from `setup-section-v3a/`, filed as
   `projects/zero-employee/handover/scripts/create-service-users-v3c.sh` and `undo-service-users-v3c.sh`. They match
   the hashes the Architect gave.

I read every file before filing it. None holds a key or a token.

## Pomar's corrected input

Pomar's head `c3a1e8d4078a5189c431bfc3fb1e6d8d8a5e384c` replaces `ef20cff7`, whose D2 had refused. It changes only
two files.
- SHA256SUMS now names the three files that are present. I checked each line against the committed bytes, and all
  three pass.
- EXTERNAL-ARTIFACTS.json binds the unsigned binary outside the org, with hash `f1b9d7d8`. That is the same hash as
  the copy staged for signing in `/Users/Shared/zeo-signing-20261012/`.

D2 passes, and the candidate with `d3d55cb5` builds clean, at tree `60c524fe`. The rebuild of the single records super
PR is held until the Architect approves `c3a1e8d4` and zeo-rt's `0211e05d`.
