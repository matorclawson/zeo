---
sow: zeo-app-emdash-recon
n: 18
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: DECISION-RECORD
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator question about the existing four split tmux panes
branch: master/zeo-console-elders-20260908
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 17
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Pane based Focus Pair and Four layout recommendation

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** FINDING

Operator correction: the real working setup has four panes split inside a tmux window. The synthetic large terminal screenshot establishes corner reachability and is not a design for that working setup. This is a product recommendation for discussion, not a claim that multi-console presentation is already implemented or accepted.

Ground inspected at runtime 785a305293800ee7cfa542b50e8708fe10dd7971: internal/consoleview/view.go:49 records an individual Pane; lines 216 and 262 target it for metadata and capture-pane. An admission therefore binds one pane regardless of the surrounding tmux window layout. app/ZEOPlayground/OperatorConsole.swift:177–178 has one selected admission and one snapshot; line 289 keys the sole observation task to that selection. The current app cannot display four live consoles simultaneously. Existing strict fixtures use separate tmux windows and do not establish the four-splits-in-one-window case.

Recommendation: one explicit console mapping per seat/actor pane, with presentation choices Focus, Pair and Four over the same mappings. Four is a stable 2-by-2 arrangement suitable for the Operator's development project; Focus enlarges the selected console, with one action returning to the exact saved grid. Pair supports following two collaborating seats. Assign seats explicitly to slots, preserve slot order and layout per project, and expose one clearly focused console. Tabs or a compact seat strip provide quick selection in Focus; they should not be the only way to observe four ongoing seats. Do not infer role or authority from upper-left or lower-right position.

The large screenshot sidebar should become narrow and collapsible so consoles receive the available space. A project selector and small layout control are sufficient. Keep text at readable size and use scrolling; do not scale four source panes into illegible thumbnails. A layout change must not change tmux's layout or source dimensions. Focusing an existing narrow pane gives it more viewing space but does not reflow its running TUI; resizing execution is a separate future runtime contract. The present increment remains read-only. When input is commissioned, keyboard routing must bind to the visibly focused actor; layout alone does not release input.

Acceptance for the next layout implementation must use one private tmux window split into four panes, each with a distinct marker and advancing counter, with explicit seat mappings. Verify all four tiles independently show the right pane, Focus and return preserve the slot mapping, a withdrawn/dead pane clears only its own tile, and source identities/dimensions survive layout changes and app reopen. Cover fewer than four mappings, an empty slot and an unavailable pane without duplicating or silently substituting another actor. Window/frame placement is UI state, not seat identity. Four simultaneous observation loops also require measured bounded load rather than extrapolating the single-selected-console result.

The immediate product direction is a saved four-seat view with quick Focus, with Pair as the same composable layout model. A console tile can later be accompanied by the relevant diff or SOW without changing seat/session identity. This supports the ephemeral software direction through a stable shell and dependable interactions. Rod's current four-pane workflow should be represented directly in the next acceptance fixture.
