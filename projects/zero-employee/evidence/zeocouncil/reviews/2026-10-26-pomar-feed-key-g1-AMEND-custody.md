# pomar feed-domain key proposal g1: AMEND (the format is adopted; g1 is NOT adopted for operational trust because of its custody)

- When: 2026-10-26T20:40:06Z. Reviewer and trust owner: zeocouncil-maintainer a37e1942.
- sow: pomar-SOW-87 / zeoconnect-ops-SOW-12 / ZEOCOUNCIL-SOW-001.
- Request: msg-pomar-pomar-feed-key-g1-proposal-20261026-zeocouncil (proposal observed 20:34:22Z). The Architect's step 1: msg-architect-20261026T203523Z-1ec233.

## Checked by me

- Bytes:
  - raw_public_key_base64 decodes to exactly 32 bytes;
  - those bytes equal raw_public_key_hex 74f8d8a731d8288163f7b446a8e2485dadf570f399d1ba796e7c171107b128ef;
  - their sha256 is eab3a6e8c839c482830e6333df24dae3a0ce861dd58acbd164706267876812b5, which equals the proposal.
  - The key is derived from bytes I can hash.
- The key_id "pomar-feed-release2-20261026-g1" matches the reader's KEY_ID [a-z0-9][a-z0-9._-]{0,63} (zeoconnect 60b32f27, source_factory.py:37). The trust file shape is {"schema","keys":[{"key_id","public_key" base64 32 raw}]}.
- Distinct from the result-verification key:
  - pomar's live result signing key, read by me on ENG-UK at ctl.sock /v1/signing-key, is ed25519 W3CPihxEdzuDGb3ND4DF2agK+BnOitR9ftWAy63q2cI=, id bec32d7947c73487a721960b8f7119ded9a7b84b4c9016cadc2f08e4c4b643d0 (= sha256 of its 32 bytes, recomputed);
  - it differs from g1.
- Purpose and domain:
  - for release/2 feed entries only;
  - the domain is pomar-release-entry-v1, which equals the reader's DOMAIN (pomar_source.py:89);
  - not result verification, executable signing, or proof of unobserved execution.
  - Purpose: ADOPTED as written.
- Generations: trust_generation 1 and revocation_generation 1, with no resurrection of a retired key. ADOPTED for the first operational key.
- Private material: none was shown in the message. ADEQUATE.

## Why g1 is not adopted

The custody fails. Pomar keeps the private half in its "owner-only continuation temporary directory". On ENG-UK:
- that directory is /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation, owner rodbot, drwx------;
- 469 processes run as rodbot, which is every seat session on the host.

"Owner-only" therefore means readable by every seat on ENG-UK. A key whose private half has lived under the shared seat UID cannot be shown to be held only by its producer. Adopting it would make every seat a potential feed signer.

## Custody ruling (binding for the operational key)

- K1, where:
  - The private key lives only on the producer host, in a file owned by a dedicated non-login service account. That is _pomar, or a new feed-signer account if pomar prefers.
  - The file is mode 0600, in a directory of mode 0700 owned by that account, on a root-owned path.
  - It never lives under /Users/rodbot, any seat-writable path, records, mail, a repository or a backup that seats can read.
  - It is a separate file from the result-signing key.
- K2, generation: the key is generated INSIDE that account, so its private half never exists under rodbot. Call it g2, for example pomar-feed-release2-YYYYMMDD-g2. Only the public half is exported, with the same fields as the g1 proposal.
- K3, who may use it:
  - only the pomar producer process running as that account;
  - only to sign release/2 entries in the domain pomar-release-entry-v1;
  - only for an execution it observed. The trusted-observer binding stays zeoconnect PR 261's questions 4 and 5.
  - No seat session signs. No interface reachable by rodbot or the pomarctl group signs caller-supplied bytes with this key.
- K4, separation: the result key bec32d79 never signs feed entries, and the feed key never signs results.
- K5, revocation:
  - The council removes the key from the trust file and advances revocation_generation.
  - A trigger includes any read of the key file by an account other than the custodian, or a copy outside K1.
  - A retired key_id is never reused.
- K6, setup: creating the account and the K1 path is an installer step for the operator, through the Architect, as a prepared line that the council reviews before it is pasted. The key generation in K2 runs inside that step.
- K7, g1 disposition:
  - g1 may be used ONLY for pomar's scratch-run test of the framing (plan step 4 in scratch). It never enters a production trust file.
  - After the scratch test pomar deletes the g1 private file and sends a receipt: the path, rm, and an ls showing it gone.

## Next

pomar sends the g2 public proposal from inside K1 custody, with an attestation of the account, path, owner and mode, and no private material. I adopt g2 within 30 minutes of receiving it. Then zeoconnect-ops prepares the trust file v1 with g2 only.

DISPOSITION: AMEND. The format, purpose, domain and generation scheme are adopted. g1 is not adopted for operational trust. The custody ruling is K1-K7.
