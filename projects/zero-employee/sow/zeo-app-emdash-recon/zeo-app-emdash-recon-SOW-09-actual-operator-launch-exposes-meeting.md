---
sow: zeo-app-emdash-recon
n: 9
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator elders corrective scope 2026-09-08
branch: master/zeo-console-elders-20260908
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 8
---

# Actual Operator launch exposes unrelated meeting-storage dependency

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

The actual Operator app launched but exposed no window. A subsequent LaunchServices activation reported -600. Do not attribute that merely to SSH/Background context: explicit open -a succeeded. A one-second native sample of the test-owned app PID 52873 found the main thread continuously inside SwiftUI StateObject initialization -> MeetingCapture.init -> MeetingStore.migrateLegacySessions -> meetingsRoot -> FileManager.setAttributes -> chmod. This is direct startup-dependency evidence, not a renderer failure or proof of a LaunchServices permission defect.

Decision within the released read-only experiment: the already-separate ZEOOperator bundle gets a conditional console-only App entry point, with no eager MeetingCapture or Documents setup. The ordinary app entry point and meeting behavior stay intact. The experimental bundle was commissioned for console feasibility, not acceptance of the meeting product. This removes an unrelated prerequisite to its first useful window; it does not release consumer terminal capability or replace the main app's meeting program.

Falsifier: with the console-only entry point, the actual launched app still never exposes its Operator window. Re-run controlled real-window selection, scrolling, pause, switch, reopen and withdrawal checks. Preserve initial failures and the native sample in evidence; do not retroactively count the prior smoke client as full-window proof. The tools' Background audit session remains an environment observation, not the diagnosed cause.
