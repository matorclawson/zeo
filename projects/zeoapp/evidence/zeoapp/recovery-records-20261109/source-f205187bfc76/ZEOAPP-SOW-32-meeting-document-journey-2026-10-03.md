---
sow: zeoapp
n: 32
rev: b
supersedes: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-10-03
updated: 2026-10-03
requested_by: "operator directive 2026-10-03; elders' continuation ruling on org issue 765, comment 5969689846; ZEOAPP-SOW-30 x3"
status: HELD
lifecycle: HANDOVER
issue_first: true
restaufwand: 2
done_when: "NO_LAUNCH=1 make verify-gui on the selected review head -> exit 0 with active interactions and faithful screens; Rod assesses the complete journey on the matching artifact"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeoapp-recovery-20261003/workspaces/zeoapp
branch: records/zeoapp-recovery-20261003
last_host: matormini
last_head_sow_repo: 4c8caba13b81ac353dfdb6f822aaeb8d2c4b42a8
last_head_work_repo: c7e6b826ec964f6c1b4cc55c1e386fcfe53b4d8f
standdown_cause: GATE-CLOSED
standdown_ground: "the native gate is separate from the agreed active-window GUI session and Rod's usability assessment; neither has been completed on this head"
next_three_acts:
  - "Rod agrees an active-window ENG-UK-0006 session as zeobuild for c7e6b826 and its matching artifact"
  - "in that session: cd ~/zeoapp/meeting-document-c7e6b82-20261003/src && git rev-parse HEAD && DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer NO_LAUNCH=1 make verify-gui; require qualifying interaction and screens"
  - "Rod assesses notes -> passage -> instruction -> one durable request -> existing sent to-do -> original reading position; fix failures forward and file the next add-only record"
open_questions:
  - id: zeoapp#32#gui-session
    q: "Rod: an agreed active-window qualification session for the selected head and uncoached usability assessment on its matching artifact"
    status: OPEN
  - id: zeoapp#32#records-publisher
    q: "the preserved independent records checkout omits unrelated secrets; the restored publishing gate refuses its deliberate hidden index flags, so a conforming records publisher is still needed"
    status: OPEN
ledger:
  - claim: meeting-document-native-qualification
    state: FINDING
    commit: rodriveracom/zeoapp@c7e6b826ec964f6c1b4cc55c1e386fcfe53b4d8f
    check: "NO_LAUNCH=1 make verify -> exit 0 in 416 seconds; stable notes identity and authored body survive relaunch/revision, per-passage drafts remain isolated, protected recording notes require fresh authorized source access; retained log SHA256 b767af5ab119e106436cf9f73e6444a2db70471de9779a823091e530ea51378c"
    gate: "NO_LAUNCH=1 make verify on ENG-UK-0006 as zeobuild, Xcode 27.1 (27A9269), SDK 27.0; window tests explicitly skipped"
  - claim: meeting-document-full-journey
    state: PENDING
    commit: rodriveracom/zeoapp@c7e6b826ec964f6c1b4cc55c1e386fcfe53b4d8f
    check: "none — agreed active-window make verify-gui and Rod's identified-build usability assessment are outstanding"
---

The independent ZEOAPP seat continued only after Rod's attended release and
the successful ownership recheck recorded by SOW-31. Golden main was checked
again and remains `9f93c57174ab635ca5443e5ed5ce008249c713e2`. The candidate
is `c7e6b826ec964f6c1b4cc55c1e386fcfe53b4d8f`, on the fresh branch
`zeoapp/recovery-meeting-document-2026-10-03`. The original implementation
and records worktrees remain preserved; the separate RT actor is untouched.

## Meeting-page map and implemented slice

Previously the saved meeting's local summary opened as selectable text in
a sheet. The saved meeting now opens its notes as a borderless, growing
document through the existing capture and document stores. Transcript,
version history and correction remain in the native inspector and quiet
context actions; existing playback and summary preparation remain available.

`OperatorMeetingNotes` creates or reopens one stable captured-writing identity
for the recording. A verified selected-version summary can seed empty notes;
existing authored text wins on reopen, even after transcript revisions.
The metadata retains the recording's original source authorization and its
local task/project list association. Opening notes neither opens Capture nor
publishes the body. Trashed notes must be restored rather than silently
replaced. The existing gateway requires fresh authorized source access for
protected recording notes before promotion or excerpting.

The real writing editor, request popover and existing outbox implement:

1. Select a passage in the notes and write an instruction in the existing ask popover.
2. Retain interrupted drafts per writing and passage, including compatible legacy drafts.
3. Keep one durable request through the existing request mechanism, with its sent to-do in the meeting's existing list.
4. Open that existing to-do from its margin mark or the sent-to-dos menu, retaining the request identity.
5. Close the to-do view and return to the original editor selection, focus and scroll, including the outer reading column.

Esc and successful Send also restore the source reading position. An outside
click preserves the operator's chosen navigation. Loading destinations now
checks that the editor and selected text are still current before asking.
No second request store or Runtime protocol was introduced.

## Evidence and limits

Local `make ci-static` passed. Native candidate execution remained serial on
ENG-UK-0006 as nonadmin `zeobuild`, with the pinned Xcode and SDK. The full
app and affected Makefile test targets typechecked with no warnings after a
nested actor annotation was corrected. Clean precheck log SHA256:
`0cb40a85fbf1674a7383f7e1104ffa813ccad8502d235df6dbcfeb166e85c908`.

The first full native gate failed at the existing rich clipboard check. The
build host's console owner was `root` at its login window; both the general
and an owned private pasteboard refused our fixture writes and readback.
An unchanged existing test binary reproduced the failure. The failed full
run is retained, SHA256
`a117d9750bbf2090e88a40a673d1b93ecff4f1f03d6b7ddc4160ee2347235f6d`.
This was not reclassified as green or hidden by changing the test.

The new notes persistence and protected-source suites passed separately,
and the full app built without launch. Rod then restored the host login and
instructed the successor to retry. Console ownership is now `zeobuild` (uid
504); general and private fixture pasteboards write and read back correctly.
The exact same clean candidate was rerun with window tests disabled.

The restored-session full native gate passed: head=c7e6b826ec964f6c1b4cc55c1e386fcfe53b4d8f start=2026-10-03T14:43:30Z end=2026-10-03T14:50:26Z seconds=416 exit=0 log_sha256=b767af5ab119e106436cf9f73e6444a2db70471de9779a823091e530ea51378c. No failure,
incomplete interaction or compiler warning is reported in this log; its three
window-test skips are retained explicitly.

The native gate exercises persistence, per-passage draft recovery, existing
request/list association and source authorization. It skips window-opening
popover and journey tests. Compilation and native tests do not establish
whole-page usability, nested scroll restoration, actual to-do-sheet behavior
or faithful screen captures. Those checks remain for the agreed GUI session.
No candidate app was opened in this work. The installed proof stays isolated.

The matching artifact remains on ENG-UK-0006 at `~/zeoapp/meeting-document-c7e6b82-20261003/src/app/build/Zeo.app`, without launch or installation. Its main binary SHA256 is `c37c4837c3be91813c2b07979ce292b8d2b746dabedf056677e8ff73072d362e`; Info.plist SHA256 is `74ec11e4c95bc04ec65dabc3bf5cb664ae157ce9933759fa916152070b92a9b1`. Readback after the successful gate confirmed the same source head, clean Git status and artifact hashes.

The last prior GUI run follows review 2 at `9b661473`, where the app could
not become active and the interaction qualification was incomplete. The
already merged #34, #36 and #37 remain GUI verification outstanding. Qualify
the full resulting journey on this identified head; do not treat historical
merges or this native gate as retroactive GUI acceptance.

## Publication and continuation

Draft [PR #38](https://github.com/rodriveracom/zeoapp/pull/38) was published through the existing `scripts/push-pr-branch.sh` using the already configured matorclawson identity. Readback confirms draft status, base main and exact candidate head. No review was requested. Rod was asked for a separately agreed active-window session after the review and artifact became concrete; login restoration itself was used only for the window-free retry.

SOW-31 is local commit `4c8caba13b81ac353dfdb6f822aaeb8d2c4b42a8`.
Its precommit PENDING rows describe the preparation state at authorship;
the recovery findings and attended handover are now committed locally.
Neither that commit nor this update has reached `records/zeoapp` or org main.
The restored existing org pre-push gate refused the preservation checkout:
`hidden or sparse index flags are not admitted` and
`PUSH BLOCKED: committed-input preflight refused`. Deliberate unrelated
secret omissions stay intact. No publishing hook was bypassed, no omitted
secret was backfilled and no original source worktree was changed to publish.
The gate conflict and completed transfer are publicly recorded within the
private org on issue 765, comment 5969856558. This update will also be made
visible there, with code-review and native-result links.

All evidence files for this update are bounded public-safe logs, receipts
and metadata under `projects/zeoapp/evidence/zeoapp/ZEOAPP-SOW-32/`, with
`SHA256SUMS`; none contains clipboard content, credentials, signing keys or
provisioning material. A complete continuation code bundle on AIPEMedia1
was independently restored at the exact candidate, with clean status and
successful Git object verification. The earlier recovery receipt remains
the preservation record for the predecessor's fourteen workspaces.

Remaining gates are the separately agreed active-window GUI session, Rod's
uncoached usability assessment, and a conforming records publisher. Signing,
merge, deployment, runtime admission, account migration and automatic waking
remain outside this continuation. Review requests still wait for Rod's
adoption of that convention. No new host or CI worker admission is claimed.

Channel audit: all decisions/ruling-requests this session are filed in the
SOW chain: yes. The org issue mirrors the handover and publication conflict;
there is no unfiled request for new council authority.
