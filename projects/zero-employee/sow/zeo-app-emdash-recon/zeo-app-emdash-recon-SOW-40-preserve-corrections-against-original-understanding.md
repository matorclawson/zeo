---
sow: zeo-app-emdash-recon
n: 40
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: An Operator can record a correction against exact source and understanding
  without commissioning the rejected action
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuing Judge Dredd end-to-end commission
branch: master/zeo-unified-operator-20260909
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 39
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Correct understanding without rewriting its source

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN / execution continues

Elder feedback requires confirm/correct, while OperatorUnderstanding currently offers only confirmation or refusal. Reading internal/meetings/store.go Decide establishes that one immutable decision is indexed per action. Confirmed actions alone may commission work; older interpretation bytes remain in snapshots. Merely relabelling refusal as correction would lose the Operator's actual instructions.

Principal's bounded contract decision under the continuing outage delegation: extend the existing authenticated meeting.decide operation with CORRECTION_REQUESTED and a nonempty bounded correction string. Store that string as an Operator-authored instruction in the ActionDecision beside the exact meeting, interpretation and action identity. The existing gateway also binds the original transcript SHA256. Do not rewrite transcript bytes, claim the correction was spoken in the meeting, manufacture a model interpretation, or confirm the rejected candidate. Reuse the existing durable idempotency, current Operator binding and by-action conflict rules. A correction against an already confirmed or refused action conflicts. Empty/oversized corrections refuse; text on ordinary confirmation/refusal refuses.

The app provides an explicit correction editor beside the proposed understanding, saves only on a deliberate action, and shows the recorded instruction after refresh/reopen. The source stays visible. The current candidate remains uncommissioned. A revised understanding must arrive as a new runtime interpretation/action and receive its own explicit confirmation before work release. The UI must say it is waiting for that revision; requesting a correction is not a claim the runtime already completed one. This introduces no new actor, scope, publication or submission authority.

Qualification must cover the real socket gateway, exact source mismatch, current binding, repeat identity, conflicting replay, durable snapshot/restart, refusal of release/document proposal for the corrected candidate, and preservation of original source. Both example organizations must keep corrected work off Today without inventing a completed artifact. Protocol schemas and native state tests must agree with the wire contract. Engineering and graphical acceptance remain separate; the desktop is still locked and actual native walkthrough evidence remains pending.
