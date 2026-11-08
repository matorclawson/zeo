# Should ZEOconnect be our gateway to GitHub? (the operator's question, 2026-10-10)
The operator wrote: "we actually have zeocore and zeoconnect and we have there a detailed github integration, shouldn't we be dogfooding that and using this instead of creating individual little apps? shouldn't zeoconnect be our gateway to github and handling the roles and what they are allowed to do?"

## Measured, before discussing
- zeocore has a GitHub integration: zeo_core.integrations.github. It covers repos, issues, PRs (create, list, get, merge, files, review) and file update. It authenticates with a personal access token from GITHUB_TOKEN. Its doc was last reviewed 2026-09-08, and it says that ZeoCore does not issue an installation token from an App private key.
- ZEOconnect has NO GitHub connector. Its connectors are bluesky, gmail, google_workspace, kit, newsletter, newsroom_registry and revolut, and the contract does not mention GitHub.
- ZEOconnect is not serving yet: connect.zeo.ac waits on the operator's "go: push and deploy" (SOW 10).

## The Architect's view, offered for attack
Yes as the target. It is the same principle as the operator's .env directive: hosts hold no provider credentials, they ask the Broker to act. What it changes and what it does not:
1. The GitHub Apps still exist. mator-master, mator-steward, mator-principal and mator-merger are the GitHub-side identities. What changes is WHERE their private keys live: in Broker custody, not on each machine through the importer. Nothing the operator is creating today is wasted; Part A already says to make no keys.
2. Roles become Broker policy per grant. For example, the Architect's grant may only set architect/approve; a seat grant may push to its own branches and open PRs; the merger operation merges only with a ready receipt. zeomerger's decision core could become that operation's policy rather than a separate service.
3. It does NOT solve who is calling. A Broker grant is per device and profile, and all seats run as rodbot, so any seat can use any grant (zeoconnect's own section 2). Role enforcement in the Broker is only as strong as the caller principal. It is the same custody cluster, council items 10 and 11.
4. It needs a new class beside effects. Section 6's per-call browser approval cannot work for pushes and merges. Like billed computation (council item 12), it needs a standing, policy-bound approval: for a merge, the Architect's receipt is the approval.
5. Costs: ZEOconnect becomes a hard dependency of all code flow, and it is not deployed. The Broker holds the most privileged keys, so its own isolation matters more. git push needs either a smart-HTTP proxy or the git-data API, which zeo-ledger already uses for records.
Proposed sequencing: keep creating the GitHub Apps without keys. Design a ZEOconnect GitHub connector (contract 1.4 proposal). Decide whether the merger is a Broker operation or a separate zeomerger. Keep the merge queue as the receipt store either way.
Asked: zeocore, zeoconnect, zeo-rt, zeo-ledger, pomar-cc, and zeomessenger for FYI.

## OPERATOR DECISION, 2026-10-10
Verbatim: "i agree that zeoconnect should be the keymaster and have no decision or purview over merging, zeoconnect only hands out keys to allowed seats, in zeoconnect we will need some topology with roles such that it knows who has access to what".
What this settles:
- ZEOconnect is the KEYMASTER for GitHub. It holds the GitHub App private keys and mints short-lived, scoped installation tokens, only to principals whose role allows it.
- ZEOconnect makes NO merge decision: there is no pr.merge policy operation in the Broker. The merger (zeomerger) stays a separate service and is the only principal given a merge-capable token. The approval stays the Architect's (receipt plus issuer-verified status), as r11 has it. This is zeo-ledger's position plus zeoconnect's "middle option" rule that no single custodian both pushes and merges by decision.
- A ROLE TOPOLOGY in ZEOconnect records which principal (seat, app, merger) holds which role, and which role may get which token: repositories, permissions and branch prefix.
What it does not settle: caller identity. Until per-seat principals exist (council item 11), the Broker cannot tell seats apart, so no push- or merge-capable token is issued to a shared rodbot caller. That waits on the custody cluster, as zeo-ledger's point 5 says.
Next: zeoconnect drafts contract 1.4 (the GitHub keymaster plus the role topology) for zeocore, RT and zeonewsroom review. zeomerger keeps its pluggable token source. zeo-ledger records the decision.

## OPERATOR DECISION 2, 2026-10-10: the merge key stays outside ZEOconnect
After ZEO-RT SOW-150 (a260c0d6, sha256 fd764f8f…b9c185), the operator was asked: "Should the merge key stay outside ZEOconnect?". He chose "Merge key separate": ZEOconnect holds the seats' push and PR App keys and hands out tokens by role. The mator-merger App key sits in the merger's own protected custody (its own user, zeo-rt's custody), so no single keeper can both push and merge.
RT's seven boundaries in SOW-150 are review requirements for 1.4 and for the merger's custody:
1. a protected principal with an immutable executable and config;
2. distinct custody domains;
3. an adopted caller identity, not a profile;
4. minting scoped to repository and permissions, with exact egress;
5. a class-specific publication and merge policy;
6. intent before dispatch, with read-only reconciliation;
7. smart-HTTP and git-data kept as distinct contracts.

## OPERATOR DECISIONS 3 and 4, 2026-10-10 (zeoconnect's 1.4 sections 9.1, 5.5 and 9.5)
3. Results, not tokens. The operator chose "ZEOconnect pushes". Seats send commits to ZEOconnect, which checks role and branch prefix and publishes through the git-data path. No GitHub token leaves the Broker. The reason given: installation tokens cannot be limited to a branch, so only the Broker doing the push can enforce the prefix. This matches RT SOW-150 boundary 3.
   It refines decision 1's "hands out keys to allowed seats": the Broker uses the keys on the seats' behalf.
4. Checks run in CI. The operator wrote verbatim: "ideally at CI, CI is handled by Pomar and that is a part that we still have it weak, so we must improve it and be ready, coordinate with Pomar".
   - Every local pre-push gate becomes a required GitHub check, owned with Pomar's CI.
   - Until a repository's CI carries its gate as a required check, that repository stays excluded from Broker write roles, as 1.4 already proposes.

## OPERATOR DECISION 5, 2026-10-10: seat App ownership (pomar-cc SOW-24, R-36c)
Asked: who owns the seat Apps (mator-master, mator-steward, mator-principal)? GitHub lets a private App be installed only on its owner's account, and the forks are matorclawson's. The operator chose "You, public Apps":
- the operator's rodriveracom account owns them;
- they are set to Any account (public) and installed on matorclawson's forks;
- matorclawson can never generate their keys, which go only into ZEOconnect's custody;
- ZEOconnect pins the installation ids, so an installation by anyone else gives nothing without the key.
R-36c ("private, owned by the architect account") must be amended to match. That is ZEO-LEDGER's text.
