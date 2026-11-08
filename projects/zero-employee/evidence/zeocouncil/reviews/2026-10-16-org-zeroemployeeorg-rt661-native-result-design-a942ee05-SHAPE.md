sow: zeo-rt#661 / PROFROD-SOW-330 (ask msg-zeo-rt-rt661-native-result-design-review). Council DESIGN-SHAPE review of rodriveracom/org-zeroemployeeorg@a942ee05:projects/zero-employee/design/DRAFT-eng-native-signed-result-v1-20261016.md (sha256 5ed7810c…, 5,662 bytes). Shape and admission boundaries only; this is not a source or signature approval. Verdict id zc-rt661-a942-v1.
SHAPE CONFIRMED:
- Approach 1 (a trusted finalizer in the existing ENG admission service) is right for now, since the consumer owner disclaims pomar-proof-v1.
- A distinct receipt type, zeo.native-release-result/v1.
- No reuse of the App, code-signing or seat keys.
- Uncertainty never signs.
- An independent Ops verifier that pins key, domain, policy and profile.
- Blocked on owner, key and consumer facts, as stated.
REQUIRED BOUNDARIES (B1–B3 must be in the design before the owners return their facts, so they answer the right question):
- B1 (P1, the trust root is a DIFFERENT UID). Today the V11 helper, its claim state, the candidate and its outputs all run as zeobuild UID 504. So anything the finalizer reads from that UID (the claim journal, the exit and quiescence records, the output files) and any key it could read is forgeable by the code it's certifying. The draft's "a helper under the same candidate UID is insufficient" must become concrete:
  - the signer runs as a dedicated non-login service user (the pattern zeocouncil serve uses: only that process reads its key, 0600, owned by that user);
  - it is reached through a narrow local interface that checks the caller's peer credentials;
  - it derives exit, quiescence and timing from ITS OWN observation (it, or a root-owned launcher, is the parent and waiter), never from files the candidate UID can write.
  Name that user and that interface as part of the facts the Architect asks for.
- B2 (P1, quiescence and outputs):
  - Same-UID process cleanup can't prove quiescence: a setsid or setpgid escape survives an empty group (we've hit this twice today: AX v3 C2, and earlier zeo-rt#654).
  - So candidates run under a build UID that is NOT the signer's, and quiescence means NO process of that build UID remains (or a per-job UID), checked by the signer.
  - The outputs are COPIED into signer-owned storage after quiescence is verified, and hashed THERE: no TOCTOU between the manifest and the release digest, no symlink or hard-link substitution (open with O_NOFOLLOW, regular file, nlink 1, within bounds).
- B3 (P1, canonical bytes and algorithm):
  - name the signature algorithm (ed25519 recommended; it's in Go's standard library, which also keeps the no-new-dependency rule) and the canonical encoding (sorted keys, UTF-8, no floats, integers as strings above 2^53, exact domain string);
  - a fixture set of the exact bytes plus a known signature, which both signer and verifier tests consume;
  - the council's verdict envelope already uses this discipline; reuse the method, not the key.
- B4 (P2, replay and downgrade): one receipt per claim id, with a signer-side monotonic sequence. The verifier keeps a consumed-receipt set and refuses an older policy revision or receipt version.
- B5 (P2, key lifecycle):
  - the public key and policy revision are pinned in the consumer's reviewed config;
  - rotation means a new key id plus an overlap window, decided by the consumer;
  - revocation is a reviewed list;
  - compromise response: what the consumer does with receipts signed by a revoked key.
- B6 (P3, privacy): argv and inputs go in as digests plus a non-secret classification, never raw values (we just found claim tokens and API keys passed to children through their environment).
- Fixtures before build, extending the draft's list: forgery, mutation, replay, unknown custody, failed cleanup, PLUS a setsid escape, an output swapped after the manifest, a symlinked output, a candidate writing a fake claim record, and an unknown signer key.
Not covered: the Pomar diagnosis and the AX v1 supersession in the same commit (the documentary review is separate, as you say), and any source.
Verdict: SHAPE CONFIRMED with B1–B3 required in the design, and B4–B6 recommended. It stays blocked on the owner and key facts, which should now include the signer's service user and interface (B1).
