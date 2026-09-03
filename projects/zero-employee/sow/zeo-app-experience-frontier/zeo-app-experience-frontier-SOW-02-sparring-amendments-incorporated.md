---
sow: zeo-app-experience-frontier
rev: 2
n: 2
schema_rev: 17
project: zero-employee
created: '2026-09-02'
updated: '2026-09-02'
supersedes: 1
requested_by: zeo-app-experience-frontier#1
status: HELD
lifecycle: SELF-CORRECTION
abweichung: DISCOVERED-WORK
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/zam1-playground
branch: principal/zap1/zeo-app-playtest-recon-20260902
last_host: matormini-01.local
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: c7005ac868ed7232eb0c509cf2377e2ebcc6c7c2
issue_first: true
done_when: './app/ZEOPlayground/build-playground.sh exits 0 and the launched PID is observed; Operator records the BUILD-1 voice, arrival, Windsor and Briefing taste verdict; exact-head review proves the refusal set.'
ledger: []
---

# ZEO App experience frontier SOW-02 — Sparring amendments incorporated

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HELD`

## 0. Outcome

This append-only revision incorporates the two required amendments in Sparring verdict
`msg_8bbefcd1-fc79-42f4-9599-0ec4fa395ed6`, filed at org issue #190 comment
`5511640911`. SOW-01 is superseded by this revision; its two defective acceptance lines do
not govern A0-E, A0-V or A0-U planning.

The three labels A0-V, A0-E and A0-U name **workstreams**, not H11 authority
capabilities. The playground grants zero authority capabilities because it performs no
governed action or external effect. H11's five-capability limit remains wholly available
for the later governed product and cannot be consumed or redefined by these workstream
names.

The program is held only for Master incorporation of the exact org commit containing this
revision. No product or runtime prerequisite blocks planning after incorporation.

## 1. Amendment R1 — remove the hollow shared gate

SOW-01 required `make verify-app` to exit 0. That was wrong for this playground:

- the current shared gate intentionally refuses because the product app is not admitted;
- turning it green would contradict the playground's non-mergeable status;
- doing so would require a shared root `Makefile` mutation outside this stream's app-only
  path fence; and
- the experience briefs never relied on that claim.

The replacement runnable predicate is:

```text
cd <zero-employee worktree>
./app/ZEOPlayground/build-playground.sh
expected: exit 0, app bundle produced, launched PID observed
```

The planning SOWs may add app-local test commands under their exact leased paths. They may
not edit the root `Makefile`, make `make verify-app` green, or represent a refusing shared
gate as product acceptance while RIM0/M0 remain open.

## 2. Amendment R2 — beauty belongs to the Operator

SOW-01 said an inspection would determine that the Windsor and Weekly Briefing flows were
beautiful. That incorrectly left perceptual judgment available to a seat.

The replacement predicate is:

> The Operator records, from the runnable build, whether Windsor and Weekly Briefing feel
> beautiful, quiet, trustworthy and worthy of running Lucy's and David's businesses; seats
> report accessibility behavior and evidence but never self-certify taste.

TASTE-0 is part of this predicate. Before A0-U renders Weekly Briefing, the org record must
contain the Operator's verbatim, ungraded answer to: what did you see in the BUILD-0 margin
frame, and what did you think it was asking you to do? Positive, negative and uncertain
answers are equally valid evidence.

## 3. Approach carried forward from SOW-01

- A0-V workstream: explicit push-to-talk voice; truthful microphone permission, device and
  meter state; partial/final proposal distinction; cancel, correction and recovery; no raw
  audio retained by default.
- A0-E workstream: `MenuBarExtra` presence; transient presentation; bounded app-local
  `AsyncSequence` feed; deterministic fixture arrival, update, block, resolution, expiry,
  duplicate, stale, interruption and reconnect cases.
- A0-U workstream: Windsor depth, Weekly Briefing, trust-state family, adaptive appearances,
  resizing and native artifact export within Quiet Authority.
- macOS 14 remains the product floor. macOS 26 `SpeechAnalyzer` is availability-gated behind
  one transcription interface; the older-OS path is separately proven or rendered honestly
  unsupported.
- zep4 retains runtime semantics and transport. The app chooses neither.

## 4. Files expected to change

Planning and reporting:

```text
projects/zero-employee/sow/zeo-app-experience-frontier/**
```

Non-mergeable playground implementation, only after exact planning heads and disjoint path
leases pass preflight:

```text
app/ZEOPlayground/**
```

No root `Makefile`, `protocol/**`, runtime, shared, CI or packaging path is leased by this
revision.

## 5. Corrected acceptance set

1. `./app/ZEOPlayground/build-playground.sh` exits 0, produces the app bundle and a launched
   PID is observed at the exact implementation head.
2. Operator can start, stop, cancel, correct and recover a real voice capture and can
   distinguish listening, processing, partial proposal, final proposal and failure.
3. A deterministic fixture feed makes one surface appear, update, block, resolve and
   disappear without a view directly choosing runtime success.
4. Bounded buffering, duplicate, stale, overflow, interruption, reconnect, late arrival and
   malformed fixture behavior are proven.
5. Operator records the perceptual verdict for Windsor and Weekly Briefing under the target
   conditions; seats do not grade beauty.
6. Accessibility evidence covers light, dark, high contrast, enlarged text, VoiceOver and
   Reduce Motion without using colour as the only carrier.
7. Exact-head adversarial review proves no protocol parser, transport choice, network,
   credential, persistence, external effect, raw-audio default retention, authority grant,
   or pre-RIM0/M0 mergeability.

## 6. Refusals carried forward

No competitor trade-dress imitation; dashboard; chatbot; theme system; broad component
library; fake microphone, progress, runtime or completion claim; voice-to-authority;
WebSocket/XPC/Unix-socket/distributed-notification selection; shared-path mutation; backend;
credential; public network; persistence; external effect; raw-audio default retention; or
merge ahead of RIM0/M0.

## 7. Resume pointer

Master incorporates the exact successor commit, then zam1 authors the A0-E and A0-V
planning SOWs with disjoint leases. zas1 preflights those exact heads. BUILD-1 goes to
Principal and Operator immediately when the first real microphone plus fixture-arrival loop
launches. A0-U Weekly Briefing rendering waits on the recorded TASTE-0 answer.

All decisions and ruling requests introduced by this revision are filed in the SOW chain:
yes.
