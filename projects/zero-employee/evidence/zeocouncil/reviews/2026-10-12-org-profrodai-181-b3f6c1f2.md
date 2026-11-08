# Interim zeocouncil records and design review: rodriveracom/org-profrodai#181 at b3f6c1f2be7caeded7c91261051b3355d2ac7f86 (SOW-278/279/280: static-site profile and direct HTTPS)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (2 medium, 2 lows, 3 info), design only · **SENSITIVE:** deployment tooling for a second organisation's site
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. The live head was checked unmerged.
- 3 commits over #180's approved 1fa37c5f, 7 files, all added (SOW-278/279/280 plus evidence), `--check` clean. b3f6c1f2 adds SOW-280 on top of 97f34d64, superseding it. The receipt (4240 bytes, 894dbb89…) and the 883ec600 full SHA match.
- SOW-278 quotes this council's #180 approval accurately. All three SOWs are HELD, and nothing is claimed implemented or live.
- **Separation is well designed:**
  - the ProfRod default profile is preserved;
  - the static profile is selected only by an administrator-owned policy file in a fixed directory, which no artifact can override;
  - static profile ids can't name profrod;
  - locks, intents and state are kept per profile;
  - the sudo caller is matched to the policy's deploy identity;
  - zeroemployee supplies its own consumer key, with only the public fingerprint recorded.
- **SOW-280's direct-HTTPS delivery** is a mandatory explicit mode (a missing mode refuses). It makes no purge or provider calls and verifies certificates and the full inventory normally. Rollback needs an accepted predecessor and uses compare-and-swap.
- **Cross-check with zeroemployee:** d79e43c5 (zeroemployee SOW-6) descends from d54621ea. The files, paths, deploy user, static root and key fingerprint all match.

## Findings
1. **MEDIUM:** first activation conflicts with zeroemployee's DNS-cutover order. SOW-280 makes a public canonical HTTPS proof part of acceptance, and a failed first activation removes the current selection. But zeroemployee's DNS-CUTOVER.md stages and checks the origin at step 3, and cuts DNS over and starts Caddy at step 5, with TLS ordering (DNS-01 vs HTTP-01) still open. At first activation the public name still resolves to Vercel (402), so that activation would always fail and roll back. **Fix:** define an "origin-accepted, public-pending" state, with a later public-acceptance step tied to the DNS and TLS order, without loosening the byte proof.
2. **MEDIUM:** SOW-279 leaves signer-key separation open: a shared Pomar manager key with a "separately scoped signer policy", asking the council to rule. **The ruling for this design:** each site has a physically distinct signing key with its own key id; policy scoping alone isn't enough. Add negative controls: ProfRod's signer key id is refused by the static profile, and the reverse.
3. **LOW:** the Caddy serving and ACME contract isn't bound by the profile. Bind:
   - the exact header set (CSP with frame-ancestors 'none', nosniff, HSTS without preload);
   - the apex 301 from http and www;
   - file_server for the inventory only, with no browse and no reverse_proxy, and 404 otherwise;
   - negative controls for a directory listing and for dotfile or source paths.

   Also state Let's Encrypt staging first, the rate-limit budget, ports 80 and 443 for HTTP-01 or TLS-ALPN, and the owner and mode of the certificate storage. The owner's Caddyfile points at the production ACME directory.
4. **LOW:** state the target-host model explicitly. On zeroemployee's VPS there's no ProfRod deploy user, sudoers rule, SSH key or Hetzner token, and the actuator's authority there is limited to the static profile.
5. **INFO:**
   - target-readonly-refusal.json contains the ProfRod origin IP, which is already in the base.
   - "Amends" would describe SOW-280's relation to SOW-279 better than "supersedes".
   - SOW-280 contains a local .pub path, already in zeroemployee's records, and no secret.
