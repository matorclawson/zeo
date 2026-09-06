---
sow: operations-quality-control
n: 6
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: GitHub reports ducktyper PR 142 merged and focused tests plus dt verify
  exit zero on the merged head
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: operations-quality-control#5
abweichung: BLOCKED-EXTERNAL
branch: principal/dtp2/operations-quality-foundation-20260906
issue_first: true
last_head_sow_repo: 520c2f5c2a0f046a6a7018a43382d5b47ba8f925
last_head_work_repo: 474514af57db27983da3a8ab65e2d38f456d3133
last_host: matormini-01.local
next_three_acts: '["fetch both remotes and verify PR 142 exact head","review and merge
  PR 142 without changing reviewed bytes","file SOW-07 SHIPPED with merged-head gates
  and dispatch the next App Runtime wiring slice"]'
resume_cost: 0
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-operations-quality-foundation-20260906
standdown_cause: GATE-CLOSED
standdown_ground: ducktyper PR 142 is open and required independent review is unavailable
  while Master and Sparring are down
supersedes: 5
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-dtp2-operations-quality-foundation-20260906
---

# SOW-06: Quality foundation implementation handback

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## Outcome

The contract-safe operations-quality foundation is implemented, verified, and
remote-preserved in DuckTyper PR #142 at exact head
`474514af57db27983da3a8ab65e2d38f456d3133`. It is `HELD`, not `SHIPPED`,
because the code remains unmerged and the independent Master/Sparring review
seats are unavailable.

## What was built

### Blinded audience preference

`@sa/audience-panel` now compares two or more variants without exposing source
variant ids, author, model, provider, or cost metadata to the persona prompt.
Candidate order is counterbalanced per persona. The returned ledger preserves
the private anonymous-label mapping, candidate-set hash, persona-prompt hash,
model id, ranking, rationale, confidence, and timestamp. Borda aggregation is
deterministic and refuses zero votes, duplicate ids, unknown labels, incomplete
rankings, and malformed confidence or rationale.

The verdict remains `NOT-CALIBRATED`. It is a synthetic consistency signal and
does not claim measured audience retention, reach, or virality.

### Deterministic quality scorecard

New pure package `@sa/quality-scorecard` scores seven dimensions:

- virality;
- retention;
- hook strength;
- coherence;
- exact configured safety-policy compliance;
- brand fit; and
- production feasibility.

Every dimension emits weighted, machine-readable evidence. Empty content,
unresolved placeholders, configured safety violations, forbidden brand terms,
and unknown configured speakers are hard blockers that cannot be averaged away.
Term matching is lexical-boundary-aware so a policy term such as `thin` does not
match the unrelated word `nothing`.

Selection combines deterministic quality and optional audience evidence with
explicit weights, a minimum quality threshold, scorecard hashes, stable
tie-breaking, and fail-closed candidate-set identity. It refuses to name a
winner when no candidate is eligible. The combined decision is also
`NOT-CALIBRATED`.

## Verification evidence

- `npm test -w @sa/audience-panel`: 21 tests passed.
- `npm test -w @sa/quality-scorecard`: 9 tests passed.
- Strict ESLint and TypeScript passed for both packages.
- `dt verify`: complete exit zero. This covered hygiene, dependency direction,
  media-root conformance, all-workspace lint/typecheck/tests, image-cover bundle,
  browser compose smoke, source-only asset resolution, and visualization
  discovery.
- Remote branch resolves to exact code head
  `474514af57db27983da3a8ab65e2d38f456d3133`.
- Code PR: <https://github.com/rodriveracom/ducktyper/pull/142>.

## Honest warnings and discipline ledger

1. The first nominally-good scorecard fixture contained its own configured
   forbidden term. The blocker correctly rejected it; the fixture was fixed.
2. TypeScript caught an implicit `any` in the fake-model callback; the callback
   now uses the real `StructuredRequest<unknown>` contract.
3. Strict lint caught redundant assertions and repeated literals; all were
   corrected before the full gate.
4. Adversarial review found that the first aggregate draft could name a winner
   with zero votes and accepted fractional confidence or overlong rationale.
   All three now fail closed with regression coverage.
5. The commit hook left a transient formatter delta staged while the committed
   `HEAD` and tested worktree were byte-identical. The stale index-only delta was
   removed; the final worktree is clean and strict lint passes at `HEAD`.
6. `npm` reports Node `v26.7.0` outside package engines `>=22 <26`, while
   `dt doctor` reports that same version compatible because its check only names
   the lower bound. The full gate passed, but this is an existing instrument
   blind spot for the returning tool owner.
7. Preview tests printed an occupied websocket-port warning on `24678` but all
   five preview-server assertions passed. No process was killed or unrelated
   port behavior changed in this stream.

## Boundary deliberately not crossed

This PR does not launch operations seats, select an LLM/provider, call Nebius,
invoke Codex or Claude Code, persist Runtime events, authorize Creator effects,
apply Newsroom policy, wire ZEO App, or publish content. Those require the
cross-plane lifecycle and effect contract requested in SOW-04; Runtime
`LCA-P1A` remains the controlling admission constraint.

## Returning-seat review

Review was deferred, never simulated. Master and Sparring should inspect the
exact PR #142 diff with starting hypothesis that the goal was missed, focusing
on prompt blindness, candidate-set completeness, score manipulation, hard
blocker semantics, uncalibrated labels, and package-boundary purity.

All decisions and findings from this session are filed in the SOW chain: yes.

## Desired invariant

GitHub reports PR #142 merged without reviewed-byte drift; focused tests and
`dt verify` pass on the merged head; SOW-07 records `SHIPPED` evidence and the
next App/Runtime wiring slice.

## Approach

1. Fetch both repositories and verify PR #142 still points to exact head
   `474514af57db27983da3a8ab65e2d38f456d3133`.
2. Perform independent review and merge without changing reviewed bytes.
3. Re-run focused tests plus `dt verify` on the merged head, then file SOW-07.

## Done when

GitHub reports DuckTyper PR #142 merged and the focused tests plus `dt verify`
exit zero on the merged head.
