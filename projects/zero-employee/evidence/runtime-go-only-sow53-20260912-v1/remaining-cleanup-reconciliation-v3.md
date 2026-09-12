**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded authorized cleanup, publication correction

# Migration reconciliation and actual cleanup revision 3

This revision corrects the publication language in revision 2 and records the separately authorized removal of eleven obsolete migration worktree directories. Revision 2 and its full branch/path comparison evidence remain preserved; its use of “published runtime b105bbc” was factually wrong.

## Corrected exact source and publication snapshot

- `b105bbc9475cd302e8f2c1da06dc147641269d4b` was the **local public-safe candidate**, not the published remote head. Every revision-2 reference to the published/public integration at b105 must be read as a local candidate tree/ancestry comparison, not provider acceptance or publication evidence.
- Principal reports that the actual published remote was `e31ce9e380d54bf4bc90d24b0f27013cd4b752f4` at this task's cutoff. This worker did not fetch or query the remote again and does not independently attest later publication.
- The local integration is now `117e8972a1cd5270ac757191d34d3ba8a81e9b83`, containing b105 by verified Git ancestry. Full gate v23/publication is handled separately by Principal; no PASS or published state is inferred here.
- The installer discriminator worktree is now clean at committed `7c0e1446dd221870d6eb638854769b7a57b39c90`, integrated into 117e897. It remains an **active qualified input** and was not removed. The prior observation of its dirty test file remains historically accurate for the earlier census, not its present state.
- The two unique private review bodies were preserved under the previously reported private org commit `6a302edde5f8998b846e6d42a5ad873039f50d6b`. This correction does not undo that preservation or make those documents public.

## Authorization and actual result

Principal explicitly released only the twelve clean integrated migration scopes listed in cleanup-v2 JSON and authorized ordinary per-path worktree removal after installed-reference, process, mount, identity and cleanliness checks. Branch refs, all qualification source bundles/host receipts, other actors' worktrees and all separately named custody holds were excluded.

Actual operations completed at **2026-09-12T16:55:20Z**:

- Eleven ordinary `git worktree remove -- <exact-path>` commands succeeded, with no force, prune, branch deletion or remote mutation.
- Runtime registered worktrees changed from **51 to 40**.
- The complete local branch ref listing was byte-identical before and after. All twelve approved candidate refs retain their exact prior HEADs, including the retained signer worktree.
- Removed checkout sizes totaled **211,636 KiB, approximately 206.68 MiB**. This is the prior directory allocation measured by du, not a claim about filesystem free-space delta after concurrent activity or shared Git object reclamation.
- No candidate/archived code was executed, no Python was restored, no installed configuration was modified, and no qualification bundle or receipt was removed. All removal paths were exclusively the eleven listed code worktrees.

| Removed absolute worktree path | Exact retained HEAD | Retained local branch | KiB before |
|---|---|---|---:|
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/ci-policy-distribution-20260913` | `47d11511ff8868590a15e6e3402ad0f39115989c` | `refs/heads/stream/ci-policy-distribution-20260913` | 18220 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/ci-policy-release-20260912` | `8defbe1c6edd9a4d12931aa569a3611912c5ae81` | `refs/heads/stream/ci-policy-release-20260912` | 21680 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/corpusmutation-umask-20260913` | `97c40f898b09d46171d58977195909a96b01809a` | `refs/heads/stream/corpusmutation-umask-20260913` | 19044 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-branch-parity-20260912` | `3f6e00905cafe544593fa29bd7d45b5dca67edc5` | `refs/heads/stream/go-only-branch-parity-20260912` | 18240 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-distribution-20260911` | `1c2e7988f73a80fe87321028eac21955e133c810` | `refs/heads/stream/go-only-doctrine-check-20260912` | 19392 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/hosted-native-kernel-20260913` | `a086997f34660780ea42540a9a100a24d60f7202` | `refs/heads/stream/hosted-native-kernel-20260913` | 19616 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/installer-layout-sdk-20260912` | `f3d4c781f78789fdcbde4030853dec13973fc171` | `refs/heads/stream/installer-layout-sdk-20260912` | 19244 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/installer-venue-blank-image-20260912` | `90ffc199b749e3a98552266c8b42d675a67a3a05` | `refs/heads/stream/installer-venue-blank-image-20260912` | 19848 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/money-read-performance-20260913` | `60d34f26626ee7a1f946cdc20cd44467cccc4e5f` | `refs/heads/stream/money-read-performance-20260913` | 19052 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/nativecontroller-timeout-fixture-20260912` | `e3f6f56295c5dc4de82d0ddf7bc19098d8cff48e` | `refs/heads/stream/nativecontroller-timeout-fixture-20260912` | 18212 |
| `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/operator-shell-compiler-20260912` | `65696537c228ae061ef35aee18f219d0ffeb27e3` | `refs/heads/stream/operator-shell-compiler-20260912` | 19088 |

## One retained installed source reference

The caller-envelope worktree remains at:

`/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/ci-caller-envelope-signing-20260913`

Its retained branch is `refs/heads/stream/ci-caller-envelope-signing-20260913`, HEAD `4bd251e44fbcc3aba6c54410d6b8142db26a526c`.

The installed metadata file `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/plans/runtime-go-only-caller-envelope-20260912-v1.json`, SHA256 `683d6984c7a8669b50ffa5f8d8ae5857417d365fce11715527938ae2cce3ec5c`, contains its exact worktree path. Owner release does not cancel this installed binding. The worktree and installed plan were left intact; any later retirement requires a separate exact disposition.

## Pre-effect checks and evidence limits

The final metadata census read **1,284** known/current nonsecret JSON/spec/plist files with no parse or custody error, including installed delivery/local CI/native/fleet policy scopes, established runtime homes and LaunchAgents. It also included request/intent metadata for **three potentially pending local-CI requests** without completion records. No source bundles, logs, credential/key/token files or candidate executables were scanned or run. Exact paths and hashes are in preflight-v1.json. Matching used full candidate-path occurrences in decoded string values/keys, covering direct repository-path fields, descendants and command arguments; no matched secret or metadata body was printed.

Before every removal, the worker rechecked canonical path and directory device/inode, exact HEAD/symbolic branch/ref, empty tracked/index/all-untracked status, no ignored files, no skip-worktree/assume-unchanged index flags, exactly one worktree registration, no matching visible process cwd and no mount at/under the candidate. Ordinary Git removal provided a further refusal boundary. Each resulting directory and registration absence and exact retained branch ref were checked immediately afterward.

The first removal runner stopped **before any removal** because a live monitor metadata hash had changed since its census. Its script and preflight remain under unique v1 names. A refreshed census produced the same single signer binding. The second runner reread changed metadata, parsed it and repeated exact candidate-path checks before effects, retaining before/after hashes. Thus a changing live observation was not silently accepted or treated as an installed path reference. No new removable-candidate binding was found. Every actual removal and check event is retained in the append-only events log.

These are finite observations under the Principal's released cooperative worktree ownership, not a lock against future or invisible privileged actors. No new enrollment/state authority was created. The process/mount snapshots and input/reference scans bound the actual removals; this report does not authorize further cleanup beyond them.

## Remaining holds and reconciliation disposition

Keep the signer worktree above; primary/main and Principal checkouts; authoring/watchdog; policy-mirror; archive appendix; all four retirement simulation inputs; installer discriminator at 7c0e144; native-instrument source; all private qualification envelopes and receipts; managed seats, app/team/staffing workspaces, recovery/source pools and unrelated projects.

The three private donor refs remain private and unmodified: `master/runtime-go-only-20260911`, `stream/go-only-watchdog-workflow-20260912` and `stream/hosted-native-kernel-20260913`. All six previously blocked fixture blobs are reachable through their old histories. Removal of the clean hosted-native-kernel checkout did not remove or publish its private branch. Never merge or push these ancestors into the public runtime.

The earlier source comparison supports no additional migration implementation merge into the local candidate: changes are already identical/equivalent, superseded by reviewed later candidate behavior, or now preserved as private report evidence. This is a source-reconciliation finding, separate from Principal's actual gate and publication obligations. Further app/team changes stay with their owners as narrow reviewed Go/Swift changes. No generic branch convergence operation is authorized by this report.


Evidence digests:

- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/preflight-v1.json` SHA256 `df28bdb8520d9d0f35b04122e838d0d7cf144d679fdfc5e8f90fd9ef90f31cc2`.
- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/result-v1.json` SHA256 `fafc7bed6a12f02c0b6ebabe54a4db56445cab2dfc1fdd2cb1dec272e56a8da1`.
- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/removal-events-v1.jsonl` SHA256 `86a1dfdb9de64eaa3bf8f2e93271e716392221789cc9ab382720967549eabc19`.
- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/refs-before.txt` SHA256 `494ef31d53294cca91087932f10067162f545d8be2c9455dbda57de86500a5f6`.
- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/refs-after.txt` SHA256 `494ef31d53294cca91087932f10067162f545d8be2c9455dbda57de86500a5f6`.
- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/worktrees-before.txt` SHA256 `6a174ae19ba3086f79e392eff5f6b5fcbd6a1d9179198487d8343f97587784e8`.
- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/worktrees-after.txt` SHA256 `bbd1d0e327060af831a67faaab5ed918544a5209b4fce15c289ee13ec75132c5`.
- `/tmp/zeo-twelve-worktrees-cleanup-20260912-v2/changed-metadata-recheck-v1.json` SHA256 `5bcd10bfd68c1dfb131c160f8a556a98f42cad15da916533fdb0bcc7016504e4`.
