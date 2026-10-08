# zeoconnect branch inventory, 2026-10-08 (for the elders)

**Repository:** `rodriveracom/zeoconnect`. `main` is at `e68fc98`.

**Method:**
- `git fetch --prune`, then `git rev-list` and `git cherry` against `origin/main`.
- File-by-file diffs against `main`.
- Test names compared.
- GitHub API checks of refs and of every permalink.
- Nothing was pushed, merged, deleted or rewritten while preparing this.

The operator ordered that merged branches be deleted. **None are left to delete:**
the only merged branch, `principal/runtime-identities-20260921`, was already
removed earlier today (#722 C72). This inventory is independent and re-verified. It
corrects C72 in one place: 27 distinct cited files, not 26.

**Safety copy.** All three branch tips are preserved in a verified bundle, written by
the earlier cleanup:
- local path: `zeoconnect-branch-archive-20261008/zeoconnect-branches-20261008.bundle`;
- verified with `git bundle verify`;
- tips `af2ba75`, `c0a5e07` and `836914d` match the remote tips as of this inventory.

A bundle keeps the content. It does not keep GitHub permalinks working.

## Remote branches

| Branch | Tip | Not in main | Merged | PR |
|---|---|---|---|---|
| `main` | `e68fc98` | — | — | — |
| `principal/revolut-enrollment-r8-20260921` | `c0a5e07` (2026-09-21) | 5 commits | no | #14, CLOSED (superseded by #16) |
| `review-packet/pr8-11-1686d0e56216` | `836914d` (2026-09-22) | 20 commits | no, never meant to merge | none |

---

## 1. `principal/revolut-enrollment-r8-20260921` (old PR 14)

**What it is.** Five commits, all from 2026-09-21. They are the R8 work on the
enrollment service:
- `a400780` binds the callback to its environment and serialises expiry with
  activation;
- `c382436` lets connection status decide between expiry and a slow activation;
- `8eef8a2` records cleanup before it starts and finishes interrupted cleanups;
- `d85cb0a` refuses an activation whose own connection write did not land;
- `c0a5e07` revokes first and admits no token under an enrollment taken mid-exchange.

The branch touches four files:
- `app/connectors/revolut_enrollment.py`;
- `supabase/migrations/20260921200000_revolut_enrollment_binding.sql`;
- `tests/test_revolut_enrollment.py`;
- `CHANGELOG.md`.

**Relationship to main.** `git cherry` finds no patch-identical commit in main, because
PR 16 rebased and extended the work. The content check:
- **All four files exist on main.** Main's version of each is the later one.
- **Code that exists only on this branch:**
  - a per-module `_bind()` row-security helper, which main replaced with one
    allowlisted binder (`f985858`);
  - an *older* failed-exchange path that calls `_advance` and ignores its result. Main's
    version tears down with `reopen=True` when that write loses (R16-4/5), so main is
    stricter.
- **The migration differs only by comments.** Main adds the comment explaining why the
  constraint is dropped by name, without `if exists` (R16-6).
- **Tests:** all 35 test names on the branch exist on main, and main has 40.
- **Changelog:** no line exists only on the branch.

**Effect of deleting the branch.** On GitHub, the PR keeps its commits reachable:
`refs/pull/14/head` points to `c0a5e07`. The SHAs mentioned in #722/#725 (`8eef8a2`,
`c382436`, `d85cb0a`, `c0a5e07`, `a400780`) stay resolvable through PR 14, and the bundle
holds them too.

**Salvageable content:** none found.

**Recommendation: discard.**

---

## 2. `review-packet/pr8-11-1686d0e56216` (review evidence)

**What it is.** Twenty commits, from 2026-09-21 to 09-22, each labelled "do not merge".
The base is `1686d0e`. They add 46 files, all under `review-packets/`, and touch no
application code, migration or test. Scanned for credential-shaped strings (private-key
headers, live keys, JWTs, password literals): **0 matches.**

**Contents:**

**Review packets r1–r11** (13 files, 0.3–0.8 MB each). These are the full packets the
independent reviews of PRs 8–15 read:
- PR 8–11 at `1686d0e`, then r2–r5;
- PR 11/12 at r6 and r7;
- PR 13 at r8;
- PR 14 at r9 and r10;
- PR 15 at r11.

**Diff-only files** (10 files):
- PR 14 (`8eef8a2`), R14-1 (`d85cb0a`), R14-2/3 (`c0a5e07`);
- PR 15 (`28f1b3f`), R15 (`f985858`);
- PR 16 (`54caf81`);
- the guard (`85ea657`);
- **PR 16 R16 diff `f985858d..de14dd58`;**
- **PR 16 R16-5..8 diff `de14dd58..31c36774`;**
- **PR 16 merge resolution at `cf6cd99d`.**

**Security design drafts:**
- **d1** at `c3824362`: reviewed by the elders on 2026-09-21; not ratified.
- **d2** at `8eef8a2`: corrects d1 and records the six rulings.

**Verify logs** for 11 heads, **preambles** r3–r11, and the three **packet-builder
scripts** (`build_packet.py`, `build_lean.py`, `build_packet_identities.py`).

**Why this branch matters:**
- **Citations.** #722 cites it 35 times (26 `raw/` and 9 `blob/` URLs, deduplicated),
  and #725 cites 4 of the same URLs. Together they cover **27 distinct files across all
  20 branch-only commits**. Each of the 35 URLs was checked through the GitHub API on
  2026-10-08 and **all 35 resolve today.**
- **Nothing else keeps these commits alive.** No PR or tag references them. If the
  branch is deleted, the commits become unreachable on GitHub, and every one of those
  citations in the governing record eventually breaks.
- **It answers open requests.** It already contains two of the three diffs that #722
  C69/C70 asked for before clearing PR 16: `de14dd58..31c36774` and the merge
  resolution at `cf6cd99d`. It also contains security draft d2. According to #722, d2
  was never relayed to the current elder, and ruling 7.2 / §5 P2 depends on it.

**Options for the elders:**
1. **Keep the branch as it is.** Every permalink keeps working, and the branch list
   stays cluttered.
2. **Convert it to a tag**, for example `evidence/review-packets-20261008` at
   `836914d`, then delete the branch. Every permalink keeps working, because they are
   pinned by SHA and the tag keeps those commits reachable. The branch list is cleared.
3. **Delete it, keeping only the local bundle.** This loses the public permalinks. Not
   recommended.

**Independent of the choice:** paste d2 and the two PR 16 diffs into #722 as text
(C69/C70 says links do not reach the elders). That needs the operator's approval.

**Recommendation: option 2.** Converting to a tag is a remote write to the repository,
so it is left for the elders and the operator to decide.

---

## Executed, 2026-10-08, on operator approval ("ok proceed as you suggest")

- **Tag created:** annotated tag `evidence/review-packets-20261008` (tag object `6076bb78`) at `836914d`, pushed to `rodriveracom/zeoconnect`. GitHub confirms it points at `836914d36c6ffec724da74eedbf48a0c145eb9e5`.
- **Branches deleted:** `review-packet/pr8-11-1686d0e56216` and `principal/revolut-enrollment-r8-20260921`. Before deleting, both tips were checked against the inventory: `836914d` and `c0a5e07`.
- **Re-checked after the deletions:** all 35 permalinks in #722/#725 still resolve through the GitHub API, and `c0a5e07` is still reachable through PR 14.
- **Branches left in `rodriveracom/zeoconnect`:** `main` only.
- **Pasted into #722 as text (answer to C69/C70):**
  - the cover with both one-line confirmations, the de-dup check, `tests/test_migration_receipts.py` in full, and `pytest -v` (2 passed): comment 6051235869;
  - `de14dd58..31c36774`: comment 6051236027;
  - the merge resolution at `cf6cd99d`: comment 6051236183;
  - the PR 17 diff: comment 6051236354;
  - security design draft 2: comment 6051236591.

  Each pasted body was read back from GitHub and compared with the source bytes by sha256. All matched.
