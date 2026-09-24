**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — bounded original-history reconstruction; remote archival remains separate

# Independent original archive reconstruction v1

Principal commissioned an independent reconstruction from the original bundle
under the existing Go migration scope. The reconstruction and comparisons below
completed on 2026-09-12 at approximately 01:54 UTC. This supplies the original
history preservation/reconstruction proof requested for proposal §8.2. It is not
filtered-export acceptance, remote transfer approval, an archived destination
receipt, or permission to remove the active implementation.

## Inputs and independently created storage

The sole Git object input was:

`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-staging/python-history-a3ce04bf.bundle`

Its SHA256 was independently checked before reconstruction and again afterward:

`7f213b4f369ae1104eca38f586a6ca65ed5f1ebed2d18fd743957cd9c38a888b`

The file size was 6,603,564 bytes. No original bundle or staging content was
modified by this task. Other actors retain their independently owned staging
work; this review does not claim that the entire staging directory was frozen.

The newly created private evidence directory is:

`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-reconstruction-independent-20260912-v1`

Its `reconstructed.git` child is a fresh bare repository. Reconstruction used
`/usr/bin/git`, version `2.50.1 (Apple Git-155)`, executable SHA256
`b8763cf250e607a778bb4603cecb5b90338814d0a3dfcba0d57b1de242f610e9`.
System Git was run with an empty environment apart from system `PATH`, a newly
created empty home directory, and disabled global/system Git configuration.
Initialization used an empty template directory and disabled hooks. The fetch
explicitly allowed only the local file transport and used the absolute bundle
path. There was no source checkout, archive source execution, build, credential
authentication, network transfer, configured remote, alternate object store,
or symlink inside the reconstructed repository.

## Exact history and manifest results

| Check | Observed result |
| --- | --- |
| Bundle verification in the initially empty repository | Exit 0; complete history, no prerequisite objects |
| Sole advertised and reconstructed ref | `refs/heads/python-final-20260911` |
| Ref and commit object | `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` |
| Advertised versus reconstructed ref list | Byte-identical, `cmp` exit 0 |
| Reachable commits | 748 |
| Tip file entries | 1,265 |
| Tip modes | 1,213 entries mode `100644`; 52 entries mode `100755` |
| Object inventory | 748 commits, 2,840 trees, 3,336 blobs, zero tag objects; 6,924 total |
| Reachable versus stored object IDs | Byte-identical sorted sets; no extra stored objects |
| Full strict fsck before and after comparisons | Both exit 0; both output logs empty |
| Bare and independence checks | Bare true; no remotes, symlinks, `alternates`, or `http-alternates` |

The existing source manifest is `source_refs[0].files` in
`/tmp/runtime-go-only-history-audit-report-v1.json`, independently pinned to
SHA256 `794617ab098944f8969b32c9bf148cc7ddac02233589400f9f567524781fe951`.
No separate pre-existing raw Git manifest was asserted. The report's ref field
contains the full commit SHA, while the bundle advertises the dated branch name
above. An initial comparison that assumed the report also stored the branch
name returned false; that diagnostic remains in
`audit-ref-identity-check.txt`. Direct metadata inspection established the actual
shape, and `audit-ref-identity-check-v2.txt` records the corrected exact SHA
comparison. No history or input was changed to make the comparison pass.

System Git independently emitted `ls-tree -r -z --full-tree` at the reconstructed
ref into `reconstructed-tree.raw`. Separately, the pinned report's file rows were
serialized as `mode SP type SP git_oid TAB path NUL` into
`original-audit-tree.raw`. `cmp` returned 0 for the entire files: all 1,265 mode,
type, object ID, path and ordering records match. Their common SHA256 is:

`d862937504a2e2c3a2c90764a526c4b4a63bda295596b3f91069e7ee8373a4e8`

The independently generated newline-formatted `reconstructed-tree.txt` has
SHA256 `a4c97192818f60a03c58df793bd86581055b2106b69e463f3bcdd291a6f0ef29`.
This second form supports the directly counted mode distribution and 1,265
line count; the NUL form is the raw byte-comparison evidence.

All object IDs, types and byte sizes from Git's `cat-file --batch-all-objects
--batch-check` were also compared against the pinned report's complete `.objects`
inventory, after sorting under the C locale. Both files have SHA256
`bbe0212fbf6708eb894b056960ece2f17fa9d4b51a92d563b857375a30f0770d`.
The 6,924 reachable object IDs from `rev-list --objects --no-object-names --all`
exactly match the stored inventory and hash to
`bef3bd79bd2a75b1e358be1735bc25cd5c5eda5688dd8480eec12fe9d9ed97b2`.
This comparison does not claim an additional independent SHA256 rescan of every
object payload; strict Git object verification, the complete bundle digest,
and exact object identity/inventory checks establish this preservation result.

## Actual custody and limits

The original bundle is owned by local account `rodbot`, UID 501, group `staff`,
GID 20, mode `0600`, one hard link. Its staging directory and the enclosing
`go-only-migration-20260911` and `zeo` directories are mode `0700`, UID 501/GID 20.
The reconstruction directory, bare repository, objects directory and pack
directory are also mode `0700` with that owner/group. Creation used umask `077`.
At inspection, the bare repository had three mode `0400` pack-related files
and three mode `0600` repository files, all UID 501/GID 20 with one hard link.
The raw manifests and ordinary evidence files were created mode `0600`.
`ls -lde` showed no additional ACL grant entries on the inspected custody
directories or original bundle.

These permissions restrict access to the owning account and privileged local
actors; they do not isolate this task from other processes running as UID 501
or from root. The original bundle and reconstruction both report filesystem
device ID `16777229`. They are distinct local storage paths on the same
filesystem, not demonstrated separate physical storage, an offline copy, or an
off-machine backup. No durability or credential-rotation claim follows from
this successful reconstruction.

Private evidence includes `bundle-verify-before-fetch.log`, `bundle-heads.txt`,
`fetch.log`, `reconstructed-refs.txt`, `commit-count.txt`, both fsck logs, both raw
tree manifests, the newline tree, both sorted object inventories, the reachable
and stored object-ID lists, `evidence-sha256.txt`, `custody-stat.txt`,
`custody-acl.txt`, and `repository-file-custody-counts.txt`. Archived source and
held values remain confined to the original bundle and reconstructed object
store; no held values are reproduced in this review or its comparison output.

The existing archive-content findings and any filtered-export policy remain
independent obligations. Destination transfer, independent remote retrieval,
private/archived repository state readback, and any separate physical backup
remain unproven by this local reconstruction. The active product implementation
and the previously frozen removal simulations were not modified by this task.
