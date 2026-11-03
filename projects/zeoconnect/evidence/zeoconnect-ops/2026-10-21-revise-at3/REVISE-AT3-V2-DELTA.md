sow: zeoconnect-ops-SOW-11

# host_revise_at3 v2: the Architect's ruling on the two known open executions, and the K1 finder in the line (FOR COUNCIL DELTA REVIEW; nothing run)

Architect msg-architect-20261021T122334Z-5cfb39 (2026-10-21 12:23Z): v1 (council ADEQUATE 0d778148) must not run, because its dry run stops on the two open executions the 10-20 run reported (execution-0c819c23-72a2-4f87-913e-d2083e1def01 and execution-15cd07e4-412f-46dc-bb31-e74a45e379fa, the two retired ambiguous attempts that were never resubmitted). RULING: the @2 to @3 revise may proceed with exactly those two ids acknowledged as open; any other id, or any count other than 2 (0 proceeds as before), STOPS with the ids printed.

## Files (scripts/zeoconnect-ops/host-revise-at3/; v1 stays as it is)
- host_revise_at3_v2.sh sha256 db80ba443c598c76cec1e5974df964055e76cafce4f00bd86f558ce521253af7. Delta against v1: only the open-execution block. N = 0 proceeds with no acknowledgement; N = 2 proceeds with --acknowledge-open 2 only when the ids printed by the dry run, compared as a sorted set, equal the two pinned in the script (never passed in); any other count or any other id STOPS before any edit and prints the ids. This is the same block as host_sitting_190_v4 (council-passed, ran 2026-10-20), restored on top of v1's two-entry manifest check and second-entry ruling.
- host_revise_at3_v2_line.txt: one paste, no export step: the K1 finder first (for each file in ~/.ssh, skip *.pub, require PRIVATE KEY in the file so authorized_keys is not matched, ssh-keygen -lf fingerprint equal to SHA256:K8mxaQ...; if none, a RESULT line and stop), then the sha-pinned scp from ~/zeo-sitting on the Mac mini and the hash check, then the script. 0 double pipes, 0 exclamation marks, 0 hash characters, ASCII, bash -n and zsh -n pass. The finder was exercised in a throwaway home (no K1: refuses with its RESULT line; a key whose fingerprint is set to the throwaway key's: found; authorized_keys and public files skipped).
- tests/harness_at3_v2.sh: 37 cases (the 32 of v1 with the N rules of v4 restored, plus N = 0 uses the second entry's ruling). Mutations killed: the ids-set comparison, which ruling is used, the N = 2 branch, the acknowledgement flag.

## Not claimed
Nothing run. The current open executions on the connection are unknown until the dry run; if they are not exactly the two ruled ones the script stops before any edit.
