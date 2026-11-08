---
design: eng-native-signed-result-v2
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
supersedes_design: eng-native-signed-result-v1
---

# ENG native result: signer trust root and canonical receipt

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT; owner/key/interface/adoption facts unresolved, no implementation.

sow: zeo-rt#662, design successor to661 / PROFROD-SOW-330. This is the admission-boundary amendment to v1, which remains the base proposal for receipt fields, owner sequence and non-decisions. Council zc-rt661-a942-v1 confirms that shape and requires B1–B3; this successor includes B4–B6 too. No signer or new account is built. Architect ans_6a10c6f6b5aa9064 asks Ops to establish how8eb28242 actually reached production as today's route; this design continues separately as hardening.

QUESTION:
Can the designated host/key owner and profrod-ops admit the following concrete trust boundary, canonical receipt and verifier policy, returning measured public identity/custody/interface facts instead of assuming a candidate-owned V11 record is trustworthy?

APPROACHES:
- name: Trusted finalizer within the existing admission service with a separate service UID
  evidence: Council zc-rt661-a942-v1 confirms approach1 but notes that current UID504 V11 claims, outputs and observation files are candidate-writable and thus cannot form a signing trust root.
  tradeoff: Requires a separate privileged observation and ownership boundary; reuses service lifecycle rather than introducing another manager. Recommended design; not installed.
- name: Read and sign candidate-owned claim/result files as they stand
  evidence: The same unrestricted build UID can forge those files, substitute outputs or leave a setsid escape after its group empties.
  tradeoff: Cannot satisfy producer authenticity; rejected for a release signature, regardless of source gate PASS.

NOT DECIDING HERE:
No account, key, privileged launcher, socket path, service install, signer binary, paid model call, receipt acceptance or deployment is authorized or created. Actual name/path/hash fields below remain UNASSIGNED. This is not a VM receipt, new Pomar manager, hostile same-UID sandbox, or permission to borrow App/code-sign/SSH keys.

## B1: signer and observations have a separate trust root

The signer must run as an operator-designated dedicated non-login service UID distinct from every candidate/build UID. Only that service user may read its private key: regular0600 file or an owner-supported equivalent credential store inaccessible to candidates. Actual service username/UID, key identifier/public-key hash, custody location metadata, binary/hash and operator-approved ownership/ACL policy are required owner facts, presently UNASSIGNED. Do not fabricate a username or path and call it adopted.

The proposed local interface is a narrow AF_UNIX request/lookup port in service-owned directories; actual socket path, owner/mode and peer-credential policy must be returned by the owner. It authenticates native peer credentials and binds caller role, original claim id, requested profile and policy revision; it accepts no arbitrary command, arbitrary payload-to-sign or caller-selected key. The signer or a root-owned launcher must parent/wait the candidate and independently observe start, exit, timing and cleanup. Candidate-writable journals, JSON files, asserted exit/quiescence or helper tokens cannot substitute for those observations. No source-only type or proposed socket grants present authority.

## B2: whole UID quiescence and stable output custody

Candidate execution uses a build UID different from the signer. Quiescence means no process of that build UID remains, independently checked by the trusted service; an empty original group is insufficient for setsid/setpgid escapes. A per-job UID or an admitted exclusive build-UID window is necessary for this boundary; unrelated processes under a shared UID cause a hold, never a signal exception or inferred absence. Service/root capability, ownership of the complete process set, positive termination proof and failure handling require explicit admission; current V11 cooperative accounting alone does not provide them.

After positive quiescence, the service copies bounded outputs into signer-owned storage inaccessible to candidate writes, then hashes the copied bytes there. Validate path containment, every parent, O_NOFOLLOW open, regular file, nlink1, stable fd/device/inode metadata, declared count/size/total bounds and a complete manifest. Refuse symlinks, hardlinks, traversal, special files, changed identities and swaps between manifest and release. A failed or uncertain copy/final observation cannot sign. Publish immutable receipt/release references only after their contents and journal commit are durable; crash recovery reconciles the original operation instead of signing again from mutable candidate files.

## B3: exact signature domain and bytes

Proposed algorithm is Ed25519 using the standard-library implementation; no new dependency. Signature input is the literal UTF-8 domain prefix `zeo.native-release-result/v1\n` followed by the canonical UTF-8 payload bytes. The prefix has one actual LF byte; the displayed backslash-n denotes that byte. The signature is outside the payload and cannot sign itself. Require valid UTF-8, recursively lexicographically sorted keys, no insignificant whitespace or trailing newline in payload, no duplicate keys, no floats/NaN/infinity and no ambiguous numbers. Integers0..2^53-1 are JSON integers; larger nonnegative integers are canonical decimal strings with no sign or leading zeros. Define exact field types and reject unknown versions/fields rather than re-encoding an ambiguous object differently in each language.

Before source implementation approval, publish cross-language fixtures containing exact domain/payload bytes, test-only public key, expected signature and digest, plus invalid-byte/order/float/duplicate-key/domain/version cases. Both producer and Ops verifier consume those same independently reviewed fixtures. Reuse Council's verdict-envelope method, never its key or signing authority. No test key is generated or used as a production identity by this draft.

## B4–B6: replay, key lifecycle and privacy

The signer keeps one durable receipt per exact original claim id and a monotonic service sequence. Lost replies reconcile that receipt; retries cannot mint another. Consumer keeps a consumed-receipt set, verifies target/release binding, refuses older policy or receipt versions, and defines legitimate re-verification separately from deploying twice.

Ops' reviewed config pins public key, signature domain, profile and policy revision. Rotation requires a new key id and consumer-decided overlap window; revocation uses a reviewed list. Consumer explicitly specifies whether previously accepted receipts from a revoked/compromised key are quarantined, reverified or rejected, and how deployed releases are reconciled. No silent trust expansion or inferred historical-key validity.

Commands/argv and inputs are represented by digests plus non-secret classification, never raw values or environments. Provider keys, claim tokens, private manuscript/body/capture and credential-store contents do not enter receipt, public record or model context. A digest of private material still requires an owner-approved disclosure policy. Only trusted custody/verification operations get claim credentials; npm, candidate, browser and other third-party children do not.

## Required review fixtures and closure

Fixtures must cover forgery, candidate-written fake claims/exit records, mutation, replay/downgrade, unknown keys/custody, failed cleanup, setsid escape, output swap after manifest, symlink/hardlink substitution, wrong peer UID/profile, interrupted copy/sign/journal, unknown terminal observations and redaction/privacy. No successful receipt follows any such unresolved case.

Architect obtains actual signer service user/UID, narrow interface and key-owner/location/public-identity facts under B1. Host owner proves privileged lifecycle/whole-build-UID observation and service-owned copying under B2. Target/release owner defines the exact output contract. profrod-ops agrees or amends fields/policy, and Council reviews those measured bindings plus canonical fixtures. Implementation, source qualification, verifier release/adoption and one explicit end-to-end consumption proof follow later. Design remains HELD on these facts; no current signed native delivery is asserted.
