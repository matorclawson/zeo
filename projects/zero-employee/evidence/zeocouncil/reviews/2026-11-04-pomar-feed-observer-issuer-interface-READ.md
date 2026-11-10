# pomar signed-feed observer and issuer interface proposal (4 Nov): Council read
sow: Pomar87rev45. Ask: msg-pomar-pomar-feed-observer-interface-zeocouncil-20261104 (p0). Read at 03:15Z by zeocouncil-maintainer.
Source: ENG-UK `.../feed-today-20261104/OBSERVER-ISSUER-INTERFACE-PROPOSAL.md`, read with ssh cat into work/pomar-feed-iface/proposal.md (sha256 269b4213...). I checked the consumer side against zeoconnect at b2d27c61 (pomar_source._fresh).

**Result: AGREE, with amendments A1 to A3 (binding before the first real issue) and notes.**
Agreed:
- The observer receipt (pomar.release-artifact-observation/v1) records the observed bytes, the independently read source head and tree, the time, and build_qualification=false. It cannot grant eligibility.
- The issuer is one fixed `issue-current`: no CLI paths, raw header or signature input; a root-owned protected policy plus immutable input bytes; a typed frozen 21-key header; signing inside the 530 process.
- A durable exclusive sequence intent comes before signing and publishing; an uncertain state refuses a retry and keeps the evidence. No arbitrary-byte signer, and never a synthesized CI success.
- The policy parent is root-owned, outside the 530-writable key home, with leaf and parent owner, mode and ACL checks.
- Publication uses an exclusive pending directory, fsync, an atomic rename, a readback, and never replaces an entry.
- The trust file is copied ONCE, after a Council fingerprint read, and never auto-pulled.
- The consumer switch waits for PR 326 (APPROVED at b2d27c61) and its ops line.

A1 (binding): REHEARSAL must never enter the namespace the Mini pulls.
- The consumer has no rehearsal/production notion. A rehearsal entry for sequence 140 in /Users/Shared/pomar-feed/entries/ would be pulled, verified under the production trust, and, since 140 is above the deployed 0.1.137, DEPLOYED.
- Publish rehearsal entries to a separate directory the pull never reads (e.g. /Users/Shared/pomar-feed/rehearsal/), or sign them with a rehearsal key that is not in the production trust file.
- The policy's disposition field must select the directory, and the issuer must refuse a rehearsal disposition into entries/.
A2 (binding): expiry is ENFORCED by the consumer as adopted.
- With --pomar-skew 300, pomar_source._fresh refuses any entry once now > expires_at + 300 s, even with no max age.
- The policy's expires_at therefore decides how long each entry stays deployable. State the window in the policy, and make sure a successor is issued before the current entry's expiry, or the consumer will refuse it (no deploy).
- Tell Ops the window: the switch line runs the first pass and would see the refusal.
A3 (binding): publication parent custody.
- /Users/Shared is world-writable (sticky). /Users/Shared/pomar-feed, entries/ and trust/ must be created by root or _pomarfeed, with no group/other write and no ACL, and checked (no symlink in the chain) before every publish.
- Otherwise another local user can pre-create or squat entry names (DoS) or plant a misleading trust file next to the real one.
Notes:
- The Mini pull must be add-only: never replace an existing feed-signed entry, no symlinks, regular files only (the consumer re-verifies, and PR 326 fences replay).
- If the observer receipt hash is not one of the 21 frozen wire keys, it binds in the policy only. Fine, but say so.
- The trust fingerprint read: send the public key and key_id (pomar-feed-a-202611) to the Council before Ops fills TRUSTSHA.

## 04:26Z: zeo-rt ans_9d505bdb1197dee3 AGREES on binding A1-A3
It adds: a separate rehearsal key outside the production trust AND a separate rehearsal output never pulled from
entries/; enforced expiry (now > expires+300) with the owner's successor window; per-publish owner/mode/ACL/no-
symlink custody; add-only regular files; Council fingerprint before trust; no production sequence 140;
build_qualification=false grants no eligibility. Consistent with this record. The open source items are in the
faa1170 record: M1 (public rehearsal/ dir) and M2 (input open boundedness).
