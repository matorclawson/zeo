---
sow: zeo-app-experience-frontier
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
done_when: '`make verify-app` → exit 0 at the exact implementation head; Operator
  can start, cancel, correct and recover a real voice capture and always distinguish
  listening, processing, proposal and final transcript states.; A deterministic fixture
  feed makes a surface appear, update, block, resolve and disappear without direct
  view-driven state mutation or any runtime-success claim.; Windsor judgment and weekly
  Briefing flows are beautiful and comprehensible under light, dark, high contrast,
  enlarged text and Reduce Motion on the target Mac.; Exact-head review proves no
  protocol parser, transport selection, network, credential, persistence, external
  effect, raw-audio default retention, or pre-RIM0/M0 mergeability.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/zam1-playground
branch: principal/zap1/zeo-app-playtest-recon-20260902
last_host: matormini-01.local
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: c7005ac868ed7232eb0c509cf2377e2ebcc6c7c2
requested_by: intake:2026-09-02-zeo-app-voice-ephemeral-experience-and-runtime-ready
---

# SOW-01: ZEO App experience frontier: truthful voice, ephemeral surfaces, and runtime-ready adapter isolation

_Promoted from intake `intake/2026-09-02-zeo-app-voice-ephemeral-experience-and-runtime-ready.md` (grounded proposal)._

## Problem

BUILD-0 proves the loop but remains a fixed, simulated, button-driven playground; it cannot yet test real voice trust, event arrival, recovery, weekly briefing, or richer native choreography.

## Desired invariant

Every visible state is caused by a real local input or an explicitly labelled deterministic fixture; speech remains proposal, runtime authority is never simulated, and no transport or shared protocol semantics are invented by zeo-app.

## Approach

- File a research-and-architecture SOW grounded in official Granola, Wispr Flow, and Apple bytes, recording transferable interaction principles and explicit non-imitation constraints.
- Charter A0-V for explicit push-to-talk voice, truthful microphone permission/device/meter state, partial versus final transcript, cancel, retry, and last-transcript recovery, with zero raw-audio retention by default.
- Preserve the macOS 14 floor through an Apple-framework transcription interface with an availability-gated macOS 26 SpeechAnalyzer path and a separately tested older-OS fallback; do not silently raise the floor.
- Charter A0-E for MenuBarExtra presence, transient expandable surfaces, and a bounded app-local AsyncSequence event feed with deterministic fixture events for arrival, update, block, resolution, expiry, deduplication, staleness, cancellation, and reconnect.
- Charter A0-U as depth within the existing Windsor identity: weekly Briefing, dark/high-contrast/resizing states, artifact export and blocked/offline/permission flows, without a theme system, dashboard, chatbot, or broad component library.
- Reserve the runtime connector as an adapter behind the app-local feed; zep4 owns transport, runtime semantics, delivery guarantees, identity, ordering and protocol mapping under H6/H9.
- Require exact-head Sparring review and Operator eyes and ears on runnable builds; keep all implementation non-mergeable while RIM0/M0 remain open.

## Files expected to change

- `projects/zero-employee/sow/zeo-app-experience-frontier/**`
- `app/ZEOPlayground/**`

## Non-goals

- Selecting WebSocket, XPC, Unix socket, distributed notifications, or a wire schema
- Mutating protocol, runtime, shared paths, backend, credentials, network, persistence, or external effects
- Copying proprietary visuals, motion, copy, or interaction trade dress
- Creating a dashboard, chatbot, theme system, or broad design system
- Granting authority to voice, transcript, animation, or fixture events
- Merging before RIM0 and M0 close

## Grounded observations

- The adopted app ground permits a zero-network, zero-authority playground to exercise ephemeral transitions and real microphone affordance without runtime integration. (`projects/zero-employee/sow/zeo-app-playtest-recon/zeo-app-playtest-recon-SOW-01-hard-byte-playability-ground.md:50-55`)
- The product constraints require explicit voice capture, proposal-only transcripts, native document-centred presentation, and accessibility and perceptual gates. (`projects/zero-employee/sow/zeo-app-playtest-recon/zeo-app-playtest-recon-SOW-01-hard-byte-playability-ground.md:75-101`)
- Real local microphone state, deterministic transcript fallback, fixture flows, accessibility variants, and local measurements do not require a backend. (`projects/zero-employee/sow/zeo-app-playtest-recon/zeo-app-playtest-recon-SOW-01-hard-byte-playability-ground.md:103-125`)
- The app-only exception is fenced to app-owned paths and forbids protocol, runtime, network, credential, persistence, external-effect, and pre-RIM0/M0 merge claims. (`projects/zero-employee/sow/zeo-app-playtest-recon/zeo-app-playtest-recon-SOW-01-hard-byte-playability-ground.md:155-190`)

## Interpretations

- The smallest robust next program is three app capabilities, not a broad frontend rewrite: truthful voice capture, ephemeral presentation, and an app-local event-feed port with deterministic fixtures.
- Transport and protocol mapping must remain a later runtime-owned adapter decision; present work can define only app-local non-authoritative events.

## Done when

- command: `make verify-app` expect exit 0 at the exact implementation head
- inspection: Operator can start, cancel, correct and recover a real voice capture and always distinguish listening, processing, proposal and final transcript states.
- inspection: A deterministic fixture feed makes a surface appear, update, block, resolve and disappear without direct view-driven state mutation or any runtime-success claim.
- inspection: Windsor judgment and weekly Briefing flows are beautiful and comprehensible under light, dark, high contrast, enlarged text and Reduce Motion on the target Mac.
- inspection: Exact-head review proves no protocol parser, transport selection, network, credential, persistence, external effect, raw-audio default retention, or pre-RIM0/M0 mergeability.
