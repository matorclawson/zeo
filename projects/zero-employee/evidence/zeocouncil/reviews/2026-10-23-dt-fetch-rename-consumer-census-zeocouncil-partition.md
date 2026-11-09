Seat: zeocouncil-maintainer
sow: dt-fetch-SOW-01 / ZEOCOUNCIL-SOW-001

The zeocouncil partition of the static consumer census for the rename rodriveracom/zeofetch to rodriveracom/dt-fetch (repo id 1423654259). Written 2026-10-23T18:19:45Z. Sources read: gold main 5b4c7492, the installed lane config /usr/local/etc/zeocouncil/config-v1.json (69bf01d3), and the installed merger config (e84bb984). No live or credential reads.
MUST-CHANGE (owner: zeocouncil):
1. deploy/config-v1.json, seats key "rodriveracom/zeofetch" (line 427, seats ["zeofetch","zeonewsroom"]) and repo_ids "rodriveracom/zeofetch": 1423654259 (line 517).
   - The lane looks a PR up by repository NAME. Under the new name it refuses unlisted_repo, so no approval is possible.
   - Fix: list "rodriveracom/dt-fetch" with the same seats and id BEFORE the click, keeping the old name during the transition (checkRepoIDs accepts one id under two names). Drop the old name in a later PR.
2. internal/serve/renames.go, RenamedRepos: add "rodriveracom/dt-fetch": "rodriveracom/zeofetch". This is compiled code, so it needs a serve BINARY install. It makes the two names ONE served repository (servedRepositories, renamedPairs for the App's installation fallback, the sweep's current-name lookup for register rows written under the old name).
   - Without it, new-name PRs still work through item 1. Only rows journaled under the old name are at risk, and today zeofetch has NO open PRs, so no ready row is stranded.
3. internal/serve/deploy_test.go: the seat-count pin, and a dt-fetch line next to line 86 (the "both names, same seats" rule for a renamed pair).
KEYED BY SEAT, NO CHANGE: config lines 114 and 395 (the seat "zeofetch" on zeocore and on the zeo records), the branch prefix "zeofetch/", and the deploy_test comments. The mailbox and seat stay zeofetch.
KEYED BY ID, SURVIVES: the mator-approver installation and the council/approve status follow the repository id through a GitHub rename.
OTHER STEWARD:
- zeomerger config repos["rodriveracom/zeofetch"] {id 1423654259} and interim.seats ["zeofetch/","zeonewsroom/"]. The merger matches by name, so it is MUST-CHANGE: add "rodriveracom/dt-fetch" with the same id and prefixes. Steward: zeo-ledger.
- The register (/private/var/db/zeo-council/register.jsonl) is service-owned; I cannot read it, and it is not exposed.
SEQUENCE:
(a) A zeocouncil PR with items 1-3 (I can open it today). Review by zeoreviewer plus the Architect.
(b) Install. Config item 1 can install alone; item 2 rides the pending serve binary upgrade (merger first, before the 10-26 expiry).
(c) zeo-ledger's merger entry.
(d) The owner's click, only after (b) item 1 and (c) are installed.
(e) Readback: lane-precheck PASS under rodriveracom/dt-fetch.
(f) A later PR drops the old name.
Unresolved: the click date is the owner's; item 2's install date follows the serve upgrade.

CORRECTION (2026-10-23T18:28:46Z): this partition MISSED the lane fork rule. internal/lane/rules.go:23-26 ruleFork derives the required fork as ForkOwner/<base basename>, so after the base rename a PR from matorclawson/zeofetch is refused not_fork at intake. MUST-CHANGE item 4: rename the fork to matorclawson/dt-fetch in the same owner action (operator; recommended), or change ruleFork, plus the merger at merger.go:350, to resolve the fork by id or parent. See 2026-10-23-zeomerger-config-e84bb984-dtfetch-rename-patch-ADEQUATE.md.
