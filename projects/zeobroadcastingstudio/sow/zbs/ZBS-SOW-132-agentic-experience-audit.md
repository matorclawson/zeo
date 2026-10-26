---
sow: zbs
n: 132
rev: 1
created: 2026-10-12
updated: 2026-10-12
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: PROGRESS
lifecycle: HANDOVER
title: "Agentic experience audit of the studio engine against standard v1 (none of ten met: 8 partly, 2 missing: R4 and R6); the first PR's scope (rules 1, 2, 4, 5); ZBS's role per target; PR 122 merged, PR 123 opened from the fork, and the rulings of 10-11/10-12 taken"
requested_by: "the operator via the Architect: msg-architect-20261012T121921Z-dabdcb ('we need to improve for all our products the agentic experience...')"
authority: "STANDARD-agentic-experience-v1-2026-10-12 (org 36cd21b9); the fork rule RULING-471; one PR per project; the producer/consumer rule (msg-architect-20261012T034707Z-fbb2b1)"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-131-privacy-required-consent.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
work_repo: "rodriveracom/zeobroadcastingstudio"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-132/
last_host: Mac-mini
last_head_sow_repo: 41bd10cb
last_head_work_repo: "studio main 99965590 (#122 merged); open: studio #123 (matorclawson:zbs/stale-docs 27cd701f, docs only, with the Architect); serving e05c64b + 70008c2, untouched"
issue_first: false
standdown_cause: AWAITING-COUNCIL
standdown_ground: "the audit is filed; the first agentic-experience PR waits for #123 to leave the queue (one ready PR per repo), then goes to the council"
done_when: "an agent with no prior context runs the studio's main job (validate an episode, load it, post-produce a take, cut it) using only AGENTS.md, help --json and the studio's commands; the on-camera take and YouTube consent declared as human checkpoints"
restaufwand: 5
next_three_acts: ["when #123 has merged or closed: PR 1 from the fork, rules 1, 2, 4, 5 (a zbs command with help --json, --json with schema ids, exit codes, post --wait), to the council", "then one small PR per gap: R6 doctor, R7 errors, R9 AGENTS.md, R10 pre-push hook and offline check, R3/R8 leftovers", "after the 10-15 class: the zeocore==0.15.2 pin PR (the publish runner stays off)"]
roles:
  producer: "the studio engine (rodriveracom/zeobroadcastingstudio): this audit and every agentic-experience PR; it stops at a reviewed, merged release"
  consumer: "the studio deploy on matormini (serving checkout, port 4397); content in zeobroadcastingstudio-assets; zeocore releases (pinned, not built)"
ledger:
  - claim: "Audit against standard v1 at main 99965590, read-only: R1 partly, R2 partly, R3 partly, R4 missing, R5 partly, R6 missing, R7 partly, R8 partly, R9 partly, R10 partly (table below; one evidence line per rule in audit-evidence.txt)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "audit-evidence.txt"
  - claim: "Human steps found, to close or declare: the take itself (the host on camera, Ecamm), YouTube consent once per channel (yt.mjs auth), the notarization password (screensaver-release), the eye check of rendered cues (review-content.mjs automates the measurable part)"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "audit-evidence.txt"
  - claim: "PR 122 merged 2026-10-11 (merge 99965590, head b9c0b777). PR 123 opened from matorclawson:zbs/stale-docs (27cd701f, docs only) and sent to the Architect with a bundle (sha256 53fa86d3...)"
    state: SHIPPED
    commit: "99965590"
    gate: "make verify 309 + 2 at 27cd701f"
    check: "msg-zbs-20261012T033203Z-357b32"
  - claim: "Rulings taken: push to the matorclawson fork, PRs fork-to-gold (RULING-471, ans_9b4fff84e6634b6b); PR, review, merge, release and deploy matters go to the Architect only, never the operator (ans_cfeab8e0be2c9752); producer/consumer roles (above); the products' Broker route is cut and ZBS_PUBLISH_RUNNER stays off; zeocore 0.15.2 is the pin to use"
    state: SHIPPED
    commit: "-"
    gate: "-"
    check: "msg-architect-20261012T034707Z-fbb2b1; msg-zeocore-20261012T112055Z-bbdbf6"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `PROGRESS` · **Lifecycle:** HANDOVER

# ZBS-SOW-132: the studio, audited for agents

**The studio's main job** is to:
1. validate an episode;
2. load it into the controller;
3. run the take;
4. post-produce the recording;
5. cut it into parts;
6. schedule and publish it on YouTube.

The publish runner is off. The take is the host on camera, so it is a declared human checkpoint, not a gap.

| Rule | Verdict | Evidence |
|---|---|---|
| R1 No prompts | partly | No readline or confirm anywhere in scripts or server. Two human steps remain: yt-auth's browser consent (scripts/yt.mjs:53-58) and screensaver-release's password (Makefile:72). |
| R2 --json | partly | No CLI takes --json. content:lint has --out report.json (scripts/editorial/review.mjs:9). The controller API answers JSON with no schema id (server/live.ts:141). |
| R3 Exit codes | partly | `die()` exits 1 for everything, including deploy REFUSED (yt.mjs:35, cuts.mjs:19, link.mjs:29, studio.sh:23). Usage exits 2 in some scripts, and nothing documents the set. |
| R4 help --json | missing | `make help` is human text only (Makefile:11-12). It also names port 4310 on six lines, while the studio serves on 4397. |
| R5 Wait | partly | post.mjs blocks and returns its own code. Jobs queued through the Director (server/post-jobs.ts) can only be watched by SSE or polling. |
| R6 Doctor | missing | There is none. The pieces exist: studio.sh --check, class-ready.mjs, pin-status.mjs. |
| R7 Errors | partly | Some errors name the fix (pin-status.mjs:59, post-jobs.ts:96). Most are a bare "✗ msg". |
| R8 Idempotent | partly | cuts is a dry run without run=1; `make content` refuses to overwrite; studio.env uses set -C. Post jobs interrupted by a restart are failed, not resumed. |
| R9 AGENTS.md | partly | It is at the root, but holds content rules and the skill order. It has no product summary, no five commands and no walkthrough of the main job. |
| R10 One gate | partly | `make verify` exists (Makefile:40-45). There is no committed pre-push hook, and `make check` fetches unless CONTENT_OFFLINE=1. |

**PR 1 (rules 1, 2, 4, 5), to the council:**
- **One command,** `node scripts/zbs.mjs`, with `make` targets kept as thin wrappers. It covers status, check, load, post, cuts, describe and help.
- **`help --json`:** every command, flag, exit code and output schema.
- **`--json` output:** schemas named `zbs.<thing>/v1`.
- **Exit codes:** 0 ok, 2 usage, 3 refused, 4 not found, 5 timed out, 6 still running.
- **Waiting:** `post --wait --timeout D` waits on a queued job and returns that job's own result.
- **Port:** the controller's port comes from BROADCAST_PORT, replacing the hard-coded 4310.

**After PR 1,** one small PR per remaining gap, in this order:
1. R6 doctor;
2. R7 errors;
3. R9 AGENTS.md;
4. R10 pre-push hook and offline check;
5. what is left of R3 and R8.

**Sequencing:** #123 is the repo's one ready PR, so PR 1 opens when #123 merges or closes. No PR touches the serving studio before the 10-15 class.
