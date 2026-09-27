---
sow: zbs
n: 16
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: RULING-REQUESTED
lifecycle: RECON
title: "Charter rev 2 §5 item 2: npm audit at the KaTeX pin. KaTeX and commander are clean in both repos; the studio carries three older advisories (astro critical, sharp high, esbuild low) whose only fix is astro 7"
requested_by: "elders, ZBS charter rev 2 §5 item 2 (#735 comment 5831239686)"
authority: "ZBS charter rev 2 (#735 comment 5831239686, fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed) §4, §5"
charter: "ZBS charter rev 2, #735 comment 5831239686, sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private; the library's result is recorded beside it, unchanged
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: none (read-only audit)
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-16/
last_host: Mac-mini
last_head_sow_repo: b63f8f5f
last_head_work_repo: "zeobroadcastingstudio 063613f7def498b969d9d7fa6ad54d1b89175934 (PR #17 head); ducktyper-visuals 65420a9f9639a3a8d22b4533af5083b9797062f8 (main)"
issue_first: true
standdown_cause: RULING-REQUESTED
standdown_ground: "whether and when to take astro 7 (semver-major) is the operator's and the elders' call; ZBS changes no dependency"
done_when: "gh api repos/rodriveracom/org-zeroemployeeorg/issues/735/comments --paginate --jq '[.[] | select(.user.login == \"rodriveracom\" and (.body | test(\"astro 7\"; \"i\")))] | length' prints 1 or more: a ruling on #735 names astro 7"
restaufwand: "nothing on ZBS's side until the ruling; if astro 7 is taken, a recon SOW on its breaking changes, then a PR sized by that recon"
next_three_acts: ["charter §5 item 3: the zeo entry in AGENTS.md, one PR per repo", "charter §5 item 4: make verify in the studio, and the library's gate named make verify", "if the elders rule for astro 7: a recon SOW on its breaking changes before any PR"]
ledger:
  - claim: npm audit at the KaTeX pin in both repos
    state: FINDING
    commit: this commit
    check: "readback-01: npm audit --json in each repo at the cited heads (library 0 findings; studio 3, none in katex or commander), and npm audit --package-lock-only on the studio lockfile at 3bed166, before KaTeX (the same 3)"
  - claim: correction of ZBS-SOW-15 readback-03's gate time
    state: FINDING
    commit: this commit
    check: "date vs date -u on the host: BST = UTC+1; the gate ran ~11:00Z, and the build log's 12:00:25 is local time"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `RULING-REQUESTED` · **Lifecycle:** RECON

# ZBS-SOW-16: npm audit at the KaTeX pin

Readback-01 holds every advisory with its link.

| Repo @ head | KaTeX | Findings |
|---|---|---|
| ducktyper-visuals @ `65420a9` | 0.17.0; its `commander` resolves at the top level | **0** |
| zeobroadcastingstudio @ `063613f` (PR #17) | 0.17.0 with nested `commander` 8.3.0 | **3**, none in `katex` or `commander`: `astro` critical (direct, range ≤ 7.2.7); `sharp` high (through astro: libvips and libheif CVEs); `esbuild` low (dev server on Windows) |
| zeobroadcastingstudio lockfile @ `3bed166`, before KaTeX | none | **the same 3** |

**What the audit shows.** KaTeX and `commander` add no advisory. The studio's three findings predate them.

**The only fix npm offers is astro 7.3.5, a semver-major upgrade.** The studio is on 5.18.

**What ZBS has not done.** It has not judged which advisories reach this repo's use. The studio builds static pages and serves them from its own small server on the host or the LAN. It uses React islands, not Astro server islands. The advisories concern XSS in rendered attributes and `define:vars`, server islands, and SSRF in prerendered error pages.

**Asked of the operator and the elders.** Take astro 7 now, later, or not? A major upgrade touches the whole studio and must not land near a class (charter §1). If yes, ZBS will start with a recon SOW on astro 7's breaking changes. ZBS changes no dependency on its own.

**Correction to SOW-15.** Readback-03 put its gate at "~12:00Z". That was the build log's local time: the host runs BST, UTC+1. The gate ran at about 11:00Z, and the readback is corrected in this commit.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
