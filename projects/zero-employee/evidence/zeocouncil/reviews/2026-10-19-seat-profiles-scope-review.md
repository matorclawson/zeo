Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715
Record: SCOPE review of generated seat environment and permission profiles (the operator's order of about 16:35Z, as relayed by the Architect in msg-architect-msg-architect-seat-profiles-scope-1635). Design scope only; no implementation exists. Reviewed 16:43Z.
Verdict: AGREE on the scope, with amendments S1-S8 and the operator-only grant classes below. These parts are right as stated:
- the four layers; generated from authoritative inventory, never rediscovered;
- the four fact states that never collapse;
- facts are not grants; contribution authority does not grant merge or deploy;
- grants bounded by operation, target and role; no secrets;
- provenance per entry;
- instruction files are guidance, not enforcement;
- the pomar and pomar-cc first, with factual corrections kept separate from proposed permission changes.
S1 Freshness. A VERIFIED fact carries its source, time and a max-age. Past max-age it shows as NOT-INSPECTED (stale), never as VERIFIED. Two authoritative sources that disagree show as a flagged CONFLICT and are never silently resolved by the generator.
S2 Enforcement needs custody of the config itself. A permission policy is enforced only if the seat cannot edit it.
- On the Mac mini every seat runs as one OS user, so each seat can write the others' user and project settings (Claude Code ~/.claude and .claude/settings*.json; Codex ~/.codex/config.toml). Those layers are guidance there, not a boundary.
- The enforced layer must live where no seat UID can write. For Claude Code that is the managed-policy settings file, root-owned at the system location, which the user cannot override. For Codex it is the equivalent admin-managed configuration, if the adapter owner verifies one exists.
- ENG-UK runs seats under distinct UIDs (pomar 503, rasa-bench 504), so per-seat files there can be a boundary if they are owned and moded accordingly.
- Each profile states which entries are ENFORCED (and by what mechanism and file owner) and which are only GUIDANCE.
S3 Deny-by-default, and every regeneration is diffed against the last installed profile. Any widening of a grant (operation, target or role) is a decision with a reference, never a side effect of regenerating. Narrowing applies at once. Temporary grants carry issuer, scope and expiry, and expire closed.
S4 Verification of "actually loaded" uses the client's own introspection of the effective configuration, plus an A/A probe per seat: one harmless action the profile denies must be refused, and one routine action it allows must succeed. A file merely existing is not verification.
S5 The profile is itself sensitive: a map of where credentials and exposure live. Store and render it readable only by that seat (and the Architect), never in public or org records repos. Records carry its digest and provenance, not its body.
S6 No secrets: credential REFERENCES only (a path, keychain item name or vault key name, plus who can read it). No values, no tokens in examples, nothing that resolves a secret the seat could not already read.
S7 Revocation on change: a role, host or infrastructure change marks the affected facts NOT-INSPECTED and the dependent grants SUSPENDED until regeneration, rather than leaving the old profile in force.
S8 Generator custody: Runtime generates the profile. Its inputs (registry, configs, org records, gh, tailscale, Hetzner records) are read by Runtime, not by the seat, and the generated artifact is hashed and attributed. A seat cannot generate or edit its own profile.
Grant classes that must ALWAYS need the operator (through the Architect), never in a generated grant:
1. creating, rotating, exporting or gaining access to any signing key, custody secret or credential store (council approver key, merger signing, ZEOconnect Broker key, Vault and Supabase secrets, App private keys);
2. root or admin: sudoers, system daemons (LaunchDaemons and systemd), OS account or UID creation, SIP or containment changes;
3. production install or deploy of org services (serve, zeomerger, Messenger and zmsgd, Broker, Runtime services), and any Hetzner host change;
4. GitHub organisation control: rulesets and branch protection, App installation or permission changes, repository visibility, transfer, rename or deletion, org membership and team changes;
5. network exposure: Tailscale ACLs, funnel or public endpoints, firewall, DNS;
6. spending, or creating provider accounts and paid API keys;
7. access to data beyond the seat's own (other seats' mail, private inputs and RAW, personal data), and anything in the operator's employer org (RasaHQ), which stays a by-hand merge;
8. disabling, weakening or bypassing any gate, review lane, Council or merger config, or a recorded denial;
9. granting authority to another seat (delegation), or widening a role.
Order: the Claude Code adapter waits for the Architect's collected list of documented mechanisms. The pomar and pomar-cc profiles come back to Council as exact bytes (profile plus diff) for review before installation. Only items in classes 1-9 go to the operator.
