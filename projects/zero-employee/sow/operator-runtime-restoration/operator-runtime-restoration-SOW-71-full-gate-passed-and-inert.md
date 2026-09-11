---
sow: operator-runtime-restoration
n: 71
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator continuation 2026-09-10 with judge dredd oversight
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW70 at5e7f1bcb89c808785c208e72ab6e16b09d0d1568, independently read back from origin. Operator restoration remains active under Principal judge dredd oversight. No new seat, live binary replacement or unattended supervisor is claimed. This checkpoint adds a passing full gate, a remaining independent API failure, and a critical production-wiring correction.

Independent Go integration v7 at9822bbad1a418fafb91368253d6aaccab42b7b4c passes all prior cases: nine standalone cases and all eight actual acknowledgement CLI subcases, including old-fence acceptance and stale-token rejection. One new driver-boundary case fails: both endpoint and injection arguments claim other-session while the real canonical delivery and consumption record names recipient-session. Poll compares the two caller arguments and constructs a receipt despite the canonical contradiction. This demonstrates a missing independent canonical-session check at this API; it is not a demonstrated wrong-recipient exploit through Controller. Request74a15378b0d8b5c08094a010e50f69ca84832d5601fa874d85a241fef4c9ac3e, plan0e316bed114327c82b424183224e209607a762aad9c69698d7bb267a608eafca, completed14:47:07.830487Z. Whole45081-byte log SHA2563e3b86887185ac263c5d9b365b80ef518b3d85de23a278f28e818362109a733a verified. Overall FAILED; helper skip is intentional parent reexec handling.

Pristine full make verify PASSED on the same9822bba snapshot through accepted35 isolated Colima/Woodpecker. The Python suite reports1277 passed and one known sibling-hook skip; distribution and entrypoint checks pass; all Go packages pass. No root harness was injected into this full gate. Requestdcec485c17232c17945ed0ba42926f6915947bc3d5cb08b2416cc84ae204bb68, plan31e3025b8aa56d65d2f580cd20208de7c888a194cef28a52a193f2dc612d432d, completed14:51:15.758017Z. Whole22706-byte log SHA256ecbc67b98f77aa3556b057d72ff5172a55addbb07a9e136ac336a29b2d8544a2 verified and every line read. This passing gate does not cancel the independent API failure or establish unattended delivery. It is not a deployment release.

Goal-backward production review exposed an omitted critical dependency. bridgeWatchCommand creates NewBoundTerminalTransport without configuring Readiness.Observe. The constructor in internal/unattendedbridge/bound_terminal.go:378-409 deliberately leaves it nil; Deliver pastes and then refuses submission at463. A source search found no non-test readiness implementation in cmd/zeo or internal/unattendedbridge. Thus the production sender cannot submit even if target resolution, acknowledgements and supervisor configuration are otherwise correct. Presence of all those pieces cannot meet the user's unattended wakeup goal.

Principal reread RULING441 including Amendment1 in full. It already explicitly rejects a permanent held adapter and permits either a positive provider-supported readiness indication bound to the exact incarnation or a message channel that structurally cannot activate approval/authentication controls. An agent inspecting ordinary input during an active tool turn is the actual present relay; no human is claimed to watch each send, and this is not promoted to unattended correctness.

Disposition to Master: restore native-channel/readiness resolution to the explicit critical path before supervisor installation. Reassess the previously proven Claude courier one-way native delivery in SOW66 together with the newly authorized durable receiver result path. A courier can exit after native send; the receiving seat can submit exact fence, received attempt and substantive result independently, and the watcher can read that later. The earlier native reply failure after courier exit does not itself falsify this separate durable-result composition. This is a proposed composition requiring verification, not a new courier execution or claim of a supported external SendMessage API. Preserve provider-native sender identity, exact recipient/payload guards and normal approval policy. No substring readiness heuristic, token forgery, permission-mode change or live-root app-server adoption is permitted.

For the present Codex TUI there is still no proven unattended inbound route. A reviewed handover to the operator-requested Claude Principal is a possible destination once its real identity, ResumeReceipt and authority are verified; this root remains active oversight until then. Every actual seat's channel coverage must be explicit. Master echoed the finding and reordered the native bridge owner's work, and began appending a R441 amendment; its uncommitted bytes are not represented here as a filed ruling.

New intermediate code3f09a9d7d20c613b6d4a5aceb02e06be75c78710 removes the invalid RELAY_ACK_CONSUMED ActorReceipt and returns nil while the receiver result contract is pending. Avoiding fabricated completion is correct, but an always-nil Poll is not completion of the bridge. It also removed canonical recipient and consumed-at checks while a comment still says every cross-check ran. Principal returned that source discrepancy. Rejection tests accepting nil would now pass vacuously. Root will wait for a coherent result-submission implementation before regrading: adapt the positive cases to submit a real business result, then exercise actual Controller ticks and durable admission, preserving the existing negative assertions. No isolated execution of this deliberately incomplete stub was counted as a candidate completion.

Master's ruling allocator stalled. Its own diagnosis narrowed this to scan_ref_ruling_claims walking remote refs, while next_ruling_id returned442 promptly; root's supported SOW commands also worked. Master released the substantive receiver work while diagnosing its filing tool. Root did not kill, replace or bypass Master's process. Envelopes221-223 are linted, durable on PR676 and submitted after active-turn input inspection; Master echoed221 and222 before this filing. SOW70 was independently verified remote. Work continues.
