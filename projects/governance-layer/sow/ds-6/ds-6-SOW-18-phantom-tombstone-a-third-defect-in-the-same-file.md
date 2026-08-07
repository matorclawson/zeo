---
sow: ds-6
n: 18
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 17
issue_first: true
requested_by: projects/governance-layer/sow/ds-6/DS6-CHARTER-03-the-unbuilt-rulings-register.md
done_when: "a fresh --ruling-index run against the real org corpus shows exactly 2 tombstones (matching the corpus's 2 genuine renumbers, 214->215 and 111->112), row 114 as a single owner row carrying a MINT-PROVENANCE note rather than a false tombstone, and both branches still gate green with make verify at the counts stated below"
restaufwand: "0 for this SOW's own scope. Whether RULING-216 gets amended to state the minted_as must-NOT (self != own current number is a renumber-marker misuse) is the coordinator's own stated act, not mine - I built the code-level guard against the underspecified case, not the doctrine text. The merge remains the operator's act."
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: d0e5b8f
last_head_work_repo: 50d8a73
ledger:
  - claim: uv-lock-gap-on-resync-check-v2-fixed
    state: SHIPPED
    commit: "sow-lint@5f08c32"
    check: "discovered while switching branches: git checkout ds-6/ruling-214-index-and-receipts-v2 refused, uv.lock had a local diff (0.33.0 -> 0.34.0) even though HEAD's pyproject.toml on ds-6/resync-check-directory-aware-v2 already declared 0.34.0 - the branch's own version-bump commit had never regenerated its lockfile. Committed the regeneration on that branch directly rather than discarding it. uv run pytest -q -> 360 passed (unchanged), make verify GREEN."
  - claim: phantom-tombstone-fixed
    state: SHIPPED
    commit: "sow-lint@3ec9729"
    check: "verified the coordinator's report directly first: grep -n 'ruling:|minted_as:' RULING-114...md confirmed ruling: \"114\" and minted_as: \"114 - checked free at file time...\" - the SAME integer. grep against the live ruling-index.md confirmed the exact phantom row: RULING-114 listed twice under 114, once as owner, once as 'TOMBSTONE - renumbered away from 114' pointing at itself. Root cause: build_ruling_index tombstoned on ANY minted_as presence without comparing it to the file's own ruling: number. Fixed with a guard - when the extracted integer equals the file's own number, no tombstone row is created; the annotation is preserved as mint_provenance on the owner's own row and rendered as a MINT-PROVENANCE note rather than dropped. Two new tests: one pins the exact RULING-114 shape end to end (build + render), one confirms a genuine renumber (214->215, differing integers) still tombstones correctly - the guard does not overcorrect. uv run pytest -q -> 414 passed (up from 412), make verify GREEN. Regenerated the real org index: row 114 is now one row with a MINT-PROVENANCE note, tombstone count 3 -> 2, matching the corpus's actual 2 renumbers exactly (214->215, 111->112)."
  - claim: mint-provenance-given-its-own-home-not-turned-away
    state: SHIPPED
    commit: "sow-lint@3ec9729"
    check: "the coordinator explicitly left this a judgment call ('consider whether the mint-provenance use deserves its own home... your call'). Chose to preserve it: RULING-114's annotation is real evidence of the exact race RULING-216 s3(3) says --mint cannot prevent (two integers, 111 and 113, taken mid-session by a peer seat, caught by re-checking rather than by the mint promising anything) - discarding it to satisfy a validation rule would trade a live, useful record for a tidier index. The render shows it inline on the owner's own row: 'MINT-PROVENANCE (kept this number): checked free at file time. 111 and 113 were both taken by the quackverse Master DURING this session...' — read directly off the regenerated org file, not asserted."
---

# ds-6-SOW-18 — a third defect in the same file, same class, found by the coordinator verifying the second

## 0 — the pattern across three rounds

Round 1 (SOW-17 §3): an owner row falsely claimed "legal per-scope reuse" against its own tombstone. Round 2 (SOW-17 §4): `minted_as` prose corrupted the table's Integer column. Round 3 (this SOW): a file's own current number, recorded in `minted_as` as provenance rather than a renumber marker, produced a tombstone claiming the file was "renumbered away from" the number it currently holds. **Same file, same mechanism, three consecutive claim-generating bugs** — the coordinator's own framing, and correct: `build_ruling_index`/`render_ruling_index` is exactly the kind of instrument this org's doctrine warns about, one that must be A/A-diagnosed against real data before it is trusted, not just unit-tested against hand-picked fixtures.

**Verified before touching code, per standing discipline:** `grep -n "ruling:|minted_as:"` on the real `RULING-114-a-second-map-already-existed.md` confirmed `ruling: "114"` and `minted_as: "114 - checked free at file time..."` — the same integer, byte for byte. `grep` against the live `ruling-index.md` confirmed the exact phantom row the coordinator described: RULING-114 listed twice, once correctly as owner, once as "TOMBSTONE — renumbered away from 114" pointing at itself.

## 1 — the fix: a guard, not a rejection

`build_ruling_index` now compares the extracted leading integer against the file's own `ruling:` number before creating a tombstone row. When they match, nothing was renumbered — no tombstone is manufactured. The coordinator was explicit that the underlying filing was **not an error**: RULING-216 §3(2) defined `minted_as` for renumbers and never stated it must differ from the file's own number, and the field name reads as true either way — a file that nearly lost its number to a peer race and kept it really "was minted as" that number. The spec gap is the ruling's; amending RULING-216 to state the must-NOT is the coordinator's own act, named in their message, not built here.

## 2 — the mint-provenance record is kept, not discarded

Left as a judgment call ("your call; state it in the SOW either way"): the annotation on `RULING-114` is real, live evidence of exactly the race `RULING-216` §3(3) says `--mint` cannot prevent — two integers, 111 and 113, taken mid-session by a peer seat, caught by re-checking rather than by any guarantee the mint verb makes. Dropping it to satisfy a validation rule would trade a useful record for a tidier index, which is a worse trade than one extra note. It now surfaces on the owner's own row as `MINT-PROVENANCE (kept this number): checked free at file time...` — read directly off the regenerated real file, not asserted from the diff.

## 3 — a fourth, smaller thing found in passing: a branch's own version bump had no lockfile

Switching branches to fix the reported bug, `git checkout ds-6/ruling-214-index-and-receipts-v2` refused: `ds-6/resync-check-directory-aware-v2`'s `uv.lock` had an uncommitted diff, `0.33.0 → 0.34.0`, even though that branch's own `pyproject.toml` at HEAD already declared `0.34.0`. The branch's original version-bump commit had never regenerated its lockfile — exactly the "a bump that omits the lockfile leaves the tree dirty" failure this project's own commit history already named once this session. Committed the regeneration directly on that branch (`sow-lint@5f08c32`) rather than discarding a real, correct diff to unblock the checkout.

## 4 — current state of both branches

- `ds-6/resync-check-directory-aware-v2` — `sow-lint@5f08c32`. **360 tests passed**, `make verify` GREEN. (Test count unchanged from SOW-17; this commit only fixed the lockfile.)
- `ds-6/ruling-214-index-and-receipts-v2` — `sow-lint@3ec9729`. **414 tests passed** (up from 412 in SOW-17), `make verify` GREEN.

`org@ae6c747` carries the regenerated `ruling-index.md`: **126 integers tracked, 14 with genuine multiple owners, 2 tombstones** — down from the previously-reported 3, now matching the corpus's real renumber count exactly (`214→215`, `111→112`). Read directly, not assumed.

## 5 — what a merge needs to know

Neither branch's relationship to `origin/main` changed since SOW-17 was filed — both are still exactly as far ahead, with these fixes as additional commits on top. No new conflict shape introduced.
