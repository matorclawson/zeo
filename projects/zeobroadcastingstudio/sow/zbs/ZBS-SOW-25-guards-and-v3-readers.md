---
sow: zbs
n: 25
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
title: "Studio PR #23: the astro exposure guard and the KaTeX trust proof. The steward's v3 readers make option (B) the path for the studio's personas: snapshot v3 once the operator lands it"
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: zbs/guards-2026-09-25
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-25/
last_head_work_repo: 0dbce586f88e3b43641b73d3feb8f09dc23adc5d
standdown_ground: "PR #23 needs the operator's approval; the studio's personas wait for v3 to land as canon"
next_three_acts: ["when v3 lands on profrod-site: a studio PR snapshotting it into audiences.json version 2, with its source commit; reviews go stale, and no re-review until the operator asks", "the astro upgrade in the class-free week the operator names, oxc-transform-react's facts to the elders first", "confirm #22 and #23 as they merge"]
ledger:
  - claim: the astro exposure guard and the KaTeX trust proof on the vendored copy
    state: SHIPPED
    commit: 0dbce586f88e3b43641b73d3feb8f09dc23adc5d
    gate: "make verify"
    check: "make verify exit 0 at the exact head, 98/98 tests including both new tests and their self-tests (readback-01). Seat-attested, not independent."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-25: the guards, and the v3 readers

## 1. Studio PR #23 @ `0dbce58`

The elders asked for both tests in ZBS's next studio PR.

- **`scripts/astro-exposure.test.mjs`** fails on any feature that SOW-23's table found unused behind the critical and high findings:
  - `astro:assets`, `<Image>` or `<Picture>`;
  - an `.avif` file;
  - `output: 'server'` or `'hybrid'`, or an adapter;
  - `define:vars` beyond `src/pages/visual-lab/index.astro`.

  Its self-test catches 6 of 6 planted exposures.
- **`src/visuals/katex-trust.test.ts`** proves the vendored `Equation` trusts `\htmlClass` only. The six other trusted commands render as KaTeX's error text, never as live markup. The detector reads attributes only and is self-tested with trust on.

**Gate at the exact head:** `make verify` exit 0, 98/98 tests.

## 2. The steward's "Prof Rod readers v3"

The operator pasted it in chat. It is marked PROPOSED, for the operator's approval before it lands as canon, and it is not yet committed anywhere ZBS can read.

**What it changes for the studio:**

- **The profiles.** Its §0 to §3 give the frontier-lab member-of-technical-staff profiles in full: shared destination, background, trigger, what each reader knows and doesn't, the one question every lesson must answer, trust tells and bounce triggers. Its §6 is written for this studio.
- **Option (B) is now the path** for the SOW-24 question. When the operator approves v3 and it lands on profrod-site, the studio snapshots v3's §1 to §3 into `audiences.json` version 2, with that commit as its source.
  - This replaces both (A)'s unfrozen ruling draft and the retired v1.
  - Every Prof Rod review then goes stale. No re-review happens until the operator asks.
  - ZBS writes nothing on profrod-site (charter §3.2).
- **For the studio's shows,** §6's table is recorded as the steward calls it: hypotheses to test, not facts.

**Two observations for the operator, on SOW-26's side (the library):**

- **§5 matches what the library already enforces.** Animated values are computed; there is one mechanism per scene; the equation matches the picture term by term.
- **One difference.** §5 says "Lucy and her customers carry the story". The library's 30 visuals are set with Mator (14 mentions), Quackster (10) and Prof Rod's café (5), none with Lucy. Whether Prof Rod visuals move to Lucy's shop is the operator's call.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
