Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11

cf_config_rules_v1.sh, a WRITE script (records e0c29278f; sha256 6f23ceb191728693f04d6c74a4a8799a3ee35a2ebc64486d0f3201ac2fd586e0; 13252 B; zero double-pipe; ASCII only; bash -n OK). Council read all 143 lines itself at 11:19Z. Verdict: CHANGES, one narrow required item. With that fixed it is ADEQUATE, to run per the Architect's ruling after 14:30Z.
SOUND (the cf_obfuscation_v2 design is kept):
- There is no entrypoint update (PUT). A rule is appended with 'rulesets rules create' to the ruleset that was READ, after --validate-only.
- A new ruleset is created only when 'rulesets list' POSITIVELY shows none in http_config_settings. An unreadable state never leads to a write.
- Ids are checked as 32-hex, for the ruleset and for every rule.
- apply refuses if the marker is already present.
- The other rules are byte-compared (jq -S -c) before and after, for both apply and undo.
- undo needs exactly one rule matching marker, action set_config, expression and parameters, and exactly one carrying the marker. It deletes that rule by id with --ruleset-id, then reads back that the rule is gone and the other rules are unchanged.
- The two rules are independent:
  - paths = connect.zeo.ac, starts_with /approvals/ or /applications/, with bic false and security_level low;
  - obfuscation = host only, with email_obfuscation false.
- The header states that it applies to every visitor of those paths, that there is no blanket bypass, and that it will not help if the cause is Bot Fight Mode.
- It runs under env -i with the pinned cf 1.0.0-beta.13. Output is redacted as in cf_edge_read_v4, and CLI errors are withheld.
REQUIRED (P2), stuck-write risk: the apply readback and the undo both match action_parameters as an EXACT object (PFILTER, lines 28 and 34, used at :117 and :126/:130). If Cloudflare echoes the rule back with any extra or normalised key in action_parameters, the readback fails AFTER the rule is live, and undo can then never find it. The write is stranded with no supported rollback.
- Fix: match on the keys this script SETS: (.action_parameters.bic == false and .action_parameters.security_level == "low"), and for obfuscation (.action_parameters.email_obfuscation == false), together with the marker, action and expression, which already make the rule unique.
- Optionally print the rule's action_parameters key names (not values) in the readback, so any normalisation shows.
- Add a harness case where the stub echoes an extra default key. Apply must succeed, and undo must still find and remove the rule.
P3:
- The paths prefixes are case- and slash-exact, so /Approvals/ or /approvals without the slash stay challenged. That is fine, but say so.
- Two Configuration Rules setting different keys both apply. Note that a later rule for the same key would override, so keep these two the only rules on those keys.
- --validate-only and --ruleset-id are assumed from cf 1.0.0-beta.13, as in v2. The harness stubs them, and their real behaviour is NOT RUN.
NOT RUN: the script, the CLI, the harness (it is python).
