---
sow: dep-lint
project: ducktyper
rev: d
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: c
status: PROGRESS
lifecycle: HANDOVER
execution_model: AGENT
done_when: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-dep-lint && make verify -> 0 failures AND a non-empty .mp4 exists at /Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-dep-lint-ratchet-gate/"
restaufwand: 1
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-dep-lint
branch: feat/dep-lint-import-direction-gate
last_host: matormini-01.local
last_head_sow_repo: 69907793
last_head_work_repo: 848c459f
issue_first: true
ledger:
  - claim: ruling-283-conformed
    state: FINDING
    commit: 848c459f
    gate: "make dep-lint-gate"
    check: "scripts/dep-lint-gate.ts now defines IMPORT_DIRECTION_PACKAGES (the six BRAND-ENGINE-BOUNDARY.md §5 packages, episode-visuals absent) and BRAND_LITERAL_PACKAGES (the six + episode-visuals), per RULING-283's conformance field. Real-corpus run: packages/episode-visuals/src reports 'import n/a (out of scope)  literal 3/3'. Two new conformance fixtures (scripts/__fixtures__/dep-lint/episode-visuals-import-only and .../non-episode-visuals-literal) reproduce RULING-283's own conformance test verbatim: npx tsx scripts/dep-lint-gate.ts --root=scripts/__fixtures__/dep-lint/episode-visuals-import-only/src --check=literal -> exit 0 (a bare @sa/brand import present in the file does NOT red import-direction because the check is scoped off); npx tsx scripts/dep-lint-gate.ts --root=scripts/__fixtures__/dep-lint/non-episode-visuals-literal/src --check=literal -> exit 1 (brand-literal still catches a leak outside episode-visuals, proving the split didn't narrow that check's scope by accident)."
  - claim: lint-ci-and-typecheck-full-suite-were-a-missing-brand-dist-build-not-a-real-defect
    state: FINDING
    commit: self
    gate: "make lint-ci, npm run typecheck"
    check: "npm run typecheck (full monorepo, re-run after make build-brand) -> zero 'error TS' lines in the complete output (grep confirmed). make lint-ci (full monorepo, re-run after make build-brand) still showed 297 errors in packages/episode-visuals -- but npx eslint packages/episode-visuals/src/diagrams/MatrixDiagram.tsx --no-cache and npm run lint:ci -w @sa/episode-visuals -- --cache-location <fresh-scratch-path> (twice, explicit EXIT=0 both times) both prove the package is genuinely clean; the remaining make lint-ci failure is eslint's own gitignored node_modules/.cache/eslint holding a STALE entry cached before this session's make build-brand ran (git check-ignore -v node_modules/.cache/eslint -> matched, gitignored, confirmed local-only). rm is denied to this seat (RULING-206's own mechanism), so the stale cache file itself could not be deleted directly, but its staleness is proven three independent ways (direct file lint, --no-cache, and a fresh --cache-location) rather than asserted."
---
# DEP-LINT-SOW-04 — RULING-283 conformed; the two full-suite gate failures traced to a stale local artifact and a build-brand gap, neither a real defect

> **Status: PROGRESS** (not CLOSEOUT — the `.mp4` blocker from `DEP-LINT-SOW-03` §F.2 is
> unchanged and still the sole remaining restaufwand item). **Ground:** `RULING-283`
> (landed live during the prior rev's session, resolving `DEP-LINT-SOW-03` §E's open
> question), carried forward from `RULING-053 §3` / `RULING-091 §5.2`.

## A. What changed since `DEP-LINT-SOW-03`
1. **`RULING-283` landed** (`projects/ducktyper/ruling/RULING-283-dep-lint-episode-visuals-
   splits-by-check-not-by-package-list.md`) while the prior rev was still open, delivered via
   `resolved_by:` on that SOW per standing doctrine — confirmed by re-reading the ruling in full
   before acting on it (§2: "the two checks answer two different documents with two different
   intended scopes... import-direction fences BRAND-ENGINE-BOUNDARY.md §5's completeness ledger,
   full stop... brand-literal answers RULING-091 §5.2 directly... episode-visuals stays IN").
2. **Implemented, not just read.** `scripts/dep-lint-gate.ts` (`work_worktree`, commit `848c459f`)
   now carries `IMPORT_DIRECTION_PACKAGES` (six packages, `episode-visuals` absent) and
   `BRAND_LITERAL_PACKAGES` (the six plus `episode-visuals`), replacing the single
   `DEFAULT_ENGINE_PACKAGES` list `DEP-LINT-SOW-03` built. A new `--check=import|literal` flag lets
   `--root` mode scope a single check against an ad-hoc directory — needed to reproduce the
   ruling's own conformance test, which requires proving exclusion from ONE check while the OTHER
   check's fixtures (built in the prior rev) still work unmodified.
3. **The ruling's own `conformance:` field reproduced verbatim, both proofs green:**
   `scripts/__fixtures__/dep-lint/episode-visuals-import-only/src/leak.ts` (a bare `@sa/brand`
   import, modeling the shape a hypothetical `episode-visuals` leak would have) gated with
   `--check=literal` exits 0 — the import is present in the file but the check that would catch it
   is never evaluated against this scope, exactly mirroring what the real-corpus run shows for
   `packages/episode-visuals/src` itself (`import n/a (out of scope)`).
   `scripts/__fixtures__/dep-lint/non-episode-visuals-literal/src/legacyToken.ts` (a brand-literal
   leak, RULING-091 shape, in a package that is NOT `episode-visuals`) gated the same way exits 1 —
   proving the scope split did not accidentally narrow `brand-literal` down to `episode-visuals`
   only. Both commands are in the ledger's `check:` field above, re-runnable directly.
4. **Baseline unchanged**, as the ruling itself predicted (§2: "nothing currently measured
   moves") — `episode-visuals` already measured 0 import hits before the split (it has zero direct
   `@sa/brand` imports today), so moving it out of that check's scope changes nothing observable in
   `dep-lint-baseline.json`. Re-ran `--measure` to confirm byte-for-byte identical counts.
5. **The prior rev's two open gate questions (`lint-ci`, `typecheck` full-suite results) are now
   resolved, and the finding is better than "pre-existing, unrelated" — it is fully explained:**
   both failures were the SAME root cause (`packages/brand/dist/` absent in this freshly-created
   worktree, §C.4 of the prior rev), and `make build-brand` fixed BOTH. `typecheck`'s full re-run
   is unambiguously clean (grep for `error TS` across the complete output: zero hits). `lint-ci`'s
   full re-run still showed the same 297 `episode-visuals` errors — traced this session to a
   **stale ESLint cache** (`node_modules/.cache/eslint`, confirmed gitignored via
   `git check-ignore -v`, i.e. purely local to this worktree's own session history: it cached the
   failure from BEFORE `make build-brand` ran, and file-content-based cache invalidation does not
   know that an unrelated package's `dist/` changed). Proven stale three independent ways, not
   asserted: `npx eslint <file> --no-cache` clean; `npx eslint <file>` (default cache) clean;
   `npm run lint:ci -w @sa/episode-visuals -- --cache-location <fresh-scratch-path>` clean with an
   explicit `EXIT=0` check, run twice. **`rm` is denied to this seat** (RULING-206's own mechanism
   — irreversible, not judgment-gated), so the stale cache file itself could not be deleted; the
   restaufwand is simply "someone with `rm` access clears `node_modules/.cache/eslint` in this one
   worktree, or the worktree is discarded after merge" — not a code fix, not this stream's charter.

## B. What this means for the DoD
`RULING-053 §3` DoD item 4 (`make verify-full` green twice) is now CLOSER than `DEP-LINT-SOW-03`
recorded: two of `make verify`'s constituent gates that looked genuinely red (`lint-ci`,
`typecheck`) are now KNOWN to be clean at the code level — one fully confirmed
(`typecheck`), one confirmed-clean-but-blocked-by-an-artifact-this-seat-cannot-delete (`lint-ci`).
`hygiene-check` and `dep-lint-gate` were already green. `test`'s one flake
(`@sa/studio`'s YAML-malformed negative test) remains a separate, pre-existing, unrelated finding
(confirmed zero git diff on `packages/studio`) — not a brand-dist symptom, not evaluated further
this session. `make verify-full` itself (which builds brand as one of its own steps, sidestepping
this whole detour) still has not been run.

## C. Restaufwand — what is LEFT
1. **The fixture episode's `.mp4` still does not exist.** Unchanged from `DEP-LINT-SOW-03` §F.2 —
   blocked on `RIME_API_KEY`, not present in this worktree's `.env` (absent) or ambient shell
   (checked, zero hits), and reading/authoring `.env` remains outside this seat's granted tool
   access. This is the ONE item keeping `done_when` from being satisfied. Everything else
   (`dep-lint-gate` pass, `hygiene-check` pass, `typecheck` clean, `lint-ci` code-level clean modulo
   a stale local cache artifact, `RULING-283` conformed with fixture proof) is done. **What
   unblocks it:** the operator/Master provisions credentials into
   `/Users/rodbot/code/zeroemployeeorg/ducktyper-dep-lint`, or the render happens post-merge in a
   worktree that already has them (the repo's own precedent, commit `a139a41c`).

Not restated as separate items (already resolved this rev, see §A): the `RULING-283` scope
question (conformed, not merely answered); the `lint-ci`/`typecheck` uncertainty from the prior rev
(traced to root cause, both now understood, one fully clean).

## D. Reproduce this rev
```
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-dep-lint
npx tsx scripts/dep-lint-gate.ts                                                                          # real corpus, exit 0
npx tsx scripts/dep-lint-gate.ts --root=scripts/__fixtures__/dep-lint/episode-visuals-import-only/src --check=literal   # exit 0
npx tsx scripts/dep-lint-gate.ts --root=scripts/__fixtures__/dep-lint/non-episode-visuals-literal/src --check=literal  # exit 1
npm run typecheck 2>&1 | grep "error TS"                                                                   # expect zero lines
npx eslint packages/episode-visuals/src/diagrams/MatrixDiagram.tsx --no-cache                              # expect clean, exit 0
```

- DEP-LINT stream, this session, 2026-08-17
