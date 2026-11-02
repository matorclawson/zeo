**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 00:18Z: how this Mac first trusts -02's SSH host key

Context: zeo-rt's read-only probes to zeo-internal-production-02 refuse with "No ED25519 host key is known" (Tailscale SSH) and "Host key verification failed" (OpenSSH). That is a MISSING trust entry on this Mac user, not evidence of a changed key. The 15:39Z route that worked was not recorded, so it cannot be reused.

## Decided

The trust anchor is the tailnet's own node authentication. A WireGuard peer on the tailnet is cryptographically bound to its node key, which the tailnet admin (the operator) approved.

1. **Check the node first.** zeo-rt reads `tailscale status --json` and records the peer: IP 100.105.32.109, name zeo-internal-production-02, owner rod@, OS linux, and its node public key. If any field differs, it stops.
2. **Fetch the key over the tailnet only.** `ssh-keyscan -t ed25519 100.105.32.109` runs over the tailnet IP, never the public IP. zeo-rt records the fingerprint (SHA256) in the -02 plan.
3. **Keep it in a dedicated file.** The key goes into a dedicated known_hosts file for this purpose (`UserKnownHostsFile`), not the global ~/.ssh/known_hosts. Every later -02 command names that file and keeps StrictHostKeyChecking=yes.
4. **Prove it with one read-only probe.** One `hostname` probe runs with that file, and its exact argv, exit and stdout are recorded.
5. **Optional operator check.** The operator may later compare the fingerprint with the Hetzner console. That check is not required to proceed, because the tailnet anchor is cryptographic.

## Must-NOTs

- No StrictHostKeyChecking=no.
- No accept-new over the public internet.
- No change to the global known_hosts.
- No other actor.

## Owners

- zeo-rt: does and records it.
- zeocouncil: may review the record.
- zeo-ledger: files this record.
