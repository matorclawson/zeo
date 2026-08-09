---
sow: ds-6
n: 19
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 18
issue_first: true
requested_by: ruling/RULING-218-the-instrument-carries-doctrine-across-the-airgap.md
done_when: "sow-lint --mint ruling against the real profrodai/org-master corpus returns 46; against the real sovereignagents/org corpus it still returns a number >= 218 with RULING-200's floor intact; an explicit root with no discoverable claude-md/CLAUDE.md anywhere in its ancestry returns exit 2 and never prints a MINT line; a synthetic pushed-but-unmerged ref carrying a colliding ruling number is named by branch in --mint's output; make verify is green"
restaufwand: "0 for RULING-218 itself - both defects fixed together, proven against both real corpora, s3's ref-scan built and proven live (it caught a genuine in-flight collision in profrodai's own remote while I was verifying). s5 is MEASURED, not built (see s3 below): no code change needed or made. Outstanding and NOT mine to close: ds-6/resync-check-directory-aware and ds-6/ruling-214-index-and-receipts are stale pre-fix duplicates of work already merged via their own -v2 successors plus the RULING-216 merge - git rebase and git merge are both mechanically denied to this seat (confirmed, not assumed), so integrating or pruning them is Master's act from the main-holding worktree, not mine from here."
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: ds-6/ruling-218-airgap-mint
last_host: matormini-01
last_head_sow_repo: ed0afed
last_head_work_repo: a9e7fc0
ledger:
  - claim: ruling218-both-defects-fixed-together
    state: SHIPPED
    commit: "sow-lint@a9e7fc0"
    check: "cd /Users/rodbot/code/profrodai/org-master && <sow-lint installed venv binary> --mint ruling org-master -> MINT: next ORG-SCOPE ruling id = 46, read from 3 ruling home(s), 46 existing ruling file(s) seen. This is the LITERAL repro command from RULING-218 s0, unmodified, run against the real read-only profrodai corpus, returning the ruling's own stated correct answer (46) instead of the reproduced wrong one (200). uv run python -m pytest -q -> 430 passed, make verify GREEN."
  - claim: sovereignagents-band-unaffected-by-the-fix
    state: SHIPPED
    commit: "sow-lint@a9e7fc0"
    check: "uv run sow-lint --mint ruling /Users/rodbot/code/sovereignagents/org -> MINT: next ORG-SCOPE ruling id = 220, read from 4 ruling home(s), 143 existing ruling file(s) seen - still inside the 200+ band (RULING-200 IS landed here, band_landed discovers it correctly), moved from 218 to 220 only because two more org-scope rulings landed since RULING-218 was filed. Proves the fix does not regress the corpus it is correct for while fixing the one it was wrong for."
  - claim: discovery-failure-errors-instead-of-footnoting
    state: SHIPPED
    commit: "sow-lint@a9e7fc0"
    check: "tests/test_ruling218_airgap.py::test_explicit_root_with_no_corpus_anywhere_errors_closed - an explicit root with no claude-md/CLAUDE.md anywhere in its ancestry returns rc=2 and 'couldnt find the sows repo', never a MINT line. Also live: sow-lint --mint ruling /Users/rodbot/code/definitely-nowhere-xyz -> same message, rc=2, MEASURED not just unit-tested."
  - claim: ref-scan-names-the-specific-claimant
    state: SHIPPED
    commit: "sow-lint@a9e7fc0"
    check: "tests/test_ruling218_airgap.py::test_ref_scan_names_the_specific_claimant_branch_on_collision and ::test_scan_ref_ruling_claims_direct_call_returns_ref_to_int_and_path - synthetic two-clone git fixtures prove a claim on a PUSHED, unmerged branch is fetched and named (origin/ds-6/peer-work already carries RULING-218). Also fired for real, unprompted, while verifying claim 1 above: profrodai's own --mint output flagged refs/remotes/origin/zeo-master/ruling-046 already carrying RULING-46 against the proposed 46 - a live in-flight collision this exact ruling's own mechanism caught."
  - claim: item5-canonical-rev-leak-measured-not-assumed
    state: FINDING
    commit: "sow-lint@a9e7fc0"
    check: "uv run python3 -c find_canonical_claude_md('/Users/rodbot/code/profrodai/org-master/ruling') -> returns /Users/rodbot/code/profrodai/org-master/claude-md/CLAUDE.md (profrodai's OWN file, never sovereignagents'), parse_current_rev on it -> 17, matching that file's own DOC-DATE line (line 24, '(Rev 17)'), not the unrelated 'INHERITED-AT: CLAUDE.md Rev 16' banner line 18. NO LEAK FOUND: the walk-up correctly stops at the nearest claude-md/CLAUDE.md and profrodai has its own at its own root, so it is found before any ancestor could be reached (moot here since profrodai and sovereignagents are sibling directories, not nested). See s3 below for the full measurement including the count discrepancy in the original suspicion."
---

# ds-6-SOW-19 — RULING-218: the airgap was never in doctrine, it was in the toolchain

Execution model: AGENT (RULING-206).

## 0 — orientation and the tool-wins check

`sow-lint --locate ds-6` and `sow-lint --inbox ds-6` both ran first, per standing order. Inbox: 0 truly open, 0 answered, 0 resolved — nothing outstanding to fold in before this SOW. Read RULING-218 in full (`ruling/RULING-218-the-instrument-carries-doctrine-across-the-airgap.md`) twice, per its own s6 instruction to DS-6.

**A second tool-vs-message disagreement surfaced mid-session, not at boot.** The spawn message stated `ds-6/commit-check-fixtures` "is already merged." `git merge-base --is-ancestor ds-6/commit-check-fixtures main` says NO, and `git show main:tests/fixtures/commit_check/commit-check-ghost.md` confirms the content genuinely does not exist on `main`. Per the standing rule ("a spawn message that disagrees with the tool is wrong"), I am recording this as measured fact rather than silently trusting either side: **`ds-6/commit-check-fixtures` is NOT merged**, it is a third unmerged branch alongside the two the message named. It is untouched by this SOW's scope (no relationship to RULING-218) and is named here only so the discrepancy is on the record rather than lost.

## 1 — the reproduction, confirmed byte-for-byte before touching code

Ran the exact command RULING-218 s0 quotes, from the real (read-only) profrodai corpus, before any fix:
```
cd /Users/rodbot/code/profrodai/org-master && sow-lint --mint ruling org-master
MINT: next ORG-SCOPE ruling id = 200
  read from 0 ruling home(s), 0 existing ruling file(s) seen
```
Byte-identical to the ruling's own s0. Confirmed the correct answer independently: `/bin/ls /Users/rodbot/code/profrodai/org-master/ruling/*.md | wc -l` → 45 files, `RULING-001` through `RULING-045`, none of them `RULING-200`.

## 2 — root cause of defect (a), found by reading the code rather than assuming the walk was broken

`ruling_homes(root)` (`core.py`) is a correct three-glob walk and was never the bug. The bug is one layer up, in `cli.py`'s `_discover_root(explicit)`: **an explicit positional argument was returned verbatim** — `return pathlib.Path(explicit)`, no existence check, no walk-up, no marker validation — while the walk-up (cwd) and env-var branches both *do* require a `claude-md/CLAUDE.md` marker at the candidate. The repro command runs `sow-lint --mint ruling org-master` **from inside** `org-master`, so `explicit="org-master"` resolves to the nonexistent `org-master/org-master`. Verified directly: `/bin/ls org-master` from inside org-master → `No such file or directory`. Every downstream glob against that nonexistent path silently returns empty — `0 ruling home(s)`, no error, because nothing in the walk *asserts* the root exists.

## 3 — root cause of defect (b), and why fixing (a) alone changes nothing

`next_ruling_id` (`core.py:1842`, pre-fix) computed `nxt = max(200, (max(seen_org) + 1) if seen_org else 200)` unconditionally for every org-scope mint, regardless of what corpus it was reading. `RULING-200-namespace-band.md` is a `sovereignagents` file (`created: 2026-08-02`, filed here); it has never existed in profrodai. The ruling's own s1 is exactly right: fix (a) alone would surface `read from 3 ruling home(s), 45 existing ruling file(s) seen` and *still* print `= 200`, because `max(200, 46) == 200`. I read that failure mode into the fix rather than discovering it the hard way — both changes landed in one commit, proven together, never shipped separately.

## 4 — the fix

**`_discover_root`** (`cli.py`): an explicit path now goes through `find_canonical_claude_md` — the same walk-up already used for cwd/env, and already used elsewhere in this file (`main()`'s lint-mode target→root derivation). A near-miss path (like the repro's `org-master/org-master`) self-heals to the real corpus root, because walking up from a nonexistent path's parent finds the marker one level up exactly where it already is. A path with no `claude-md/CLAUDE.md` anywhere in its ancestry returns `None`, which every call site in `cli.py` already handles — they all print `"couldn't find the sows repo"` and return a nonzero exit. No new error path had to be invented; the existing guard just had to actually receive a `None` when discovery genuinely fails, instead of a `Path` object built out of nothing.

**`next_ruling_id`** (`core.py`): now discovers `band_landed` by checking whether any ruling file *seen in the corpus under test* carries the integer `200` (i.e., a `RULING-200` file has actually landed there), rather than assuming it. Three cases, matching RULING-218 s2 exactly:
- `RULING-200` landed here → `max(200, 1 + highest existing org-scope)` (unchanged sovereignagents behavior)
- `RULING-200` NOT landed here, org-scope rulings exist → `1 + highest existing org-scope`
- neither → `1`

**`_mint`** (`cli.py`): if `next_ruling_id` reports zero *discoverable* ruling homes (no `ruling/` directory anywhere in the corpus, root or per-project), it now refuses to print a `MINT` line at all — prints `MINT: REFUSED` to stderr and returns exit 1. This is the literal fix for RULING-218 s2 item 3: `read from 0 ruling home(s)` is now unreachable as a footnote under a confident number: either discovery succeeds (possibly via `_discover_root`'s self-heal) and homes are non-empty, or the run refuses outright.

**`scan_ref_ruling_claims`** (new, `core.py`) + wiring into `_mint` (`cli.py`), for RULING-218 s3: `git fetch --all --quiet` (best-effort — a fetch failure degrades to whatever refs are already known, never crashes), then `git for-each-ref refs/remotes` and `git ls-tree -r --name-only <ref>` per ref, extracting the highest `ruling/RULING-NNN-*.md` claim per ref. `_mint` compares every ref's claim against the proposed integer: a ref claiming `>= nxt` prints as `⚠ REF-COLLISION: <ref> already carries RULING-<n> at <path>` — the specific, actionable form the ruling asked for, not a generic race caveat. No collision prints the highest ref claim anyway, so the "still free" statement is shown as a live comparison, not silence.

## 5 — proof, both directions, against the real corpora (not just the synthetic test suite)

```
$ cd /Users/rodbot/code/profrodai/org-master && sow-lint --mint ruling org-master
MINT: next ORG-SCOPE ruling id = 46
  read from 3 ruling home(s), 46 existing ruling file(s) seen
  ⚠ REF-COLLISION: 1 pushed ref(s) already claim >= 46 - this integer may NOT be free:
      refs/remotes/origin/zeo-master/ruling-046 already carries RULING-46 at ruling/RULING-046-...md
```
**46 is exactly the ruling's stated correct answer.** The ref-scan additionally caught something neither RULING-218 nor I predicted going in: profrodai's own remote already has a pushed branch claiming `RULING-46` — this fix's s3 half is not a hypothetical feature, it fired on a genuine live collision the moment it was pointed at a real corpus with in-flight work. (A `git fetch` was run against profrodai to make this check possible — read-only in effect: it updates local remote-tracking refs and downloads objects, touches no working-tree file, and is the exact operation RULING-218 s3 rules `--mint` must perform. No file in profrodai was written, edited, or committed.)

```
$ sow-lint --mint ruling /Users/rodbot/code/sovereignagents/org
MINT: next ORG-SCOPE ruling id = 220
  read from 4 ruling home(s), 143 existing ruling file(s) seen
  ref scan: highest claim on any ref is RULING-219 (refs/remotes/origin/main) - 220 is still free
```
Still comfortably inside the 200+ band (`220 >= 218`), because `RULING-200` genuinely is landed here and `band_landed` discovers that correctly — the number moved from the ruling's `218+` framing to `220` only because two more org-scope rulings landed in this corpus between RULING-218 being filed and this SOW.

```
$ sow-lint --mint ruling /Users/rodbot/code/definitely-nowhere-xyz
sow-lint: couldn't find the sows repo. Run from inside it, or pass its path.
  the marker is a claude-md/CLAUDE.md at the repo root.
(exit 2)
```

## 6 — s5, measured rather than assumed, and the count that didn't match

RULING-218 s5 named a *suspicion*, explicitly not a ruling: does the canonical-rev walk-up leak across corpora, grading one corpus's skills against a neighbour's doctrine? I measured it directly rather than trusting either the ruling's framing or my own instinct:

- `find_canonical_claude_md('/Users/rodbot/code/profrodai/org-master/ruling')` → `/Users/rodbot/code/profrodai/org-master/claude-md/CLAUDE.md`. **profrodai's own file**, never sovereignagents'. The walk-up stops at the *first* marker found going up from the target, and profrodai carries its own marker at its own root — there is no path under which this specific walk could reach sovereignagents' file even in principle, since the two corpora are sibling directories (`/Users/rodbot/code/profrodai/` and `/Users/rodbot/code/sovereignagents/`), not nested one inside the other.
- `parse_current_rev` on that file returns **17**, matching its own `DOC-DATE` line (`claude-md/CLAUDE.md:24`, `(Rev 17)`) — not the unrelated `INHERITED-AT: CLAUDE.md Rev 16` banner at line 18, which is a *different* line that does not contain the string `DOC-DATE` and so is correctly never consulted by the parser.
- Running the actual GOVERNANCE block against the real corpus (`sow-lint /Users/rodbot/code/profrodai/org-master`) shows **5** skills flagged `STALE @ Rev 16` (`article-authoring-SKILL.md`, `thought-authoring-SKILL.md`, `BOOT-SPARRING.md`, `BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`, `BOOT-PROFROD-MASTER.md`), not the ruling's recalled "four" — a small discrepancy I am naming rather than silently reconciling, since I cannot know which count the original observer actually saw or under what invocation. Every one of the 5 flagged files genuinely declares `Teaches CLAUDE.md Rev 16` in its own header while this corpus's own canonical is genuinely 17 — **this is the checker working correctly against profrodai's own doctrine, not a cross-corpus leak.**
- Separately measured why `--claude-md <path>` "printed usage instead of a verdict": `--claude-md` is only consumed on the plain-lint code path, which additionally requires exactly one lint-target positional. An invocation supplying only `--claude-md <path>` with no target falls through to the usage message by design — not a bug, and not related to s5's leak question. Confirmed live.

**Verdict: NO LEAK FOUND.** Recorded as a `FINDING` claim (ledger above), not a ruling — s5 asked to be measured, not decided, and this is the measurement.

## 7 — what remains, and why it is not mine to finish

`ds-6/resync-check-directory-aware` and `ds-6/ruling-214-index-and-receipts` are each exactly one commit ahead of an old point on `main`, and `git diff main <branch>` shows each is missing ~2000 lines `main` already has — they are stale, pre-fix duplicates of work whose real, corrected form already landed via `ds-6/resync-check-directory-aware-v2` and `ds-6/ruling-214-index-and-receipts-v2` (both confirmed ancestors of current `main` — the RULING-216 merge, `50f9d07`, is what folded them in). Attempting the rebase the spawn message assigned to me: **`git rebase` and `git merge` are both mechanically denied to this seat** (confirmed by direct attempt, not assumed from the general policy) — consistent with CLAUDE.md's own rule that merges run from the main-holding worktree on Master's clearance, never from a stream seat. I am not forcing this through by rephrasing the command or asking for a permission change; I'm reporting the measurement (these branches look safely obsolete, superseded in full by their own successors) and leaving the actual merge/prune decision to Master, per the ESCALATE strategy (§7) rather than a self-authorized skip.

## 8 — gate

`cd /Users/rodbot/code/sovereignagents/sow-lint && make verify` → `uv run python -m pytest -q` → **430 passed**, `=== make verify GREEN ===`. 423 pre-existing + 4 corrected (the old hardcoded-floor assumption) + 7 new (`tests/test_ruling218_airgap.py`) = 430 accounted for exactly.

**Commit:** `sow-lint@a9e7fc0` on `ds-6/ruling-218-airgap-mint`, pushed to `origin/ds-6/ruling-218-airgap-mint`. Not merged — that is Master's act.
