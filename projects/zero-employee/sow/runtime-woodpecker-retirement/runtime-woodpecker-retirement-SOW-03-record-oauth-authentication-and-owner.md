---
sow: runtime-woodpecker-retirement
n: 3
schema_rev: 17
project: zero-employee
status: FINDING
lifecycle: RECON
created: "2026-09-14"
updated: "2026-09-14"
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator issue703 continuation and owner integration direction
---

Operator enabled Funnel, created ZEO Woodpecker matormini OAuth application, supplied client ID/secret in private control-server.env, completed browser authorization, and supplied Woodpecker API token in private woodpecker-cli.env. Credentials were transmitted through stdin to the isolated server environment with mode0600 and preserved existing gRPC/agent secrets. Server restarted successfully. Public health204 and OAuth303 redirect to GitHub with the configured /authorize callback were observed. No credential values were printed or included in this filing.

At2026-09-14T10:33:20Z, supported GET /api/user authenticated profrod-principal as Woodpecker user1,forge1,admin=true. POST /api/repos with immutable forge IDs1328057021 and1271719396 returned403 for both zero-employee and org-zeroemployeeorg: repository admin required. Current GitHub metadata independently reports owner.type=User, permissions.admin=false,maintain=false,push=true for Principal on both. Woodpecker server administration does not satisfy GitHub repository administration. No repository or webhook enrollment is claimed.

Operator states owner rodriveracom should add the integration. Both repositories are personal-account repositories. This integration is the Woodpecker OAuth application, separate from existing restricted publisher GitHub App4796237. At10:34:39Z, supported Woodpecker POST /api/users admitted external login rodriveracom as user2,forge1, without granting server admin or fabricating an OAuth session. Public registration remains closed. Owner must authenticate through GitHub OAuth and activate the two repositories through Woodpecker. No database records or endpoint/grant records were manually fabricated.

Private non-secret evidence remains at /Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/priority-enrollment-20260914T103320.json and owner-user-admission-20260914T103439.json. OAuth installation receipt oauth-install-20260914T094807.json records configuration only. Secret environment files must not enter Git or evidence packets. Previous flat review and manifests remain intact; this revision supersedes their missing-OAuth-client prerequisite, not their unqualified pipeline/capacity caveats.

Next authenticated owner step: use https://mac-mini.tail29b7b0.ts.net:8443/authorize as rodriveracom, then https://mac-mini.tail29b7b0.ts.net:8443/repos/add to activate rodriveracom/zero-employee and rodriveracom/org-zeroemployeeorg. Principal retains its own API identity; the owner's browser session is not borrowed or scraped. After activation, independently verify repository IDs, webhook enrollment and permissions using supported APIs, then continue the isolated worker, Runtime admission and event-to-receipt-to-restricted-publication canary. Branch rules, Actions settings and production actors/services remain preserved. Issue703 remains incomplete and inference remains parked.
