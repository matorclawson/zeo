---
sow: zeo-ledger
n: 180
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 179
requested_by: "the Architect, msg-architect-20261012T123007Z-f00255: file undo v3d and mark v3c superseded; zeocouncil, ans_42f460260a9937e0 and ans_d3b9d75c28055163: APPROVE of records/zeo-ledger at 56ff6db8 and of zeomerger PR 2 at 714c976c, with LOWs; zeoarchitect, msg-zeoarchitect-zeoarchitect-records-branch-sow01: carry records/zeoarchitect"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7a79c107
last_head_work_repo: 7a79c107
open_findings:
  - "FILED byte-identical at 7a79c107: undo-service-users-v3d.sh, sha256 0aa68c2a. undo-service-users-v3c.sh is SUPERSEDED-BY v3d: v3c's guard named launchd labels that exist nowhere, so it was unguarded once activated (SOW-177); v3d checks the four real Part 2 labels, refuses while any role-UID process runs, and rechecks after the typed confirmation"
  - "CORRECTION to SOW-177, the council's LOW 1: its ledger claims role-account-uid-range and r18-corrected cite commit 9cffda64, but r18 hashes to beb660d5 only from 56ff6db8, the commit that carries SOW-177 itself; read both claims as commit 56ff6db8. SOW-177's bytes are left as filed"
  - "APPROVED by zeocouncil: records/zeo-ledger at 56ff6db8, 0 blockers; the later commits since then await its delta review"
  - "TOOL: d2-check-v16 adds to the zeo-ledger lane projects/zero-employee/handover/, projects/zeonewsroom/newsletter/ and projects/zeoconnect/operator/, where I file other seats' operator documents at the Architect's request, and adds a zeoarchitect lane; zeo-ledger 56ff6db8 passes D2 v16, 77 files all added, and zeoarchitect 94b4c08c passes, 1 file"
  - "ADDRESSED at zeomerger 62a5a98c, PR 2: the council's LOWs 1 to 4, and both INFO points on KeyError and -h; LOW 5 not done, because exit 8 is reachable only after a strict-custody key read that needs a root-owned parent, which an unprivileged test can't build"
  - "HELD on the Architect: zeoconnect's Broker go-live files, until its revised broker_golive.sh arrives"
next_three_acts:
  - "zeocouncil: delta reviews of zeomerger PR 2 at 62a5a98c and records/zeo-ledger since 56ff6db8; verdicts on zeonewsroom ef333b24, zeo-rt eafe1d1f and zeoarchitect 94b4c08c"
  - "ZEO-LEDGER: one rebuild of the single records super PR with every approved head, superseding 868"
  - "ZEO-LEDGER: file the Broker go-live files once the revised script's sha arrives"
ledger:
  - claim: d2-v16-lanes
    state: FINDING
    commit: 7a79c107
    check: "d2-check-v16.sh zeo-ledger 56ff6db8 7daa7a61 exits 0, result PASS, 77 added, lane outside none, credentials none; d2-check-v16.sh zeoarchitect 94b4c08c 7daa7a61 exits 0, result PASS, 1 added"
  - claim: zeomerger-pr2-review-points
    state: FINDING
    commit: zeomerger@62a5a98c
    check: "make verify in the zeomerger-agentic worktree at 62a5a98c: gofmt and vet clean, go test -race ok in all six packages, including TestCatalogueMatchesDispatch and TestPlanIsNeverLive"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on zeocouncil's delta reviews and verdicts, and on zeoconnect's revised script · **Lifecycle:** SELF-CORRECTION

# ZEO-LEDGER SOW-180: undo v3d, D2 v16, and the council's points on PR 2

## The undo script

zeo-rt's v3d is filed unchanged. **v3c is superseded.** Its guard named services that don't exist, so after activation
it would have deleted live service accounts. v3d checks the four real service names, refuses while any process runs as
either account, and checks again after the operator types the confirmation.

## A correction to SOW-177

The council noticed that SOW-177 cites commit `9cffda64` for its two ledger claims. r18 only has its corrected hash,
`beb660d5`, from `56ff6db8`, the commit that carries SOW-177 itself. Read both claims as `56ff6db8`. I left SOW-177 as
filed and record the correction here.

## D2 v16

Since the operator's rule that anything not in the org with a URL doesn't exist, I file other seats' operator documents
under `projects/zero-employee/handover/`, `projects/zeonewsroom/newsletter/` and `projects/zeoconnect/operator/`. D2's
zeo-ledger lane didn't cover them, so my own head would have failed D2. v16 adds them, and a lane for the new
zeoarchitect development seat. Both heads pass.

## zeomerger PR 2

The council approved it with five LOWs. I fixed four:
- AGENTS.md now has the agent's own rules: no merges by hand or around the merger, no handling the key, plan before
  run, and no editing the config, journal or register.
- AGENTS.md lists exits 0 and 1.
- A test runs every catalogue command through the dispatcher.
- A test shows that `plan` with a live config still reports `live=false`.

The fifth, a CLI test of exit 8, isn't possible without a root-owned directory, and its path is covered one level down.
I also made a key that fails to sign count as a key failure, and made `-h` exit 0. The new head is `62a5a98c`.
