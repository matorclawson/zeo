---
sow: master-archive-receipt
n: 4
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
done_when: "Only bare main and the exact remotely durable A4 Master worktree remain; every retired commit is recoverable from a verified trusted remote; generated dirt is explicitly dispositioned; and the surviving A4 files retain their recorded hashes."
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-30 to fully reconcile the remaining DuckTyper Master and stream branches"
resolved_by: "ruling: RULING-399"
supersedes: master-archive-receipt-SOW-03-post-retirement-closeout-2026-08-29.md
depends_on:
  - "ruling: RULING-324"
  - "ruling: RULING-391"
  - "ruling: RULING-399"
---

# SOW-04: Final dirty branch retirement receipt

## Disposition

The four dirty branches excluded by SOW-01 and SOW-03 are now retired. This
finishes forward from those receipts; it does not rewrite them. RULING-399
subsequently classified the Fixture 994 packet as rejected diagnostic evidence,
forbade reuse of stale E04 evidence, and located current production recovery in
the RULING-383/RULING-397/RULING-398 sequence.

No old stream branch was merged. Live-byte descent showed that the clean Master
ground `661cc81937c8692b2d607e2bd1483d2268fcfddb` contains the evolved repair
chain, including the scene, bubble, runtime, Fixture, navigation and lab
corrections. The retired stream heads were stale-base historical lines, not
missing integration candidates.

## Exact remote recovery map

| Disposition | Trusted remote ref | Exact commit |
| --- | --- | --- |
| dormant integrated Master ground | `archive/dormant/master-ducktyper-production-platform-661cc819-20260830` | `661cc81937c8692b2d607e2bd1483d2268fcfddb` |
| rejected checkpoint A with circular generated manifest | `archive/rejected/ducktyper-production-reseat-checkpoint-a-20260829` | `1db9b92798a4cb72a8da326a7425d4187e93f195` |
| superseded E04 bubble feasibility | `archive/superseded/e04-bubble-semantic-feasibility-20260828` | `3e719e6dcab1063f6a3356e95011f9184914be81` |
| superseded E04 scene constraints | `archive/superseded/e04-scene-constraints-reintegration-20260828` | `15911d7dc38c1f580b264f209ac32c7c124d8845` |
| rejected historical Fixture 994 packet | `archive/rejected/fixture994-integrated-packet-20260827` | `5233dfd40ef01a356fdbb8092967098b18714e6c` |
| dormant render-runtime provisioning | `archive/dormant/render-runtime-provisioning-20260826` | `45362057901d4471070b15f99ab1660a2fe5f01a` |

The surviving live session ref
`master/ducktyper-production-reseat-20260829-a4` was published at exact
`661cc81937c8692b2d607e2bd1483d2268fcfddb`. The obsolete remote source refs
`master/ducktyper-production-platform-20260827` and
`master/ducktyper-production-reseat-20260829` were deleted in the same atomic
push that created their recovery refs. The normal pre-push gate exited zero.

## Worktree and local-ref retirement

Nine obsolete registered worktrees were removed:

1. E04 bubble semantic feasibility;
2. E04 pixel probe;
3. E04 `b50a52f2` review;
4. E04 scene-constraints reintegration;
5. Fixture 994 integrated packet;
6. the old clean production-platform Master tree;
7. render-runtime provisioning;
8. detached PR #80 review; and
9. detached PR #81 review.

Six obsolete local refs were deleted: the old production-platform Master ref,
the rejected unsuffixed reseat ref, and the four dirty stream refs named by
SOW-01. The detached review commits were already trusted-remote-contained:
`bee8c6af` by the E04 office archive, `b50a52f2` by existing E04/booster
archives, `4af627d2` by the retained Quackster remote, and `f971959d` by existing
repair archives.

Final local topology is exactly two refs/worktree registrations:

- bare `main` at `0d5dca02ec074f09138dba3216f5844f325d4b84`; and
- `master/ducktyper-production-reseat-20260829-a4` at
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`, tracking
  its exact live remote.

## Generated-dirt disposition

The deleted dirty bytes were generated cache/public-IR output and one stale
index/worktree formatting reversal, not novel source. Their SHA-256 inventory
was recorded before deletion:

- E04 pixel-probe IR pair: `1e7a93771e5b5506b306b124e274a558bc074916dd88b56316045d4711131eab`;
- Fixture tree IR pair
  `6f9b753ce826e052a9c4ecc71a3dcec484ced3d1ad8d8fe6dfe66a8c25ed95bb`,
  actions `369b238d389bfdbab59085fb3685ca92f0ca20353b6498ae46d221d965367aba`,
  props `8044e533756d4c8b3bcc6dfaeccd5c39f1ad69a78f78472070a15fdfecf0569f`,
  audio report
  `e6a92a08127cc8c1947309326ffd49c92856669420b65f19f6254810f83473e5`;
- runtime tree IR pair
  `13fc88cfbb4be1fe669409f97c1c6a6b443b3ba537353a9e199954bd59e6b4e9`,
  actions `369b238d389bfdbab59085fb3685ca92f0ca20353b6498ae46d221d965367aba`,
  props `8044e533756d4c8b3bcc6dfaeccd5c39f1ad69a78f78472070a15fdfecf0569f`,
  audio report
  `bdea41915c5c7dedaf6690d4eb09c994c7e47ef5f337c653a38250ebc8245add`,
  and stale `boot.ts` worktree bytes
  `9325ec2d504646c0a6ea12b14f4917f93f8513287bddc8f330b0a1f326be471c`.

The real historical Fixture packet remains outside the worktree at the path
recorded by `fixture994-integrated-packet-SOW-01`. Its MP4 still exists with
SHA-256 `c71c51ef1273ccbc576413fa5d27bba5fe000aaf1cd4a9b38cc9f02ab6bb50c6`;
its external `SHA256SUMS.txt` exists with SHA-256
`119150db7c1d567e836acec47179695469ae2a82aa7c72fcb39833b87f58efa2`.
This preservation is historical only and grants no operator acceptance.

## Surviving A4 boundary

The surviving Master worktree is deliberately **midflight**, not falsely
reported clean. Exactly three untracked A4 paths remain and no manifest exists:

| Path | SHA-256 |
| --- | --- |
| `packages/render-remotion/tests/tsconfig.json` | `8aad562071fb0f5cedada1e4d09960a6357e5130303da7787c0a5408d79c61f3` |
| `packages/render-remotion/tests/worldPropBaseline.test.ts` | `e37be0840593b8fb750e71c076111b910608e8409fb2b0850d35cd0008bbc5cd` |
| `packages/render-remotion/vitest.config.ts` | `0cfdb830e5986be694824606f3eac5c83e735f49d5695b279e69b39d74ec4491` |

The 458-line evaluator test is materially modified from rejected checkpoint A;
the two config files are byte-identical to their rejected-checkpoint versions.
The rejected generated manifest was not restored. A successor Master must boot
from this exact worktree, verify the three hashes and absent manifest, read
RULING-399 plus the D5 A3/A4 verdict chain, and continue A4 only. It must not
resurrect any retired stream or treat the surviving uncommitted files as a
published checkpoint.

## Done when

Satisfied on 2026-08-30: remote recovery was verified before deletion; the
obsolete worktrees and refs are absent; the surviving Master local and remote
heads are equal; and its only uncommitted paths match the three hashes above.
