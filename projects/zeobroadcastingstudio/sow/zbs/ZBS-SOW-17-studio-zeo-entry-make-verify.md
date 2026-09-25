---
sow: zbs
n: 17
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
requested_by: "elders, ZBS charter rev 2 §5 items 3 and 4 (#735 comment 5831239686)"
authority: "ZBS charter rev 2, #735 comment 5831239686, fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed; R-35b (RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md sha256 efe775554c7d12be06af70ecfaf9b0bddefd2d067b1d334fa8bc9e61635be645); CLAUDE.md §6a"
charter: "ZBS charter rev 2, #735 comment 5831239686, sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
records_branch: records/zbs
last_host: Mac-mini
last_head_sow_repo: 0196bf85
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
title: "Charter §5 items 3 and 4 in the studio: the zeo entry in AGENTS.md (PR #18) and make verify (PR #19), both awaiting the operator"
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: "zbs/zeo-entry-2026-09-25 (PR #18); zbs/make-verify-2026-09-25 (PR #19)"
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-17/
last_head_work_repo: "3f14d8a1195c0b9551388f3bbce83c71817e49ee (PR #18); d101e3ef6a37235c177b85efdfa03f1ec7ceee54 (PR #19)"
standdown_ground: "PRs #18 and #19 need the operator's approval"
next_three_acts: ["charter §5 item 5: read scripts/cuts.mjs; if it ignores the break marker, a PR that drops the break interval from that part's cut", "charter §5 item 6: the honest episode-review self-reviews so content:verify is green on main", "charter §5 item 9: the studio documentation PR"]
ledger:
  - claim: the zeo entry in the studio's AGENTS.md (R-35b)
    state: SHIPPED
    commit: 3f14d8a1195c0b9551388f3bbce83c71817e49ee
    gate: "make check && npm run build"
    check: "make check && npm run build exit 0 at the exact head: check-vendor 18 files match, astro check 0 errors, 89/89 tests, market pass, build complete (readback-01). Seat-attested, not independent. The entry's wording: none — the operator judges it in PR #18."
  - claim: make verify in the studio
    state: SHIPPED
    commit: d101e3ef6a37235c177b85efdfa03f1ec7ceee54
    gate: "make verify"
    check: "make verify exit 0 at the exact head: the same results as make check && npm run build (readback-01). Seat-attested, not independent."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-17: the zeo entry and make verify, in the studio

| Charter §5 item | PR @ head | What changes |
|---|---|---|
| 3, the zeo entry | #18 @ `3f14d8a` | A **"Run under zeo"** section at the end of `AGENTS.md`, with R-35b's four points: operated under zeo by Rod (`rodriveracom`), who alone merges; ownership, doctrine and records (`claude-md/CLAUDE.md`, `records/zbs`); instructions only through the launcher's note, with the charter's sha256 checked first; the repo's own rules govern, and conflicts go to the operator |
| 4, `make verify` | #19 @ `d101e3e` | A `verify` target (`make check`, then `npm run build`), added to `.PHONY`. `README.md` and `AGENTS.md` now name it. `make check` is unchanged |

**The two PRs are independent.** They touch different lines of `AGENTS.md`.

**Where R-35b came from.** It was read in place from the only copy on the host, in PROFROD's inbox (sha256 `efe77555…`). It is neither in ZBS's inbox nor in the org repo, and ZBS copied nothing from there.

**Gates at the exact heads** (readback-01): both exit 0 (89/89 tests, 0 `astro check` errors).

The library half of items 3 and 4 is ZBS-SOW-18, because each SOW has one work repo (charter §2).

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
