---
genre: principal-disposition
project: zero-employee
scope: "governance:brief-identity-census; program:CI-C2; review:exact-bytes"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 correction and gate implementation under the Operator direction to fix both governance defects before continuing. This brief authorizes exact-head review and integration of this bounded repair only; CI-C2 execution remains held until the review gate below is satisfied."
correlation_id: corr_ci_spend_census_20260905
source_main: c4522a077842da0f2fe1ab2a0ff9c20baec41da6
---

# Principal disposition — brief-number collision census and CI review gate

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Four pairs of documents independently claimed numeric prefixes `25`, `61`, `87`, and `92` in the
same project briefs directory. The known-bad control exposed the three older pairs while testing
the newly observed prefix-92 defect. None of the eight historical artifacts is renamed, deleted or
edited. Their full paths, digests and distinct durable document identifiers are now the identity
ground. Bare references to any colliding number are ambiguous and invalid.

The CI recon is integrated but not accepted: GitHub reports that PR #488 merged with
`reviewDecision: REVIEW_REQUIRED`, and the document itself remains
`SPARRING_REVIEW_REQUESTED`. Integration made the bytes fleet-visible; it did not manufacture the
missing independent judgment. CI-C2 therefore remains held until a Sparring files a verdict bound
to the exact CI bytes and this disposition.

## 1. Complete collision ground and canonical identities

| Durable document ID | Immutable path | SHA-256 at `source_main` |
|---|---|---|
| `zeo-autonomous-delivery-controller-validation-20260901` | `projects/zero-employee/briefs/25-autonomous-delivery-controller-principal-validation-2026-09-01.md` | `bfddac8426a759c3d38608e791b93318e3db9004f1586dcf23f6df4ca87da930` |
| `zeo-accountability-watchdog-transition-20260901` | `projects/zero-employee/briefs/25-principal-accountability-watchdog-transition-2026-09-01.md` | `2a807c6733295ae7f625021065487667ea019e428722d237019988b1c0cd2668` |
| `zeo-app-vq13-microphone-priority-20260904` | `projects/zero-employee/briefs/61-operator-vq13-microphone-failure-and-zeo-app-priority-sequence-2026-09-04.md` | `7c930fb8ae8a5202d3f87ee98ad6e7ac6a358ee49a109908cea031356fb250d1` |
| `zeo-actionable-status-receipt-format-20260904` | `projects/zero-employee/briefs/61-principal-actionable-status-receipt-and-bounded-peer-directive-format-2026-09-04.md` | `68b03bc59e93406e52cfdc0e54bbc08e1b31fc15e3b9aea27e8bd3efea41fbb0` |
| `zeo-meeting-to-department-dogfood-20260905` | `projects/zero-employee/briefs/87-principal-meeting-to-department-cross-product-dogfood-recon-2026-09-05.md` | `a6154d71db1f43a877df23ec219e275477b9009a3ef910b804d098dcd6726305` |
| `zeo-app-local-meeting-memory-20260905` | `projects/zero-employee/briefs/87-principal-zeo-app-local-meeting-memory-goal-and-capture-charter-2026-09-05.md` | `89e0d796326bd6aa15acf8dbcd352a1420c2972023e7899120c3bb1ddd45562d` |
| `zeo-ci-cutover-recon-20260905` | `projects/zero-employee/briefs/92-principal-github-actions-spend-census-and-local-ci-cutover-2026-09-05.md` | `dfa9b170e71400e85c252a67780b2677930f342c357ad599990e5f8a7f399f7f` |
| `zeo-meeting-integration-recon-20260905` | `projects/zero-employee/briefs/92-principal-zeo-app-runtime-zeocore-meeting-integration-recon-2026-09-05.md` | `9fa0b9aca40ae109d9233324f76c5d55b1c05ad71d2a78ef9fbe93d1733b0baa` |

The collision is historical fact. Append-only doctrine forbids “repairing” it by moving one path
after consumers may have cited it. A consumer must use the durable document ID or full path plus
digest. A numeric prefix remains navigation only.

## 2. Mechanical refusal

`tools/brief-registry/check_brief_numbers.py` scans numeric brief prefixes per project. It refuses:

1. any unregistered duplicate;
2. any third claimant added to a reconciled collision;
3. a registry entry whose exact live path set has changed; and
4. a registry entry without its durable disposition.

The exact four historical pairs above are recorded in `tools/brief-registry/known-collisions.json`.
Those exceptions record history; none is a wildcard for its number. The checker runs in the one
retained hosted `zeo` job.

The first review falsified the local half of that claim at candidate
`40e60fb6cc1592dedb5e0df091a414f1a07af4f8`: the tracked hook contained the checker, but this
clone's `core.hooksPath` was unset, so Git used an older unmanaged 242-byte hook which returned
success without running any corpus gate. A tracked hook that Git never selects is ornamental.

The repair adds `tools/brief-registry/install_hooks.py`. It refuses activation while the corpus
gate is red, selects `.githooks` through repository-local Git configuration, and re-reads the
configured value. Its integration test creates a real repository and bare remote, activates the
tracked hook, pushes a clean baseline, commits an unregistered collision, invokes real `git push`,
and proves both the nonzero refusal and the unchanged remote ref. The installer has also been run
against the live shared org repository before this revision is presented for delta review.
No new workflow, job or required context is introduced.

## 3. Review gate that merge did not satisfy

The independent reviewer must read the CI recon at its exact digest and answer:

1. whether CI-C1, CI-C2, LC0/LC1/LC2 and COK0 remain correctly separated;
2. whether APP-V0 remains the only GitHub-facing authorization boundary;
3. whether Woodpecker remains conditional on the no-forge proof and isolated `zeoci` substrate;
4. whether the seven-day measurement requirement remains binding before cost claims;
5. whether the duplicate-number disposition preserves both artifacts without laundering identity;
   and
6. whether the refusal instrument demonstrably fails on an unregistered collision before passing
   on the reconciled corpus.

The verdict must bind both:

- CI bytes at SHA-256 `dfa9b170e71400e85c252a67780b2677930f342c357ad599990e5f8a7f399f7f`;
  and
- the exact Git head containing this disposition and its gate.

Only an accepting verdict satisfies the governance item. Provider approval by itself remains
navigation.

## 4. Sequence after acceptance

After exact-head acceptance and integration of this repair:

1. CI-C2 measures runs, jobs, rounded billable quantities and evidence consumers;
2. the first natural superseded-run cancellation is recorded rather than manufactured;
3. LC0 prepares the isolated `zeoci` substrate and no-forge comparison without credentials;
4. LC1 shadows local and hosted results at the same candidate generation; and
5. no hosted required context retires until APP-V0 projects an equivalent accepted predicate.

This disposition authorizes none of those implementation effects by itself. It closes the
identity and review prerequisites so the next bounded packet can be issued honestly.

## 5. Acceptance probes

| Probe | Required observation |
|---|---|
| B95-1 | Known-bad fixture with two unregistered same-project numeric brief prefixes exits nonzero. |
| B95-2 | The exact four registered historical pairs exit zero. |
| B95-3 | Adding a third claimant to any registered number exits nonzero. |
| B95-4 | Removing the disposition or changing its path set exits nonzero. |
| B95-5 | Installed local pre-push and retained hosted `zeo` job invoke the same checker; a real known-bad `git push` leaves its remote ref unchanged. |
| B95-6 | Independent verdict binds the CI digest and repair head; no self-review satisfies it. |

## 6. Boundary

This is governance repair, not CI-C2 implementation. It does not install Woodpecker, create an
OAuth application, register a runner, alter a protected ruleset, retire a hosted check, mint an
APP-V0 credential, merge a candidate or authorize a business effect.
