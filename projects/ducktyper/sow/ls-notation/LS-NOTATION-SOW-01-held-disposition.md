---
sow: ls-notation
project: ducktyper
rev: a
n: 1
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: none
status: HELD
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: none-branch-only
branch: held/ls-notation
last_host: riverar
issue_first: true
# HELD-DISPOSITION RECORD. feat/ls-notation is the SOLE surviving home of the LS
# notation-narrator work (LaTeX->speech table + deriveMoments lowering). Provenance
# recon (2026-07-13): commits 376d05de/56b0f8d2/da9191aa are NOT on origin/main; the
# integration branch the llmals rev-ag SOW claimed ("feat/54-arxiv @ aaffb5cd, 199
# green") is GONE (not local, not on origin, aaffb5cd unreachable) -- a dangling ref.
# Only feat/ls-notation (local + origin) contains 376d05de. So the branch must be
# PRESERVED, not deleted, and renamed held/ls-notation to mark its status. WHY held:
# the notation-narrator's LS half (the deterministic LaTeX->speech table) is DONE and
# broadly covering; it is gated on the MS lane wiring it into materialize/compile
# (materializer 05.4 + compiler audioSource), and LS-12c visual-intent is gated on the
# scene-engine returning its stage-able vocab. Held-on-handoff, not abandoned.
ledger:
  - claim: "ls-notation-is-sole-custodian — feat/ls-notation is the only branch containing the notation-narrator commits; its claimed integration base feat/54-arxiv is gone"
    state: FINDING
    commit: da400878
    check: "git branch -a --contains 376d05de -> only feat/ls-notation (local+origin); git rev-parse feat/54-arxiv -> absent local+origin; git merge-base --is-ancestor 376d05de aaffb5cd -> false (aaffb5cd unreachable). The work survives ONLY on this branch."
    gate: "none — provenance recon observation"
---

# LS-NOTATION SOW-01 - held disposition: sole custodian of the notation-narrator work

> During a branch-cleanup pass, feat/ls-notation looked like a stale unmerged branch.
> Recon proved otherwise: it is the ONLY surviving home of the LS notation-narrator
> (LaTeX->speech) work, its claimed integration base (feat/54-arxiv) is gone, and the
> work is held-on-handoff, not dead. This record preserves it, renames it held/, and
> makes the hold reason findable so a future pass does not delete it and the MS lane
> can resume it.

## A. What this branch carries (unmerged, sole copy)
- 376d05de - notation-narrator (spoken face, deterministic): LaTeX->speech table + LLM-fallback seam.
- 56b0f8d2 - extends the LaTeX->speech table to the broad common surface (ops, relations, sets, logic, functions, accents, binom, abs, sizing, primes).
- da9191aa - deriveMoments: moments = f(labels) as a named pure lowering + round-trip byte-proof.
- (plus the SuggestionProvider seam da400878 which DID reach main via LLMaLS-HUD; the fence hotfix; the LS test-gate; a chore.)
The notation-narrator commits (376/56/da91) are NOT on origin/main and NOT on any
other branch (git branch -a --contains). This branch is the sole copy.

## B. Why it is held (the two gates, from llmals rev-ag)
1. Notation-narrator WIRING - the LS half (the deterministic table) is done and broadly
   covering; the wiring into materialize/compile (materializer 05.4 + compiler
   audioSource) was handed to the MS lane. HELD on: the MS lane picking up the wiring.
2. LS-12c visual-intent render - gated on the scene-engine returning its stage-able
   vocabulary; then LS designs the visual-intent staging on the deriveMoments lowering.
This is the KaTeX-on-comic-episodes connection: the notation primitives are
harness-proven in @sa/render-remotion/viz/notation but have NO episode dispatcher/mount
(EpisodeComposition.tsx has 16 dispatchers, none for notation - per the notation-text
FINAL SOW). The narrator PRONOUNCES the KaTeX; the mount RENDERS it; both are gated.

## C. The feat/54-arxiv problem (flagged for Master/operator)
The llmals rev-ag SOW records this work as "merged, 199 green on feat/54-arxiv
(aaffb5cd)." That branch is GONE (not local, not origin, aaffb5cd unreachable). Per the
operator: feat/54-arxiv was a long-lived branch that SHOULD have been merged to main and
was not. So the notation work's integration base evaporated with it. Consequence: the
199-green integration state the SOW claims is no longer reachable as-committed; if the
notation work is revived, it re-integrates onto CURRENT main (which has moved far), not
onto the vanished arxiv base. This is a durability finding, not fixed here.

## D. Disposition (ruled)
- **PRESERVE + rename** feat/ls-notation -> held/ls-notation (both local and origin). Do
  NOT delete. It is the sole custodian.
- **Record the hold reason** (this SOW) so a future cleanup pass finds it and does not
  re-litigate, and the MS lane (or a revival stream) has the resume context.
- **Resume trigger:** the MS lane picks up the notation-narrator wiring, OR Master
  charters a notation-revival stream. On resume: re-integrate onto CURRENT main (the
  arxiv base is gone), re-prove the LaTeX->speech table + deriveMoments round-trip green,
  then wire the mount (episode dispatcher for notation) + the narrator (audioSource).

## E. Resume pointer
Cursor LS-NOTATION-01 (HELD). Branch held/ls-notation = sole custodian of the
notation-narrator work (LaTeX->speech + deriveMoments), commits 376d05de/56b0f8d2/da9191aa
unmerged and unique to it. Held on the MS lane wiring + scene-engine vocab. Integration
base feat/54-arxiv is GONE - revive onto current main. Do NOT delete this branch.

LS-NOTATION-SOW-01
