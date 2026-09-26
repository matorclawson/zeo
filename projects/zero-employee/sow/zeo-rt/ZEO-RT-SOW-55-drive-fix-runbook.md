---
sow: zeo-rt
rev: bc
n: 55
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
supersedes: bb
requested_by: "ruling r5 §5 (the drives that ignore ownership) and ruling r6 §5 (the fix runs tomorrow under r5 §5, root steps as rodadmin, the owner fix planned from the start, the file count first); SOW-53's plan for 2026-09-27 22:00 London"
status: RULING-REQUESTED
done_when: "the elders have read D-0..D-8; tomorrow each runs as rodadmin in order, each readback OK, ending with r5 items 9, 13, 14 passing and Woodpecker 204 locally and through the Funnel"
restaufwand: "the elders' read today; tomorrow ≈1 h of the operator pasting D-0..D-8 while ZEO-RT (on the MacBook) reads each output on #729"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: bc25c39b
last_head_work_repo: f1cb9bdd
issue_first: true
next_three_acts:
  - "elders: read D-0..D-8 today"
  - "operator: arrange DuckTyper's pause for tomorrow 22:00 London (its CI worker and the Woodpecker server stop)"
  - "tomorrow: D-0..D-8 in order, each posted for the operator as it comes"
ledger:
  - claim: drive-fix-probe
    state: FINDING
    commit: zero-employee@f1cb9bdd
    check: "probe-drive-fix-20260926.txt: 3 colima VMs on images stored on AIPEMedia1 (wp-control and wp-linux-canary on ZeoCI20260914, wp-linux-org on ZeoOrg20260920); ducktyper worker on ZeoCI, org worker on ZeoOrg; Woodpecker 3.18.1 healthz 204 via 127.0.0.1:48000 (lima ssh mux) and via the Funnel"
---

# ZEO-RT-SOW-55: the drive fix, as nine steps for the operator (r5 §5, r6 §5)

## 0. What the probe found (read-only, 2026-09-26 09:35Z; `probe-drive-fix-20260926.txt`)

**The CI virtual machines live on disk images stored on `AIPEMedia1`, so the fix has to stop them:**

| Image (on `AIPEMedia1`) | Owners | Holds | Used by |
|---|---|---|---|
| `ZeoCI20260914` | enabled | colima **`wp-control` (the Woodpecker server, behind the Funnel)** and `wp-linux-canary` | **DuckTyper's CI worker** |
| `ZeoOrg20260920` | **ignored** | colima `wp-linux-org` | the org CI worker |
| `ZeoNativeCI20260915` | enabled | `tart-home` (idle) | nothing |

**Everything else:**
- Colima `zeoci` lives in `~/.colima`, on the internal disk, and is untouched.
- Woodpecker 3.18.1 answers `/healthz` `204` locally (port 48000, forwarded by Lima's own SSH connection) and through the Funnel.
- deploy-watch freezes with the `FREEZE` file in its state root (R-31b), which is absent today.

**So the fix stops all of CI, and DuckTyper's CI too.** DuckTyper's pause is the operator's to arrange (R-9).

## 1. The steps

Every step is run by the operator in `ssh rodadmin@mac-mini`. Root runs with the system PATH only, and the step refuses to run from `rodbot`. Homebrew's `colima` runs only as `rodbot`, never as root. Each step ends in `STEP D-n OK`.

| Step | What | Undo |
|---|---|---|
| **D-0** | read-only: every user's open files on `AIPEMedia1` and the images, and it stops if anyone but `rodbot` appears (r5 §5.2); the VMs; the jobs; the file count; a sample of stored owners | — |
| **D-1** | asks the operator to confirm DuckTyper agreed; refuses while any Claude seat still runs as `rodbot`; freezes deploy-watch; stops supervise, then the servers and controller, then both workers; stops the 3 VMs | D-7 |
| **D-2** | detaches the 3 images, each only if nothing has a file open on it | D-5 |
| **D-3** | `diskutil enableOwnership /Volumes/AIPEMedia1`, only if nothing has a file open on it; samples the owners it now shows | `diskutil disableOwnership` |
| **D-4** | **the owner fix, planned:** `caffeinate -i chown -R -h rodbot:staff` on about 9.4 million files, with start and end times; reads back that nothing is left that isn't `rodbot:staff` | none; safe to run twice |
| **D-5** | re-attaches the 3 images (as `rodbot`); turns ownership on for `ZeoOrg20260920` and gives its files to `rodbot:staff` | — |
| **D-6** | closes the top folder of every external volume (`AIPEMedia1`, the 3 images, `ZeoWork`) as `rodbot:staff 750` | `chmod 755` |
| **D-7** | starts the 3 VMs, then the workers, servers, controller and supervise; lifts `FREEZE` (archived); requires Woodpecker `204` both locally and through the Funnel | — |
| **D-8** | r5 items 9 and 13: `zeo-gateway` and `zeo-runtime` can't list any external volume. Item 14: `rodbot` writes and removes a test file in every repository under `/Volumes/AIPEMedia1/code` (106 today) | — |

**Tested before posting:**
- every script parses (`bash -n`);
- D-5's "already attached" match works against today's `hdiutil info`;
- D-8 finds 106 repositories.

**Not run on the host:** anything that changes state.
