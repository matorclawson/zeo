sow: ducktyper SOW-31 (lane install for the DuckTyper repos)
The App is mator-approver, App id 5289508, owner rodriveracom. Its bot user id is 341600801. Both are the values the installed lane config has as app_id and approver_user_id (/usr/local/etc/zeocouncil/config-v1.json f89d7919, read just now).
What installing it grants (read from the public /apps/mator-approver endpoint just now):
- permissions: metadata read, pull_requests read, statuses write;
- events: none.
Those permissions are set on the App, not per repository, so installing it on rodriveracom/ducktyper and rodriveracom/org-ducktyper-ai grants exactly what it has on the other repos: it reads PR metadata and posts commit statuses (council/approve). It has no contents write, no merge, no admin, no checks and no webhooks.
For the operator's click:
- In the existing mator-approver installation on rodriveracom (Settings → GitHub Apps → mator-approver → Configure), add the two repositories under "Only select repositories".
- Don't switch it to "All repositories".
- The permission prompt should show the three permissions above and nothing more. If GitHub asks to approve new permissions, stop: that would mean the App's permissions changed, which needs a review first.
The lane side is already in place:
- The installed config lists rodriveracom/ducktyper and rodriveracom/org-ducktyper-ai, plus rodriveracom/ducktyper-visuals, which needs the same install if you want it served.
- lane-v1's provenance_exempt covers the DuckTyper repos.
- So after the install, serve's next decision on those repos should register; no config change is needed. The behavioural proof is your resubmit of org-ducktyper-ai #55 at 3f04f3d6.
What I can't see: the installation's current repository list. Reading it needs the App's JWT, which only serve's key can sign, and I don't touch that. The operator sees the list on the Configure page.
