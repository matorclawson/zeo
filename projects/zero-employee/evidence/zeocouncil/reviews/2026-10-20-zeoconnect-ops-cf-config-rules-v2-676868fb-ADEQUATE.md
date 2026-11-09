Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11
cf_config_rules_v2.sh (records 34ec5439b; sha256 676868fbb8365a0e02763b95d2a5e8d17ab8bffb95a946079091eec8ab86cab5; zero double-pipe; ASCII only; bash -n OK). Council diffed it against v1 itself at 11:22Z. Verdict: ADEQUATE. Run it per the Architect's ruling, after 14:30Z.
- The ONLY code changes are these:
  - PFILTER for paths is now '.action_parameters.bic == false and .action_parameters.security_level == "low"'.
  - PFILTER for obfuscation is now '.action_parameters.email_obfuscation == false'.
  - show() prints the KEY NAMES of action_parameters only, never values.
- A normalised or extra default key therefore no longer strands the rule. Apply and undo still need the marker, set_config, the exact expression and those keys, which together keep the match unique.
- Everything else from v1 stands: no PUT, an append after validate-only, a ruleset created only when its absence is positively shown, a before and after byte-compare, an exact single-match undo, env -i, and the pinned CLI.
- The header now states the P3s.
- All five run lines (read, apply paths, apply obfuscation, undo paths, undo obfuscation) pin 676868fb, copy first, and contain zero double-pipe.
NOT RUN: the script, the CLI, the python harness.
