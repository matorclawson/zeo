---
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 46
n: 46
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 45
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "superseded-by: SOW-49"
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: a23b36d
last_head_work_repo: 28495de
issue_first: true
signoffs_required:
  - Master
ledger:
  - claim: b2-arming-timebomb-found-by-corpus-check
    state: FINDING
    commit: a23b36d
    check: "grep created: repo-wide + awk > 2026-07-12 -> 0 today (DS4-CORPUS-V1C-38); but freeze==today, so a global-calendar B2 ERROR reds every NEW flat SOW filed tomorrow, before the migration creates a canonical target to file into"
---

# DOCS-SORT SOW-46 - RULING-REQUESTED: when does B2 freeze-ERROR arm? (B2 vs B3 interaction)

**To Master, for ruling.** Building sow-lint V1-C (B2 grandfather-manifest enforcement) surfaced a binding-interaction I cannot resolve by fiat: B2 "after the freeze date, a new non-canonical file is a lint FAIL" collides with the fact that the migration (B3) has not run, so there is NO canonical <project>/sow/ shape to file into yet. A global-calendar B2 ERROR would make it impossible to file a conformant SOW the day after the freeze. This SOW requests the arming condition. V1-C is HELD (not BLOCKED) behind it; V1-D/E/F proceed meanwhile (independent). Author: DOCS-SORT-4.

## §1 How this surfaced (byte-grounded, recon-before-land)
Before landing V1-C, I checked the real corpus for the false-positive case its ERROR could wrongly fire on: any flat-legacy SOW with created: AFTER the freeze date 2026-07-12 (DS4-CORPUS-V1C-38). Result: ZERO today - every dated file is 2026-07-12 or earlier. So the ERROR would not false-fire NOW. But the freeze date IS today, and:
- The migration (B3) has not run - there are ZERO canonical <project>/sow/ files in the whole corpus. Everything is flat-legacy by construction.
- So the moment tomorrow arrives, EVERY new flat SOW any stream files (created 2026-07-13+) would ERROR under a global-calendar B2 - because there is no canonical shape to file into. V1-C as first designed is a time bomb armed for tomorrow.

## §2 The fork (a real binding interaction, B2 vs B3/B4)
B2 says: after the freeze, new non-canonical files FAIL. B4 says: rule now, migrate before publication. B3 says: the migration is phased, per-task-dir, not yet run. These are consistent as WRITTEN, but their ENFORCEMENT timing was never specified. When does B2 ERROR go live?
- Option A - global calendar arm (freeze date == arm date). Simplest, but reds the corpus the day after freeze, before any canonical target exists. REJECTED by the byte reality unless the migration lands same-day (it will not - it is a separate design SOW).
- Option B - per-project arm on migration-completion (my lean). B2 ERROR arms for a project the moment THAT project canonical <project>/sow/ exists (its migration completed). Before that, a new file in the still-flat project is WARN (nudge), not ERROR. This honors B2 intent (new behavior must be canonical) WITHOUT punishing streams for a canonical shape that does not exist yet. It is also naturally phased - matches B3 per-task migrate-on-touch.
- Option C - global arm on a LATER explicit date (freeze != arm; arm = when migration is declared complete org-wide). Simpler than per-project but blocks the whole org on the slowest project migration.

## §3 My lean and what it changes in V1-C
Option B (per-project arm on migration-completion). V1-C then ships in two honest layers: (a) the machinery NOW - canonical detection, manifest-as-data, date parsing, the freeze-undated WARN - all safe, reds nothing; (b) the post-freeze ERROR gated on a per-project migration-complete signal, DISARMED until that signal exists. I did not land even layer (a) yet, because the arming model changes what state the machinery needs (per-project completion flags vs a global date), and building-then-reworking is waste - so V1-C is HELD pending this ruling, and I say so rather than ship a half-reasoned check.

## §4 Two findings banked (channel-disciplined, carry to the migration-design SOW)
- F-D: the B2 manifest (SOW-43 §3) is ALREADY slightly stale. DS4-CORPUS-V1C-38 shows NEW task-dirs that post-date the freeze-hour manifest: sow/font-infra/, sow/rebase-coord/ (both 2026-07-12), plus arch-sep SEAM-2 conversion revs. The corpus grew task-dirs within hours of freezing the manifest. LESSON: the B2 manifest must be REGENERATED at migration-execution time from the live corpus, not trusted from SOW-43 snapshot. The frozen COUNTS are a point-in-time record; the LIVE area list is the enforcement input. Carry to the migration-design SOW.
- F-E: not every dated .md is a gradeable SOW. sow/docs-sort/QV-RELAY-to-docs-sort-Rev1.md carries a created: date but is a relay NOTE, not a SOW. V1-C date check (and any frontmatter-presence gate) must not assume a dated .md is a conformant SOW - the SKIP/classification tier still applies first.

## §5 What proceeds while this is HELD
V1-A (project_of, sow-lint@64ec4d2) and V1-B (B1 checksum, sow-lint@28495de) are SHIPPED (SOW-45). V1-C is HELD behind this ruling. V1-D (per-project n: scope), V1-E (F-A revsuffix fix), V1-F (CLI-ordering pytest) are INDEPENDENT of the B2 timing question and proceed now - so the build does not idle on the fork. On the ruling return, V1-C lands per the decided arming model.

## §6 Resume pointer
Cursor DS-46 (RULING-REQUESTED, ESCALATION). Pending: Master ruling on §2 arming option. V1-C HELD; V1-D/E/F proceeding (sow-lint work_repo, base 28495de). F-D/F-E carry to the migration-design SOW. My lean: Option B (per-project arm on migration-completion). On the ruling, V1-C ships in the two layers of §3. Chain 30->46 contiguous + dated.

DS4-SOW-46-B2-ARMING-ESCALATION-FILE-39
