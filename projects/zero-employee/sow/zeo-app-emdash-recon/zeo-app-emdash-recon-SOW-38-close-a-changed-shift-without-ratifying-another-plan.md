---
sow: zeo-app-emdash-recon
n: 38
schema_rev: 17
project: zero-employee
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: A completed or changed day closes directly with exact identity and no new
  effect authority
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuing Judge Dredd end-to-end commission
branch: master/zeo-unified-operator-20260909
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 37
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Direct shift closure and honest visual evidence

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** PROGRESS / execution continues

PR104 is open and ready for engineering review at 1650ad8f8098708ed572cb3a74fe07d59796635d. Its body explicitly retains the native graphical acceptance gap. The latest real native client refresh reports one resolved decision, zero visible Today decisions and one PR103 history entry. Connection messages are clear after successful reconnect. The runtime's original plan remains STALE after that effect, which led to the next concrete workflow defect.

Direct bytes: internal/operator/operations.go plan.shutdown requires planMatches and RATIFIED; planMatches rejects STALE. app/Operator/OperatorStore.swift closeShift and OperatorShell.swift both impose the same RATIFIED prerequisite. Consequently completing or changing work prevents the human from finishing the day until they propose and ratify another plan. The original implementation is c86fde3. No actor/effect authority depends on shift closure: the response explicitly grants no new effect authority, and store.go stale preserves CLOSED plans when later work changes.

Principal's bounded ruling under the Operator's continuing Judge Dredd delegation: ending the current shift may close a PROPOSED, RATIFIED or STALE plan using the exact currently stored plan ID, revision and input digest. This action only closes human-attention presentation; it does not ratify a plan, resolve decisions, approve work, expand enrollment scope, authorize an effect or terminate an actor. Full current device/scope/capability checks remain. Unknown plan IDs, revisions and digest references refuse. Ordinary ratification/correction/presentation retain the stricter freshness gate. Tests must prove stale and proposed closure without new decisions/effects and continued closure after later work changes. The native end-of-day action should require one deliberate gesture and show the truthful closed-shift statement, without inventing a tomorrow09:00 guarantee.

The private offscreen render exposed a Day/Week label wrapping defect; the native picker now hides its redundant visible label while retaining its accessible name. Asking for this week restores the current week. The source changes are still being qualified. NSHostingView cached rendering omits the material sidebar; these partial compositions are not native window screenshots or accepted visual evidence. Renderer v2 failed to compile because the accessibility environment key is read-only. An incorrectly sequenced command then ran the stale v1 binary; hosted-today-light-v2.png is explicitly INVALID as v2 proof. Build instrument v2 now uses unique output names and refuses existing binaries. v3 compiled and rendered the corrected central view, but still omits the sidebar. All originals remain in the failure record; no such image will be represented as a successful desktop capture.

Continue the direct-shutdown correction, source/decision review and the flat review packet. Actual desktop keyboard/pointer/capture/calendar qualification and original window screenshots remain pending the already requested unlock. No visual, audio, 24/7 organizational or award acceptance is claimed.
