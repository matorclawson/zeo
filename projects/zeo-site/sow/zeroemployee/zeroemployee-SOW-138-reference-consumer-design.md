---
sow: zeroemployee
project: zeo-site
rev: eh
n: 138
schema_rev: 17
created: 2026-10-16
updated: 2026-10-16
supersedes: eg
requested_by: "Architect ans_50ebe14cc8c62f61 continue next unit; ans_974a4b5eafbc1f5c continue"
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeroemployee/og-quality-records-20261016
work_repo: matorclawson/dt-publication-platform
work_worktree: /Volumes/AIPEMedia1/code/ducktyper-ai/dt-publication-platform
branch: zeroemployee/reference-consumer-design-20261016
last_host: Mac-mini.local
last_head_sow_repo: 382a3b5d560803160c254d8836ea39ec45968080
last_head_work_repo: 3f3aa2e4b8a1e326d820102d5fcfae8d4990e3c8
issue_first: true
restaufwand: 1
done_when: "Bounded static reference-consumer/native-adapter design reviewed; precise dependency and port-shape proposal accepted before implementation."
next_three_acts:
  - "Review exact design and source mapping with Architect and affected site maintainers."
  - "Agree exact native option/parser/decoder shapes and dependency plan before adding tools or implementation."
  - "Build bounded reference fixture after acceptance; retain independent real HTML/image/XML and browser checks."
ledger:
  - claim: reference-consumer-native-design
    state: PROGRESS
    commit: 3f3aa2e4b8a1e326d820102d5fcfae8d4990e3c8
    done_when: "Design/dependency boundary accepted for implementation."
    check: "Design only; five source snapshots compared to named Git blobs, git diff --check passes; no execution or adoption claim."
---

# SOW138 next bounded platform design on fork

Read both Architect p2 messages without reply; continue next unit while PR1 signing waits on operator step2i and Council config. Kept PR1 branch at3a09; new separate source branch only adds design note. Core and integration/runtime/tests unchanged. Mapped actual Rasa casebook/SEO/OG/dynamic-sitemap behavior and ProfRod publication-adapter qualification, with fixed source heads and matching source hashes. ProfRod candidate still targets historical98f8245 core and requires requalification. No site write, dependency installation, fifth implementation API, new ready PR or production action.

Design specifies independent source expectations, actual Astro HTML/image/XML outputs, explicit native ports and limits, immutable local filesystem custody, parser/decode failures and privacy controls, with separate browser acceptance for an island. Static-only first support refuses SSR/hybrid; Rasa request-time clock/cache/sitemap stay site-owned. Precise dependency and native contract shapes need review before implementation. Historical fixture versions are not a new distribution plan. This unit is a proposed boundary, not completed adapter code. Pending SOW137 guard review/admission remains distinct; no earlier source approval transfers here.
