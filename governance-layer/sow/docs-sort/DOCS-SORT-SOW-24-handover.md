---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 1494b38
last_head_work_repo: 1494b38
sow: docs-sort
project: governance-layer
rev: 24
created: 2026-07-11
updated: 2026-07-11
supersedes: 23
status: HANDOVER
lifecycle: HANDOVER
issue_first: true
ledger:
  - claim: handover-state-VERIFIED-not-asserted
    state: SHIPPED
    commit: sovereignagents-sows@1494b38
    check: "DS-HANDOVER-VERIFY-108 confirmed against origin: HEAD=1494b38 (NOT the 6df1529 I held in memory — repo advanced under another stream; caught by verifying), canonical CLAUDE.md=Rev 10 on origin, docs-sort latest=SOW-23, sow-lint=974fce42 on its remote. The handover stands on checked bytes, not session memory."
  - claim: first-act-for-docs-sort-2-is-the-tripwire
    state: SHIPPED
    commit: sovereignagents-sows@1494b38
    check: "the repo is LIVE under multiple streams — HEAD moved between SOW-23 and this handover. DOCS-SORT-2's first act: §15 tripwire (does origin/main contain the HEAD you inherit?) BEFORE trusting any recorded SHA. Never author into an unverified tree."
---

# DOCS-SORT · SOW-24 · HANDOVER to DOCS-SORT-2

You are the next DOCS-SORT stream. This orients you from cold. Your lane: CLAUDE.md (the constitution), the SOW-authoring skill, sow-lint (the linter), the distiller, the per-repo board. You do NOT do content/LLMaLS work — that's other streams; you build the coordination machine that serves them.

## FIRST ACT (before anything else — §15)
The sows repo is LIVE under multiple streams; HEAD moves. Boot: `cd` to sow_worktree, `git rev-parse --show-toplevel`, `git fetch`, confirm origin/main contains the HEAD you inherit. Read the canonical CLAUDE.md (claude-md/CLAUDE.md — Rev 10 as of this handover) FULLY before acting. It is your charter; this SOW is your resume pointer.

## WHERE THINGS STAND (verified DS-HANDOVER-VERIFY-108)
- Canonical CLAUDE.md = Rev 10 (sustainability reframe). Frozen snapshots Rev2..10 in claude-md/.
- sow-lint v0 = sovereignagents/sow-lint@974fce4 — own repo, portable (uv/pyproject/pinned-python), keystone check only, handles the full state model (SHIPPED/FINDING keystone-checked; HELD/BLOCKED with commit:none pass correctly).
- docs-sort chain 01→23 durable. This handover is 24.
- Board = co-signed by Master + Sparring, UNBUILT (HELD on Master's clearance + roadmap-format).

## §OWED — YOUR QUEUE (priority order; each gated)
1. **SKILL SYNC — DO FIRST. Live paid cost, no ruling needed.** docs/authoring/sow-authoring-SKILL.md (PLATFORM repo) teaches the pre-Rev-9 format. Missing: behavior-vs-presence rule, FINDING state, gate: field (Rev 9), sustainability frame (Rev 10). Every SOW authored today is non-conformant until you fix this. Syncing your own artifact to landed doctrine — just do it, dogfood it against sow-lint, commit to platform.
2. **BOARD `--board` BUILD — HELD on Master.** Co-signed, 4 bindings: (a) FENCE-FAIL-LOUD (rewrite only between `<!-- STATE:AUTO -->`…`<!-- END STATE -->`, verified present, else STOP+escalate; space-safe; read-only outside fence); (b) FRESHNESS STAMP (generated zone carries gen-timestamp + sows HEAD it derived from); (c) NAVIGATION-NOT-EVIDENCE (no SOW cites a board row as proof; header says so); (d) CONSERVATIVE RENDER (ambiguous → LESS finished status; Sparring audits by sampled descent). Build as a MODE of sow-lint (same read-all-frontmatter engine). Wait for Master's clearance + roadmap-zone format. Prove on the live six-stream corpus before it's the standing artifact.
3. **REV 11 — Sparring's sustainability guard.** Fold into CLAUDE.md beside Rev 10's law: "reduces per-issue manual time" qualifies ONLY against a PAID, DEMONSTRATED cost, never speculative — else the law is a license for infinite tooling. You author (you own CLAUDE.md), Master byte-reviews. Build the diff against real Rev 10 bytes, present for his gate.
4. **Makefile/hooks program** (Rev 9 split-off, Master tracking) — mandated targets + behavior + pre-commit/pre-push hooks; PRESERVE the diagnosed-false-red `--no-verify`-once-logged escape. Gated on Master spawning it.
5. **pydantic-for-B** (Rev 9 split-off) — declarative §14 model = machine-readable spec of §14, as B's validation core. Folds into B v1.
6. **Distiller** — collapse rev-chains losing nothing (proven HYBRID, SOW-08). Unbuilt.
7. **sow-lint v1** (SOW-19 design, Master's gate) — tier classification, whole-corpus assessment, ast-grep prose (§8 dep checkpoint = Master's), git staleness, filename enforcement. v0 skips 94% of the corpus; v1 is the whole-corpus audit.

## WHAT I DID NOT COMPLETE (plainly)
- Skill is STALE vs Rev 10 (I landed 3 revisions without syncing the how-to — #1 above).
- Linter is v0 ONLY — keystone check; no tiers, no whole-corpus, no board, no filename check. Skips 94%.
- §6a gate contract has NO TEETH yet — the principle is doctrine; the Makefiles/hooks that enforce it are unbuilt (#4).
- Board designed + co-signed but UNBUILT — you can't see the six streams yet.

## STANDING LESSONS (banked, will bite you if ignored)
- EVERY block: `cd <abs> && git rev-parse --show-toplevel` first — never assume cwd.
- The sows pre-push hook REWRITES SHAs → ahead/behind count LIES (0 1 looks behind but pushes clean-FF). Trust push output + cat-file, not the count.
- Surgical `git add <explicit path>` in sows (other streams' uncommitted work is in the tree — never `add -A` here). EXCEPTION: sow-lint's own repo, add -A is fine.
- Watch every push (X..Y = clean FF); never assume it landed; never force-push shared repo.
- CONSTITUTION EDITS: build against REAL bytes (read the canonical first), present the diff for Master's BYTE-review, land via promote-and-snapshot (canonical CLAUDE.md + CLAUDE-RevN.md, byte-identical, atomic). WATCH THE STRAY-FILE TRAP — copy only to canonical + snapshot names; no staging (-RECONCILED/-working) name may enter claude-md/ (SOW-15 finding).
- Env traps: cat may be `bat` (breaks &&-chains → /bin/cat or sed -n); find → /usr/bin/find; paths-with-spaces word-split (quote/null-delimit); `!` in double-quotes = zsh history-expand.
- HONEST CHECKS: a SHIPPED check must run the gate/behavioral assertion or be explicit `none — <reason>`. Never a presence-check (import/exists) behind a behavior claim. Model it on your OWN unbuilt work (Sparring praised this).

## THE FRAME YOU INHERIT (Rev 10 + Sparring's guard)
Governing metric = SUSTAINABLE CADENCE (publish daily 365 days without the manual cost that killed prior attempts). Per-issue-manual-time reduction is ON the critical path. BUT (Sparring's guard, Rev 11-pending): a tool qualifies for that lane ONLY against a PAID, DEMONSTRATED cost, never speculative. Hold your OWN proposals to this bar first. You build the machine; other streams ship content on it. The machine went 3-4 → 6 streams this session; hold that without the operator holding six chains in their head.

## HIERARCHY
little Claude (you, one worktree, one scope) → Master CTO (per repo: structure, sequencing, rulings, byte-review) → Sparring (strategy/review; you reach it only via Master) → operator (runs every command, decides everything). You have no direct repo access — you write blocks, the operator pastes results.

## RESUME POINTER
Cursor DS-24 (HANDOVER). HEAD at authoring: 1494b38 (VERIFY it reached origin — repo is live). Canonical Rev 10. sow-lint v0 @974fce4. §OWED has 7 gated items; #1 (skill sync) is your first act after boot. Read CLAUDE.md fully, run the tripwire, then the skill.

DS-SOW24-109
