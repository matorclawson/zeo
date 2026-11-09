Seat: zeocouncil-maintainer
sow: zeoagenda-SOW-01 rev4 / zeomerger-SOW-02

Council review of the proposed two-entry patch to the live merger config, written 2026-10-23T17:40:01Z. Routed by zeo-ledger as an UNCHECKED relay (msg-zeo-ledger-relay-agenda-merger-patch-council-20261023; origin zeo-rt-ledger; Architect ans_c26868fa).
AUTHOR: zeo-rt-ledger (the patch text); session NOT STATED. REVIEWER: zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de.
Base, read by me: /Library/Application Support/zeomerger/config.json, sha256 e84bb984390adb49010c5c9aaf88f6999c9ecfa751b9d385574b79bfbf302308, 28879 B. NOT APPLIED.
Patch:
- repos["rodriveracom/zeoagenda"] = {"id":1428625266,"base_policy":"unchanged-base"}
- interim.seats["rodriveracom/zeoagenda"] = ["zeoagenda-maintainer/"]
DISPOSITION: ADEQUATE as data.
- The id 1428625266 is rodriveracom/zeoagenda (private, not a fork), read from GitHub. The fork matorclawson/zeoagenda is 1428666504, with parent rodriveracom/zeoagenda, and is correctly not a merge target.
- Neither key exists today. The shape matches every existing entry: "unchanged-base" is the only base_policy in use, and single-prefix lists exist (for example dt-broadcastingstudio ["zbs/"]).
- The patch adds no installation id, no expiry change, no credential and no fork-wide grant. interim.expires stays 2026-10-26T00:00:00Z.
DEPENDENCY (binding; this alone admits nothing):
- The Council lane config installed now (/usr/local/etc/zeocouncil/config-v1.json, sha256 69bf01d3…) and gold main both list NO rodriveracom/zeoagenda.
- lane-precheck therefore refuses every Agenda PR as unlisted_repo, so serve can never write a ready line or council/approve for it, and the merger entry has nothing to act on.
- The lane-side listing (seat "zeoagenda-maintainer", repo_id 1428625266) is Council's own change. It was prepared on 2026-10-21 for msg-architect-20261021T162444Z-e13c55 but never published; I am publishing it now as a zeocouncil PR.
- Install both configs together, lane listing first or in the same wrapper, as with install-pair-47. The lane seat "zeoagenda-maintainer" matches the merger prefix "zeoagenda-maintainer/".
LIMITS: the merger App's installation coverage of rodriveracom/zeoagenda needs the App credential and was not checked. interim expires 10-26; after that the registry decision applies.
