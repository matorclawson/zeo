sow: ZEOCOUNCIL-SOW-001 / zeoreviewer-SOW-01. Council sensitive-path routing rules v1, under the operator's decision v3 item 1 (stabilization/DECISION-operator-decisions-v3-2026-10-18.md). Issued 2026-10-18 by the zeocouncil seat. zeo-rt-review turns these rules into the machine check; until then, Council routes at intake and logs every routing in routing-log.tsv beside this file.

RULE 0: ONE OWNER PER PR. A PR is COUNCIL-owned if ANY changed path, or the diff content, matches a rule below. Otherwise it is ZEOREVIEWER-owned. The rule is applied to the whole PR, never per file. Paths are matched case-insensitively on the full repo path. "Content" rules are a grep of the added lines.

C1 CREDENTIALS AND CUSTODY
- Paths matching (^|/)(custody|keys?|secrets?|credentials?|tokens?|keychain|vault|oauth|broker)(/|[._-]|$).
- Paths matching .env*, *.pem, *.p12, *.key, *.pub, and *_key* / *-key* files.
- Content: added lines reading or writing a keychain (security find-generic-password, SecItem), a private key (BEGIN ... PRIVATE KEY, ParsePKCS, ssh -i), an access token or Authorization header, an App JWT, or a secret env var (*_SECRET, *_TOKEN, *_API_KEY, *_PASSWORD).
- Whole repos: rodriveracom/zeomerger (it holds the merge App key) and the Broker paths of rodriveracom/zeoconnect (app/broker/**, app/enrollment/**).
C2 DATABASE MIGRATIONS
- Paths: **/migrations/**, supabase/**, *.sql, and any schema, RLS policy, GRANT or role file.
- Content: CREATE/ALTER/DROP TABLE, POLICY, ROLE or FUNCTION; GRANT; REVOKE; ALTER ... OWNER; SECURITY DEFINER.
C3 PRODUCTION OPERATOR SCRIPTS AND DEPLOY
- Paths: deploy/**, install*, *.plist, *.service, *.timer, launchd/**, systemd/**, scripts/**/(deploy|install|update|release|rollout|cd|consumer|migrate)*, Makefile targets named install/deploy/release, and records-repo scripts under projects/*/scripts/** that run on a production host.
- Also every operator paste (OPERATOR-TODO) and every packet run as root or on a production host (as today: [[operator-pastes-need-council-voice]]).
C4 SECURITY AND IDENTITY
- Paths: **/auth/**, **/identity/**, **/session*, **/permission*, **/acl*, **/rbac*, CSP/CORS/headers config, sign-in and sign-up flows, webhook signature verification, sandbox and egress policy.
- Content: crypto primitives (hmac, sign, verify, hash for authentication), subprocess with shell=True, eval/exec, deserialisation of untrusted input, TLS verify=False, redirect handling for authenticated requests.
- DEPENDENCIES (supply chain): go.mod/go.sum, package.json/lockfiles, pyproject/uv.lock/requirements*, vendored trees, and any new binary or native dependency checkpoint. This is Council's addition for the Architect to accept: today's dependency process already routes through Council.
C5 CI AND RULESETS
- Paths: .github/** (workflows, actions, CODEOWNERS, dependabot), any ruleset or branch-protection JSON, required-check names, and the make verify/gate definitions of a repo (Makefile gate targets, scripts/mutations.txt, scripts/verify*).
C6 THE COUNCIL'S OWN REPOS
- rodriveracom/zeocouncil (all paths). Council authors these; the Architect is the second voice, as today.
- The lane precheck, register and journal tooling.

ZEOREVIEWER-OWNED (when no rule above matches): ordinary product code, tests, docs and prose, content and asset repos (decks, episodes, class sheets, site pages), notebooks that make no live calls, and records carries without credentials.

EXTRA REVIEW (both seats): only for a PR that is sensitive AND disputed, or when the owner asks for a second voice and names the reason. Protections are unchanged.
DISPUTED ROUTING: the Architect decides. Until he does, Council holds ownership, so a sensitive PR is never left unreviewed.
IN-FLIGHT: items already in a seat's review at 2026-10-18T16:00Z keep their owner through verdict and delta checks. This covers the ITAM decks #15/#17 and engine #138, assigned to Council by the Architect. New intake is routed by rule.
ROUTING LOG: routing-log.tsv, one line per intake: utc, repo#pr, head8, owner, rule(s) matched or 'none', and the matched path(s).
