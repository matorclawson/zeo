sow: zeoconnect go-live p0 (ask msg-zeoconnect-20261015T194013Z-042073). Council review of /Volumes/ZeoWork/zeoconnect/ops-scripts-20261015/golive_020a1_owner_grant_v1.sh, sha256 55dcdeb076767ed3… (recomputed), 66 lines, read in full. Static; nothing run.
Verdict: SOUND in design, with 2 P2 to fix before the operator runs it, plus a policy note.
Sound:
- a thin wrapper over the MERGED, audited `zeoconnect_admin.py memberships list|grant` (append-only change log with actor, OS user and host);
- read-only unless GRANT=yes;
- `need` only ever evaluates fixed variable names;
- ORG_ID is a slug, ISSUER is https://…/auth/v1 with a character allowlist, SUBJECT is UUID-shaped;
- every value goes to the admin CLI as a quoted argument;
- one grant, a fixed reason, then a readback that fails unless an active owner row exists for that org and subject;
- mktemp files are removed on EXIT;
- it touches no Broker, host, provider or key.
P2-1, the checkout is not really verified. Line 29: `test -z "$(git -C "$CHECKOUT" status --porcelain 2>/dev/null)"` treats a NON-git directory as clean (git fails, the output is empty, so it passes). Nothing checks that it's zeoconnect MAIN, or that it contains migration 20261012210000.
FIX: require `git -C "$CHECKOUT" rev-parse --is-inside-work-tree`. Require HEAD to equal a fetched origin/main, or at least `git merge-base --is-ancestor <the merged commit carrying memberships and migration 20261012210000> HEAD`. Then print that commit.
P2-2: "a traceback can never echo the database URL" is too strong. On failure, line 36 prints `tail -n 1 "$ERR"`, and a driver's final error line can carry connection details. FIX: mask before printing, e.g. `tail -n 1 "$ERR" | sed -E 's#(postgres(ql)?|https?)://[^ ]*#<redacted-url>#g'`, and refuse to print if the line still contains the literal value of ZEOCONNECT_ADMIN_DATABASE_URL.
P3: the readback awk relies on the list's column order ($1 org, $2 role, $3 status, $5 subject). Pin that format in the admin CLI's tests, or have the admin CLI do the readback itself (`memberships list --json`).
POLICY (REQUIREMENT-cli-vocabulary-v1, from 2026-10-15 19:15Z): this is a new operator script. Because the audited product command already exists, the cleanest compliant route is to give the operator the product verbs directly: `zeoconnect_admin.py memberships list`, then `memberships grant --issuer … --subject … --organization … --name … --account … --role owner --actor … --reason …`, then `memberships list`. Use the wrapper only if the operator explicitly asks for it as a temporary stopgap, with the two P2s fixed.
