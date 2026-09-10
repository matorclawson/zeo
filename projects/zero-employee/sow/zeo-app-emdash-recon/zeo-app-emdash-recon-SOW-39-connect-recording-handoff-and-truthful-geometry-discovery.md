---
sow: zeo-app-emdash-recon
n: 39
schema_rev: 17
project: zero-employee
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Production recording import reaches verified runtime intake and unusable
  geometry is not offered
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuing Judge Dredd end-to-end commission
branch: master/zeo-unified-operator-20260909
issue_first: true
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-app-emdash-recon-20260907
supersedes: 38
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/master-zeo-console-20260907
---

# Recording handoff and geometry discovery

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** PROGRESS / execution continues

Runtime commit bf7089b joins finalized capture to Operator intake through OperatorCapturedSource. It rechecks the exact transcript and record digests consumed, preserves source UUID and start time, and clears both prior destination and reuse consent. Five capture handoff assertions and the native signed build passed in shell gate v11. Both Rod and David example scenarios now prove unconfirmed intake, confirmation to Today, artifact resolution to History, reopening and durable refusal as one state sequence. They remain explicitly example data, not actual business effects.

A real production MeetingCapture.transcribeRecording qualification with synthetic Daniel speech failed before creating a meeting. Direct bytes at MeetingCapture.swift:396 call speechPermission unconditionally; that function uses SFSpeechRecognizer, while LocalRecordingTranscriber selects SpeechAnalyzer on macOS26. The standalone on-device transcription test already passed against the same synthetic file. Apple documentation https://developer.apple.com/documentation/speech/asking-permission-to-use-speech-recognition explicitly limits this authorization process to SFSpeechRecognizer; SpeechAnalyzer is on-device. Hypothesis: the legacy permission prerequisite blocks an otherwise supported local engine. Falsifier: after selecting permission by the actual engine, the full production controller still cannot finalize the same synthetic audio. Blind spot: no personal microphone recording or graphical permission interaction has been exercised.

Bounded implementation decision: use the legacy recognition permission only for the legacy engine. Keep microphone access before recording, optional system-audio permission, participant notice, explicit file choice, verified local storage, and separate organization/reuse confirmation. Do not retry or reset TCC authorization, and do not claim a synthesized fixture is a real meeting.

A failed cross-runtime geometry grant retains its immutable candidate file. Ownership checks already refuse its claim, but the previous Catalog read only that file and admission. Fit window could consequently be offered for a grant never installed in tmux. Catalog now checks exact source identity, exclusive topology and current grant marker under the service deadline; Claim independently rechecks at acquisition. Real tmux tests passed for valid discovery, refused duplicate absence and removal after a split, alongside existing ownership and source redraw coverage.

Direct shutdown is committed at 2584b60 and its full runtime gate passed. End-to-end source correction remains open: refusing an interpretation does not establish an edited understanding. Native screenshots, keyboard/pointer walkthrough, laptop recording and visual acceptance remain pending the desktop unlock. Offscreen hosted compositions remain partial diagnostic evidence and are not window screenshots. Continue implementation and the single flat reviewer packet; no award, taste or 24/7 organizational completion is claimed.
