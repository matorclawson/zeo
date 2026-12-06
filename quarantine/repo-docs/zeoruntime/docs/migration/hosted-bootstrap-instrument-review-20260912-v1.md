**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Independent generated bootstrap instrument review

Reviewed private org commit `b243eae69b13f92ef37da7c01e6391dea1dc5a23`, directory
`tools/stream-instruments/hosted-bootstrap-20260912-v1`. The runtime source is
`129d107e8040deba2ef50dcaa5c6d3871e25ed81`. Verified overlay SHA256:
`471721f62efc9001b5bc6019b5e8687850e52779cfa87a064212142871cd0e76`; manifest
SHA256: `ff7444553207b4267bf9eb6f0a701c0bba0078f709fab247ea8843cd510069ae`.
The complete 382-line test and final review/manifest were read. The final overlay
changes only the source constant from the previously reviewed semantic draft.
The pinned runtime delta retains the exercised CLI/renderer/installer paths and
adds the previously reviewed strict credential-profile parser; the generated
empty config and explicit one-host synthetic token/HTTPS profile satisfy it.

Verdict: no blocking source defect found within the stated isolated bootstrap
scope. This is permission-neutral source review, not an execution receipt or
live authority admission. No candidate, test, shell fixture, credential or provider
operation was executed during review.

The positive path extracts actual RenderReusable executable-install and bootstrap
shell blocks through YAML, executes their unchanged contents against the fixed
Go CLI, compares installed executable/input bytes, loads the installed admission,
checks established-key equality, verifies separate credential profiles and hashes,
then replays identical bootstrap against a full authority byte/mode/owner snapshot.
The signature is independently produced by the test's Ed25519 signer; acceptance
is not asserted solely from a renderer string or package helper return value.

Negatives isolate different established-key replacement, a valid envelope beneath
runner-owned ancestry, and canonical envelopes with tampered or absent signature.
They require the corresponding actual CLI diagnostics and unchanged authority
snapshot. No leaf-owner rule is invented. An inert fixed gh executable records
every invocation; the test requires its marker absent and the exact root adapter
command journal present. This distinguishes real CLI execution from a silent stub.

The test requires explicit source/namespace markers, matching clean Git and Go
build identities, candidate SHA, Linux UID0, overlayfs root, fresh fixed paths,
no non-loopback network interface, no recognized host/socket mounts and no ambient
credential variables. These are supplemental guards. The Principal's controller
must independently establish the disposable container and absence of host mounts;
the marker and mount-name checks do not prove that isolation by themselves.
Synthetic keypairs/tokens remain inside the container; no real key is needed.

The allowed-argv sudo adapter executes as already-root and therefore does not
qualify a real runner-to-root privilege transition. Actual action download,
restore/reserve/submit/coordinate, protected-environment configuration, credentials,
provider behavior and installed live activation remain outside this instrument.
In particular, review found a separate generated download-layout defect: an
artifact-ID download without merge-multiple uses an artifact-name subdirectory,
while the following shell expects direct files. The instrument prepopulates those
files and omits the download action; a pass cannot clear that separate defect.
The [pinned action implementation](https://github.com/actions/download-artifact/blob/d3f86a106a0bac45b974a628896c90dbdf5c8093/src/download-artifact.ts#L158)
establishes that behavior. The caller owner and Principal have the finding.

The previous seven-package result cited by the author is not this fixture's
receipt. Qualification must independently bind final source, private instrument,
image, candidate and overlay hashes; capture the whole output; and require the
single named test to run and pass without skip, failure or build failure. Fixed
system-path changes must occur solely inside the disposable qualification venue.
