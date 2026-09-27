---
sow: zbs
n: 31
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "Studio PR #24: the library vendored at 1f8d560 (36 visuals with calculus, profrod's #7); make verify and the browser review clean; awaiting the operator"
requested_by: "operator 2026-09-26 (chat): 'the pr was merged, you can continue' (ducktyper-visuals #9), taking SOW-28's first next act"
authority: "ZBS charter rev 3 (#735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498) §4; ZBS-SOW-28 next_three_acts[0]"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/visuals-36-2026-09-26
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-31/
last_host: Mac-mini
last_head_sow_repo: 20045972
last_head_work_repo: a2571dc73f435d947853b47426381ab90d488fd0
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PR #24 needs the operator's approval"
next_three_acts: ["after #24 merges: figure cues may use the six calculus ids in a class the operator briefs", "review and gate PROFROD's §1+§2 PR in the library (SOW-30)", "the next library batch, not touching theme.ts"]
ledger:
  - claim: the library vendored at 1f8d560 in the studio
    state: SHIPPED
    commit: a2571dc73f435d947853b47426381ab90d488fd0
    gate: "make verify"
    check: "make verify exit 0 on the tree committed as a2571dc (git diff HEAD empty after commit): check-vendor 20 files match 1f8d560, astro check 0 errors, 98/98 tests, market pass, 811 pages built; review-simulations against that build 312 states, 78 stalled, 7 checks, 0 issues (evidence). Seat-attested, not independent."
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-31: the studio takes the library at `1f8d560`

**What:** rodriveracom/zeobroadcastingstudio#24 @ `a2571dc`. Only `src/vendor/ducktyper-visuals/` changes: the lock, `catalog/calculus.ts` (new), `catalog/index.ts`, `index.ts` and `schema/index.ts`.

**What it brings:**

- the six calculus ids from ducktyper-visuals #9, whose record is SOW-28;
- PROFROD's #7, the consumer typecheck;
- nothing from #8, which is tests only.

No episode uses the new ids yet.

## Gate (evidence/make-verify-summary.txt, evidence/review-simulations.json)

- `make verify` exit 0:
  - check-vendor: 20 files match;
  - astro check: 0 errors;
  - 98/98 tests;
  - the market check passes;
  - 811 pages built.
- `scripts/review-simulations.mjs` against this build: 312 states, 78 of them under a stalled clock, 0 issues.

## A slip during the review, recorded

**What happened.** ZBS's first attempt started the built server with `PORT=4399`. The server reads `BROADCAST_PORT` (`server/live.ts:14`), so it bound its default 4310 instead.

**What it touched:**

- 4310 was free at the time: a listener check just before showed nothing on 43xx, so the operator's controller was not running;
- only this worktree's own `data/studio.db`.

**How it ended.** ZBS stopped the server within seconds and reran the review on 4399 with `BROADCAST_PORT`.

**From now on:** ZBS uses `BROADCAST_PORT`, and checks the port is free first.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
