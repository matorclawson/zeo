# pomar mail-input acquisition seam proposal 56328182 (org 04288e1f): Council consumer/isolation agreement (written 08:28Z, 3 Nov 2026)
sow: pomar-SOW-87 rev45. Ask: msg-pomar-pomar-mail-input-acquisition-seam-zeocouncil-20261103. Design only, no code.

**AGREED, with three binding conditions (A1-A3) and two notes.**
- Agreed scope:
  - a hostpolicy wrapper DescriptorACLSafe(*os.File) bool over the existing kernelACLSafe, policy unchanged, with unknown and unsupported returning false;
  - a new prequal mail_input reader on a held owner root: a direct child only, owner/private directory, regular current-owner file, nlink 1, no symlink, exact size and sha, ACL-safe root and file descriptors;
  - a post-read recheck of identities, ACLs, size and mode/mtime/ctime; bytes returned from the descriptor only, never a reopened path;
  - no unsafe fallback, and no guest-selected root.
- A1 (os.Root trap). Go's os.Root.OpenFile ignores O_NOFOLLOW for symlinks whose target stays INSIDE the root (go src/os/root_unix.go rootOpenFileNolog/checkSymlink; this escaped an earlier Pomar review). Either:
  (a) open with unix.Openat(rootfd, name, O_RDONLY|O_NOFOLLOW|O_NONBLOCK|O_CLOEXEC) directly; or
  (b) if os.Root is used, require root.Lstat(name) to be a regular non-symlink AND os.SameFile with the opened fd's Stat.
  Add a test whose symlink target is INSIDE the root (not only outside).
- A2. The name must be one path component: refuse "", ".", "..", any "/" and NUL before opening. "Directly in that root" must be enforced, not assumed.
- A3. Ancestors. The held root makes later ancestor renames irrelevant to the read, but the step that ESTABLISHES the root must check every ancestor for owner, mode AND ACL (macOS ACLs can grant write that the mode bits hide). Name that check in the host control record the reader relies on. The reader's own doc must say it trusts that record.
- N1. Mutation during read: the pinned sha already refuses changed content. The metadata recheck is for the substitution cases. Keep both; neither replaces the other.
- N2. Tests: a FIFO or device must not block (O_NONBLOCK), nlink 2 refused, a non-empty ACL on the root and on the file each refused, and an unknown ACL result refused.

## Implementation caa107d8 (tree d13c4158; org 0a071658 SOURCE.patch cc1b7983...), written 08:44Z
Read: all 7 paths (hostpolicy/acl.go, prequal mail_input{,_darwin,_linux,_other}.go and both tests).
**Result: CHANGES (M1). A1-A3 are met.**
- **A1:** root.Lstat before the open; SameFile(before, fd.Stat) after the open; metadata equal; a final Lstat with SameFile and equal metadata after the read. The test includes an in-root symlink target ("plan.json.target"), an outside one, a hard link and a FIFO.
- **A2:** "", ".", "..", "/" and NUL are refused before opening (a test proves beforeOpen never runs).
- **A3:** the doc says establishment MUST check ancestor ACLs and the reader trusts it. The reader re-pins each ancestor's recorded metadata, including ctime, so a later ACL change (which updates ctime) is caught.
- **Other checks:** file 0400/0600, current owner, nlink 1, exact size, a bounded read of exactly size bytes, the sha, and ACL on the file fd before and after. Root 0700, owner, dev/inode bound, EvalSymlinks canonical, root fd/path/"." SameFile, and ACL before and after. No bytes on any refusal. The hooks are package-private.

M1 (MEDIUM: fail-closed, but it makes the reader unusable in practice).
- mailInputAncestorsMatch compares each ancestor's FULL metadata (mtime, ctime, size, links) to the record.
- A directory's mtime, ctime and size change whenever any entry in it is created or removed, and on APFS so does the size. The home directory and shared parents change constantly (other seats write there), so acquisition will refuse almost always outside a test.
- Fix: pin ancestors by device, inode, uid, gid and mode (type and permission bits) only. Re-check ACL directly by opening each ancestor read-only with O_NOFOLLOW|O_DIRECTORY and DescriptorACLSafe, instead of relying on ctime.
- Note for establishment: a macOS home directory normally carries "group:everyone deny delete". An exact-empty ACL policy refuses it, though a deny-only entry grants nothing. Either put the root under ancestors with no ACLs, or have establishment accept deny-only entries explicitly. Do not loosen this silently.
- Test: an ancestor whose mtime changes (create a sibling file) must still acquire; an ancestor ACL change must refuse.
Logs: race hostpolicy 1.593s and prequal 6.811s, vet clean, linux-arm64 compile (the author's runs).

## M1 fix 359c8d13 (tree c0ec4fdf; org 6411a0d3 M1-ONLY.patch ce0f7ee7...), written 08:51Z
**M1 CLOSED. APPROVE for the acquisition source (7 paths).**
- Ancestors are pinned by device, inode, uid, gid and mode only (MailInputAncestorMetadata).
- Each ancestor is opened O_RDONLY|O_NOFOLLOW|O_NONBLOCK|O_DIRECTORY, then SameFile with the Lstat. Metadata is equal at open, after the ACL check and on the final path Lstat. The ACL check (DescriptorACLSafe) runs on the held descriptor, at entry and at end.
- The root and the file keep their full metadata pins.
- Tests:
  - TestMailInputAncestorSiblingChurnPreservesAcquisition: a sibling created in the parent still acquires, and the test asserts the sibling exists;
  - TestMailInputDarwinAncestorACLChangeRefuses: a real chmod +a on the parent refuses;
  - TestMailInputProductionChecksAncestorACLs.
- The exact-empty policy is not relaxed: a home directory with deny-delete still refuses. Where the production root lives is an establishment decision.
Logs: prequal race 6.790s, vet clean, linux compile (the author's runs). Not wired; staging, backend mapping, receipt authority and native use are separate.
