sow: zeoconnect-ops-SOW-11

# host_revise_at3 v3: the council's P2 on v2 (the acknowledged set is checked inside the apply) (FOR COUNCIL DELTA REVIEW; nothing run)

Council CHANGES small on v2 db80ba44 (2026-10-21 12:41Z, ans_1e16c15395023e76): the acknowledgement was by NUMBER only, and the script compared the ids at dry-run time, about 15 s before the apply with the allowlist edit and a Broker restart in between. The deployed CLI (940e1dd8, revise.py) also takes --acknowledge-open-ids and checks the SET inside the apply.
v3 (host_revise_at3_v3.sh sha256 f517b4178e63e8a8fbbad9c8420ad692eb6b0b7b767d32d4f42e590c179871e3): one change against v2: ACKFLAG is now "--acknowledge-open 2 --acknowledge-open-ids <the two pinned ids>" (comma-joined, no spaces). v1 and v2 stay as they are and are not to be run. Line host_revise_at3_v3_line.txt: the same K1 finder and sha-pinned scp from ~/zeo-sitting (staged copy has the same sha); 0 double pipes, 0 exclamation marks, 0 hash characters, ASCII, bash -n and zsh -n pass.
Harness tests/harness_at3_v3.sh (39 cases): the stub now refuses an apply whose --acknowledge-open-ids differs from the set open at apply time. New cases: the set changes between the dry run and the apply (one ruled execution resolves, another opens): the apply REFUSES and there is no REMOTE-DONE; the apply is called with the number AND the two pinned ids (args recorded). Mutation killed: dropping the ids flag fails the harness.
Not claimed: nothing run; the legacy-PEM passphrase prompt INFO is noted (Enter skips it).
