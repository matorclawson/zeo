---
sow: sb
project: ducktyper
n: 13
rev: 1
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: null
status: PROGRESS
lifecycle: RECON
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sb
branch: feat/sb-bubble-motion
last_host: ENG-UK-0006
last_head_sow_repo: a8a2e67
last_head_work_repo: 1d99e83c
ledger:
  - claim: sb-motion-worktree-provisioned
    state: PROGRESS
    commit: sovereignagents-platform@1d99e83c
    check: "none — provisioning steps 1-2 verified in relay (SB13-PROV-1/2 outputs); steps 3-6 DEFERRED, see body"
  - claim: platform-env-duplicate-keys-wart
    state: FINDING
    commit: sovereignagents-platform@1d99e83c
    check: "awk -F= '/^[A-Za-z_][A-Za-z0-9_]*=/{print $1}' .env | sort | uniq -d  -> DATABASE_URL, DIRECT_URL, NEXT_PUBLIC_APP_URL, NEXT_PUBLIC_SUPABASE_URL (4 dup keys in the PLATFORM worktree's .env; values never printed)"
---

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** PROGRESS

# SB-SOW-13: RULING-009 resume — the bubble motion defect, recon charter

## §0. Charter (RULING-009, verbatim scope)
DoD: the organic bubble contract — contour + attached aimed tail + text fit —
holds at EVERY frame of a rendered episode, judged by operator eyes on frames
pulled from the mp4. Regression fixture: 925 render **md5 361852f7**, frames at
**t = 3 / 10 / 16 / 19 / 24 / 29 s** — five ugly in two classes
(contour-class t10/t16/t19: shape unrecognizable, deformed tails;
tail-join-class t3/t24: tail reads glued-on), one good (t29, near a midpoint).
Fix proven when the same six timestamps re-render to the operator's green,
plus fresh off-midpoint samples of 905 and 921. SB5-12's certification is not
reopened — it measured frames honestly; the defect lives in time, and time is
now in the bar (the motion-certification standard binds org-wide).

## §1. SEQUENCING GATE (hard, from the ruling)
Recon (read-only) runs now. **NO code increment lands until ARCH-SEP's batched
swap push merges to origin/main** — bubbles live in `@sa/comic-primitives`,
ARCH-SEP's open surface. The trigger is that merge on origin/main; the first
build SOW cites it. RULING-007 binds: the branch pushes at every committed
pause.

## §2. The recon plan — three suspects, falsified independently
The ruling's hypothesis ("the spline recomputes per-frame from mid-tween
inputs it was only certified against at rest") is a HYPOTHESIS (§3
charter-cause-is-an-instrument). The suspects, each proven or cleared on
bytes:

1. **The anchor path (and SB names the self-suspicion openly):** does
   `placeBubble` run per-moment or per-frame, and is the speaker rect feeding
   `tailAnchorX/Y` the settled pose or the live tween? `tailReach` and
   `tail.center` are geometry-consumed SEED terms by SB's own step-4 design
   (§0.1 discipline) — if the anchor moves per frame, the spline RE-SEEDS
   every frame and settles only at rest, which fits the contour-class /
   midpoint split exactly. If convicted, the prime suspect is SB's own cut,
   and the fix direction is freezing the geometry inputs per-moment (seed from
   the settled anchor) while the tail AIM may still track — a design question
   for the build SOW, not this one.
2. **Text-reveal progress:** likely innocent (the seed hashes the raw text;
   reveal is slicing/opacity), but verified against the bytes, not assumed —
   the ghost deletion at step 6 changed the sizer, and mid-typewriter the
   flow paragraph's rendered extent may differ from the estimated box.
3. **Interpolated dimensions / entrance transforms:** the tail-join class
   (t3/t24) may be a DIFFERENT mechanism than the contour class — entrance
   pop/scale transforms the DIV (and the spline with it) around
   `transformOrigin` while the tail anchor stays in canvas space; a scaled
   spline's tail lands off-aim until scale settles. The two classes are
   treated as separate questions until the bytes join them.

Recon sequence: (a) pull the six regression frames from the mp4 (md5-verified
against 361852f7) so the defect classes are on SB's screen before any code is
read; (b) trace the dispatcher's frame-loop — what is computed per-frame vs
per-moment (placement, anchors, reveal, transforms); (c) trace what reaches
`OrganicBubbleBody` per-frame and which of its seed-key terms vary; (d) file
the diagnosis SOW (SB-SOW-14, lifecycle RECON, FINDING-keystoned) with the
convicted mechanism(s) and the falsification evidence, plus the build plan
awaiting the §1 trigger.

## §3. Second chartered item
SB5-12 §4's carry-forward rides this resume: the ceiling-clamped shout
overlapping quackster (921 beat 08) — placement/clearance class, distinct from
both motion classes. Sequenced after the motion diagnosis.

## §4. Provisioning: what ran, what deferred (declared, not slipped)
Steps 1–2 of the §10 ritual are done (worktree `sovereignagents-sb` cut from
origin/main at 1d99e83c on `feat/sb-bubble-motion`; .env copied and
DEDUPLICATED locally — see the wart below). Steps 3–6 (`npm ci`,
`make link-fonts`, the type-producers, first verify) are **DEFERRED to the §1
build trigger**: this charter is read-only until ARCH-SEP's merge, no build
runs before then, and installing against `@sa/comic-primitives` days before
its owning stream reshapes it is churn. Deviation declared for Master here;
the build SOW re-runs the full ritual from step 3.

## §5. FINDING — the platform .env carries duplicate keys (the epoch's wart)
The provisioning dup-check fired on a byte-copy of the PLATFORM worktree's
.env: four keys declared twice (ledger entry above; values never printed).
Master's zero-pin directive said the .env was re-propagated deduplicated and
any duplicate is a reportable wart — reported. SB's local copy is
deduplicated (first non-empty occurrence kept per key); the platform's own
file is outside SB's lane and awaits Master's disposition.

## §6. Self-lint (§5 filing gate)
The SOW linter is hunted in the sows repo in the filing block; if found it
runs on this file before commit, and its verdict is pasted with the filing. If
absent on this machine, that absence is stated here rather than silently
skipped, and DOCS-SORT is flagged via this line.

## §7. The one-line ethos
Read the bytes, verify the ground the ruling's hypothesis claims, let the
frames narrow and the operator's eye decide — the certification measured
frames honestly, and now the same discipline measures time.
