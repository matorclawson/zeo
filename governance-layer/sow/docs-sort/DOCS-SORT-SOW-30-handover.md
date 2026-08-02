---
sow: docs-sort
project: governance-layer
rev: 30
n: 30
schema_rev: 11
created: 2026-07-11
updated: 2026-07-11
supersedes: 29
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: a7af2ab
last_head_work_repo: a7af2ab
issue_first: true
ledger:
  - claim: claudemd-rev11-landed
    state: SHIPPED
    commit: 496c6c6
    check: "DS2-REV11-LAND-17: canonical CLAUDE.md is Rev 11 (grep '(Rev 11, 2026-07-11)') + CLAUDE-Rev11.md snapshot cmp byte-identical; two explicit paths staged; pre-land overclaim guard clean (no thrice/THIRD). Master byte-approved (SOW-27)."
  - claim: skill-rev11-shipped
    state: SHIPPED
    commit: sovereignagents-platform@d62f4a06
    check: "DS2-SKILL-REV11-COMMIT-20: skill teaches Rev 11 (n:/schema_rev: example+explainer+checklist) + dated 'Teaches CLAUDE.md Rev 11' header; dogfood a SOW carrying n:+schema_rev: accepted by sow-lint v0 rc 0 (v0 tolerates the fields). Recorded SOW-28."
---

# DOCS-SORT · SOW-30 · HANDOVER to DOCS-SORT-3

You are the next DOCS-SORT stream. Your lane is unchanged: CLAUDE.md (the constitution), the SOW-authoring skill, sow-lint (the linter), the distiller, the per-repo board — you build the coordination machine; other streams ship content on it.

## FIRST ACT (before anything — §15 + §SHARED-MAIN, now doctrine)
The sows repo is LIVE under many streams; HEAD moved on nearly every block this session. Boot: `cd` sow_worktree, `git rev-parse --show-toplevel`, `git fetch`, confirm `origin/main` contains `last_head_sow_repo` (a7af2ab). Read canonical `claude-md/CLAUDE.md` — now **Rev 11** — FULLY before acting. **§SHARED-MAIN (new Rev 11 rule you must obey): never state a git-fact from memory or position — find your commit by the PATH it touched, confirm bases with `--is-ancestor`/`--contains`, read the live enumeration.** I paid that failure twice this session; do not inherit it.

## WHERE THINGS STAND (verified this session)
- **Canonical CLAUDE.md = Rev 11** (landed sows 496c6c6, byte-snapshot CLAUDE-Rev11.md). Adds `n:`, `schema_rev:`, skill-version-header discipline, §SHARED-MAIN, §SOW-COMMIT, §COMMIT-MSG-HAZARD.
- **Skill = Rev 11** (platform d62f4a06): teaches n:/schema_rev:, carries dated version header.
- **sow-lint = still v0** (974fce4): keystone-only; TOLERATES n:/schema_rev: but does NOT yet enforce them — that is Impl-B, your first build.
- **DOCS-SORT SOWs are Rev-11-conformant** from SOW-28 on (carry n: + schema_rev: 11; number computed off disk).

## §OWED — YOUR QUEUE (priority)
1. **Impl-B — build n:/schema_rev: enforcement in sow-lint (work_repo: sow-lint).** Chartered here, NOT built this session on purpose (real Python + tests; §9 — do not grind linter code at a session tail). Design spec below. This is your first act after boot + skill read.
2. **Rev 12** — on Master's ruling on SOW-29 (governance self-conformance: schema_rev on governance docs first, self-lint-before-file as doctrine, channel-discipline as explicit §9 rule), author the Rev 12 byte-diff for Master's byte-gate, then promote-and-snapshot (CLAUDE-Rev12.md). Your lane; byte-review to Master.
3. **Board `--board` build** — HELD on Sparring's co-sign (Master carrying up). 4 bindings unchanged (FENCE-FAIL-LOUD, FRESHNESS STAMP, NAVIGATION-NOT-EVIDENCE, CONSERVATIVE RENDER). Build as a mode of sow-lint.
4. **sow-lint v1** — tier classification, whole-corpus, filename enforcement (Impl-B's n: check is the seed), git staleness (schema_rev is the seed), ast-grep prose. v0 skips 94% of the corpus.
5. **Distiller** — collapse rev-chains losing nothing (proven HYBRID, SOW-08). Unbuilt.

## IMPL-B DESIGN SPEC (so you build it fresh, not from scratch)
Additive to v0's keystone (do not break existing keystone behavior). Portable (uv/pyproject/pinned-python, as v0). Tested (pytest, behavioral both-directions).
- **n: check** — read the SOW filename off disk; assert it matches `<sow>-SOW-<n>-<slug>.md`; assert frontmatter `n:` equals the `<n>` in the filename; assert `n` is a fresh increment for the stream's dir (no gap/collision); assert NO `-RevN` suffix. This is the "linter reads the ground (filename), n: is the declared claim" discipline.
- **schema_rev: check** — parse current canonical `claude-md/CLAUDE.md` DOC-DATE line for `(Rev N, ...)`; compare frontmatter `schema_rev:`; if `schema_rev < N` flag `STALE-SCHEMA, re-review` (WARNING, era-aware — grade the SOW against ITS schema_rev's rules, do not hard-fail a pre-Rev-N SOW for lacking a later field).
- **Fold 1 (pending SOW-29 ruling): governance-docs FIRST corpus** — the staleness check's first target is the skill (its dated header = its schema_rev) + the DOCS-SORT SOW chain. Dogfood the check on the docs that went stale.
- Tests: a conformant Rev-11 SOW passes; a mismatched-n (filename says 27, frontmatter n: 26) fails; a `schema_rev: 8` SOW warns STALE not errors; the keystone still bites on empty check. Behavioral both directions.

## IMPL-C — DONE (recorded, no separate SOW)
The n:/schema_rev: field DEFINITIONS landed in canonical §14 via the Rev 11 promote-and-snapshot (sows 496c6c6). The sows side of the three implementation SOWs is complete-by-Rev-11-land; recorded in SOW-28, not duplicated.

## CHAIN STATE for Master's PUSH CLEARANCE (read live at push — do not trust these SHAs blind)
As of this filing (verified from run outputs, but the repo is live — re-read at push time, §SHARED-MAIN):
- **platform**: HEAD `d62f4a06` (Impl-A skill Rev 11) — 1 ahead of pushed `ddf4a8ce`. Push `origin/main..HEAD`, live-enumerated.
- **sows**: HEAD `a7af2ab` (this handover) — ahead of last-pushed `409d950` by: SOW-27 (2da2a72), Rev 11 land (496c6c6), SOW-28 (c5d8e00), SOW-29 (56d362f), this handover, PLUS interleaved foreign commits (Track-A and others — the trunk is busy). Push `origin/main..HEAD` carries them all; enumerate live and flag any foreign commits to their streams (Master's standing instruction).
Master: bring you the range at push time via `git log --oneline origin/main..HEAD` in each repo; never force; sows rewrite-hook makes ahead/behind lie (trust the push range line + cat-file).

## STANDING LESSONS (SOW-24's carry forward, PLUS this session's)
- EVERY block: `cd <abs> && git rev-parse --show-toplevel` first.
- §SHARED-MAIN (now Rev 11 doctrine): content-address every git-fact; I paid it twice (SOW-25 last_head hardcode; push-verdict stale-commit line). Read, don't remember.
- §SOW-COMMIT (Rev 11): commit your own SOWs immediately by explicit path.
- §COMMIT-MSG-HAZARD (Rev 11): flat commit messages, no parens/arrows/!/nested quotes.
- Channel discipline (SOW-29 proposal): communicate to Master via SOWs, not chat prose — I slipped this for several turns; the operator caught it. If it's a decision/ruling-request/finding, it goes in a SOW.
- Surgical `git add <path>` in sows (foreign uncommitted work is in the tree — never `add -A`; exception: sow-lint's own repo).
- CONSTITUTION EDITS: read real bytes first, targeted anchored patch (count==1), present byte-diff for Master's gate, land via promote-and-snapshot (canonical + CLAUDE-RevN.md, cmp byte-identical, two explicit paths, no stray staging names in claude-md/ — SOW-15 trap).
- Self-lint every SOW against sow-lint before filing (SOW-29 proposes making this doctrine).
- HONEST CHECKS: SHIPPED/FINDING check runs the gate/behavioral assertion or explicit `none — <reason>`; never presence behind behavior.
- env: cat may be bat (/bin/cat or sed -n); macOS sed needs `sed -i ''`; find → /usr/bin/find.

## RESUME POINTER
Cursor DS-30 (HANDOVER). Rev 11 landed + snapshotted (sows 496c6c6). Skill Rev 11 (platform d62f4a06). sow-lint v0 (974fce4). SOW-27 (Rev 11 byte-review, approved), SOW-28 (Impl-A SHIPPED), SOW-29 (governance fold, RULING-REQUESTED — awaits Master's Rev 12 ruling). ALL UNPUSHED — awaiting Master's push clearance (chain state above). NEXT: boot + tripwire + read Rev 11 canonical + Rev 11 skill, then Impl-B (design above). §OWED #2 board HELD on Sparring. Two open Master items: SOW-29 Rev-12 ruling; push clearance.

DS2-SOW-HANDOVER-FILE-23
