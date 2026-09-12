---
created: "2026-09-12"
genre: sow
lifecycle: RECON
"n": 44
project: zero-employee
requested_by: operator
schema_rev: 17
sow: runtime-go-only
sow_repo: rodriveracom/org-zeroemployeeorg
status: FINDING
supersedes: runtime-go-only-SOW-43-record-protected-go-only-merge.md
updated: "2026-09-12"
work_repo: rodriveracom/zero-employee
---

**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — follow-up PR113 published; native job runs; hosted Linux failures corrected pending qualification

This advances SOW43. Accepted remote main remains89bda71f293cbd571f0088fa50a3417ab508f40c, with PR111 history preserved and no tracked Python files. Org PR694 remains open for review; no protected-branch bypass is used.

The1698248 full requestb72aa7cefe31c389bc88ee9f3412a4c47d7a4d409a412f6ad44feddb04cfbd21 failed solely because changed public paths required a new release fragment against the newly accepted89 main. All Go packages passed. Full16111byte log8ec2d2aeabf91d84f3a30f1e60b6db593c444299929859a64659a76025db9dd8 was read; receipt completed2026-09-12T12:29:33.511671Z. New14line release fragment atc00db4d94ffeb5e27b56ce2d9abc43590a2f98ad resolves the requirement without changing the implementation.

Exactc00 PASSED full isolated requestc6af9e30f84be390ffb071c85325d8d90ff968c2c6c16fa74ce692aed6c97b7b, plan8cdca41a7369b3c96c6bdd9cf4d9c796c3a341f9d906a5bde6fb326c1e5749b7, bundle0ef1f66a1c126ad3b23b96be6c004426e622a241eb468a1913dd20c88081237d, completed2026-09-12T12:36:56.825366Z exit0. Principal read the full26573byte operational log3249e5a71796382e5f84bc7e9cacbcf37b16f5a67d5083519c82b5dde09975f9 and verified its digest. All Go race packages,100 native-controller bounded repetitions and release/Python-free image checks passed. Unexecuted guest cross-builds: Darwin zeo69a4ac55f10c7bd854129b9743ed4699a81290ccb27abc7a059e2652f2eb1c26, Linux guestdcdcd6cbd9b5da710bf3f7c8c53bbf71521f1856aeeca84f8d697c55a7f1ea94, Darwin bootstrap6518845425377674c8afdb0bea0fac1b3fb881622748ce1830853d70f56a624c.

First trusted publisher invocation atc00 refused ci.publish_source_digest_mismatch. Principal verified unchanged clean HEAD and original bundle digest, then independently regenerated four bundles using both Git2.55 and AppleGit2.50.1 with the actual hardened environment; every bundle matched0ef1f66a exactly. The identical second trusted publication passed without changing source, receipt, publisher or gate. The transient first mismatch's cause is unproven, not falsely attributed to a specific process. Ref refs/heads/principal/runtime-go-only-reconciliation-20260912-v2 independently read backc00, receipt digest sha256:06e4212440d9088e6b47c1faf9cc6ff52330039e18403b15e37a953a9f7a1807. Draft PR113 is https://github.com/rodriveracom/zero-employee/pull/113 and expressly retains hosted Linux/native qualification as pending.

Actual earlier hosted Linux producer34693501390 FAILED at56c96aa. Independent complete-log/artifact inspection confirms exactly two tests/two packages failed: corpusmutation TestAtomicReplaceRefusesSymlinkAndPreservesMode observed0600 versus0640 because initial creation mode was umask-filtered; Money TestLargeDatasetReadLatencyAndBoundedResponses observed openingp95646.27ms and record574.78ms beyond unchanged500ms.61 packages passed and8 had no tests. Payload bind/upload and receiving job103554180142 were skipped. Sole artifact10297392643 is failure evidence, ZIP7112c9e2e53582eac25e85329249ecb8859b9105ff4619c83e9d06d2fe376962; inner full-gate.log6625bytes8002b12130d77dc6ce9a302f7d5c19da51d72a928e417b80a2ed47ee019f9554. No qualified release payload or receiving ID is claimed.

Child97c40f898b09d46171d58977195909a96b01809a establishes0640 explicitly and adds a subprocess0077-umask regression, preserving the actual production mode/byte/stale/symlink contract. Child60d34f26626ee7a1f946cdc20cd44467cccc4e5f retains full JSON-state validation and actual scoped lock/private-file read on every request while reusing one exact-byte immutable snapshot. All current map/slice/pointer response fields detach, mutation paths decode fresh, authorization remains per request, and oversized input evicts rather than expands the single8MiB-source slot. This is a serialized-input bound, not a strict decoded-heap bound. Independent design77516eb and implementation8948a68 reviews found no concrete source blocker; no CPU profile or hosted timing result is invented. The existing20sample500ms acceptance remains unchanged.

Root9d7c2ff9ee73b2f2d3842d62ad3f705ea56b8181 includes both fixes and independent reviews. Its full isolated requestb4bef7ff00e874c602677483fafd5e05b3798fa925b07d0b8618c82b3f405aef is RUNNING: plan1a5f90d64b069056da742ae6ed3ec6df1520bcdeb82271254cdae10ec8f67da2, bundle2b3e000904cdce8253c58665d059f2ac89f19ba22ee7c0ef9f0f519a9e92ab02. The full gate now explicitly uses umask0077 and exposes Money timing reports. Linuxarm64 success alone will not close the earlier hosted Linuxamd64 failure; publish a new receipt-qualified release namespace after success and inspect actual hosted logs/payloads.

Corrected native workflow now allocates and runs actual job103555674628 in run34694554370 at exactc00. Metadata records image/toolchain qualification and source checkout successful, with native tests running. Actual image/Xcode/SDK values and complete test artifacts remain to be read before acceptance. No candidate native code executes on the Operator host.

The independent archive disclosure review is now PASS, exact10718byte SHA256cec25b9699b1f122ef0462b81c438606b392f49ed5db7e1e4b840e63d58fe387. It reviews all406 added raw objects,11 org paths,6 complete compressed containers/113physical records, both binary blobs and the full inert decoded disk image; nothing was mounted or executed. Final admitted spec102764bytes7205af4e5b6820f8767aa3f4e663e01f365ff68be8136b547bfafb337c7c1c48 differs only in its disclosure digest. Org7f238ebb incorporated as rootc76916fb0366b55d3e87501e5db3713284d8e5c1 retains all unchanged qualified exporter sources6a3af437 and the original unadmitted artifact for history.

Private final input envelope0b868f6d98c7d4af4982e715d7a774e5324cdd5b holds23 exact synthetic input files, bundleb62dec76c5b751323fb83da2a073ba3c2d1bbd4ef1a0acf1ac33398d06435f32, manifest a7761927a58002e30a2a0ba8538ef625159add81fb39f43f0972f09db1d4a905. Every9553 earlier object remains byte-identical;26 explicit metadata/data objects bring9579 total. Actual isolated PLAN only is commissioned against exact reconstructed runtime7330, accepted6969 and org23 closures. Independent actual manifest review must precede EXPORT, and independent received-export verification must precede temporary unarchive/add-only publication/fresh remote all-object verification/rearchive. The current accepted archived repo and two refs remain unchanged.

Two more clean, unenrolled, inactive worktrees and their exact local refs were removed normally after remote ancestry proof: runtime master/zeo-runtime-operating-20260909-r2 at35b7d99f29d065c33f9df055dfa4d5051e94f57b contained in accepted main, and org stream/org-branch-consolidation-20260912 at5bb71f6c6e526f71c6a1419652afc9d211539453 contained in publishedb997. Two Finder metadata files were preserved with hashes before removal. Private postmerge-cleanup-20260912-v1 retains ledger and metadata. A separate unoccupied runtime local branch stream/go-only-checks-20260911 ata3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8 was removed only after fresh worktree absence and main-ancestry checks. Total removed worktrees now24; dirty/live and unresolved historical refs remain preserved. Free storage about35GiB still does not satisfy existing native-capacity requirement; protected VMs/services/models remain untouched.

Overall continuation remains native/Linux qualification, archive appendix custody and branch reconciliation, protected review of PR113/694, installed aliases/MCP/runtime cutover and actual signing/native receiving/live release acceptance. Pending Operator signing-key path/public-fingerprint and sufficient native venue are not replaced with invented values or exceptions. Main source Go-only is achieved; full deployment migration is not yet complete.
