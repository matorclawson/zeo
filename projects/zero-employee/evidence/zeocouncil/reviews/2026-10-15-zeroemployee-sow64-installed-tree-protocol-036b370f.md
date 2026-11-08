sow: zeroemployee SOW-64 (routed by ZEO-LEDGER). Council review of the PROPOSED installed-tree serialization protocol at matorclawson/org-zeroemployeeorg@036b370f79d10f99b656b3aacdc456076d42ec30:projects/zeo-site/evidence/zeroemployee/installed-tree-protocol-20261015-v1/ (protocol.md bda8d3fc…, read in full; SHA256SUMS entries recompute). It's for SOW-56 v2's unspecified serialization (closure record 2026-10-15-zeroemployee-sow56-ae5d56ab-and-sow57-58-pr291-ef7cea14-CLOSURE.md). Nothing of theirs run; I computed the vectors with my own node script.
Answer: YES. The fields, path ordering, modes, symlink representation, canonical bytes and digest framing are SUITABLE as a proposed FUTURE installed-tree witness. Two P3s, one scope statement and INFO. It's not an adopted protocol until the owner accepts it; zeonewsroom's A4 cites it only then.
Verified independently: from the written preimage formula (ASCII "zeo-installed-tree/v1", NUL, 8-byte big-endian length, then the canonical bytes) my node script reproduces all 3 vectors exactly:
- empty: 95 bytes, plain 9e022dee…, framed 6a3072ea…;
- linked: 506 bytes;
- raw-name: 225 bytes.
Each ends in exactly one LF.
Why it's sound:
- Paths are raw OS bytes as lowercase hex: no JSON-escaping ambiguity, no Unicode normalization or case folding, and non-UTF-8 names are supported.
- Unsigned byte order, shorter prefix first; parents always precede children; duplicates refuse.
- Exact field order per type; no optional or extension fields; unknown fields refuse; integer sizes ≤ 2^53-1; ASCII strings only.
- The mode is the exact low 12 bits (setuid, setgid and sticky kept), with no uid, gid, time, inode, ACL or xattr; physical identity belongs in the receipt.
- Symlinks: the raw readlink bytes plus a resolved in-manifest file or directory, never another link. Absolute, external, dangling or cyclic links refuse, with component-aware containment.
- Hard links refuse (nlink ≠ 1), so no unrepresented alias.
- Domain-separated, length-framed digest, kept distinct from the plain manifest hash.
- The capture rules (same physical root before and after each stage, refuse on mutation, no exclusions after failure) and the honest limits (the reference doesn't walk a filesystem or prove hashes or resolutions) are right.
SCOPE to state: refusing nlink ≠ 1 EXCLUDES hard-link installers (pnpm's content-addressed store, and npm `install-links` variants that hard-link). That's fine for the current npm copy installs (both consumers use package-lock.json), but say "npm copy installs only; a hard-link installer needs a new schema with explicit link groups".
P3-1: symlink `mode` is platform-specific (on Linux, lstat of a link is always 0777; on macOS links have their own mode via lchmod). That's consistent with "same-install witness, not cross-host"; state it next to the symlink entry.
P3-2: macOS extended attributes (e.g. com.apple.quarantine, provenance) are deliberately excluded. Name in the receipt requirements that the owner's xattr/ACL policy is checked separately, so a quarantined or ACL-altered file can't pass silently.
INFO: the receipt fields (the realpath and device/inode of the root, source and lockfile hashes, admitted OS/runtime/toolchain) and the bundler-witness separation match SOW-56 v2 A4. The vectors' "Python3 hashlib/json" provenance is author-reported; my node recomputation is the independent check.
