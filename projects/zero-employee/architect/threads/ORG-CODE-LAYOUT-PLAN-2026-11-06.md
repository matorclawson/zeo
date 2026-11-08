**Created:** 2026-11-06 · **Last-updated:** 2026-11-06 · **Status:** ACTIVE

# Code layout: one home per repo

Operator's rule: under `/Volumes/AIPEMedia1/code` only organizations; inside each, one folder per repo holding `main` and `worktrees`. Logical owner decides the organization.

## State, 6 Nov

Done: 29 idle clones moved to `<repo>/main`, log `ORG-ROOT-MOVES-5-2026-11-06.json`.

## Left, by what stands in the way

1. **Live Codex seats in plain clones:** `dt-brandedimage`, `rasa-community`, `rasa-community-benchmarks`, `zeo-site`, `zeoapp`. Next Codex restart. Their waker map entries change too, so the map must read from the chart first.
2. **Live Claude seats in plain clones or seat folders:** `org-architect`, `org-ledger`, `zeoarchitect`, `zeobroacastingstudio-zbs`, `zeoconnect`, `zeocontrolling`, `zeocore`, `zeocouncil`, `zeocreator`, `zeomessenger`, `zeonewsroom`, and the ops seats. A Claude transcript belongs to its folder, so zeo-rescue must prove a move on one seat first.
3. **Seats still on ZeoWork:** 24 panes. They move to AIPEMedia1 under the same step.
4. **Wrong home or split folders:** `zeoconnect-worktrees`, `zeomessenger-worktrees`, `zeocore-worktrees` go inside their repos. `ducktyper-ai/org-zeroemployeeorg` goes to `zeroemployeeorg`. `zeobroacastingstudio-zbs` and `dt-broadcastingstudio` are the same repo. Operator's word, 6 Nov: anything `dt-` belongs to `ducktyper-ai`. `zeocreator` goes to `ducktyper-ai/dt-creator/main`, `zeonewsroom` to `ducktyper-ai/dt-newsroom/main`, and `zeobroacastingstudio-zbs` joins `ducktyper-ai/dt-broadcastingstudio`, one copy only. All three hold live Claude seats, so they move in step 2.
5. **Repos with worktrees but no main:** `dt-animationstudio-assets`, `dt-creator`, `profrod-site`, `org-zeroemployeeorg`, `zeotool`.
6. **Recovery and quarantine folders:** cleaned by proof, not restructured.
