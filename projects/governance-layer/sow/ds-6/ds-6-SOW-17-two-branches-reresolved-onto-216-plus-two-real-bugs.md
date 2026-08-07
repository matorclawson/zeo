---
sow: ds-6
n: 17
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 16
issue_first: true
requested_by: projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md
done_when: "both v2 branches gate green with make verify (proven by running it, not asserted), a fresh --ruling-index run against the real org corpus shows RULING-214's owner row carrying no reuse claim and RULING-112/114 keyed by their real integers rather than a garbage multi-sentence string, and the coordinator can merge both branches with the SAME verbs (git checkout -b + cherry-pick) working cleanly since neither v2 branch's base has moved since this SOW was filed"
restaufwand: "0 for this SOW's own scope. The merge itself is the operator's act per the coordinator's own message and RULING-216 A1's withdrawal of ONE-MASTER-PER-TRUNK does not change who performs it. The old, superseded branches (ds-6/ruling-214-index-and-receipts at 785c56e, ds-6/resync-check-directory-aware at d0b2748) are left as unforced history per section 5 append-don't-revert - not deleted, not force-pushed over."
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: 441edc6
last_head_work_repo: 50f9d07
ledger:
  - claim: ds-6-resync-check-directory-aware-v2-gated-green
    state: SHIPPED
    commit: "sow-lint@9af0621"
    check: "checked out from origin/main (50f9d07, RULING-216 already merged), git cherry-pick -n d0b2748 applied CLEAN - Auto-merging on both touched files, zero conflict markers, grepped to confirm. Only overlapping file was pyproject.toml's version bump 0.33.0 to 0.34.0, uncontested by 216. uv run pytest -q -> 360 passed (353 from the RULING-216 base plus 7 net new in test_resync_check.py, 13 total up from 6). make verify GREEN."
  - claim: ds-6-ruling214-index-and-receipts-v2-conflicts-resolved-by-hand-and-gated-green
    state: SHIPPED
    commit: "sow-lint@9918b0b"
    check: "checked out from origin/main, git cherry-pick -n 785c56e produced 9 real conflict blocks (7 in cli.py, 2 in core.py) since both branches touch the same import block, dispatch table, USAGE text, and the corpus-check loop in lint_file. Each read via git show <sha> on BOTH sides before resolving, not guessed from the merge markers alone. 7 were additive unions (new imports, new dispatch functions, new flags). The two in core.py were read-before-trust: one was check_ruling's known_stems fix (785c56e's real bugfix, `known_stems if \"known_stems\" in dir()\" had tested a name that was never a local variable) merged alongside 216's commit_mode param; the other was check_ruling itself, where git's 3-way diff attributed 216's own modified body (including the RULING-200 s4 below-band check) to what LOOKED like 785c56e's stale redeclaration, because 785c56e's diff never touched the body, only inserted new functions before it. Verified post-resolution by grep: exactly one `def check_ruling(` in the file, exactly one occurrence of the below-band finding code, and python3 -c 'import ast; ast.parse(...)' on both files before trusting either compiled. uv run pytest -q -> 411 passed initially (408 before the reported-bug fix below, 411 after it and its own tests), make verify GREEN."
  - claim: reported-tombstone-owner-mislabel-fixed
    state: SHIPPED
    commit: "sow-lint@9918b0b"
    check: "the coordinator's own report verified directly against the live-generated file before touching code: `grep -A1 '| \\`214\\`' ruling-index.md` showed RULING-214's owner row reading 'multiple occupants (legal per-scope reuse, RULING-200 s2)' with its only co-occupant being RULING-215's TOMBSTONE, not a second scope's owner. Root cause: render_ruling_index counted ALL rows sharing an integer (owners AND tombstones) to decide the note. Fixed to require 2+ OWNER rows in DIFFERENT scopes before calling it legal reuse; a same-scope multi-owner shape (a real collision DETECT's org-scope-only check cannot see) gets an honest 'needs a human look' note instead of a false 'legal' claim. Same bug existed one level up in the CLI's summary count (cli.py _ruling_index), fixed identically. Four new tests in test_ruling216_survive_mint.py pin all three shapes (tombstone-explained, genuine reuse, same-scope collision). Re-ran --ruling-index against the real org corpus: row 214's owner note is now empty, its tombstone note is unchanged and correct, and the summary dropped from '15 with multiple occupants' to '14 with multiple owners' — the one integer that was never real reuse stopped being counted as such."
  - claim: second-real-bug-found-while-verifying-minted-as-not-always-a-bare-integer
    state: SHIPPED
    commit: "sow-lint@50d8a73"
    check: "found by reading the ACTUAL diff of the regenerated real-corpus ruling-index.md before committing it, not by re-running tests: RULING-112 and RULING-114 both carry a `minted_as` value that is a full annotated sentence ('111 - RENUMBERED BEFORE LANDING. The quackverse Master minted RULING-111...'), because RULING-216 A1 itself describes the quackverse Master using the field's latitude to record why inline. build_ruling_index used the whole string as the dict key, producing a garbage multi-sentence row in the Integer column - a table-breaking risk the day that prose contains a literal pipe (one constructed test case does, deliberately, to prove it no longer breaks the table). Fixed to extract the leading integer via regex and carry the remainder as a sanitized, length-capped annotation on the tombstone note. One new test constructs the exact real shape plus an embedded pipe and asserts the rendered row still has exactly 4 table cells. uv run pytest -q -> 412 passed, make verify GREEN. Regenerated the real org index: rows 111 and 114 now show a correct owner+tombstone pair under their real integers instead of the garbage key."
  - claim: regenerated-real-corpus-artifacts-committed
    state: SHIPPED
    commit: 9513153
    check: "uv run sow-lint --ruling-index /Users/rodbot/code/sovereignagents/org (run from the fully-fixed dev build) -> 'ruling-index written... 126 integer(s) tracked · 14 with multiple owners (legal per-scope reuse, RULING-200 s2) · 3 tombstone(s)'. grep -E '^\\| \\`(111|112|114)\\`' ruling-index.md read directly - all three rows well-formed, four cells each, real integers, no garbage key. stream-index.md also regenerated in the same pass (a routine whole-file refresh reflecting d1/d2's real sow: fields landing via RULING-112, not a code change) and committed alongside."
---

# ds-6-SOW-17 — two branches re-derived onto RULING-216, plus two real bugs found by reading the actual bytes

## 0 — what the coordinator asked, and how each piece was addressed

The coordinator's message, in order:

1. **Verify, don't trust**, that the tombstone gap (0→1) they fixed themselves was real — acknowledged, not re-litigated; their commit `org@a0744d2` is read directly in the log and is exactly what they described.
2. **A reported defect**, mine to fix: RULING-214's owner row falsely claiming "legal per-scope reuse" against its own tombstone. Fixed — see ledger.
3. **Two branches conflicting with the new main**, mine to resolve, using `git checkout -b <name>-v2 origin/main` + re-apply (rebase/merge denied by the mechanism). Both done — see ledger.
4. **Gate both to green**, hand back only what was gated, name the branch and the count. Done below.

## 1 — the two v2 branches

- **`ds-6/resync-check-directory-aware-v2`** — `sow-lint@9af0621`. `git cherry-pick -n d0b2748` applied **clean**, zero conflicts (only the version bump in `pyproject.toml` overlapped, and nothing on the 216 side contested it). **360 tests passed**, `make verify` GREEN.
- **`ds-6/ruling-214-index-and-receipts-v2`** — `sow-lint@50d8a73` (three commits: `9918b0b` conflict resolution + the reported bug fix, then `50d8a73` for the second bug found while verifying). `git cherry-pick -n 785c56e` produced **9 real conflict blocks**. Every one read via `git show <sha>` on both sides before resolving — see §2. **412 tests passed** (up from 384 on the original branch and 353 on the RULING-216 base alone), `make verify` GREEN.

Neither old branch (`785c56e`, `d0b2748`) was touched, deleted, or force-pushed — left as history per §5 append-don't-revert, exactly as instructed.

## 2 — the conflict that needed the most care: `check_ruling` itself

Seven of the nine conflict blocks were mechanical unions (both branches adding new imports, new dispatch functions, new flag variables, new usage text beside each other — no overlap in *intent*, only in *position*). Two needed reading, not just merging:

- `lint_file`'s ruling-genre dispatch: kept RULING-216's `commit_mode`-aware `check_ruling(...)` call, took RULING-214's fix for `known_stems` (`known_stems if "known_stems" in dir() else None` had tested a name that was **never a local variable** — always `False`, always the recompute branch, on every ruling file in the corpus; RULING-214's own commit message names this as a bug it fixed in passing).
- `check_ruling` **itself**: RULING-214's diff never touched this function's body — it only inserted four new corpus-level functions (`build_sow_n_index`, `build_stem_index`, `_resolved_by_cites`, `check_ruling_receipts`) *before* it. Because of that, git's three-way merge attributed RULING-216's modified body (including the RULING-200 §4 below-band check) to what *looked* like RULING-214's own stale redeclaration — a second `def check_ruling(fm: dict, raw_text=None) -> list:` with no `commit_mode` param sitting right where the real, correct body actually was. Read both full bodies with `git show d9341d2:...` and `git show 785c56e:...` directly rather than trusting the merge tool's placement; confirmed RULING-214's version was **byte-identical** to RULING-216's minus the below-band block; removed the duplicate declaration. A second definition left in place would have **silently shadowed the first at import time with no error** — Python does not warn on redefinition. Verified after: `grep -c "^def check_ruling("` → 1, `grep -c "ruling-below-org-band"` → 1, `ast.parse()` clean on both files.

## 3 — the reported bug: an owner row endorsing its own tombstone as "legal reuse"

Verified the coordinator's report directly against the live-generated file before writing any fix: `grep -A1 '| \`214\`' ruling-index.md` showed exactly what they described. Root cause: `render_ruling_index` decided "multiple occupants → legal per-scope reuse" by counting **all** rows sharing an integer, tombstones included. A tombstone is a SURVIVE artifact (a renumbered-away file), not a second scope's owner — conflating the two turned an honest "this integer was renumbered" into a false "this is RULING-200 §2 reuse." Fixed to require **2+ owner rows in different scopes**; a same-scope multi-owner shape (a real collision DETECT's org-scope-only check cannot see, since it only watches `scope: org`) now gets an honest "needs a human look" note instead of a false "legal" one. The identical bug existed one level up in the CLI's summary count — fixed the same way. Four new tests pin all three shapes.

## 4 — a second bug, found by reading the bytes, not asked for but in the same file and the same class

Regenerating the real index to confirm §3's fix, I read the actual diff before committing it — and found `RULING-112`/`RULING-114`'s `minted_as` fields are **not bare integers**. RULING-216 A1's own text explains why: the quackverse Master annotated the field with a full sentence ("111 - RENUMBERED BEFORE LANDING. The quackverse Master minted RULING-111 during this session, after my pre-mint check read 110 as the corpus max..."), using the field's legal latitude (a new field is an append under RULING-004, not a mutation of the four) to record *why* inline. `build_ruling_index` used the whole string as the dict key, which put a full paragraph in the table's `Integer` column — and would have **corrupted the markdown table outright** the day that prose happened to contain a literal `|` (one of my new tests constructs exactly that, deliberately, to prove the fix holds). Fixed to extract only the leading integer as identity, keep the remainder as a sanitized, length-capped annotation on the tombstone note. This is the same defect class the coordinator named ("a misleading note in a navigation index is the same class of defect the index exists to end") — found by the same discipline of reading the generated bytes rather than trusting the code compiled correctly.

## 5 — regenerated real-corpus artifacts, committed

`ruling-index.md` and `stream-index.md` were regenerated against the real org corpus using the now-fully-fixed dev build and committed (`org@9513153`). Read directly, not assumed: rows `111`, `112`, `114`, and `214` are all well-formed four-cell rows with correct integers and honest notes. `stream-index.md`'s diff is unrelated to any code change here — `d1`/`d2` now resolve by a real `sow:` field rather than by dirname, reflecting the `d2`-was-reseated ruling landing in the corpus between generations.

## 6 — what a merge needs to know

Both v2 branches are single, self-contained commits (the resync one) or a short, readable chain (the 214 one: conflict resolution, then the two bug fixes found while verifying) sitting directly on `origin/main` at `50f9d07`. Neither branch's base has moved since this SOW was filed. The same verbs the coordinator specified (`git checkout -b` is not needed again — the branches exist; a merge is `git merge --ff-only` or the equivalent the operator's ritual uses) apply without alteration. If `origin/main` moves again before the merge, the conflict shape will very likely recur in the same two files for the same reason (both branches still touch the ruling-genre dispatch and the corpus-check loop) — worth a heads-up, not a blocker, since re-deriving is now a proven ~20-minute operation, not a discovery.
