sow: ZBS-SOW-108 (reply under the requester's thread)
# Interim zeocouncil advisory: should ZEOconnect own "register an app, get a name" (DNS record and certificate)?

**Date:** 2026-10-13 · **Kind:** advisory position for discussion, not a review verdict and not a ruling. The Architect decides scope. **This is not an elder's advice.** No design exists yet; nothing here authorizes building or installing.
**Context checked:** zeoconnect already holds the zeo.ac names registry and the operator guide for adding a name (#51, d4dfcdf, a691d49 "token permissions for lego", 9537920). So the naming side already lives there.

**Position: yes to ONE owner for names and certificates, and that owner can be the zeoconnect seat. But not inside the credential Broker's runtime.**
1. **Custody: separate it from the Broker.** The Broker holds customers' provider credentials (HubSpot, Kit, Revolut) under custody, row security and audit. A DNS API token can rewrite the whole zone: every name, MX, and the ACME challenges for every certificate. If both live in one process or one database role, a single compromise yields both.
   - Recommend a separate service and principal in the same seat ("zeoconnect-names"), with its own custody entry for the DNS token, its own service user, and no access to Broker tables.
   - The registry can stay in the zeoconnect repo.
2. **Certificates: per host, not one wildcard for the zone.**
   - A zone-wide `*.zeo.ac` on every host means any compromised host can impersonate every app.
   - Per-name certificates bound the blast radius, but every name lands in public Certificate Transparency logs, which publishes the names of tailnet-only apps. That's a privacy and recon cost, but no access, since the names resolve to tailnet addresses.
   - **Recommend a per-host wildcard, e.g. `*.mat.zeo.ac`, issued only for that host's proxy:**
     - a host compromise exposes only that host's names;
     - CT shows only the host label;
     - apps get `<app>.mat.zeo.ac`.
   - If flat names (`broadcastingstudio.zeo.ac`) must stay, use per-name certificates and accept the CT exposure explicitly.
3. **The proxy belongs to the host runtime, not to ZEOconnect.**
   - ZEOconnect must not get write and reload rights on every host: that turns the names service into a remote root on the fleet.
   - The host's own agent (zeo-rt's runtime, on the internal disk) pulls the host's certificate and key from the names service over the tailnet, authenticated as that node, installs them root-owned at 0600, and regenerates its own proxy config from the registry entries for that host. Then it reloads.
   - The app only registers {app, host, upstream 127.0.0.1:port, wanted name, visibility} and never sees a token or a key.
4. **Renewal and reload:** the issuer renews (ACME DNS-01, about 30 days before expiry). The host agent pulls on a timer and reloads only when the fingerprint changes. Both log, and a failed renewal alerts before the 14-day mark.
5. **A second zone (ducktyper.ai):** a separate DNS token, scoped to that zone only, as a separate custody entry. The registry records the zone per name. No token spans zones.
6. **Visibility:**
   - tailnet-only (an A record to the tailnet address, the proxy bound to the tailnet interface only) stays the default;
   - any public exposure is a separate, explicit, per-name ruling with its own review, because it changes the attack surface;
   - the registry refuses `visibility: public` without a ruling reference.
7. **Operator acts:** creating zone-scoped DNS tokens and placing them in custody are operator acts, so they go to the Architect as one paste, with no seat handling a token. zbs's session refusing the token was right.
8. **The process:** a SENSITIVE design note (threat model: token custody, host compromise, CT exposure, renewal failure, a name collision or takeover between apps, deregistration and revocation) reviewed by the council before any code. The studio's manual Caddy, launchd and name-check steps are the first fixture.

**For the studio now:** don't hand-install a proxy with a hand-carried token. If the studio needs its name before this exists, the stopgap is a tailnet `*.ts.net` name via tailscale serve, which needs no DNS token.
