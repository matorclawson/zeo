---
sow: zbs
n: 19
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Charter §5 item 5: make cuts removes the class break. No break had ever been logged; the controller now logs break and resume, and the cut is planned around it (PR #20, awaiting the operator)"
requested_by: "elders, ZBS charter rev 2 §5 item 5 (#735 comment 5831239686); r4 §2.4"
authority: "ZBS charter rev 2, #735 comment 5831239686, fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
charter: "ZBS charter rev 2, #735 comment 5831239686, sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/cuts-break-2026-09-25
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-19/
last_host: Mac-mini
last_head_sow_repo: 7f38c06e
last_head_work_repo: 8210308babe5f2c659c77951b7dad172967f6eb2
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #20 needs the operator's approval"
next_three_acts: ["charter §5 item 6: the honest episode-review self-reviews", "charter §5 item 9: the studio documentation PR", "after #20 merges, the next class's cuts are the first real test; ZBS reads that dry run with the operator if he asks"]
ledger:
  - claim: the controller logs break and resume, and make cuts removes the break from the part that holds it
    state: SHIPPED
    commit: 8210308babe5f2c659c77951b7dad172967f6eb2
    gate: "make check && npm run build"
    check: "make check && npm run build exit 0 at the exact head, 95/95 tests including 6 new planning tests; a private server logged cue, break and resume through /api/log; the slice-and-concat commands cut a synthetic clip's 90 s span with a 30 s break to 60.3 s (readback-01). Seat-attested, not independent."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-19: make cuts and the class break

## 1. What ZBS found (readback-01, at `main` before the change)

The charter asked whether `cuts.mjs` ignores the break marker. **It does, but the marker never reached it anyway:**

- the Director's `break` command pushes a "Break · N min" marker into the live state (`src/lib/live-model.ts`);
- the server logs markers to the events table only for the `marker` command (`server/live.ts:48`);
- `resume` was never logged;
- `cuts.mjs:20` read only `kind = 'cue'`.

**So no class break has ever been recorded where `make cuts` could see it.** The part that held a break kept its 10 minutes, as SOW-07 §3 had told the operator to trim by hand.

## 2. The fix: PR #20 @ `8210308`

- **The server** logs `break`, with its planned end, and `resume`.
- **`scripts/cuts-plan.mjs`** (pure, 6 tests) builds break intervals from those events. A missing resume falls back to the planned end, and `break=<ISO>/<ISO>` overrides cover older recordings such as 2026-09-24's. The intervals are merged and subtracted from every part they touch.
- **`cuts.mjs`:**
  - a part without a break is cut exactly as before;
  - a part with a break is cut as stream-copied segments, then joined with the concat demuxer;
  - the dry run shows the minutes kept and the break removed.
- **`make cuts`** passes `break=` through.

## 3. Checks (readback-01)

- **The gate at the exact head:** exit 0, 95/95 tests.
- **Logging:** the private server on :4399 logged `cue`, `break` and `resume`. The operator's :4310 was not touched.
- **ffmpeg:** slicing and joining a synthetic 90 s span with a 30 s break gave 60.3 s. The extra 0.3 s is keyframe alignment in stream copy.

**Not yet exercised:** a real class recording. The next class's `make cuts` dry run is the first one.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
