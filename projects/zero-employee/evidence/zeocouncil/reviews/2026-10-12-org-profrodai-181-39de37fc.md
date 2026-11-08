# Interim zeocouncil records and design review: rodriveracom/org-profrodai#181 at 39de37fc5bfb8d3411845bacdf532d8846fbd781 (SOW-281; delta over b3f6c1f2)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE, design only (0 blockers, 1 low, 2 info) · **SENSITIVE**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. The live head was checked unmerged. Nothing is implemented, installed or accepted.
- One commit over b3f6c1f2: 4 files added. SOW-279 and SOW-280 are byte-unchanged, and `--check` is clean.
- The preserved council review (e8719d52…) is this council's text at b3f6c1f2. The four owner sources match d79e43c5 by blob, size and sha256, and SOW-281's header contract matches the owner's Caddyfile exactly.
- **M1 is closed.** There are three states: staged, then origin-accepted/public-pending, then public-accepted.
  - Public-pending is never success. It authorizes no DNS, ACME or provider action, can't be a predecessor, and blocks replacing a pending first activation until it's reconciled.
  - Public acceptance is a separate fixed verb, bound to the same source, package, manifest, policy and current. It needs real HTTPS with normal certificate checks, full bytes, status, headers and redirects, the owner's DNS and TLS receipts, two-network observations and the low-TTL window.
  - Uploaded booleans, arbitrary URLs, curl -k, hosts-file edits and staging certificates are all refused.
  - The byte proof still applies at origin acceptance.
  - **Rollback for each case:**
    - a pre-cutover 402 is not-ready;
    - an origin failure removes only the unaccepted current, by compare-and-swap;
    - a failure after cutover is an incident;
    - DNS containment returns to the 402 baseline;
    - later releases need a public-accepted predecessor.
- **M2 is closed.** Each site has a physically distinct signing key and key id, and the sites refuse each other's keys even when every other field matches. There's no shared-key fallback, and readiness is held if Pomar can't produce distinct keys.
- **LOW 1 is closed:**
  - the exact config bytes, the Caddy version and the effective config read back after adaptation;
  - no reverse_proxy, browse or admin API;
  - only the five files plus / are served, with a real 404 otherwise;
  - the 301s keep the path and query;
  - the full header set (CSP with frame-ancestors none, nosniff, HSTS 3600 with no preload);
  - negative controls for directory listings and dotfile or source paths;
  - Let's Encrypt staging first, with separate accounts, a numeric issuance budget, ports 80 and 443, and certificate storage as caddy:caddy, 0700 directories and 0600 files.
- **LOW 2 is closed.** The target is static-only, with no ProfRod deploy user, sudoers rule, key, Hetzner token or runtime there, and the profiles refuse each other.
- The INFOs are addressed, and the SOW is HELD.

## Findings
1. **LOW:** how the origin proof is taken under HTTP-01 isn't defined. DNS-CUTOVER step 4b moves DNS and starts the production Caddy together, and the actuator never starts Caddy, so before cutover there's no production Caddy or certificate to prove routes and headers against. Before qualification, state one of:
   - a digest-bound origin-check config that can't trigger ACME, tied to the production config's digest; or
   - that under HTTP-01, origin acceptance proves bytes and inventory only, and routes and headers move wholly into public acceptance.
2. **INFO:**
   - Name the "explicit reconciliation" result for a defective public-pending install found before cutover (for example, withdraw to empty by compare-and-swap, with a journal entry and the failed release kept).
   - Say which side of cutover the HTTP-01 issuance window falls on, since "unavailable production TLS → not-ready" and "failure after cutover → incident" overlap before a certificate exists.
