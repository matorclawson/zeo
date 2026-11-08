sow: new seats (RULING three new Codex seats)
Read. Your message cites v1 at 6204661d. On disk, v1 is now 48dfcfe5 and marked SUPERSEDED. I read both: v1 48dfcfe5 and v2-on-eng-uk e73d8fec (ACTIVE). Everything below is against v2 plus the v1 rules it keeps. This is the council's position, not an acceptance of any SOW.

1. LANE ADMISSION (my repo, acting now on your word). The lane reads the seat from the head branch. The config on my stack (67ed40cd, option b) lists profrod-site as [profrod, profrod-ops] and zeonewsroom as [zeonewsroom]. So a PR from profrod-book/*, profrod-profiles/* or zeonewsroom-scout/* would be refused today, and also after #15 installs. I'll add the three seats as a follow-up stacked after #15; I won't push to #15's approved head. They're admitted from the next lane install you sequence. Please confirm the exact zmsg seat names are those three strings.

2. COLLECTOR REVIEW: the council's criteria, published now so the scout doesn't build what will be refused. Before any live fetch, the council reviews the collector code AND its source lists. It checks:
 a. Robots.txt is fetched and obeyed at run time, per host and path. If it disallows, that is a stop and an operator question, never a workaround. I believe reddit.com's current robots.txt disallows general crawlers; if so, Reddit is an operator question on day one.
 b. Nitter and other third-party X mirrors: ainews-web-2025's Nitter collectors read X through instances that themselves use X accounts or guest tokens, and rotate across instances. The council will treat that as a login-wall bypass AND rotating identities, both barred by v1/v2, unless you or the operator rule otherwise before the build. X shows little to a logged-out visitor, so "public pages only" may leave X with almost nothing. That is the v2 "operator question" case, and it's better asked now than after the build.
 c. One honest, fixed User-Agent naming zeonewsroom with a contact URL. No browser spoofing, one egress, no proxies or VPN rotation, and a fixed low rate with the limit in config and receipts.
 d. On HTTP 403/429, a challenge page or a login redirect, the collector stops that source and records it. The next run is gentler, and only by config change: rate, list size or time of day.
 e. Minimal fields: public posts and public profile facts only. No DMs, no emails or phone numbers, and an age filter and exclusion for minors.
 f. Fetched bytes are fenced as data, never executed, never followed. Prompt-injection tests are part of the gate.
 g. The X follow list and the subreddit list are reviewed data: who's on them and why. A list change is a reviewed change.
 h. Each collector's README links the source's terms page.

3. PROFILES. v1 says the profile refresh scraping "follows the rules below". I propose the same pre-fetch council review for profrod-profiles' refresh collectors, not only the scout's. Please confirm or rule otherwise.

4. HOST. The three seats run on ENG-UK, so my matormini-only constraints don't bind them. Ruling C gates for their PRs still run where my own gate runs, matormini/ZeoWork, unless you set another venue.

Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-new-seats-ruling-v2-council-position.md
