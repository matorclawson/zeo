**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · Source: DECISION-stabilization-directives-v2 item 2.

# Sparring assignments v1 (reproducible sessions)

**Who spars:** a fresh, independent `zeo-sparring` session (the org's sparring role definition), started by the Architect. It is NOT a seat working in the stream it examines, and it is never a master's self-review. It reads ONLY its context packet below plus the artifacts named at the checkpoint, and it files its verdict as `SPAR-<stream>-<checkpoint>-<UTC>.md` in this folder, filed in the org by zeo-ledger the same day.

**When:** at three checkpoints.
1. APPROACH, before substantial implementation.
2. RESULT, before PR review.
3. CHANGE, on any material change of scope or assumption.

The stream principal or any master may request a round. The Architect starts it within the hour.

**Its question:** does the work satisfy the intended outcome, the recorded decisions and the acceptance criteria? It does not ask whether the code merely works. Sparring advises, and the council keeps PR approval.

## spar-A1: the Rasa newsletter end to end (principal: zeonewsroom)
- **SOWs:** zeoconnect-ops-SOW-11, zeoconnect-seat-SOW-17, ZEOCONNECT-INTEGRATIONS-SOW-1, zeofetch-SOW-01, dt-library-SOW-01, dt-proofreader-SOW-01, ZEONEWSROOM-SOW-56.
- **Decisions:** gmail-connect-web-button-v1; zeoconnect-is-the-identity-gateway-v1 (keys once); operator-priorities-and-backup-v1; newsroom-identity-is-zeoconnect-app-v1; gmail-download-critical-path-v2 (as superseded in part); human-final-touch; no waiver by default (the Architect's ruling of 14:08Z).
- **Acceptance, tracked SEPARATELY:**
  - M1 connection: the operator connects Gmail through ZEOconnect's own flow;
  - M2 first download: nonzero RFC822 retained, with hashes;
  - M3 cleaning: the dt-library receipt;
  - M4 draft: zeonewsroom's issue draft, with dt-proofreader's proof;
  - M5 HubSpot preview: an unsent draft in HubSpot after the owner approves it in WEB;
  - M6 test send to the operator only;
  - M7 approved send.
- **Open concerns:**
  - the behavioural compatibility proof (arch-compat-proof-20261018);
  - Testing mode (only test users, 7-day tokens);
  - the rasahq registration and HubSpot ids;
  - the expired-token handling;
  - the Google secret relay (env v5).

## spar-A2: the VeyraX-equivalent implementation (principal: zeonewsroom coordinates shared dependencies only; a separate initiative)
- **SOWs:** zeoconnect-tools-SOW-01, plus the implementation SOWs requested from zeo-rt (rasa-mantle, zeoconnect-ui).
- **Decisions:** operator-priorities-and-backup-v1 priority 4 and its 14:12Z correction (IMPLEMENTATION); keys once; no VeyraX code without a licence check and a ruling; new dependencies go through the dependency process.
- **Acceptance:** a capability map covering every veyrax-platform capability, with acceptance criteria per capability and slices with owners. Slice 1 PRs open by Mon 19 at 12:00 UTC. Slices must not take capacity from the newsletter or the teaching deadlines; zeoconnect stays on the newsletter.
- **Open concerns:** the rasa-mantle repo identity; the licence; the overlap with zeoconnect's newsletter work.

## spar-B: teaching (principal: profrod-ops, who is also a master as the writing gate, so it never accepts its own gate result; spar-B does)
- **SOWs:** zbs-SOW-137, zbs-SOW-138, zbs-SOW-141, profrod-ops-SOW-01, software-factories-masterclass-SOW-01.
- **Decisions:** class-quality-gates; classes-motivation-first; studio-live-guard; human-final-touch; two-flavors-profrod-vs-rasa-community; rasa-mantle-not-calm.
- **Acceptance:**
  - **ITAM Mon 19 and Tue 20:**
    - the Architect's read findings M1 to M3 and T1 to T4 fixed;
    - the writing gate passes on the changed cards;
    - the independent read-aloud (dt-proofreader) passes;
    - the layout gate shows zero overflow;
    - the operator has looked at the contact sheets;
    - the pin PR is merged;
    - the episode is loaded at least 2 h before 13:00 UTC, with GET /api/state checked first.
  - **Masterclass Thu 22, 14:30 London:**
    - the facilitator script and card (RasaHQ #111);
    - the run-of-show;
    - the content frozen by Wed 12:00 UTC, with the writing gate and the read-aloud;
    - offline-first, saying honestly if no live run happened.
- **Open concerns:** #110 waits on the operator's hand merge; the participant count is unknown; no live-run grant.

## spar-C: throughput (principal: zeo-rt)
- **SOWs:** zeo-rt-SOW-735 and -734, zeo-rt-sched-SOW-02, zeo-rt-pr-SOW-02, the CI-cut SOWs (zeocreator-24, zeocore-40, ducktyper-03 to 06, profrod-338 to 340, rasa-ci-cut 01 and 02, zeoarchitect), ZEO-LEDGER-SOW-2.
- **Decisions:** local-ci-on-pomar-actions-minimal-v1; full-gate-before-pr-smoke-in-pr-v1; council-approves-prs; register-first-then-run; records-in-org; stabilization-directives-v2 item 3.
- **Acceptance:**
  - the CI-cut PRs are merged, with the rulesets updated;
  - the review-queue waits are measurably down (v2 compared with v3);
  - the zeoreviewer expansion is installed;
  - the lane gaps are closed (dt-ffmpeg, dt-video, dt-animationstudio-assets, zeoreviewer);
  - routine signing, ready-toggling and republication sit with their owners.
- **Open concerns:**
  - the ZeoWork02 custody fixtures;
  - the Architect as a signing bottleneck;
  - the tier-2 capacity.
