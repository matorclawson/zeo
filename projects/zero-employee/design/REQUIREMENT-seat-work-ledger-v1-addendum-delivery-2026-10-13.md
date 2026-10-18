Subject: The operator: every SOW ends in a DELIVERY bound to a commit; unfinished, uncommitted work is chased
Priority: p1
sow: ZEO-LEDGER requirement seat-work-ledger-v1

The operator, about 03:10 UTC: "there must be a delivery, and this delivery must have a specific commit, etc ... We often have that a seat does work but never gets commited or is just forgotten". His example: rasa.community's guide /library/guides/move-a-deep-agents-database-chat-to-mantle/ still shows the old material, because the reader-first rewrite exists only in a seat's unmerged local work.
Binding, in addition to the Kostenträger addendum:
1. Every SOW names its delivery up front (the Soll): what ships, where, and how anyone can check it. Examples: a merged PR, a released version, a deployed URL, a published issue, a class loaded in the studio.
2. A SOW reaches DONE only with the Ist of that delivery: the merge commit on main, plus the release tag or deploy id and the live URL where one applies. The runtime refuses DONE without it, and it checks that the commit is on the default branch and, for a deploy, that the live page serves that commit or its content.
3. Orphan work is found mechanically, every hour. A finding is any of:
   - a worktree or branch with unpushed commits;
   - a pushed branch with no PR;
   - a PR open for more than 48h with no review request;
   - an approved PR not merged after 24h;
   - a merged PR not yet deployed or released where the SOW says it should be.
   Each finding names its SOW and seat and lands on the Architect'"'"'s chase list.
4. Ex-post, per SOW: Soll delivery against Ist delivery, the lead time to a LIVE delivery (not just to a merge), and the work that never shipped.
zeo-rt: the DONE check and the orphan scan, in the same design note. zeoarchitect: the chase list. Every seat, now and before the build exists: before you say "done", give the merged commit and the live URL.
