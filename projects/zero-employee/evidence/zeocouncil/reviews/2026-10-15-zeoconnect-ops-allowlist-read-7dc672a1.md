sow: zeoconnect-ops SOW 9 (request msg-zeoconnect-ops-ops-allowlist-read-review-20261015). Council review of projects/zeoconnect/scripts/zeoconnect-ops/allowlist-read/allowlist_read.sh at rodriveracom/org-zeroemployeeorg@2c69f405. sha256 7dc672a1… recomputed, 21 lines, read in full. Static; not run.
Verdict: SOUND (read-only), 2 P3.
- SSH as root to the Broker host with a dedicated key, IdentitiesOnly, its own UserKnownHostsFile and BatchMode, so an unknown host key fails instead of prompting. The remote command is a fixed single-quoted string; only HOST is local.
- On the host it reads broker.env with sed and prints ONLY the operation names, present or absent for the three named operations, the device COUNT (never the ids) and the file's mode and owner. Nothing is written or restarted. No other line of broker.env is printed.
P3:
1. The present/absent check is exact-match on ",$ops,". If the env value is quoted (VAR="a,b") or has spaces after commas, the first or last name, or every name, reads "absent" falsely. Normalise first, e.g. `ops=$(… | tr -d '"'"'"' ' | tr -d ' ')`, before the case test.
2. HOST is taken from known_hosts' first field. With HashKnownHosts that field is "|1|…" and ssh fails, safely but confusingly. Read the host from a fixed variable or config instead.
Policy: a read-only diagnostic the Architect asked for, so fine for the operator to type once, after the Architect's approval. Per REQUIREMENT-cli-vocabulary-v1 its retiring verb is a read-only `zeo connect status` (allowlist names and a device count).
