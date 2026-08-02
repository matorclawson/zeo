---
sow: docs-sort
project: governance-layer
rev: 28
n: 28
schema_rev: 11
created: 2026-07-11
updated: 2026-07-11
supersedes: 27
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: 1c9baed
last_head_work_repo: d62f4a06
issue_first: true
ledger:
  - claim: skill-synced-to-rev11-plus-dated-version-header
    state: SHIPPED
    commit: sovereignagents-platform@d62f4a06
    check: "DS2-SKILL-REV11-COMMIT-20 dogfood: a SOW carrying n: and schema_rev: 11 was accepted by sow-lint v0 rc 0 (v0 TOLERATES the Rev-11 fields; ENFORCEMENT is Impl-B). Skill now teaches n:/schema_rev: (frontmatter example + explainer blockquote + before-you-file item) and carries a dated 'Teaches CLAUDE.md Rev 11 - synced 2026-07-11' header. Behavioral: the format the skill teaches lints clean and v0 does not choke on the new fields."
---

# DOCS-SORT · Impl-A · SOW-authoring skill synced to Rev 11 (+ dated version header)

**Created:** 2026-07-11 · **Last-updated:** 2026-07-11 · **Status:** `SHIPPED` (skill at platform d62f4a06, unpushed; awaits Master push clearance)

> First of the three implementation SOWs on the Rev 11 ruling (Master). This one is `work_repo: sovereignagents-platform` — the skill lives there. Impl-B (linter checks -> sow-lint) and Impl-C (field defs -> sows) are separate single-work_repo units, addressed below.

## What shipped (platform d62f4a06)
The SOW-authoring skill (`docs/authoring/sow-authoring-SKILL.md`) synced to Rev 11, +7 lines, targeted anchored patch (DS2-SKILL-REV11-EDIT-19):
- `n:` and `schema_rev:` added to the frontmatter example.
- An explainer blockquote defining both (n: = disk-checked identity number; schema_rev: = the CLAUDE.md Rev authored-against, era-aware + STALE-SCHEMA).
- A before-you-file checklist item.
- A **dated version header** — `Teaches CLAUDE.md Rev 11 · synced 2026-07-11` — the Q3 currency stamp, so a reader can tell at a glance whether the loaded skill is current.

## Why content-sync and version-header are ONE unit (not scope creep)
A version header stamping "Rev 11" onto Rev-9/10 content would be the exact stale-header LIE the header exists to expose. The header is only honest if the content it dates actually is Rev 11. So syncing the fields and stamping the header are one coherent act on one work_repo, not two.

## The check (behavioral, not presence)
DS2-SKILL-REV11-COMMIT-20 linted a SOW carrying `n: 1` + `schema_rev: 11` against sow-lint v0: accepted rc 0. That proves v0 TOLERATES the new fields (it will not reject a Rev-11 SOW today) — necessary before this skill can tell every stream to write them. Enforcement (n: matches filename, fresh increment, schema_rev era-grading, STALE-SCHEMA) is Impl-B's job in sow-lint; today's claim is tolerance + the skill teaching the format, and that is what the check proves.

## Dogfood note (n: discipline eating itself)
This SOW's own number was computed by reading `sow/docs-sort/` off disk and incrementing the max — not hardcoded — which is the very `n:`/filename discipline Rev 11 landed. And this SOW carries `n:` + `schema_rev: 11` in its own frontmatter: DOCS-SORT SOWs are Rev-11-conformant from here.

## The other two implementation SOWs
- **Impl-C (field defs -> sows): ALREADY LANDED.** The `n:`/`schema_rev:` field DEFINITIONS are in canonical CLAUDE.md §14 as of the Rev 11 promote-and-snapshot (sows 496c6c6, recorded by SOW-27). No separate code change remains on the sows side; Impl-C is complete-by-Rev-11-land, recorded here rather than as a redundant SOW.
- **Impl-B (linter checks -> sow-lint): CHARTERED, not built this session.** The n:/schema_rev: enforcement is real Python + tests (filename-off-disk parse, fresh-increment check, era-aware grading, STALE-SCHEMA flag). Writing it at the tail of a long session risks the degraded-code failure §9 warns about. It is chartered to DOCS-SORT-3 in the handover SOW that follows — with the design specified — so it lands fresh, not tired.

## Resume pointer
Cursor Impl-A SHIPPED (platform d62f4a06, unpushed). NEXT in chain: the governance-self-conformance fold SOW (Rev 12 proposal — Master ruled) → the handover SOW chartering Impl-B + compiling chain-state for push clearance. Skill teaches Rev 11; canonical Rev 11 landed (sows 496c6c6); sow-lint still v0 974fce4 (Impl-B upgrades it). §OWED #2 (board) HELD on Sparring.

DS2-SOW-IMPLA-FILE-21
