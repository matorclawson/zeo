---
sow: T-6
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: T-6-SOW-1-archaeology-recon.md
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 87703cb
last_head_work_repo: 87703cb
carry_forward:
  - "IR consolidation of overlays/paperAnchor into a unified schema, named a 'T14' concern and never mentioned again in any later document in this chain (projects/ducktyper/sow/T-6/T6_SOW_phase-e2-paper-anchor.md:374)"
  - "typescript-eslint parserOptions.projectService migration, flagged as the fix for a whole false-positive lint class but explicitly deferred to its own branch and never picked up in this chain (projects/ducktyper/sow/T-6/T6-HANDOFF-SOW.md:194-197)"
  - "normalize-stickers: sticker-image needs a source-file convention someone must specify (source location, source-to-file mapping, transform to anchors/<cacheKey>.png); flagged DEFERRED-NEEDS-A-DECISION twice and never decided or restated in the final document, even though sticker-image itself is carried forward untouched by the source-card pivot (projects/ducktyper/sow/T-6/T6-HANDOFF-SOW.md:225-232)"
  - "the SSR->PNG render contract (@sa/image ssr/renderBrandPrimitive, Playwright vs resvg) and the current overlayCacheKey/04-resolve signature are pinned as required pre-work before cutting SC-1, and neither has been run inside this chain — the chain stops with this recon still pending (projects/ducktyper/sow/T-6/T6-source-card-SOW.md:335-346)"
  - "the operator-accepted authenticity/impersonation risk (a hand-authored card can look screenshotted from a real outlet with no provenance requirement) is recorded as a conscious standing choice with no guardrail, flagged for revisit if cards ever leave first-party episodes (projects/ducktyper/sow/T-6/T6-source-card-SOW.md:503-508)"
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'T14' projects/ducktyper/sow/T-6/T6_SOW_phase-e2-paper-anchor.md → hit at line 374; grep -n 'T14' projects/ducktyper/sow/T-6/T6-source-card-SOW.md → no match"
    gate: "none — recon citation re-grep, not a project verify gate"
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep -i T-6 → currently invisible (pre-schema, no numeric n:); after this pair lands, expect a numeric LATEST and status HELD"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — T-6 (`phase-e2-paper-anchor` → source-card pivot)

The chain is five pre-schema documents recording T6: an episode-visuals overlay pipeline (spine
+ `paper-anchor`/`sticker-image` primitives) that shipped and went green end to end (T6-1..T6-9),
then was judged inadequate by the operator mid-session — a shrunk arXiv screenshot is unreadable
on a 9x16 frame — and repointed at a new, unshipped mechanism: rendering authored-YAML "source
cards" (`arxiv`/`x` presets) instead of screenshotting. True content order (git birth order is a
single tied commit across all five files and does not resolve it; see the recon for the full
chain of internal supersession citations): `SOW-T6.md` → `T6_SOW_phase-e2-paper-anchor.md` →
`SOW-T6-status-handoff.md` → `T6-HANDOFF-SOW.md` → `T6-source-card-SOW.md`.

Status is **HELD**, not CLOSEOUT, because the chain's own tail is a live redefinition of the
stream's goal with nothing yet shipped against it: `T6-source-card-SOW.md`'s own status table
marks every `SC-1`..`SC-5` tarball `todo`/`next`, and the document says outright to "build
nothing" until a named pending recon (the `@sa/image` SSR→PNG contract) returns — a recon this
chain never records as having run. No ruling ever touched this stream (`zeo --inbox T-6`: 0 open/
answered/resolved), so this is not BLOCKED in the doctrine sense either — it is a chain that
simply stopped mid-plan, ownerless, waiting on the next session's recon-then-build.

Full findings, all citations, the birth-order chain of supersession claims, the dropped-idea grep
evidence, and the unresolved Decision-A history: `T-6-SOW-1-archaeology-recon.md`.
