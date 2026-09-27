---
sow: zbs
n: 26
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
requested_by: "elders' ruling on ZBS-SOW-22 to SOW-24 (#735 comment 5833392925, fetched body sha256 31243bf3d063a38967efbb95bc34e4df9d4b5884c88f0433ba2cc0c8538e373f) §2 item 4 and §5; charter rev 3 item 13; the operator's paste of the profrod-site steward's 'Prof Rod readers v3' (chat, 2026-09-25)"
authority: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498; the elders' ruling above"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
records_branch: records/zbs
last_host: Mac-mini
last_head_sow_repo: d076d8ae
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
title: "Library PR #8: the KaTeX trust proof (\\htmlClass only), with a self-test"
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: zbs/katex-trust-test-2026-09-25
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-26/
last_head_work_repo: 4b96555846fea42b217feda9ab6ecaad14877ac0
standdown_ground: "PR #8 needs the operator's approval; whether catalog stories move to Lucy's shop is his call"
next_three_acts: ["confirm #8 as it merges", "if the operator asks: re-set the catalog's stories in Lucy's shop per readers v3 §5", "no library batch until charter rev 3 §5 is done or ruled"]
ledger:
  - claim: the KaTeX trust proof in the library
    state: SHIPPED
    commit: 4b96555846fea42b217feda9ab6ecaad14877ac0
    gate: "make verify"
    check: "make verify exit 0 at the exact head: 22/22 tests; 30 visuals, 472 screenshots, 0 issues (readback-01). Seat-attested, not independent."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-26: the KaTeX trust proof in the library

**What PR #8 @ `4b96555` adds** (`test/equation.test.tsx`):

- **The untrusted commands.** `\href`, `\url`, `\includegraphics`, `\htmlStyle`, `\htmlId` and `\htmlData` render as KaTeX's red error text, with no link, image, style, id or data attribute.
- **The allowed command.** `\htmlClass`, reached through `\term`, still works.
- **The first run's false positive.** The error text shows each command's own source, so "color: red" matched as text. The detector now reads attributes only.
- **Self-test.** The same six commands rendered with `trust: true` must all be flagged.

**Gate at the exact head:** `make verify` exit 0.

- 22/22 tests.
- 30 visuals, 472 screenshots, 0 issues.

**Also on the library's `main` since SOW-18:**

- **#5 and #6 merged.** The zeo entry and `make verify` are in.
- **#7, from the profrod stream** ("Typecheck under consumers' settings"), merged. The profrod stream is integrating the library on its side, as charter §1 foresaw.

**Catalog stories.** All 30 visuals are set with Mator, Quackster and Prof Rod's café. The steward's readers v3 §5 says Lucy's shop carries the story (SOW-25 §2). That is the operator's call, and it is not started.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
