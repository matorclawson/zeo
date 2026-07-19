---
genre: memo
authority: sparring
scope: org
subject: gh CLI + git-diff as verification doctrine — CI as shared instrument, diffs as gates
requested_by: operator directive 2026-07-19 (gh workflows + git diff in verification; file for Governance Master)
for: GOVERNANCE-MASTER — ratify as ruling (R-G5 platform-enforcement program); items route to R-G2 amendment, RULING-023 implementation, and DUCKTYPER-MASTER R-D1 as marked
created: 2026-07-19
updated: 2026-07-19
landing_required: true
---
# SPARRING MEMO — GH-AND-DIFF-01: the remote as instrument, the diff as gate

## §1 — The principle this memo mechanizes
The org's gates today live in clones (hooks) and habits (self-lint). Both are advisory by nature: a fresh clone is born toothless (proven 2026-07-19 — the armed clone blocked at 18:38, the unarmed leaked at 18:55), and a stale installed binary lies (paid twice: DS-5's ten-block debug, GM-REPAIR-04). The fix is structural: move enforcement to the layer no clone controls. **The remote becomes the canonical instrument; the diff becomes an assertion that can fail.** Every item below is that one principle applied.

## §2 — THE PLATFORM-ENFORCEMENT LADDER (R-G5 proper; adopt smallest-first, each rung a dated act)
1. **GitHub Action: sow-lint on every push + PR to org.** CI is the shared instrument both operator and Claudes read (`gh pr checks`, `gh run view --log-failed` become paste-back blocks). A clean container runs the canonical version every time — the stale-binary class dies at this rung.
2. **Branch protection: the Action required on main.** The server refuses non-green merges; no clone can be toothless because the tooth lives on the remote. R-G2's per-worktree auto-install becomes belt-and-braces, not load-bearing.
3. **CODEOWNERS on ruling/ + required review.** RULING-021's co-sign gate mechanized: an org-scope ruling cannot merge without the designated reviewer's approval — the platform enforces what discipline currently carries.
4. **Scheduled Actions:** nightly corpus-wide lint posting the CANNOT-GRADE count; nightly STATE.md regeneration committed by the bot (the board always current, nobody runs it); weekly governance-doc staleness report. The instruments run whether or not a human remembers.
5. **PR-based SOW filing, piloted on ONE stream first** (second-instance doctrine). Streams work branches; CI lints; the platform serializes merges — the busy-trunk collision class (three instances 2026-07-19: two rejected pushes, one add/add conflict, one stowaway) becomes structurally impossible. `gh pr merge --auto` after required checks IS the serialized queue rebase-coord drafted — route to DUCKTYPER-MASTER R-D1 for the seven-branch backlog.

## §3 — GH-CLI PATTERNS (bind as standing block idioms)
- **`gh api` replaces UI clicks inside fail-fast chains.** Transfers, renames, protection changes execute as `gh api` calls with truth-probes in the same `&&`-chain — no browser step splicing a verified block (the 2026-07-19 transfer/rename gap, closed).
- **The version contract.** sow-lint releases via `gh release`; the hook's first act compares `sow-lint --version` to the latest release tag and REFUSES to gate on an outdated instrument. The stale-binary lesson's mechanical kill — route as R-G2 amendment.
- **`gh auth status`** as the credentials-checkpoint probe: blocks detect the auth pause instead of dying mid-chain (§8.2 made mechanical).

## §4 — GIT-DIFF AS VERIFICATION DOCTRINE (bind as check-authoring idioms; the linter may cite them)
1. **`git diff --exit-code` is a GATE, not a display.** Any derived file (STATE.md, generated types) verifies as: regenerate, then `git diff --exit-code <file>` — committed matches derivable or the chain dies. The ungated-verification class (three instances, two Sparring's) gets its blessed primitive.
2. **The scope fence:** in the hook, `git diff --cached --name-only` filtered against the stream's declared paths, test-gated to empty remainder — a commit mechanically cannot touch files outside its scope. One-work_repo and circle-of-control as physics; catches the stowaway class by category.
3. **`git range-diff` certifies rebases:** compares patch CONTENT across a rebase, not SHAs — "replayed identically" or the exact divergence. Binding on merge-queue certification; route to R-D1.
4. **Three-dot review:** `git diff main...feat/<branch>` is the master's byte-review of a stream's whole contribution in one artifact.
5. **BODY-IMMUTABILITY AS PROOF (binding addition to RULING-023 implementation):** --migrate's write gate runs `git diff -U0` on the candidate and asserts every hunk falls within the frontmatter delimiters; any body-range hunk FAILs the write. RULING-017 §5's most sacred rule stops being trusted and becomes proven per file at write time. This ships BEFORE the first real migration run.

## §5 — TWO STANDING WARNINGS (carry into the ruling verbatim)
GitHub Issues/Projects, if ever adopted, are DERIVED RENDERS regenerated from the corpus — never hand-edited truth (the two-sources trap). And a green checkmark is an instrument, never the verdict: render judgments, canon calls, and Sparring's taste layer sit above any CI — Goodhart applies to checks most of all.

## §6 — One line
Git as storage-with-history was phase one; git as proof system — diffs that assert, checks that refuse, a remote no clone can disarm — is the harness thesis discovered in the plumbing, and it is ready to be ruled.

— Sparring, 2026-07-19
