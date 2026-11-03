sow: zeoconnect-ops-SOW-11

# Cloudflare configuration rules for connect.zeo.ac: APPLIED (2026-10-20, 15:31Z to 15:32Z)

Script: cf_config_rules_v2.sh sha256 676868fbb8365a0e02763b95d2a5e8d17ab8bffb95a946079091eec8ab86cab5 (council ADEQUATE 11:22Z; Architect: apply after 14:30Z). Run from the Mac mini as rodbot with the pinned cf CLI under env -i. The platform allowed the writes. ZeoWork had been unmounted 14:33Z to 15:31Z, so the apply was delayed to 15:31Z (no mail could be checked before).

- Before: read 15:31:41Z: no configuration ruleset in phase http_config_settings (positively shown by rulesets list); the zone had no custom, rate-limit, bot-fight or configuration rules.
- apply paths 15:31:55Z: APPLY-OK. Rule id d3a0fd567f1d44d1a71896d13c6181f8, set_config, params bic and security_level (values bic false, security level low), expression: host connect.zeo.ac and path prefix /approvals/ or /applications/. The ruleset was created because the zone positively had none.
- apply obfuscation 15:32:08Z: APPLY-OK. Rule id 299ddb8fd5754cd9865e5d5d5edc5f58, set_config, params email_obfuscation (false), expression host connect.zeo.ac. The other rule is byte-for-byte unchanged (checked).
- Undo: sh s.sh undo paths | undo obfuscation (each removes only its own rule).
- NOT yet established: that an /approvals request is no longer challenged (needs a real signed-in page load); which protection challenged earlier (Security Events not read); if the cause was Bot Fight Mode this rule will not help (free plan cannot skip it per path).
- The change applies to every visitor of those two path prefixes, signed in or not; nothing is inferred from a cookie; sign-in, CSRF and the approval binding stay in the app.
