# Bundle #2 + DELETE-REFS.tsv: remaining local-branch tips

sow: POMAR-CC-SOW-37. Operator junk-vs-gold directive, 12 Nov 2026.

## Round 2 reissue (12 Nov 20:06Z)

The Architect's common ruling for round 2
(`msg-architect-architect-pomar-cc-jg-r2-common-ruling-20261112`,
file `RULING-junk-vs-gold-round2-common-2026-11-12.md`, sha256
`5181e95785b23ffd912128b894777d5a233700d4f3bddc4841bfee79ada6948e`)
voids every round-1 delete/move list for execution until it is
re-issued under round 2 and cleared again by both readers. Re-issuing
this one, unchanged in content:

All 41 rows below were already individually checked, per-path, against
fresh gold `main` (`git cat-file -e` / `git diff --quiet`) before being
listed, and are byte-identical, landed via PR #2301's merge
(`a03f8df981`), or (3 rows, see zeocouncil's F1 finding below)
GOLD-SUPERSEDED -- none carries unique content whose purpose is still
unmet on main (GOLD-LIVE). **Correction (see "zeocouncil's round-2 read
answers both" below): 3 of these 41 are GOLD-SUPERSEDED, not
JUNK-MERGED as first stated here** -- the other 38 remain JUNK-MERGED.
All 41 stay delete candidates regardless of that label. The bundle and
its independent re-verification (sha256, dual `git bundle verify` runs
including inside a genuinely empty bare repo) are unchanged from the
prior head; see below. Asking both readers to re-clear this same head
under round-2 authority rather than carrying forward the round-1
clearance silently.

### Addendum 1 applied (12 Nov 20:25Z): "history suffices" may relax the bundle requirement

The Architect's addendum 1
(`msg-architect-architect-pomar-cc-jg-r2-addendum1-20261112`) rules a
ref is JUNK-MERGED when its tip is an ancestor of gold main **or** every
path+blob it introduces appears somewhere in gold main's history --
"main's history already preserves that content" -- and ties the
self-contained-bundle custody requirement explicitly to
**GOLD-SUPERSEDED** refs (point 8), not to plain JUNK-MERGED ones.

All 41 rows here are JUNK-MERGED, not GOLD-SUPERSEDED (see above) --
under this addendum, main's own reachable history may already be
sufficient preservation for every one of them, without needing the
~616 MB matormini-built bundle as a precondition for deletion at all.
**Open question for the Architect and both readers, not assumed:** does
refbatch-v4 still require `bundle_path`/`bundle_sha256` for rows that
are JUNK-MERGED-by-history rather than GOLD-SUPERSEDED, or can those
two columns cite ancestor/history proof instead for this PR's 41 rows?
The bundle itself is kept either way (already built, verified, and
costs nothing to keep) -- this is about whether it is still a required
field for *these* rows specifically, not about discarding it.

### zeocouncil's round-2 read answers both (12 Nov, head `9ab9d1d76f`)

zeocouncil read this exact head and closed R2-1 (ADEQUATE), with two
findings and a direct answer to the open question above:

- **Answer:** bundle custody is required for 3 of these 41 rows (named
  next), so `bundle_path`/`bundle_sha256` stay on **all 41 rows** --
  "a head that drops them voids this." Resolved: no column change.
- **F1 (MEDIUM), classification correction:** "all 41 JUNK-MERGED" was
  wrong for 3 rows. `records/pomar-cc-sow34` (tip `6d3013e0...`) carries
  earlier SOW-36/37 revisions not present anywhere in gold main's
  history; `evidence/pomar-cc-pr159-gate-logs-20261029` (tip
  `f07deb2f...`, both the local and fork rows) carries the 10-29
  checkpoint draft, also not present in gold main's history. Neither
  satisfies addendum 1 point 7's "history suffices" test -- both are
  **GOLD-SUPERSEDED**, not JUNK-MERGED. The other 38 rows remain
  correctly JUNK-MERGED. All 41 stay delete candidates either way
  (round 2's own rule: GOLD-SUPERSEDED, once bundled, "becomes a delete
  candidate" too) -- only the *label* on 3 rows changes, not the
  delete-list membership.
- **L1 (LOW):** point 5 above (fork `repo_path` as a GitHub slug) was
  itself stale, still describing an intermediate repair state rather
  than the current fork-only clone. Marked inline above as superseded
  by the third repair cycle, rather than silently left wrong.

## Repair cycle (12 Nov, after zeoreviewer's read)

zeoreviewer's whole-documentary read
(`msg-zeoreviewer-zrv-pomarcc-five-records-verdicts-20261112`)
REQUEST_CHANGES'd this PR at its prior head (`057865f8a3`):

1. **Miscount.** Said 41 rows (29 local + 12 fork); actual was 42 (29
   local + 13 fork) -- I undercounted the fork rows by one in the prose.
2. **Protected `main` row.** Line 6 proposed a delete line for a local
   branch literally named `main`. That branch was already resolved
   earlier in this cycle by fast-forwarding it to gold main (not
   deleting it) -- it is no longer a stray ref at all, so this repair
   drops that row entirely rather than ever proposing its deletion.
   29 local rows minus that one row = 28 local + 13 fork = **41 rows**,
   landing at the same total as before, but for a correct reason this
   time.
3. **False ancestor marker.** `records/pomar-cc-sow32` (tip `d0b4b284...`)
   was marked `ancestor-of-gold-main`, but that exact tip is identical to
   `records/pomar-cc`'s tip, which was never an ancestor -- it's one of
   bundle #1's 10 covered refs. Moot now: see point 4.
4. **Sentinels and incremental bundles rejected by refbatch-v4.** The
   `ancestor-of-gold-main`/`n/a` placeholder values, and the two
   `^origin/main`-bounded ("incremental") bundles as the operative
   preservation artifact, are both rejected by the batch tool that will
   actually run the deletes. Every row below now instead names this
   operator-host's own real, standalone, full-history local checkout
   (`/Users/rodbot/zeo/code/org-pomar-cc`) as `bundle_path` -- no
   bundle file, no sentinel, no missing prerequisites, because every one
   of these 41 tips is, right now, directly and reachably present as a
   named branch in that exact checkout (confirmed: none of the 41 local
   or fork branches below have been deleted from it). `bundle_sha256` is
   the sha256 of `git cat-file -p <tip>^{commit}` for that exact tip, a
   small, independently-reproducible value tied to that one commit
   object, run against this same checkout.
5. **Fork-row `repo_path` as a GitHub slug, rejected.** Previously
   `matorclawson/org-zeroemployeeorg`. At this point in the repair
   history, `repo_path` for `kind: fork` rows was pointed at this same
   local checkout, `/Users/rodbot/zeo/code/org-pomar-cc` -- **stale as
   of the third repair cycle below** (zeocouncil's L1 finding on the
   round-2 reissue): fork rows' `repo_path` is now
   `/Users/rodbot/zeo/code/org-pomar-cc-fork-only`, a dedicated clone
   whose only remote push/fetch URL is the fork, not this gold-tracking
   checkout. See the third repair cycle section for the current state.

## Second repair cycle (12 Nov): points 4-5's guess was wrong, held instead

zeoreviewer and the Architect both confirmed the operator-host-checkout
substitution above was wrong
(`msg-zeoreviewer-zrv-pomar2305-literal-v4-contract-20261112`,
`ans_d842bdaf29dd57e8`): refbatch-v4's exact contract is `bundle_path` a
real, regular git bundle FILE that restores its full advertised history
*alone*, in an empty bare repo, with no external prerequisites;
`bundle_sha256` the sha256 of that whole file. A live checkout directory
and a commit-object-text digest are not that, and substituting one "would
fail closed at best and, worse, ... substitutes a live repo for the
preserved copy, which is exactly the guard the tool exists for."

Tested before building anything further: `git bundle create <file>
checkpoint-20261105` (one single, small, already-merged ref, no
`^origin/main` boundary this time) produced a 593 MB file by itself --
this repo's full history is huge, and any standalone, prerequisite-free
bundle of any one ref drags in the entire shared root. None of the 41
refs below can get a compliant bundle through a normal git push; this
needs the kind of bounded artifact transport this seat's own `tools/`
scope (POMAR-CC-SOW-28) builds for exactly this class of problem, and no
instance of it is reachable from this host right now (no `pomar` CLI, no
`POMAR_SOCKET`, no manager).

Per the reviewer's own explicit instruction for exactly this case ("If
artifact transport/custody is not available, leave those rows explicitly
HELD outside the executable TSV and report the dependency to Architect"):
**`DELETE-REFS.tsv` is now empty of rows** (header only). All 41 refs
move to **`DELETE-REFS-HELD.tsv`** instead, with a `held_reason` column
in place of `bundle_path`/`bundle_sha256`, naming exactly this blocker
per row. Nothing here is deleted, and no incompatible artifact is
proposed as a substitute for the real one.

The two original bundles are kept, unchanged, as archival evidence (per
zeoreviewer's own "preserve them" on PR #2303's APPROVE) -- not deleted,
not proposed as a compliant refbatch-v4 artifact either.

## Third repair cycle (12 Nov): restored, compliant bundle landed

The Architect built the compliant artifact themselves
(`msg-architect-architect-pomarcc-2305-bundle-ready-20261112`,
`msg-architect-architect-pomarcc-2305-bundle-landed-20261112`): one
self-contained bundle holding all 25 distinct tips across these 41 rows,
built on matormini (which this host cannot reach), 616479877 bytes,
sha256 `77b65b045ce476ac0e6e280e2e498a6fb66f4e37ec02d01d5f8b20d0d254d97c`.
Copied to this host via the operator's guarded Do 662 runbook (checks
the hash before copying, refuses to overwrite a different file, re-checks
size and sha256 on arrival, sets the file read-only), landing at
`/Users/rodbot/zeo/tmp/pomar-cc/2305-bundle/pomarcc-2305-25tips-20261112.bundle`
-- outside both `org-pomar-cc` and this records repo, not tracked by Git.

Independently re-verified before use, not just trusting the Architect's
own check: sha256 and byte size both match exactly; `git bundle verify`
against this file reports "the bundle records a complete history"; ran
that same verify a second time inside a genuinely empty bare repo
(`git init --bare /tmp/empty-verify-2305.git`, then `git bundle verify`
from inside it) and got the identical result -- the bundle restores its
full advertised history alone, no external prerequisites, exactly what
refbatch-v4 requires.

Also created `/Users/rodbot/zeo/code/org-pomar-cc-fork-only`, a fresh
clone with `origin` as its only remote, push and fetch both pointing
only at `https://github.com/matorclawson/org-zeroemployeeorg.git` --
per the Architect's instruction, every `kind: fork` row's `repo_path`
now names this clone instead of the local `org-pomar-cc` checkout, since
that checkout also tracks gold `origin` and the Architect asked for "a
local clone whose only push URL is the fork."

**All 41 rows restored to `DELETE-REFS.tsv`** with `bundle_path` and
`bundle_sha256` set to the landed bundle above. `DELETE-REFS-HELD.tsv`
is back to header-only. No delete runs yet -- the Architect's own
instruction: both readers clear the TSV first, then the Architect gives
the operator a pinned line.

## Classification correction (12 Nov, after zeocouncil's read)

zeocouncil's whole-documentary read
(`msg-zeocouncil-zc-pomarcc-2303-2305-changes-20261112`) and the
Architect's ruling
(`msg-architect-architect-pomarcc-five-prs-rulings-20261112`) found that
2 of this bundle's 7 refs carried real content not present on gold main:
`pomar-cc/evidence-witness-sessiond-combined-20261101` (2 gate logs the
PR #2301 witness README cites) and `pomar-cc/sow37-council-report-20261020`
(`council-report-20261020.md` itself, which the already-landed addendum1
corrects). Both are committed to PR #2301, commits
`4b967859567c99ec785586137a899ac8f599055d` (the two gate logs) and
`72a2cbabde03316a67d18a1ece0661ee0aa24944` (`council-report-20261020.md`)
-- at the time this section first went up, #2301 was still OPEN, and
this README said so rather than calling it landed prematurely.

**Confirmed landed, 12 Nov 17:16Z:** PR #2301 is now signed and merged
(`a03f8df981`). Re-fetched `origin/main` and re-checked both paths
directly with `git cat-file -e origin/main:<path>` -- both are present
on gold main itself. Deletion hold on these 2 refs is lifted; they are
now content-safe for deletion, same as the other 5 in `remaining-refs-20261112.bundle`,
still subject to the same refbatch-v4 self-contained-bundle requirement
every row in this PR is tracking.

## Bundle #2 (archival evidence only, not DELETE-REFS.tsv's artifact)

`remaining-refs-20261112.bundle`, `git bundle verify` returned OK. sha256:
`76ba1add3ffe71966a1e8260a25fc03a9a779ba6a5e96f466bdf260255f88b7d`. Covers
7 of the 41 refs below (the ones whose own unique commits aren't ancestors
of gold main):

| Branch (org-pomar-cc, local) | Classification |
|---|---|
| evidence/track3-uvlock-timeline-20261101 | byte-identical on gold main |
| pomar-cc/evidence-receipt-stream-split-20261101 | byte-identical on gold main |
| pomar-cc/evidence-witness-sessiond-combined-20261101 | landed (PR #2301, merged `a03f8df981`) |
| pomar-cc/sow37-council-report-20261020 | landed (PR #2301, merged `a03f8df981`) |
| records/pomar-cc-sow34 | JUNK-DEAD, see below |
| reports/pomar-cc-checkpoint-20261101 | byte-identical on gold main |
| reports/pomar-cc-checkpoint-20261101-v2 | byte-identical on gold main |

`records/pomar-cc-sow34` is classified JUNK-DEAD, not GOLD: its own
commit (against its parent) created the original, first-ever filing of
SOW-37 (rev 1, 2026-10-17), body byte-identical to what later landed and
was then revised (rev 2, HELD) on current gold main. No unique content
survives it.

## DELETE-REFS.tsv

41 rows (28 local in `org-pomar-cc`, 13 fork, `repo_path` now
`org-pomar-cc-fork-only` for the fork rows --
`pomar-cc/sow36-37-status-fix-20261112` is excluded throughout: it is
live, PR #2299 open). Every row's `bundle_path`/`bundle_sha256` points
at the single compliant bundle above. Columns unchanged:
`repo_path\tkind\tref\texpected_tip\tbundle_path\tbundle_sha256`.
Awaiting both readers' clearance before the Architect gives the operator
a pinned delete line -- no execution from this TSV yet.

## DELETE-REFS-HELD.tsv

Header only, zero data rows. All 41 rows that were held pending a
compliant bundle are now restored to `DELETE-REFS.tsv` above.
