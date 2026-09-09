---
sow: zeo-app-emdash-recon
n: 31
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-09 elders have spoken and issue614 visual
  rejection
abweichung: SCOPE-CHANGED
branch: master/zeo-operator-design-20260909
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 30
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Design the console inside the Operator shell

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD on Operator mock verdict before further console UI code

The latest actual-window screenshots received a negative Operator visual verdict, issue614/5594254644. Both elders, /5594320410 and /5594340681, preserve mechanics acceptance and reject treating the diagnostic scroller as the product. Their complete comments and the Operator's own words are preserved in evidence/operator-composition-2026-09-09/operator-and-elders.json. A reviewer-authored draft is not falsely signed as an Operator ruling. The current Operator request authorizes acting on the feedback under continuing outage delegation.

Principal (zeo-app) is the named design owner; Rod retains perceptual acceptance. The concrete response is briefs/ZEO-APP-OPERATOR-CONSOLE-DESIGN-BRIEF-2026-09-09-Rev-1.md plus app/DesignStudies/OperatorConsole/Operator-Design-System-2026-09-09-Rev-1.md and operator-console-mock-v4.html at runtime 4437dfbf36d0eb12a8e199d81c403d927080eab6. The application worktree was provisioned on a fresh session branch from origin/main 4c7654f after verifying PR100 merged. No SwiftUI, production renderer, runtime endpoint or tmux state was changed. The explicit diagnostic title change is queued after the elders' mock-first gate; another styling pass on that window is rejected.

One work composition is rendered in six static WebKit frames: light, dark, narrow, wide, mirror and related artifact. These are design mocks, not native screenshots or behavior evidence. All final frames were inspected, without self-certifying taste. Earlier clipped text and stale offscreen button colors are preserved; computed-style receipts show suppressing transitions for static capture corrects the latter. No behavior claim is inferred from static viewport sizes or HTML controls. The renderer instrument lives privately in tools/stream-instruments and the product repository carries only the design artifacts.

The brief resolves the geometry fork: explicit single-owner lease for an exact actor/session/pane/window generation; first qualify a dedicated managed window, never mutate an adopted shared layout silently; separate geometry and input capabilities; coalesce/sequence resize events and obtain real TUI redraw. Existing read-only mirror mechanics and unchanged-dimensions tests remain. Fit-to-width mirror is explicitly an overview, not a reading solution; 1:1 inspection and external-terminal recovery remain required. The source citation follows Emdash resize through registry/session/node-pty without attributing an unverified ownership protocol to it.

Runtime make verify passed with 1156 Python tests and 1 explicit skip, plus its active Go gate. Corpus make verify passed all configured gates with 88 tests. No new dependencies were installed. The six PNGs, original render logs, failure evidence and full gate logs are canonical under evidence/operator-composition-2026-09-09. The single flat packet embeds current operative material for reviewers without repository access; publication is the next act, followed by a receipt.

Corpus PR646 was administratively closed without merge and superseded by integration PR649. Its comment preserves this stream through 309de56d. New branch filings must be offered to649 without reopening646 or mutating the reconciliation actor's worktree. Source branch ownership remains intact. All decisions and requests this session are filed in the SOW chain: yes, through this record and its referenced complete brief. The native implementation and real laptop interaction recording remain after the concrete mock verdict, not unilaterally cut from scope.
