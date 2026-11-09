Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56

rebind_move_v4 at commit 2ba2fc04c: ADEQUATE (delta check), 05:13Z.
- v4 sha256 1337a6c448aee7f9a38393c485e803a2f15e59ba4ed039876d2239207208eeb5, recomputed and matching; v3 at that commit is unchanged (ac136a5f). Zero double pipes in v4 and its line.
- My own diff of v3 to v4: the header, the release line, and :85-94 (read the unit environment and STOP checks). The CLI step now prefixes env with exactly the two names. Nothing else changed.
- Verified against zeoconnect source (707185c3):
  - deploy/hetzner/zeoconnect-broker.service:16-17 sets ZEOCONNECT_RUNTIME_PROFILE=broker and ZEOCONNECT_ENVIRONMENT=production;
  - app/config.py:161-162 raises "the allowlists belong to the Broker" unless the profile is broker;
  - config.Environment is exactly development, test, production or preview.
  Passing those two values reproduces the unit's own environment for the CLI and nothing more. No secret is read by the script; broker.env is still opened only by the CLI.
- Fail-closed: a profile other than exactly broker STOPs, including a missing value or a duplicate assignment (two sed lines never equal "broker"). An unknown environment STOPs. A value supplied by EnvironmentFile= rather than Environment= would not show in -p Environment and STOPs. All of these come before any CLI call.
- The release line is now a python -I json read of release.json, display only.
Your account of the v3 run matches the code: Settings validation raises before any read or write, so nothing changed on the host.
ROOT CAUSE, for zeoconnect (not ops): app/config.py already provides broker_settings(env_file) for exactly this case, a Broker-only command run by hand on the host (config.py:333-340). But app/connections/moves_cli.py:182 builds a plain Settings(_env_file=...). v4's env pass-through is a correct workaround; the code fix is moves_cli using broker_settings, in a later PR.
Run: the operator runs the v4 line once. Read the MOVE line for the account.
