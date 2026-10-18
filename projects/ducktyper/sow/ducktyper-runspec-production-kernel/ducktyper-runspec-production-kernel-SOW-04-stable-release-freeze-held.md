---
sow: ducktyper-runspec-production-kernel
rev: d
n: 4
schema_rev: 17
project: ducktyper
incarnation: 02f7ff80
resume_cost: 0
supersedes: c
status: HELD
lifecycle: HANDOVER
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
restaufwand: 3
abweichung: SCOPE-CHANGED
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-principal-stable-release-v2-20260902
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-principal-stable-release-v2-20260902
branch: feat/dtp1/stable-release-freeze-v2-20260902
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: e9c2ba1a9a9ca9b47044e9cf3054e3d85c405a5b
requested_by: "operator directive 2026-09-02"
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "DuckTyper PR #99 is durable at exact head e9c2ba1a9a9ca9b47044e9cf3054e3d85c405a5b and is held for independent review, merge, annotated v0.1.0 creation, release-workflow proof, detached Production checkout, and fresh stable renders."
ledger:
  - claim: stable-release-development-production-separation
    state: HELD
    commit: ducktyper@e9c2ba1a9a9ca9b47044e9cf3054e3d85c405a5b
    check: "PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH sh .husky/pre-push with the exact branch ref tuple -> exit 0; all workspace lint, typecheck, and tests pass"
    gate: ".husky/pre-push"
  - claim: immutable-release-identity-conjunction
    state: HELD
    commit: ducktyper@e9c2ba1a9a9ca9b47044e9cf3054e3d85c405a5b
    check: "npm test --workspace @ducktyper/cli -- --run tests/stable-release.test.ts tests/boot.test.ts -> 20 tests passed, including detached annotated origin tag and injected hook-parent GIT_DIR"
    gate: "focused adversarial release and predecessor regression suites"
  - claim: production-runspec-v2-release-binding
    state: HELD
    commit: ducktyper@e9c2ba1a9a9ca9b47044e9cf3054e3d85c405a5b
    check: "npm test --workspace @sa/run-contract -> 45 tests passed; Production rejects missing release, moving branch, and HEAD mismatch while historical v1 remains readable but cannot be newly persisted"
    gate: "@sa/run-contract behavioral suite"
next_three_acts:
  - "Master fetches DuckTyper PR #99 exact head e9c2ba1a9a9ca9b47044e9cf3054e3d85c405a5b, runs its independent full-depth gate, and merges only that reviewed head."
  - "Master creates and pushes annotated v0.1.0 at the exact merge commit without force, then requires the release workflow attestation, archive, and checksum job to pass."
  - "Provision a detached daily-Production worktree at v0.1.0, require dt release-status --json exit 0, regenerate the acceptance render matrix there, and only then route those fresh artifacts to Operator eyes."
---

# SOW-04: immutable stable release boundary built; operator acceptance held

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** HELD

## Outcome

The operator refused to grade further moving-branch output and directed the
RULING-370 production/development separation to become real first. DuckTyper PR
#99 now implements that boundary at exact head
`e9c2ba1a9a9ca9b47044e9cf3054e3d85c405a5b`, tree
`842a33ecdffbd8355769488e182ceb59f5659f04`. It is built, gated, durable, and
held for independent integration. It is not yet a stable release and no render
from this development branch is an operator acceptance candidate.

The release predicate is an explicit conjunction rather than a label:

```text
Production(engine) :=
  valid stable manifest
  AND checkout is detached
  AND local release ref is an annotated tag
  AND local tag peels to exact HEAD
  AND origin carries the same durable annotated tag
  AND origin's peeled tag commit equals exact HEAD
  AND RunSpec.engineRelease.commit equals workspace.head
```

A branch called `main`, a package version, a lightweight tag, a local-only tag,
or a tag pointing at different bytes cannot satisfy this predicate.

## What the code changes

- `release/ducktyper-release.json` is the versioned stable-release declaration;
  CLI version and manifest version are behaviorally pinned together.
- `dt release-status --json` exposes the full decision and exits nonzero for a
  moving or unverifiable checkout. `dt version --json` reports stable versus
  development rather than repeating a static package string as authority.
- RunSpec v2 carries the exact release version, tag, full commit, full tree, and
  remote. Production requires it and must be detached. Diagnostic and Gate
  specs cannot claim it. Historical RunSpec v1 stays readable, but new persisted
  runs must use the current schema.
- Episode execution and HUD pair planning require a verified stable release
  before constructing Production work. The development probe refused before
  creating media output.
- `.github/workflows/release.yml` checks out the pushed tag, verifies the same
  release predicate, runs the repository gate, and retains the release-status
  attestation, source archive, and SHA-256 manifest for 90 days.
- `docs/STABLE_RELEASES.md` gives the operator and Master one sequence: merge,
  independently gate the merge commit, create an annotated immutable tag, wait
  for release CI, provision a detached Production worktree, confirm
  `release-status`, and render there. A repair increments the version; it never
  moves an accepted tag.

## Predecessor-chain recurrence and correction

The first protected push found that a real-repository release fixture inherited
the hook's `GIT_DIR`. It created a one-file local test commit on the delivery
branch and then failed when `origin` already existed. The contaminated head was
never pushed. A clean successor branch was constructed from the original
implementation and correction, preserving the incident without putting its
test-authored commit in review.

This was not a new defect class. SOW-03 in this chain had already banked the same
hook-exported Git-environment escape and shipped the complete
`isolatedGitEnvironment()` primitive. Failing to read that byte-level precedent
before writing the first fixture repeated a paid failure. The final PR head
therefore imports that existing fifteen-variable isolation primitive in the
release reader and test helper; it does not retain the narrower duplicate. The
fixture injects an unrelated parent `GIT_DIR` while verifying a real detached,
annotated, origin-durable tag, so both the release reader and fixture fail red if
the shared isolation disappears.

## Verification and honest gaps

- Clean install used the repository-supported Node `v24.19.0`; Node 26 is
  outside the declared `<26` engine range and attempted a native rebuild.
- The exact `.husky/pre-push` contract passed twice at the final head: content
  delta, hygiene, SFX census, strict lint, all workspace typechecks, and all
  workspace tests.
- Stable-release plus predecessor boot suites passed 20/20; RunSpec passed
  45/45; CLI strict lint and typecheck passed.
- `git diff --check` is clean and the origin branch contains the full exact
  head.
- The host's `/usr/bin/make` currently refuses before parsing the repository
  because the Xcode license is unaccepted. Therefore `make verify` is not
  claimed at the final head. The byte-equivalent protected branch gate was run
  directly and passed; Master still owes the independent full-depth merge gate.
- No annotated `v0.1.0` exists for this change yet. Until merge, tag, green
  release workflow, detached checkout, and fresh render all exist, the system is
  still in Development for operator-review purposes.

## Integration boundary

PR #99 and org issue #176 cross-reference the exact head and tree. Master owns
merge and release creation; Sparring owns independent exact-head review. The
operator receives no visual acceptance request from this packet. Existing
cover, HUD, and animated-episode outputs remain useful development evidence, but
must be regenerated from the accepted detached release before taste review.

All decisions, ruling requests, incidents, and corrections from this session
are filed in this SOW chain or as canonical envelopes on org issue #176: yes.
