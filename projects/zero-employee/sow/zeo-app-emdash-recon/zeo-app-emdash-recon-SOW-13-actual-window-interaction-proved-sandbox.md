---
sow: zeo-app-emdash-recon
n: 13
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuation and Rev 7 elders corrections
branch: master/zeo-console-elders-20260908
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 12
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Actual window interaction proved; sandbox hypothesis falsified

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

The signed Operator bundle has no sandbox entitlement. Its actual window was present behind a locked macOS session. The prior AX probe silently discarded errors and recursed through an application/window reference cycle. Explicit diagnostics record locked state, compositor window, permission state and AX return codes; cycle-aware traversal includes AXWindows. After the Operator unlocked the desktop, the signed bundle exposed both actual rows and successfully read the runtime. This closes the sandbox hypothesis with source and operation; it does not infer that every transient AX error has the same cause.

A second concrete gap was assistive text: SwiftTerm's macOS terminal did not expose an AXTextArea value. SnapshotTerminalView now reads the actual rendered cell buffer as a read-only Accessibility value, with its setter refused. Renderer behavior tests verify replacement clears old text. This is product accessibility support, not a separate snapshot echo used to bless the harness.

The actual signed-window v6 run at 2026-09-08T18:35:19Z proves distinct PANEONE/PANETWO markers after exact-row selection; displayed counter advanced 1 to 3, paused at 3 while source advanced to 10, resumed at 12; runtime restart showed a unique AFTERRESTART marker and new timestamp for the same admission; closing the last Window scene ended the viewer, then normal relaunch reconnected to the same runtime/admission. Withdrawal while paused cleared the frame without hiding the healthy row. Both source PIDs and 240-by-60 pane sizes were unchanged. Evidence, failure diagnostics and manifests are durable in projects/zero-employee/evidence/console-window-2026-09-08.

The window harness now scopes row presence, reads rendered pane markers/counters, checks freshness rather than a generic Observed label, and preflights locked/AX/screenshot authorization. A two-minute test-owned caffeinate assertion prevents display-idle sleep only during the unlocked fixture run; lock preferences are unchanged. Screen Recording remains OS-denied to the tool session, identified by macOS as /usr/libexec/sshd-keygen-wrapper; explicit Operator authorization/authentication was requested and remains pending. A later build outlasted the unlock interval and the desktop relocked, which the instrument now refuses explicitly. No screenshot or laptop/readability acceptance is invented.

The earlier corner producer emitted a newline at the last row, scrolling away both top markers. Direct captured bytes falsified the fixture before screenshot testing. Its v9 successor suppresses that newline; a separate real tmux capture confirms all four markers at 240 by 60. This does not supersede the accepted renderer corner proof or substitute for actual-window readability.

Runtime publication now returns its exact ID both as the Admission value and in PublicationUncertainError after post-link directory-sync failure; fault injection proves final bytes can be loaded and the ID withdrawn while preserving a healthy record. A dropped-ID mutation fails. Parallel gates exposed cold-launch timing in the previous test fixtures: the descendant fixture now uses a signed system shell through the same production capture runner; metadata fixtures finish cold setup before measuring existing production deadlines. An unbounded WaitDelay mutation fails and the complete Go race gate passes with the final fixtures. Final full recertification and review publication follow; no unsupported green is inferred from failed logs.
