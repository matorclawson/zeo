---
sow: ds-6
n: 21
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 20
issue_first: true
requested_by: ruling/RULING-220-an-instrument-names-the-state-it-read.md
done_when: "sow-lint --mint ruling against the real profrodai/org-master corpus returns the ref-scan-corrected value, not the disk-only one, with the arithmetic shown (disk says X, N ref(s) claim up to Y -> MINTING Z); a clean corpus with no colliding refs prints the bare disk value with no false arithmetic line; the exact RULING-220 A1.2 worked example (disk 44, refs 45 and 46 -> 47) is reproduced with real git remotes and two colliding refs at different heights, not just one; and every other verb this seat has built is checked against the general rule, not assumed clear"
restaufwand: "0 for this SOW's own scope. The general rule (A1.2) was checked against every verb this seat owns this session, not just the mint - see s2 below for the per-verb accounting, all found not-applicable or already-stated-bound rather than silently skipped."
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: 2e20553
last_head_work_repo: cb43256
ledger:
  - claim: mint-returns-the-widest-state-value-not-the-narrowest
    state: SHIPPED
    commit: "sow-lint@7086e20"
    check: "verified the coordinator's report at its source (ruling/RULING-220 AMENDMENT A1, commit 2e20553) before writing any code - confirmed the exact defect: cli.py printed nxt at the old line 357, scan_ref_ruling_claims was not called until line 363, so the wider read could never change an already-printed number. Fixed by computing ref_claims and the collision-adjusted value BEFORE the first print. uv run pytest -q -> 433 passed (430 base + 3 new), one existing test's assertion of the OLD wrong behavior (next ORG-SCOPE ruling id = 218 on a corpus where a peer already claimed 218) corrected to assert the new honest value (219) plus the new arithmetic line. make verify GREEN."
  - claim: exact-a1-2-worked-example-reproduced-with-two-refs-at-different-heights
    state: SHIPPED
    commit: "sow-lint@7086e20"
    check: "test_the_exact_ruled_worked_example_disk_44_refs_45_and_46_mints_47 in test_ruling220_a1_mint_value_honesty.py - real bare origin remote, real disk state (RULING-043 landed, disk-only next=44), TWO real peer branches pushed independently claiming 45 and 46. Asserts 'next ORG-SCOPE ruling id = 47', 'disk says 44', 'MINTING 47', AND both claimant refs named individually - proving the fix takes the HIGHEST collision, not just the first one it finds. Two sibling tests pin the exact-match boundary (a ref claiming precisely the disk answer still advances by one) and the negative case (zero collisions leaves the value AND the arithmetic line completely absent, proving this is not a blanket +1)."
  - claim: verified-against-the-real-profrodai-corpus-not-only-synthetic-fixtures
    state: SHIPPED
    commit: self
    check: "uv run sow-lint --mint ruling /Users/rodbot/code/profrodai/org-master (read-only, no writes - confirmed by inspecting the command before running it) -> 'next ORG-SCOPE ruling id = 47, disk says 46, 1 pushed ref(s) claim up to 46 -> MINTING 47, ... refs/remotes/origin/zeo-master/ruling-046 already carries RULING-46'. The raw numbers differ from the coordinator's own measurement (46 vs their 44) because it is a live, actively-changing corpus - RULING-46 has since landed on disk there - but the ARITHMETIC matches the ruled shape exactly: disk value, a colliding ref at or above it, minted value = highest collision + 1. sovereignagents/org confirmed unaffected (non-regression): --mint ruling there still returns 221 with 'still free', no collision, no false arithmetic line."
  - claim: general-rule-checked-against-every-other-verb-this-seat-owns
    state: FINDING
    commit: self
    check: "RULING-220 A1.2's general form (an instrument reading two states of differing width must compute its value from the wider one) was checked, not assumed, against every verb built this session: --mint sow has NO analogous wider read to consult today (no ref-scan exists for SOW numbers), so there is no narrow/wide split to get wrong there - not an instance. --inbox/--locate/--board/--ruling-index/--stream-index/--digest report existing state plus metadata ABOUT that state; none of them compute a single acted-upon value with a narrow and a wide candidate, so the defect shape does not apply. --commit-check-corpus already states its own bound explicitly, in its own code comment AND in ds-6-SOW-15's ledger ('does NOT catch the cross-seat case... the peer's file is not on disk yet') - RULING-220 A1.3's own escape hatch ('if a condition genuinely cannot be acted on, that must be stated as the reason') is already satisfied there, so it is not a fifth instance waiting to be found, it already names why the gap exists rather than leaving it silent."
  - claim: both-ruling220-branches-proven-mutually-conflict-free
    state: FINDING
    commit: self
    check: "this branch (ds-6/ruling220-a1-mint-value-honesty, based on the post-RULING-218-merge main) and my earlier still-unmerged ds-6/ruling220-instrument-names-its-state (based on the pre-merge main) now diverge from different points on main. Rather than assume compatibility, cherry-picked all three of the earlier branch's commits onto a disposable copy of this branch's tip: zero conflict markers, valid syntax, 457 tests passed combined. Throwaway branch discarded completely afterward; this branch's own state confirmed unchanged (433 passed) after cleanup."
---

# ds-6-SOW-21 — RULING-220 AMENDMENT A1: the mint's value now comes from the widest read

## 0 — verified at the source, as instructed, before writing anything

Read `ruling/RULING-220` Amendment A1 (`org@2e20553`) to EOF before touching code. The
diagnosis is precise and I confirmed it directly in the pre-fix source rather than trusting
the summary: `cli.py`'s old line 357 printed `nxt` — the disk-only answer — and
`scan_ref_ruling_claims` was not called until line 363, six lines later. There was no point
in the function, before this fix, where the wider read could still change what had already
gone to the terminal. The bug was the *ordering*, exactly as diagnosed, not the arithmetic
inside `scan_ref_ruling_claims` itself (which the coordinator's own measurement already
credited as firing correctly and naming claimants precisely).

## 1 — the fix

`scan_ref_ruling_claims` now runs, and the collision set is computed, **before** the first
`print`. When any pushed ref claims an integer ≥ the disk-only answer, the minted value
becomes `max(disk_answer, highest_colliding_claim + 1)` — never the narrower disk-only number.
The banner shows the arithmetic when it applies and nothing extra when it doesn't:

```
MINT: next ORG-SCOPE ruling id = 47
  disk says 44, 2 pushed ref(s) claim up to 46 -> MINTING 47
  read from 3 ruling home(s), 46 existing ruling file(s) seen
  ...
  ⚠ REF-COLLISION: 2 pushed ref(s) already claimed >= the disk-only answer (44) - accounted for in the number above:
      <ref> already carries RULING-46 at <path>
      <ref> already carries RULING-45 at <path>
```

A clean corpus (no colliding ref) prints the bare disk value with **no** arithmetic line at
all — pinned explicitly by `test_no_collision_leaves_the_disk_answer_completely_unchanged`, so
the fix cannot regress into a blanket `+1` that would itself be a new dishonest constant.

## 2 — the general rule, checked against every verb this seat owns (not assumed clear)

RULING-220 A1.2: *"when an instrument reads two states of differing width, its RETURNED VALUE
is computed from the WIDEST one… Check your other verbs against this — I have only proven the
mint."* Checked, not skipped:

| verb | has a narrow/wide value split? | verdict |
|---|---|---|
| `--mint sow` | No ref-scan exists for SOW numbers at all today | not an instance — no wider read to consult |
| `--inbox`/`--locate`/`--board`/`--ruling-index`/`--stream-index`/`--digest` | Report existing state + metadata about that state; no single acted-upon value with a narrow/wide candidate | not an instance — different shape entirely |
| `--commit-check-corpus` | Its bound (cannot see the cross-seat race) is already stated explicitly, in the code's own comment and in `ds-6-SOW-15`'s ledger | **not a violation** — A1.3's own escape hatch ("if a condition genuinely cannot be acted on, that must be stated as the reason") is already satisfied here |

No fifth instance found this pass. Recorded as a `FINDING`, not asserted silently — the
checking itself is the deliverable RULING-220 A1.2 asked for.

## 3 — verified against the real, live profrodai corpus (read-only)

```
$ sow-lint --mint ruling /Users/rodbot/code/profrodai/org-master
MINT: next ORG-SCOPE ruling id = 47
  disk says 46, 1 pushed ref(s) claim up to 46 -> MINTING 47
  ...
  ⚠ REF-COLLISION: 1 pushed ref(s) already claimed >= the disk-only answer (46) - accounted for in the number above:
      refs/remotes/origin/zeo-master/ruling-046 already carries RULING-46 at ...
```

The raw numbers differ from the coordinator's own measurement (46 vs. their 44) — this is a
live corpus and `RULING-46` has since landed on disk there, narrowing the gap from two
colliding refs to one. **The arithmetic shape matches exactly**: disk value, a colliding ref
at or above it, minted value = highest collision + 1. No write was made to that corpus —
`--mint` is read-only; confirmed before running. `sovereignagents/org` (this org's own
corpus) confirmed unaffected: still returns `221`, `still free`, no collision, no false
arithmetic line.

## 4 — two RULING-220 branches now exist; proven mutually compatible, not assumed

This fix landed on a **new** branch (`ds-6/ruling220-a1-mint-value-honesty`, cut from the
post-`ds-6/ruling-218-airgap-mint`-merge `main`) rather than the earlier
`ds-6/ruling220-instrument-names-its-state` (still unmerged, cut from the *pre*-merge `main`,
reported in `ds-6-SOW-20`). Rather than assume the two are compatible because they're
"both RULING-220 work": cherry-picked all three of the earlier branch's commits onto a
disposable copy of this branch's tip. **Zero conflict markers, valid syntax, 457 tests passed
combined.** Throwaway discarded completely; this branch's own state reconfirmed unchanged
(433 passed) afterward.

## 5 — what shipped, where

`sow-lint@7086e20` (branch `ds-6/ruling220-a1-mint-value-honesty`, unmerged): the ordering fix
in `_mint`, one corrected pre-existing test assertion, three new tests. **433 tests pass**,
`make verify` GREEN.

## 6 — status of all sow-lint branches this seat currently holds unmerged

- `ds-6/ruling220-instrument-names-its-state` (`e7e3d16`) — RULING-220 §2/§3 disclosure +
  `--digest`, reported in `ds-6-SOW-20`. Unchanged this SOW.
- `ds-6/ruling220-a1-mint-value-honesty` (`7086e20`) — this SOW. Proven conflict-free against
  the one above (§4).
- The old `785c56e`/`d0b2748` pre-fix branches remain untouched, left as history.
