**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — SOURCE REVIEW PENDING

# Deterministic installer payload directory modes

The Principal commissioned this bounded producer correction from clean
`fdd4b87a8f882f2402f6b58795f4bb247101c43f`. Before any signing or package creation,
review found that `package-zeo-runtime-v1.sh` creates the payload hierarchy with
`mkdir -p`, while the separately prepared private supervisor uses umask `0077`.
The script explicitly sets executable modes but not directory modes. Its origin
is commit `3f24b9d92436e33374cccef3846f80c2c5c9ace9`; the complete original script
and current script were read and compared. The installed `pkgbuild(1)` manual
describes `--ownership recommended` as selecting UID/GID for archived files,
not as a directory-permission correction.

The causal hypothesis is that private-umask staging produces mode `0700`
directories that an installer should carry as `0755`. It would be falsified by
the actual old staging directories having the required mode under that umask.
No old package was signed or built to manufacture that evidence. The finding is
grounded in the exact shell operations and documented ownership boundary;
decoded package/BOM behavior remains to be measured separately.

The new versioned v2 script retains the old output-root `mkdir -m 700` and
replaces only the implicit payload hierarchy creation with four ordered
`mkdir -m 755` operations, including the payload root itself. The descriptive
header and usage name identify v2. The signing, source checks, nine-command
inventory, file modes, alias, package identifier, version, ownership,
notarization, stapling and assessment commands are unchanged. The old v1 file
is preserved byte-for-byte. There is no private-only producer workaround.

`TestPackageScriptDirectoryModesAndFreshOutput` runs the actual v2 shell script
with umasks `0077` and `0022` in the admitted test venue. An inert helper supplies
the literal nine-name inventory, then returns an intentional error at the first
signer's hash request, before any codesign, keychain or package operation. The
test requires the exact output-root and all four payload-directory modes,
proves the expected two helper calls, verifies that no signed/package outputs
exist, and checks that existing and symlink outputs refuse before another
helper call. These are filesystem behavior assertions, not source-pattern
checks; they do not claim to qualify Apple signing or package contents.

Repository recon found no automatic credentialed package caller. The active
manual entry is now Distribution Rev 5, linked from README and included in the
general/protected archive guides. Prior versioned instructions and evidence
are not rewritten. The Linux CI-policy guide remains Rev 4. No workflow was
given signing credentials, package-production steps or wider permissions.

Only source edits, formatting and static inspection are allowed at this
checkpoint; no host candidate test/build or signing/package effect ran. The
Principal owns commit, isolated qualification and publication. Required next
checks include `go test -race ./internal/releasesupport`, the unchanged full
repository gate, and a fresh exact-source artifact build with a separate
distribution-build check context. Then receive the new inventory, review the
finite signing/package invocation, and inspect the actual decoded package and
BOM before installer acceptance. The historical fdd and earlier 195/407
receiving evidence remains valid only for its exact sources; it is not relabeled
as this corrected producer or a final installation.
