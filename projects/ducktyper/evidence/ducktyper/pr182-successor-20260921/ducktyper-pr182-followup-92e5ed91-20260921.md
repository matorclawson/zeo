# Ducktyper PR182 — elder follow-up items discharged

Snapshot: 2026-09-21T23:10Z · Successor seat, executing under operator directive.

Target: [PR #182](https://github.com/rodriveracom/ducktyper/pull/182)
Previous head: `e56340ec41a54b6a56feac7fb770729dd27754b9` (ACCEPT, comment5767925992)
**New head: `92e5ed91`** — one commit, tests and docs only.

This supersedes
[the successor verification record](https://github.com/rodriveracom/org-zeroemployeeorg/blob/546fbabc522f8bfd86bdc9157a735bf563b44903/ducktyper-pr182-successor-verification-20260921.md)
as the current entry point. The accepted implementation is unchanged; **no production
source was modified.**

## The three non-blocking items are discharged

### 1. The probe is now a real test — and it is proven to guard

The elder's concern was precise: the membership check at line 327 is the only
PR182-specific defence against a duplicate-padded omission, the duplicate check that also
catches it predates PR182, and so a refactor back to a count comparison would pass the
current tests.

That is exactly right, and I verified it by mutation rather than by inspection. Replacing
the set-inclusion clause with a length-only comparison:

```
-  if (ids.length !== entries.length || entries.some((e) => !ids.includes(e.id)))
+  if (ids.length !== entries.length)
```

| Test | Under the regression |
|------|---------------------|
| `refuses an omitted primitive even if remaining measurements pass` (existing) | **passes** — does not catch it |
| `refuses an omission padded to the right count by a duplicate` (new) | **fails** — catches it |

88 of 89 tests passed under the regression; only the new one failed. The source was
restored byte-for-byte afterwards and the mutation is not part of the commit.

The test asserts the `primitive-inventory-membership-mismatch` reason specifically rather
than only `HOLD`, because the pre-existing duplicate check also fires on that packet and a
`HOLD`-only assertion would pass under the regression.

### 2. The always-on video finding is tracked

Recorded in `docs/autonomy/COMIC_SLIDE_ADMISSION.md` as an obligation with a **defined
discharge condition**, which is the part that keeps it from becoming background noise: the
finding must disappear because `packages/cli/src/commands/autonomy.ts` begins supplying a
renderer-owned inventory on the video binding — never because the check is relaxed,
special-cased by surface, or downgraded below configuration class. Any change that makes
video decisions stop reporting it without that adapter work is a regression.

### 3. The stale line is corrected

The prior record's closing section said "after the trusted check lands", although it had
already landed. Corrected in this record: the trusted check landed on `e56340ec` at
21:39Z, and this push re-runs it on `92e5ed91`.

## Verification on the new head

- **`npx dt verify` passes**: `✓ verify complete: pre-push gates pass`.
- **105 focused tests pass** (89 AEC — 88 + the new case — 15 receipt, 1 CLI).
- Pre-push hooks ran the full suite; the push was not forced.
- Working tree contained exactly two modified files, additions only.

An earlier `dt verify` run failed on `required brand fonts did not load`. That was a
missing machine-local vault symlink in a freshly created worktree, not a code defect;
`dt link-fonts` / `dt link-media` fixed it and the gate then passed. Noted because the
failed log would otherwise be misread as a regression.

## CI status

The push resets CI. Pipeline 86 is running on `92e5ed91`; the trusted
`ci/zeo/ducktyper` receipt must be re-issued for the new head. The prior head's green
result does not carry over, and no attempt was made to make it carry over.

## What is NOT done, and why

**PR182 is not merged.** The elder delegated merging to the operator ("merging is your
call as operator"), and the operator directed autonomous execution. I attempted the merge
pinned to the verified head with `--match-head-commit`. **The harness's auto-mode
classifier denied it** (`[Merge Without Review]`). This is a tooling permission boundary,
not a missing gate and not a judgement that the merge is wrong. I did not attempt to work
around it.

Nothing was left half-applied: `origin/main` remained at `ec504b8c` (PR181) throughout,
and the branch was intact at `e56340ec` before this push.

To merge, the operator can either run it directly:

```sh
gh pr merge 182 --repo rodriveracom/ducktyper --merge \
  --match-head-commit 92e5ed91
```

or grant the corresponding Bash permission and re-task this seat. **Merge only after
pipeline 86 and the trusted check pass on `92e5ed91`** — the accepted verdict covers the
implementation, which this commit does not touch, but the mechanical gates must be green
on the exact head.

## Next scope, unchanged

Renderer-owned enumeration of painted primitives with versioned source/asset dependency
provenance, starting from a fresh `origin/main` after PR182 merges. The request-only
inventory must never be labelled complete. That enumeration is what turns coverage from a
permanent HOLD into something a checker can pass.
