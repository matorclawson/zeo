**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — source review complete; isolated and native qualification pending

# Independent review of the versioned runtime package directory fix

No concrete source blocker remains in the frozen eight-path correction. It is ready for Principal commit and isolated qualification. This verdict does not authorize or claim an actual package/signing invocation, decoded package acceptance or installation.

Reviewed worktree: `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-stable-publication-20260912`, base `fdd4b87a8f882f2402f6b58795f4bb247101c43f`. The candidate is uncommitted at this review; full file hashes, byte counts and modes are in `/tmp/runtime-package-directory-modes-independent-review-inputs-20260912-v2.json`. Its v1 predecessor preserves the original seven-file checkpoint; v2 adds only the reviewed fixed-name releasing-guide correction. No candidate source was executed or changed by this reviewer.

The new `scripts/package-zeo-runtime-v2.sh` is SHA256 `08482be5772729cf2beda18b8416917fe0f5b1c1ff24cb2c717bb8a14651a77e`. Both complete scripts, the new test, both new reports, release fragment, README/workflow diff and complete fixed-name release guide were read. The old v1 file remains exactly equal to its base Git blob. An independent count-checked normalization proves that v2 equals the entire v1 byte sequence after removing precisely the updated header/usage name and substituting the four explicit payload-directory creations for the original `mkdir -p`. There is no other producer semantic delta.

## Directory and effect boundary

The existing `mkdir -m 700 "$OUT"` remains. V2 creates `payload`, `payload/usr`, `payload/usr/local` and `payload/usr/local/bin` in order with explicit mode0755. Each creation is beneath the already fresh private output root. Explicit modes remove reliance on whether the caller starts with umask0077 or0022; the private outer directory continues to restrict traversal into the staging tree. The change does not chmod existing `/usr`, `/usr/local`, a host installation or any unrelated ancestor.

The source/input checks still run before staging/signing. All nine runtime command names and build metadata remain the qualified helper's responsibility. The unchanged signer creates fresh copies, uses each manifest-derived signing identifier, verifies the Apple chain/leaf fingerprint and records original source/digests. Executable mode0755, relative `sow-lint -> zeo`, package namespace/version/ownership flags, Installer certificate check, notary submission, stapling, assessment and provenance commands remain unchanged. The producer still has no install or service-start command.

The original issue concerned staging directory modes. Neither the old `--ownership recommended` argument nor this source review proves the actual encoded package's permissions, owners or payload bytes. `pkgutil --payload-files` checks names; matching staging hashes do not substitute for decoding the built package/BOM. The new distribution guide correctly retains that explicit receiving requirement.

## Meaningful bounded regression source

`TestPackageScriptDirectoryModesAndFreshOutput` invokes the actual new script twice through separate0077/0022 subtests in the approved test venue. It supplies an inert executable helper that emits the literal nine-name inventory for `package-input`, then deliberately exits73 at the first signer's `sha256` request. The actual signer reaches that hash request before any codesign/certificate/keychain operation. The test's environment is explicit, with temporary HOME, fixed system PATH and fixture-only identity/profile strings.

The test requires deliberate exit73; checks private OUT0700 and all four payload directories0755; checks exactly `package-input` then `sha256`; and checks the fresh output contains only inventory text and the payload tree. It retries the existing output and a symlink to it, requiring exit65 and no further helper invocation. A ten-second context bounds each invocation. These assertions exercise filesystem behavior instead of mirroring a source grep. No native package/signing coverage is claimed by their early intentional refusal.

I read these tests but did not execute them on the Operator host. `bash -n` and `git diff --check` passed as static checks only. The isolated race/full gate must still run on the committed new source. Later native qualification must verify the real staged directory modes and decoded package metadata/content; Linux shell behavior alone does not replace that evidence.

## Active wiring and review correction

The workflow has no automatic credentialed package caller. Its two changes select Distribution Rev5 for the general and protected-native archive guide copies; the Linux CI-policy guide stays Rev4. No workflow permissions, credentials, signing job or package execution was added. README points to Rev5, whose manual command selects the v2 producer while retaining the prior prerequisites and distribution boundaries.

Independent review found one remaining stale active route: `docs/releasing.md` still directed macOS packaging through Rev4 to the old Rev3/v1 instructions and called the archive guide Rev3. The owner corrected its dated header, archive-guide label and manual packaging link to Rev5/v2. That eighth-file diff was read in full; the original seven candidate hashes were then rechecked and remained unchanged. Historical versioned scripts and documents were not rewritten.

The new release fragment describes the actual permission correction. The finding and distribution guide label qualification pending and do not relabel old fdd or earlier195/407 artifacts as products of this new source. Required next sequence remains Principal commit, isolated regression/full qualification, new exact-source nine-command build/receiving, separately reviewed finite signing/presubmit package packet, then actual decoded payload/BOM and signing evidence. Notarization, assessment and installation remain their own recorded outcomes.

No source mutation, candidate build/test execution, credential inspection, signing, package generation, activation or remote publication was performed by this reviewer.
