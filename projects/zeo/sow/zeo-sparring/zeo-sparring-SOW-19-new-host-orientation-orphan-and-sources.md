---
sow: zeo-sparring
project: zeo
rev: 1
n: 19
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: 18
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: main
last_host: matormini-01
last_head_sow_repo: 1d29516
last_head_work_repo: 84e226c
ledger:
  - claim: seat-oriented-on-matormini-01-and-zeo-synced
    state: SHIPPED
    commit: profrodai/zeo@84e226c
    check: "Boot verified at SP-ZEO-81/82, never assumed: host matormini-01, user rodbot, worktrees under /Users/rodbot/code/. org clone contained this seat's last push (e542c41 ancestor-checked). zeo clone was STALE at da05049; remote verified, fetch + pull --ff-only fast-forwarded da05049..84e226c - 23 files, the W02 recut through W05, renames intact. Ancestry green: the complete harness block, 30 atoms, on this host."
  - claim: orphan-sow-did-not-cross-rescue-is-old-host-side
    state: FINDING
    commit: self
    check: "/bin/ls of org/projects/zeo/sow/build/ on this host: No such file or directory. The BUILD seat's ZEO-BUILD-SOW-1 (RULING-REQUESTED, ESCALATION) was UNTRACKED and a clone takes only origin - it now exists ONLY on the old host. Rescue routing: the BUILD seat names its filename-vs-frontmatter fix, their Master lands and pushes FROM THE OLD HOST. The zeo-side answer to their escalated axis question is durable in this chain. Host quirk logged: ls is icon-flag aliased here; /bin/ls in blocks."
  - claim: brand-zeo-dossiers-did-not-cross-count-zero-measured
    state: FINDING
    commit: self
    check: "MEASURED at SP-ZEO-83, by failure: BRANDZEO=$(/bin/ls brand | grep -c ZEO-prefix) returned COUNT 0, and grep -c exits 1 on zero matches, which broke the && chain - the exit code WAS the answer. brand on this host is a clean clone containing NO ZEO files: the 17 course-source dossiers (M01-M16 masters + course index + theory research) exist ONLY on the old host, uncommitted. PRE-MIGRATION-CRITICAL for the operator or brand seat: commit and push them from the old machine before it sleeps, or the landed course's bibliography is one power-off from gone. Relay lesson (third of the night): grep -c in an && chain is a landmine at count zero; measure and write in separate acts."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-19 - oriented on the new host; two rescues owed to the old one

Boot proven, zeo synced whole to 84e226c. NOT crossed and old-host-only:
the BUILD seat's orphan SOW, and brand's 17 ZEO source dossiers (count 0
here, measured). Both rescues are old-host acts belonging to their owners;
this filing is the durable flag. Next id: SP-ZEO-85. Channel audit: yes.

- Sparring (zeo lane) - 2026-08-07
