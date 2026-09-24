**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — candidate controls and tests pass; exact org corpus fails on historical ruling snapshot collision

The unchanged Principal-admitted v2 packet ran after the separately reviewed
35-directory guest cleanup. Request
`7ab7adf0ed4300a34d7383f7e29e976b98c71b0a5e578c3ce4d92bcaa8304fe5`
records FAILED, executor exit1, started2026-09-12T16:44:04.725865Z and
completed2026-09-12T16:46:22.522056Z. Canonical plan
`73922dadf461ee65440fa938a571b43c6c10bd60d3ae4f0a6d5b94c8eb3e66d8`,
envelopeff28e6fe, runtime9801dd4 and orgcd1d477 remain exactly as admitted.
The earlier6000dc50 UNKNOWN receipt is preserved. No active Makefile or hook
was adopted. Principal was notified when CPU work stopped before its next run.

The trusted controller's actual receipt reader verified the signature,
request/plan binding and complete287,419-byte log digest. Received receipt
`receipt-verified-v2-g2.json` SHA256 is
`95bd394861dad7b4799d6671b78c910a662e6da70234f084eb18d491f69c1c69`;
`execution-v2-g2.log` SHA256 is
`d397818e448d306a1d175ebac39cdf3c59435125ab8776c463bce89c0740731e`.
All2,561 original lines were accounted for. To read the complete content without
discarding unexpected failures, the worker removed only the transport line/time
prefix and collapsed adjacent byte-identical lines with explicit repetition
counts. The resulting550-line complete view was read in full. The only large
repeated run comprises2,013 identical tar warnings about ignored macOS provenance
xattrs; there was no tar error or failed identity check. The unmodified raw log
remains authoritative. No failure-marker-only sampling was used.

The actual28 case results contain20 nonzero exits:14 expected environment
refusals, four expected behavioral refusals, and two actual corpus failures.
The latter are the umbrella and supplemental invocation of the same failing
corpus integrity check. There are no other failed case exits. The final
qualification exit1 preserves those failures.

| Obligation actually executed | Observed outcome |
| --- | --- |
| Full runtime/org tree and shallow Git closure;59 offline proxy input hashes | Passed |
| Exact binary identity with clean runtime source, before and after controls | Both passed |
| Missing three required inputs through both environment and identity targets | Six expected refusals |
| Wrong hash, relative path, symlink, correctly hashed nonbinary, wrong source identity, tracked/untracked dirty source, missing build identity | Eight expected refusals |
| Brief positive and independent new01-vs1 collision | Passed and specifically refused |
| Doctrine positive and changed mirror | Passed and specifically refused |
| Corpus integrity positive and second live ruling901 | Passed and specifically refused |
| Actual changed valid ruling and same ruling without landing_commit | Actual file graded PASS, then ruling-unlanded refusal |
| Delegated format-check, lint and typecheck | Passed before test target |
| Twelve specified Go packages under race detection, once through actual Makefile | All passed |
| Actual envelope/mirror/registry/watchdog selftests |7/8/6/35 cases passed |
| Actual full org brief check | Passed with six explicitly reconciled historical collisions |
| Actual org corpus integrity | Failed on one duplicate ruling identity446, two claimant findings |
| Supplemental actual doctrine | Passed |
| Supplemental doctor on exact clean org snapshot | Passed with explicit no changed SOW/ruling markdown; meaningful changed-file behavior is proved separately above |
| Runtime/org HEAD, clean status, both index hashes, original and candidate Makefile hashes | Unchanged |

The one blocking data condition is present in the selected org source itself:

1. `ruling/RULING-446-durable-outcomes-separate-from-execution-ownership.md`
2. `projects/zero-employee/recon/runtime-public-lifecycle-and-authorization-counterexamples-20260910-v1/RULING-446-reviewed-snapshot.md`

Both declare genre:ruling, scope:org, status:ACTIVE and ruling446 in leading
frontmatter. The latter is a historical reviewed copy, but its current Markdown
representation mechanically claims live authority. The canonical file has a
later29-line Amendment1 that the historical snapshot intentionally lacks; the
files must not be collapsed or the original snapshot silently updated. Their
orgcd1d477 blob IDs are respectively72cee53f22a0c1fe10c74e1005110e9fdf86ffe5
and e8d8861901d500170fa95a8f51d3957789f14e02. The snapshot entered in original
org commit3d9c985b2ec0806c82fa6411420142afff5f9f97 and its neighboring
`manifest.json` references the exact `.md` filename.

Per single actual corpus invocation, findings comprise two ruling-collision
ERRORs and55 WARNs:52 n-collision-reconciled, two n-collision-premigration and
one n-gap. The supplemental invocation repeats these, not a new independent
set of errors. Existing warning dispositions remain unchanged. No unrelated
historical SOW renumbering or warning suppression is proposed.

Minimal proposed correction for Principal review: represent the copied reviewed
ruling bytes as an inert exact-byte evidence asset, for example a `.md.txt`
successor with explicit old-to-new custody and digest mapping, and update its
current locator through a new manifest revision. Preserve original content,
original manifest/history and canonical ruling. Existing consumers/backlinks
must be inventoried before changing the active path. An ordinary Markdown
locator can explain the historical snapshot without active ruling frontmatter.
This is an evidence-representation correction, not a new exception in the Go
gate. Do not change the canonical authority, weaken collision detection or
normalize the current failure into success. The Principal must authorize the
exact amendment and subsequent full-corpus qualification; none was applied here.

The inert result archive is `received-results-v2-g2-retry1.tar`, SHA256
`bf56663ac09cedede1d9d50916e643f4d98d4fcf3b68344c26049f84260e91b3`.
The first receiving attempt only failed its nonprivileged directory traversal
check because the build directory is private to the candidate UID; it produced
an empty archive and is retained. The second used trusted guest sudo for data
reading only. Before extraction, the entire archive listing was inspected:
two directories and33 regular files, no symlink/hardlink/traversal entries.
All32 manifest-listed content hashes passed after extraction. All28 individual
log hashes also independently match the hashes printed in the signed host log,
and the complete28-case JSONL exactly matches that log's case records.

The Linuxarm64 Go binary at `received-v2-g2/zeo` is30,075,603bytes, SHA256
`864f3aad9ab8aa183608859e6a1ba5af3f5d1003068098564b7aebebfdeff758`.
Its version JSON and signed output identify available, unmodified runtime source
9801dd4d5ba17e9632d1b5ad9eb33c41b3d417c1. It was changed to host mode0600
immediately after extraction and never executed or installed on the host.
The received result manifest explicitly records full_gate_exit2,
supplemental_corpus_exit2 and installed:false. Build/test/control success does
not confer host authority or a successful full org gate.
