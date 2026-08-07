---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 10
n: 21
predecessor: quackverse-repo-hygiene-SOW-20-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev10.md
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 9
status: RULING-REQUESTED
resolved_by: "ruling: RULING-111"
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 98cb904
last_head_work_repo: 29b34eea
ledger:
  - claim: e501-contracts-23-classified
    state: FINDING
    commit: 29b34eea
    check: "RH2-E501-CONTRACTS-02 read all 23 E501 lines in contracts/. Classification: 4 tooling-generated # exports banner lines (QV-LLM stamp, same 585-file system as Rev 9), ~14 string-literal lines (Pydantic Field description= and f-string validation messages), 5 docstring-prose lines, 1 hex-checksum test-vector literal. Only the 4 generated-banner lines are a genuine fork; the other 19 are unambiguous hand-fixes. Verified by reading the bytes, not guessed from codes."
---
# SOW — Repo Hygiene Baseline (Rev 10 — RULING-REQUESTED: E501 batch shape + generated-banner handling)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 9

> Authored against schema_rev 12. E501 recon (Master-cleared) is done for the contracts area — the shape-proving first area. Reading the 23 lines surfaced one genuine fork (the tooling-generated banner lines) and one batch-shape decision that is Master's to make, not the operator's and not mine unilaterally. Filing both for ruling. The mypy fork (Rev 9: A vs D, B+C eliminated) remains OPEN and independent of this. No E501 edit applied yet — recon only.

## The contracts E501 classification (23 findings, all 23 lines read — RH2-E501-CONTRACTS-02)
| Class | Count | Files | Fix strategy |
|---|---|---|---|
| Tooling-generated `# exports:` banner | 4 | contracts/__init__.py:5 (150), artifacts/__init__.py:6 (94), capabilities/contract.py:6 (92), common/__init__.py:6 (150) | THE FORK — see below |
| Pydantic `description=` / f-string message string literals | ~14 | manifest.py (54,300,348,374,410,416,420), refs.py (182,291), error.py:56, result.py:96,112, enums.py:68, demo/_impl.py:99 | implicit string-concat split inside the parens, behavior-identical |
| Docstring-body prose | 5 | manifest.py:137, result.py:45,47,48 | wrap prose at 88 (safe, inside triple-quote) |
| Hex-checksum test-vector literal | 1 | refs.py:274 (a 64-char sha256 example) | # noqa: E501 with reason (splitting a hash is worse than the long line) |

## THE FORK — the 4 generated `# exports:` banner lines
These are `# exports: CapabilityStatus, LogLevel, ...` comment banners emitted by the same QV-LLM tooling that stamps 585 files (Rev 9 finding). Hand-wrapping them is the WRONG lever, exactly per the stray-__init__ lesson: if the generator re-runs, my wrap is overwritten AND the E501 returns. This is the same CLASS as N999 (Master pre-ruled: generated/structural -> ignore-with-reason, don't hand-fix). Options:
- **F-a: per-file/per-pattern ignore in config.** Add the generated-banner lines to ruff `per-file-ignores` or an E501 exclusion scoped to the banner, with a written reason ("QV-LLM generated export banner; length is tooling-owned, not hygiene"). Durable against regeneration. My lean.
- **F-b: `# noqa: E501` inline on each banner line.** Simpler, but the generator may not preserve the noqa on regeneration (unknown — would need to check the stamper), so it may not be durable.
- **F-c: route to whoever owns the QV-LLM stamper** — the real fix is the generator emitting <=88-char banners or its own noqa. File as a finding to that owner (repo-restructure or a tooling charter).
Recommendation: F-a now (scoped ignore-with-reason, unblocks the gate durably) + F-c as the real-fix finding (generator should own its line length). Do NOT hand-edit generated lines.

## THE BATCH-SHAPE DECISION (Master's to rule)
This is the shape-proving first batch of Stage-3 E501 (612 total, contracts is 23). Two shapes:
- **Shape-1: prove the loop on ONE clean file first — envelopes/result.py (5 findings: 3 docstring + 2 string, no banner, no hash).** Smallest clean proof of the (file,rule) set-diff + ruff-format-after + collect-only-inert loop before scaling. Lower blast radius; one extra commit.
- **Shape-2: whole contracts area in one batch — 19 hand-fixes across 8 files + defer the 4 banners to the fork ruling.** Fewer commits, but a messier first proof (8 files at once) right where §9 degradation is a risk.
My lean: Shape-1 (prove clean on result.py, then scale to the rest of contracts), because this is the FIRST Stage-3 batch and proving the mechanics small is worth one extra commit — the gate method is the thing to get right before volume. But this is a method call across the whole Stage-3 grind, so I hand it to Master rather than decide it or ask the operator.

## What I need from Master
1. **Batch shape** — Shape-1 (result.py first) or Shape-2 (whole area)? Sets the pattern for all 612.
2. **Generated-banner handling** — ratify F-a (scoped ignore-with-reason) + F-c (finding to stamper owner), or rule otherwise. Applies wherever the QV-LLM banner trips E501 across the whole tree, not just contracts.
3. (Carried) **mypy fork** — Rev 9's A-vs-D still open; independent of the above.

## Method reminder I am holding (for the batch when ruled)
(file,rule) set-diff keyed NEVER raw count; ruff format after any touch; collect-only vs /tmp/rh-collect-before.txt inert; string-concat splits preserve the exact string byte-for-byte (spaces at split points); edits content-matched not line-numbered (bottom-up within a file so earlier fixes don't shift later anchors); one area (or file) per commit.

## Resume pointer (ONE LINE)
chore/repo-hygiene at 29b34eea; E501 contracts 23 CLASSIFIED (4 generated-banner FORK + 14 string + 5 docstring + 1 hash); awaiting Master on (1) batch shape Shape-1 result.py-first [my lean] vs Shape-2 whole-area, (2) generated-banner handling F-a scoped-ignore [my lean] + F-c stamper-finding; mypy fork Rev 9 A-vs-D still open; no E501 edit applied yet recon only; 335 mypy held. last_head_work_repo 29b34eea last_head_sow_repo 98cb904.
