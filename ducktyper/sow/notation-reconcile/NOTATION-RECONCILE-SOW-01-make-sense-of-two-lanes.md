---
sow: notation-reconcile
project: ducktyper
rev: a
n: 1
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: none
status: DRAFT
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: TBD-provision-fresh-off-origin-main
branch: read-only-recon-no-branch-needed
last_host: riverar
last_head_work_repo: 0ea08294
issue_first: true
# CHARTER. A branch-cleanup pass surfaced a puzzle that needs a dedicated Claude to
# resolve. TWO streams worked notation-narration (LaTeX->speech): phase-sp (spoken-form,
# MERGED to main via feat/54-arxiv) and LS/ls-notation (held/ls-notation, 3 commits
# UNMERGED). Recon shows: main and held/ls-notation have the SAME six notation files at
# the same paths, notation-speech.ts is 493 lines on BOTH, and main ALREADY has
# deriveMoments (the LS lane's signature lowering). YET git cherry says ls-notation's
# commits (376d05de/56b0f8d2/da9191aa) are NOT on main even by patch-equivalence. So:
# is the content identical (branch redundant), near-identical with an ls-notation delta
# (revive the delta), or did the two lanes converge? This Claude READS both SOW chains
# (spokenform + LS in llmals/LS-00) + DIFFS the files + produces a coherent account of
# how phase-sp and ls-notation relate, so Master can rule held/ls-notation's fate.
# Read-only. LOCATES + EXPLAINS; does not merge, delete, or revive.
ledger:
  - claim: "two-notation-lanes-reconciled — a byte-grounded account of how phase-sp (on main) and ls-notation (held) relate: identical / delta / converged, and what (if anything) held/ls-notation uniquely holds"
    state: PLANNED
    check: "git diff origin/main held/ls-notation -- packages/narrative-author/ (the actual file delta); read sow/spokenform + sow/llmals + sow/LS-00 for the two lanes' recorded relationship; FINDING states identical/delta/converged byte-grounded, names any unique ls-notation content, and recommends dispose (retire-redundant / revive-delta / already-superseded)."
---

# NOTATION-RECONCILE SOW-01 - make sense of the two notation-narration lanes (RECON charter)

> A branch-cleanup pass tried to classify held/ls-notation and hit a puzzle no single
> block resolves: main and held/ls-notation appear to have the SAME notation-speech
> content (same files, same 493-line count, main already has deriveMoments), yet
> ls-notation's commits are not on main even by patch-equivalence. TWO streams worked
> this (phase-sp merged, ls-notation held) and the operator recalls they were different
> streams but not how they related. This Claude reads the full record + diffs the bytes
> and produces the coherent account, so Master can rule held/ls-notation's disposition.

## A. The puzzle (byte-grounded, from the cleanup recon)
- feat/54-arxiv MERGED to main (its whole integration tree is in main's history:
  "Merge phase-sp (spoken-form notation) into feat/54-arxiv", SEAM, PH1, SB, E1/E2, etc).
- main HAS: notation-speech.ts (493 lines), notation.ts, rederive.ts (+ tests), AND
  deriveMoments (the labels->moments lowering).
- held/ls-notation HAS: the SAME six files at the same paths, notation-speech.ts also
  493 lines; forked from main at d1e7c224 (LS-12b) 4 weeks ago; 3 notation commits
  (376d05de LaTeX->speech table, 56b0f8d2 broad-surface extension, da9191aa deriveMoments
  round-trip) that git cherry marks NOT on main by patch-equivalence.
- CONTRADICTION to resolve: same files + same size + main has deriveMoments, BUT
  ls-notation's commits aren't patch-equivalent-present. Same content via a different
  lane? A small delta? Convergent evolution? That is the question.

## B. What to read (both lanes' full record)
1. sow/spokenform/ ENTIRE chain (rev-a, b, b2, g-verdict, HANDOVER) - what phase-sp
   built, what it merged, and whether it references/supersedes/parallels the LS notation
   work. The HANDOVER names "Stage 1 verbalizer + Stage 2 emit-notation merged", a
   notation card open thread, and a 05.55-no-raw-notation-in-rime fail-closed guard.
2. sow/llmals/ (rev-x..rev-ag) + sow/LS-00/ + sow/notation-text/ - the LS lane's notation
   work: the LaTeX->speech table, deriveMoments, and rev-ag's claim it was "merged 199
   green on feat/54-arxiv" (that base is gone; but the CONTENT may have reached main via
   phase-sp or the arxiv merge train).
3. Cross-reference: did ONE lane author the notation-speech and the OTHER inherit it? Did
   they both author it and one won? Is held/ls-notation the ORIGIN that main's copy
   descends from (making the branch a redundant ancestor)?

## C. What to diff (the bytes settle it)
- git diff origin/main held/ls-notation -- packages/narrative-author/ : the EXACT file
  delta. If empty -> content identical, branch fully redundant. If non-empty -> the delta
  IS what ls-notation uniquely holds (the "broader table"? a different deriveMoments?).
- For any delta: is it a SUPERSET (ls-notation has more coverage main lacks -> revive the
  delta), a DIFFERENT approach (two takes -> Master picks), or STALE (main evolved past
  ls-notation -> retire it)?
- Check the merge-base d1e7c224: what did each side add after the fork? git log
  d1e7c224..origin/main and d1e7c224..held/ls-notation on the narrative-author paths.

## D. The FINDING (what you produce)
A superseding SOW (status FINDING) stating byte-grounded:
- The RELATIONSHIP: how phase-sp and ls-notation notation-narration relate (same-content /
  ls-notation-is-origin / parallel-takes / superset-delta), with the SOW citations + the
  file diff proving it.
- What held/ls-notation UNIQUELY holds, if anything (the exact delta), or "nothing - fully
  redundant with main".
- A DISPOSITION RECOMMENDATION for Master: retire-redundant (content is on main) /
  revive-the-delta (ls-notation has unique coverage worth landing) / already-effectively-
  superseded-by-phase-sp. Master rules; you recommend.
- Whether the "notation-narrator wiring gated on the MS lane" (held/ls-notation SOW-01 §B)
  is STILL a real open thread or was resolved by phase-sp's merge (the 05.55 guard suggests
  phase-sp handled the Rime-TTS-raw-notation problem - confirm).

## E. Scope - read-only, make-sense-of, do NOT act
- Do NOT merge, delete, revive, or rename any branch. This LOCATES + EXPLAINS.
- Do NOT edit any notation file. Read + diff only.
- Corrects held/ls-notation SOW-01's stale ref if found (that SOW says feat/54-arxiv "was
  NOT merged" - the cleanup recon already falsified that: arxiv DID merge; flag it for the
  Rev2 correction Master owns).
- Master rules the disposition on your FINDING; the recovery/retire action is a separate
  chartered step.

## F. Resume pointer
Cursor NOTATION-RECONCILE-01 (DRAFT, read-only). Read sow/spokenform + sow/llmals +
sow/LS-00 + sow/notation-text; git diff origin/main held/ls-notation -- narrative-author/;
resolve the same-files-but-not-patch-equivalent puzzle; produce a FINDING naming the two
lanes' relationship + what ls-notation uniquely holds + a disposition recommendation. No
code, no branch action. Master rules on the FINDING.

NOTATION-RECONCILE-SOW-01
