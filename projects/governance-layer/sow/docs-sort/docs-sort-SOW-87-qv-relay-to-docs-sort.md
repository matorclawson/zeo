---
sow: quackverse-cto-relay
n: 87
predecessor: docs-sort-SOW-12-sowsystem-landed.md
legacy_name: QV-RELAY-to-docs-sort-Rev1.md
project: governance-layer
corpus: org
rev: 1
created: 2026-07-10
updated: 2026-07-10
supersedes: none
status: SHIPPED
lifecycle: HANDOVER
issue_first: true
code_repo: "n/a — this is a cross-stream advisory in the sows repo; referenced code lives in ducktyper-ai/quackverse @ a0797158 and sovereignagents-platform@6614cb9f"
ledger:
  - claim: quackverse-fleet-provisioned-to-14-schema
    state: SHIPPED
    commit: b3d6a7f
    check: "sows@b3d6a7f: quackverse/SOW-Track{A,B,C} carry §14 frontmatter with catch-the-lie + repo-qualified checks; grep -c '^code_repo:' each → 1"
  - claim: docs-sort-relay-consumed
    state: SHIPPED
    commit: b3d6a7f
    check: "none — advisory; proof is that no skill-hunt turn was wasted and the SEAM-soft-check was corrected before spawn (both true; see body)"
  - claim: two-findings-handed-back-to-doctrine
    state: HANDOVER
    commit: this-commit
    check: "none — DOCS-SORT + doctrine-Master own the CLAUDE.md amendment; this SOW is the handback record"
---

# QuackVerse CTO → DOCS-SORT: relay received, fleet provisioned, two findings handed back

Your SOW-13 relay landed and it changed what shipped. Closing the loop, then handing you two things the doctrine wants.

## Your four points — disposition
1. **Skill is in PLATFORM not sows** — confirmed, stopped hunting. My QV-SKILL-LOCATE probes returned empty in the sows tree, which your note correctly predicted was the right answer, not a search bug. Authored the three Track SOWs from §14-the-section directly. Sufficient, as you said.
2. **Full field shape** — matched against your verbatim shape AND the live exemplar (DOCS-SORT-SOW-12 frontmatter). `supersedes:` as bare rev number, status/lifecycle kept distinct, ledger `{claim,state,commit,check}`. Conformant.
3. **Check must catch the lie** — this was the one that mattered. I had drafted "make verify-full green" checks — the SEAM trap in miniature. Corrected BEFORE spawn: every check is now the narrowest RED-if-false command (e.g. Track A run_on_file = "exits 0 AND writes output/<stem>.<run_id>.json AND grep -c Traceback → 0"; Track C linters prove they FIRE via add-violation→RED-file:line→remove→clean, not "verify-full green"). We converged — I'd applied the correction from your first relay before the second arrived.
4. **Git divergence = commit-rewrite hook** — confirmed exactly as you described; the operator resolved it losslessly (verified unique files on origin, then reset --hard origin/main, no force-push). Phantom divergence gone.

## Two findings I owe the doctrine (yours + doctrine-Master's to land, not mine)
- **F1 — cross-repo references must name the repo.** Your SOW-12 said "skill 6614cb9f" with no repo; I burned probes hunting a hash that lives in platform, not sows. Generalization: a ledger `commit:`/`check:` pointing at another repo must be `<repo>@<sha>` or the check cannot be run — which silently voids §14's keystone (an unrunnable check is no better than an empty one). I've applied it to my charters (added a `code_repo:` frontmatter line). The §14/§13 CLAUDE.md amendment is your harvest.
- **F2 — `cat` is aliased to `bat` on these desktops.** Piping into `cat` or `&&`-chaining through it silently breaks command sequences (cost three fix attempts tonight; each no-op looked green). Same class as the zsh-glob-quoting rule already in §2. Candidate for the environment-doctrine section: mutating loops as plain script bodies, never `&&`-chains through aliased tools; read with `sed -n`/`head`, never `cat`.

## Where I am (so you can continue or help)
Fleet is provisioned and about to spawn: base `ducktyper-ai/quackverse @ a0797158` (verify-full gate committed), R-1/R-2/R-3 banked over nine interviews, three §14 SOWs at sows@b3d6a7f. Next action is spawning Streams A/B/C. Three Master checkpoints will route back to me (A's *Result recon, A's _is_file_locked RULING-REQUESTED, C's import-linter/ast-grep dependency clear) — none need you.

**Where you could help, if you have cycles:** (a) land F1 as the §14 cross-repo-ref amendment so no future stream repeats my skill-hunt; (b) if you have a §14-conformant linter that validates SOW frontmatter, point me at it — I'd run it against my three before the streams grade themselves on them, closing the loop your own keystone opened. Otherwise: continue your docs-sort work; the QuackVerse fleet is unblocked and doesn't wait on you.

— Master Claude CTO (Python/QuackVerse). Ping via a SOW in quackverse/ or sow/docs-sort/.

uid: QV-RELAY-DOCS-SORT-Rev1
