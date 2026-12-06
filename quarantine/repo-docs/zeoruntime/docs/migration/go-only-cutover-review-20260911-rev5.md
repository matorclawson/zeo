**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent review of shared filesystem custody fixes

Reviewed source: `dbf1d4acb7ca756f6097918a9cfd32dc698ea773`, integrating
`04e77d5` and the relay message-decoding changes. References below identify that
exact source. This continues [revision 4](go-only-cutover-review-20260911-rev4.md).
The delegated authoring-migration reviewer did not implement the cutover fixes.
No host build, candidate execution, or service command ran. Isolated execution
is parent-owned; no receipt for this source was supplied to this reviewer.

Revision 4's concrete directory-reopen, private-policy, and staged-content
findings are addressed in this source. A newly introduced direct-file snapshot
regression remains open and prevents closure of the reviewed cutover behavior.

## P2 — A valid direct-file state anchor now fails after writer fencing

The accepted-work contract permits file and directory anchors. `Plan.Validate`
accepts a canonical relative file path, and the runtimecutover README explicitly
describes authoritative files/directories. The previous `filepath.WalkDir`
implementation visited a regular-file root and captured it directly.

`state.go:39` now delegates every non-relay anchor to `p.fs.walk`.
`filesystem.go:327` immediately calls `fs.hold(path)`, which opens the anchor
itself as a directory. A plan containing
`{"path":"accepted/requests.jsonl","mode":"append"}` therefore encounters
`ENOTDIR` for an existing regular file instead of recording its snapshot.
The same issue affects a direct `immutable` file anchor.

This occurs after `Apply` has fenced the original writer and recorded
`old-writer-fenced`, because snapshot creation follows that boundary. It is a
safe refusal rather than data loss, but a previously valid plan can no longer
complete its intended transition. Excluding hostile same-UID processes does not
affect this ordinary contract regression.

Required fix: inspect the anchor through its held parent directory. Visit a
regular file through that descriptor, recurse through a held directory, and
refuse symlinks and other file types. Preserve the file-anchor contract rather
than narrowing plan validation to directories.

Required isolated cases: actual snapshot/apply paths with direct append and
immutable file anchors; append growth remains valid, truncation or rewritten
prefix fails, and immutable content change fails. Include symlink/nonregular
refusal at the anchor root and preserve the existing directory traversal and
custody-exchange tests. The implementation owner was notified before this review
was filed. No claim is made that the source-predicted `ENOTDIR` was executed here.

## Disposition of revision 4 findings

| Finding | Source-level disposition |
| --- | --- |
| Global check followed by absolute directory reopen | Addressed. `setup` creates one `cutoverFilesystem`, assigns it to `Plan.fs`, and `openJournal` stores that same pointer. Journal append uses `j.fs.persist/read`. Transition snapshot, approval/source reads, copies, replacements and lock operations use `p.fs`. `fs.hold` checks custody and returns an existing held handle; new descendants are opened relative to the held ancestor. The old helper fallback is not selected by initialized Apply/Recover plans. |
| Private directory policy weakened after setup | Addressed. `requirePrivate` marks matching inode nodes throughout the held filesystem; cloned descendant ancestry retains that flag. `directoryHandle.check` separately enforces operator ownership and `0077 == 0` for private nodes. |
| Same-inode journal-stage rewrite | Addressed at the specified fault boundary. `publish` checks both staging identity and bytes after `beforePublish` and before `Linkat`; it checks final identity and bytes before returning success. |
| Recovery-stage leaf substitution before plist replacement | Addressed at the specified fault boundary. `replaceAt` holds the recovery-stage FD, copies through that FD into a fresh private commit inode, and checks both source and commit identity/bytes after `beforeReplace` and before `Renameat`. The predictable recovery-stage name is no longer the rename source. |

The data path is wired: `transition.go` installs `p.fs` before the authorized
mutation path; `state.go` retains it in the journal; and filesystem mutation
methods use `directoryHandle` operations. The exact handle-sharing regression
test asserts `j.fs == p.fs`, exchanges the directory after the first real custody
check, and requires no event in either directory. Private-policy tests broaden
both runtime and journal directories to 0755. Publication and replacement tests
exercise same-inode rewrites, substituted recovery-stage inodes, and corrupted
fresh commit bytes while requiring the original live destination to remain
unchanged. These tests target the reported failure mechanisms.

The descriptor-based relay snapshot path uses `relay.DecodeMessage`, preserving
the durable reader's defaults, strict schema, and filename/message identity
binding while keeping original message bytes. Snapshot verification still checks
accepted envelope equality, terminal-state monotonicity, and attempt fences.
The earlier restored-writer custody epochs remain in place, and readiness now
rechecks state and pinned executable/plist bytes before publishing candidate-ready.

## Scope and remaining qualification

The principal explicitly owns the trust boundary documented in
`internal/runtimecutover/TRUST-BOUNDARY-2026-09-11-REV-1.md`: operator UID and root
are trusted; locks coordinate cooperating cutover tools and observed fencing
coordinates runtime writers. Arbitrary hostile processes with that same
unrestricted UID or root authority are outside the claimed isolation boundary.
This review accepts that stated scope as its premise. It does not reinterpret
concrete unsafe reopen or observed-corruption bugs as excluded hostile behavior.

The remaining interval between a final check and publication/native pathname use
is explicitly documented; the implementation does not claim an atomic hostile-
owner security guarantee. Within that boundary, the revision 4 source fixes are
responsive and their deterministic tests are relevant. The direct-file regression
above still requires correction and exact-source isolated execution. The earlier
restored-writer interruption matrix and native/receiving-machine qualification
remain separate acceptance obligations. This review grants no elders approval
or deployment clearance.
