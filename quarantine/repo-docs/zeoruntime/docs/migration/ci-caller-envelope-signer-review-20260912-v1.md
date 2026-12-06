**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — source review; isolated qualification and established key pending

# Offline caller admission signer review

Reviewed all eight changed source/test files at
`aa22ced6e305737e8d23dfeac6ef85bb2e1d054b` and their existing admission verifier,
CLI dispatch, held-directory/key-file access, and create-only publication
dependencies. No candidate code, test, signing key, provider, service or native
venue was accessed or executed by this reviewer.

**Verdict:** no concrete source-level signing-domain, authority or custody
blocker found. The implementation is ready for isolated qualification. It does
not supply an established Operator key, independently authorize the requested
body, install trust, or prove an actual signed admission is available.

## Exact signing domain and caller

The production command is `zeo-cutover ci caller-envelope-sign --backend
git-policy`, requiring explicit caller-body path and SHA256, independent
operator-key SHA256, existing private-key path and new output path. The dedicated
flag parser refuses positional arguments and unsupported trust/time overrides.
This branch is selected before loading the live installed admission; it has no
provider runner or live prepare/apply fallback. Existing daemon/local approval
routes and installed trust selection are unchanged.

The body reader bounds bytes to 1 MiB, uses existing descriptor-relative regular
file and ancestry checks, and compares the exact read bytes to the supplied
digest. Upper-layer authoring strictly decodes AdmissionEnvelopeBody, rejects
unknown fields/trailing data and requires exact canonical JSON plus newline.
That exact comparison also rejects duplicate or differently spelled fields that
a permissive decoder could otherwise absorb.

The author checks repository agreement, qualified verifier/GitHub hashes,
nonzero issuance, no future issuance, expiry after both now and issuance, the
entire Admission.Validate contract, and the independently specified SHA256 of
the embedded raw 32-byte public key before opening the private key. The existing
consumer has no maximum lifetime; preserving that contract is the Principal's
explicit decision, not an omitted new cap.

The signed bytes remain canonical AdmissionEnvelopeBody JSON followed by a
newline, including schema `zeo.ci-policy-caller-envelope/v1`. No incompatible
prefix or new field is added. The exported lower-level helper checks the exact
outer field/domain shape and embedded public fingerprint rather than accepting
arbitrary signing bytes. Full Admission semantics are supplied by its trusted
in-process callback; the production caller always uses VerifyAdmissionEnvelope.
The callback is not a protocol parameter or an externally selectable validator.
Other packages cannot obtain the private key through this helper, and it exposes
no generic raw-message signature return value.

## Key and output custody

The key's ancestor directories and leaf are opened through the existing held
directory implementation with no-follow regular-file checks. Ownership and
private mode are checked on the same held descriptor used for the bounded read;
the reader refuses more than 4096 bytes. The existing base64 Ed25519 private-key
format is retained. Its public identity must match both the supplied fingerprint
and body anchor. A malformed private/public pair cannot produce output because
the implementation independently verifies the resulting signature.

Private decoded/raw byte slices are cleared on return. This is not a claim of
complete process-memory erasure of all decoding temporaries. No key is generated,
printed, moved into a guest, or written into the output; the envelope contains
only its reviewed body, public identity and signature.

The completed envelope must pass the unchanged consumer verifier before staging.
Publication uses the existing held-directory create-only primitive with 0600
staging and an atomic hard-link into the requested new leaf. Immediately before
publication, it rechecks key ownership/mode/identity, rereads the same key
descriptor against the original bytes, and invokes the verifier with a fresh
clock observation. The output parent/staged file identity and staged bytes are
also rechecked by that primitive. An existing file, identical prior output or
symlink refuses rather than being overwritten; concurrent creators can have
only one successful link. As with the established cutover filesystem contract,
these checks do not claim protection against an unrestricted hostile same-UID
or root process continuously racing every checked boundary.

## Authored controls and remaining proof

The positive test independently signs the original body bytes using a synthetic
fixture key and compares the signature, then sends the resulting artifact to
the actual consumer verifier. Tests assert private output mode, unchanged
existing output, and 23 refusal variants including digest/fingerprint mismatch,
wrong key, malformed or noncanonical body, time/repository/release mismatches,
missing native authority, unpinned workflow, key mode/size/symlink, body
size/symlink, and output symlink. Another test advances time at the final
prepublication verification and requires no output. Concurrent publication
requires exactly one winner. Actual CLI dispatch is exercised with explicit
offline inputs and override refusals. Unrelated signing domains are rejected
before nonexistent-key lookup, and an invalid full admission is rejected before
key lookup with its specific diagnostic.

These tests were read, not run here. The new tests do not yet directly mutate
key bytes or permissions between first verification and final publication;
bounded controls through the existing verification callback were suggested to
the owner to exercise those explicit guards. Isolated test/race results remain
the Principal's qualification evidence. Actual signing remains contingent on
the separately established Operator key path and independently confirmed public
fingerprint, reviewed canonical body, and finite authorized invocation. Source
availability alone grants none of those authorities.
