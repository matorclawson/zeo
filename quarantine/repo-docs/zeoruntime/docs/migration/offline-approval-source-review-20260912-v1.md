**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent offline approval signer review

Reviewed the complete six-file diff at
`817794f406a5423dfe11646841faa192148c9722` against exact base `9b42de2`,
including both new test files. Also read the actual directory custody reader,
strict decoder, approval writer/verifier, prepared-plan serializer, Engine setup
and filesystem implementation. This closes the source-level signing-venue gap
identified in `native-qualification-input-review-20260912-v1.md`; it does not
establish an installed signing authority or an observed native recovery result.

**Verdict:** no blocking source defect found for the approved explicit offline
signing design. Proceed to isolated qualification of the exact integrated source.
No candidate, test, key read, signer, VM or service operation ran in this review.

## Target structure remains separate from local execution

`Plan.Validate` still requires the live effective UID and existing canonical
installation parents. Its other prior checks move intact into
`validateStructure`: schema/authority/label, source and signing identity formats,
all previously enumerated absolute paths and SHA pins, source/live separation,
candidate containment, nonvacuous process/fleet identities, role and pane rules,
and accepted-work descendant paths/modes. A negative UID is additionally refused
by the structural validator. No formerly successful live UID is excluded.

Offline approval alone invokes that structural subset. Engine setup still calls
full `Validate`, verifies the established authority's pinned receipt, acquires
the existing private/held filesystem custody and repeats authorization against
held bytes before the transition. Source signature, plist, process, state and
readiness checks are untouched. Structural signing does not certify their remote
existence or current truth; optional signing-record contents still receive their
existing live source-preflight validation.

## Exact input and signature binding

`WriteOfflineApproval` requires an absolute clean local artifact path and full
SHA256. `openDirectory` holds every ancestor from root, refuses symlinks and
untrusted owners/writability, and checks each held/named inode. `openRegular`
opens the leaf relative to that held parent with no-follow/nonblocking semantics
and rejects nonregular inputs. The new reader checks leaf owner, writable bits
and the 4 MiB bound, reads through that same FD and checks retained identity.

The exact buffer is hash-checked, decoded with duplicate/unknown/trailing JSON
refusal, structurally validated and compared with the production prepared-plan
serialization: MarshalIndent plus exactly one final newline. Target directory
and authority must equal the transported contents. The very same buffer supplies
the signed plan digest; it is not reopened or rewritten after validation.
Replacing the input later cannot substitute a different signed payload. A
concurrent ordinary input change produces either the pinned bytes or refusal;
this makes no claim against arbitrary hostile same-UID/root modification, which
remains outside the documented custody boundary.

The command requires its explicit `daemon approve-offline-v1` dispatch and
`--plan-sha256`. Target UID and guest paths remain data. There is no target
directory provisioning, executor call, network operation or trust-anchor install.

## Key and output effects; existing local approve

Both signing entry points now share the prior established-key writer. It checks
a private root/operator-owned regular key, reads its base64 Ed25519 private key,
and signs the existing Approval representation. It generates a nonce, not a key.
Actions remain explicit, distinct and restricted to apply/restore-old/resume;
reference and future expiry remain required. Existing system trust-anchor loading
and cryptographic authorization are unchanged.

Key metadata check and key read retain their existing separate protected opens;
this patch introduces no new atomic-key-rotation guarantee. The key is a trusted
local administrative input, not supplied by the transported plan. Use the admitted
quiescent signing venue and explicit key path. Output publication uses protected
held directory handles, private staged bytes, fsync and exclusive link. A different
existing output is preserved and causes refusal; the signature does not rewrite
the transported plan or target runtime.

Local `daemon approve` still validates its local UID/filesystem, exact directory
and reference before signing. It now reads the plan and validates approval scope
before reading the key, so refusal order changes for invalid inputs. Successful
binding and live constraints do not change. Its historical separate plan-load and
plan-read behavior is not transplanted into the new offline path. The unchanged
executor also compares loaded canonical plan bytes and the receipt's digest.

## Proof scope and remaining qualification

New tests cover foreign UID and absent target signing with an existing public
RFC8032 fixture key; signature, exact digest/root/reference/actions and unchanged
key bytes; eighteen malformed/input/scope refusals before key access or output;
unchanged Engine refusal of wrong live UID and changed plan; unsafe key refusal;
preserved existing output; and CLI dispatch reaching pin validation first.
The fixture identity is test data, not a newly enrolled production authority.

Recommended additional positive control: pass a valid offline-produced receipt
through the unchanged Engine authorization/setup and require success, adjacent
to the new negative consumer cases. The current positive test verifies signature
serialization but does not exercise successful receipt consumption. This is a
bounded coverage recommendation, not a discovered source failure.

Principal owns the isolated test/build receipt and subsequent narrowly scoped
signer admission. The real private key stays outside the guest. Exact artifact
receipt, existing authority availability, transported prepared-plan review,
approval transfer and actual native recovery remain distinct pending acts.
