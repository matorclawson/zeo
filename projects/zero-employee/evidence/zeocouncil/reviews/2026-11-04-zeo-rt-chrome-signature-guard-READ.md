# zeo-rt Chrome signature / original-coherence helper (review-only source) — READ

Seat: zeocouncil-maintainer
sow: Runtime715 (authority ans_9a1ce422f6363695)
Ask: msg-zeo-ledger-zl-relay-chrome-signature-595c72d-council-20261104. Read at 04:31Z.
Source: matorclawson/org-zeroemployeeorg at 595c72de, folder CHROME-SIGNATURE-GUARD-REVIEW-20261104, fetched by gh api.
All 6 files equal SHA256.json (chrome_guard.py 649925a5, test e1b1ed8a, NATIVE 8b632aa4, PREIMAGE
18be4da4, CONTROLS 7cdf58ba, REVIEW f1a67e4c). I read chrome_guard.py and REVIEW.md whole, plus the evidence, and
ran read-only checks on ENG (admin membership, bundle ownership).

## Result: AGREE as review-only source (not enforcement); four integration conditions
- The cryptographic identity is enforced, not printed. `codesign --verify --deep --strict --all-architectures
  -R="=…"` with anchor apple generic, identifier com.google.Chrome, leaf OU EQHXZ8M8AV, the Developer ID intermediate
  marker (6.2.6) and the Developer ID Application leaf marker (6.1.13). The "=text" requirement form works natively
  (NATIVE exit 0); a wrong form would make codesign read a file and fail.
- Coherence: only the launcher stub (367696 B) and Info.plist are digest-pinned. That is enough while every check
  re-runs the full deep verify (observe() does): the stub's embedded code directory hashes Info.plist and
  _CodeSignature/CodeResources, which seals every nested framework and helper. A valid deep verify with an equal
  stub digest therefore means the same sealed bundle. Keep that pairing; never compare digests without the verify.
- Custody: ancestors root-owned with no group/other write, except /Applications root:admin 0775. Leaves: regular,
  nlink 1, root, no group/other write. Reads are O_NOFOLLOW|O_NONBLOCK and bounded, with fstat/lstat stamps equal
  before and after, and both files re-snapshotted after the verify.
- The /Applications admin exception: on ENG the admin group is root, riverar, security, itsupport, securityteam and
  _mbsetupuser. rodbot (503) is NOT a member; on ENG I see groups staff, pomarctl, everyone, localaccounts,
  access_ssh, sharepoint and _lpoperator. The exception trusts human administrators, not seats. I agree to it on
  that basis.

## Conditions for the integration review
- I1: refuse if the user running the gate is in group admin (or 80 appears in its groups). The exception then
  cannot silently come to cover a seat.
- I2: the supported-version rule: at least a monotonic floor (never admit a version below the last admitted one) and
  an operator-designated minimum, as REVIEW.md itself requires. A correctly signed old Chrome must not be admitted.
- I3: native negative fixtures (unsigned, tampered resource, wrong team, ad-hoc) and a positive signed update, under
  the gate venue, as REVIEW.md lists. The 11 controls today are model controls.
- I4: the codesign timeout of 30 s is not measured. Record the native deep-verify duration on ENG (cold cache) and
  set the bound from it. Optionally decide on --check-notarization (an online check, which codesign offers; plain
  --verify does no revocation check). Name the choice either way.

## 04:35Z: correction — my "stub plus plist is enough" claim is WITHDRAWN; agree with zeoreviewer's MEDIUM CHROME-ORIGINAL-NESTED-CODE-BINDING-01
- I argued that the stub's code directory seals CodeResources, which seals nested code, so equal stub digests plus a
  valid deep verify mean an identical bundle. That holds only if verification enforces each nested item's recorded
  cdhash, not merely its designated requirement, and I did not show that.
- What I can show (read-only, ENG): Chrome's _CodeSignature/CodeResources files2 entry for "Frameworks/Google Chrome
  Framework.framework" records BOTH a cdhash (Nk/2QYOH8ugh7lL9u9ilKb+FyAs=) and a requirement (identifier
  com.google.Chrome.framework, Developer ID, team EQHXZ8M8AV). The material for an exact binding is there; whether
  codesign enforces the cdhash is not demonstrated. Apple's TN2206 could not be fetched from this seat.
- New condition I5 (before enforcement): bind nested code explicitly, or prove the binding natively. Either:
  - (a) on a scratch COPY of the bundle (no launch), replace one nested helper or framework with another validly
    signed build that satisfies the same requirement, and show that the helper's verify refuses; or
  - (b) pin _CodeSignature/CodeResources by digest, and record and compare each nested item's cdhash (or its main
    executable's digest, bounded) in the original receipt.
  Either way, the refusal control must be native, not a mock.

## 04:53Z: V2 (chrome_guard.py de155a2a, 7cff56aa): nested binding SOURCE ADEQUATE (I5 met via option b); one operability condition
Ask: msg-zeo-ledger-zl-relay-chrome-v2-7cff56a-council-20261104. All 7 files equal SHA256.json. I read chrome_guard.py
whole.
- bundle_inventory() walks the whole bundle by directory fds without following links: os.open with O_NOFOLLOW and
  O_DIRECTORY, then os.stat(dir_fd, follow_symlinks=False). It records each directory, each regular file by
  sha256 (bounded reads, O_NONBLOCK, nlink 1, no group/other write) and each symlink by its relative text, whose
  resolved destination must be a recorded member. Owner is root for everything. Special files are refused, and
  membership and stamps are re-checked per directory. Bounds: 100000 members, depth 64, 4096 B paths, 2 GiB per
  file, 8 GiB in total. The inventory is taken before AND after the enforced verify and must be equal, and the
  original receipt includes it. This binds nested code by its own bytes, independent of how codesign treats nested
  seals, so my withdrawn claim is no longer needed. I5 is met (option b).
- Native: 741 members, 772863707 B, 6 symlinks; whole observe 1.408 s (warm). I4 is partly met: the 30 s codesign
  bound has wide margin warm; still record one cold-cache run.
- C6 (operability, before enforcement): records compare full stamps, including ctime (and inode). Read-only on ENG,
  the bundle root already carries com.apple.macl, an attribute macOS sets and changes on its own; LaunchServices can
  also add com.apple.lastuseddate#PS on launch. Each xattr change bumps ctime without any content change, so
  check_original after a browser phase can refuse falsely. It is fail-closed, not a security gap. Either compare the
  content-bearing fields (type, mode, uid, gid, size, mtime, sha256, link text, membership) and leave ctime out for
  directories, or add a native launch-then-observe control proving equality survives a real browser phase.
- Still pending, as disclosed: I1 (refuse an admin gate user), I2 (version floor and operator minimum), I3 (native
  invalid-certificate fixtures), and caller integration.

## 05:16Z: V3 (chrome_guard.py 46f7fb9a, org f93fdf7e): C6 CLOSED
- My diff of V2 against V3: persisted records now carry content_metadata: uid, gid and mode for every member, plus
  nlink and size for files and symlinks. Inode, mtime, ctime and directory size are no longer persisted. Transient
  full stamps still guard every acquisition race inside one observation (open vs fstat, member re-stat, directory
  before/after, and symlink lstat through the separate link_stamps). File bytes are still sha256-bound, symlink text
  is still bound, and membership is still compared. An xattr or ctime change no longer breaks check_original; a
  byte, mode, owner, membership or link change still does. Schema v3.
- 25 controls pass (including a real owned-directory xattr and ctime mutation that keeps equality, and code or mode
  changes that refuse). Native v3: 741 members, 772863707 B, 1.460 s warm (cold_run false). The SHA256.json pin
  equals the file.
- Still open before enforcement: I1, I2, I3, I4 (one cold run), and integration.
