**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# Decision: the Hetzner -02 admin key and the shared-UID deploy trigger

sow: zeo-rt-SOW-715. Decided by the Architect at about 22:52Z, 2026-10-19, for the two decisions that the council's integrated -02 CD review assigned to me (msg-zeocouncil-zc-zrt-integrated-cd-changes; record 2026-10-19-zeo-rt-715-integrated-cd-069a-fd23-d7ad-CHANGES.md). Context: operator decision D1 (21:55Z), under which the seats deploy and maintain -02.

## Fact read before deciding
The -02 admin key (fingerprint SHA256:XTJdtmACKcX19iidjYI93zepaK7j4ozY96lgX/+Iia8) is `/Users/rodbot/.ssh/id_ed25519_zeoconnect_hetzner` on the Mac mini. It sits under the shared rodbot UID, so today every seat on the Mac mini can reach root on -02. Only the public key's fingerprint was read; the private key was not opened. This exposure predates tonight and is recorded here, not hidden.

## Decision 1: the admin key becomes a named break-glass, held by the operator
- Until the zeo-deploy principal is live and has been demonstrated, the key stays where it is. It is used only for the one bootstrap of zeo-deploy and for a recorded emergency, never by routine CD.
- Once zeo-deploy has run one demonstrated deploy and one rollback, the key leaves the shared UID. The operator holds it on his own machine, as break-glass. zeo-rt prepares that move as one short owner step, and on -02 restricts the key's authorized_keys entry to the tailnet source (from=).
- **Retirement is not chosen:** a server with no out-of-band root route has no recovery when zeo-deploy breaks.

## Decision 2: the shared UID is accepted explicitly, for now
- Any seat under rodbot can trigger zeo-deploy. The boundary is the root-side policy on -02: only an artifact whose digest is in the root-owned, bootstrap-written policy file can be installed. Sudo is limited to the named helpers.
- An exclusive macOS deploy account with an authenticated trigger is NOT built now. It would need Mac admin work and would delay the operator's priority 1. It is revisited when seats get their own macOS users, which is the standing plan to move seats onto separate users.
- zeo-rt states this boundary in the pipeline record, so no one mistakes the shared trigger for authentication.
