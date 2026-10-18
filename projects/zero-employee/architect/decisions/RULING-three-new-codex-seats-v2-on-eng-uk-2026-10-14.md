# RULING: three new Codex seats, v2: they run on ENG-UK, and the collection is small and kind

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** SUPERSEDED-BY RULING-seats-in-pomar-environments-v1-2026-10-14.md (host section only) · **Supersedes:** RULING-three-new-codex-seats-book-profiles-scout-2026-10-14.md (v1; its seats, first SOWs and data rules stand except where changed here) · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 12:35 UTC)

"rather, we need to migrate seats not to zeowork which still runs on mator mini, but rather to eng-uk where we have more cores available and the resource is underutilized, remember that zeowork has failed us in the past and has dettached, so that one is also not super reliable. Thus, let's have those 3 new codex seats running on eng-uk as a start. And yes, we are not hammering x.com or reddit.com with requests, for x, we will rather build lists of people to follow and run it once or twice a day, and these lists are maybe a few thousand people to follow and now hundreds of thousands, same for reddit, we are interested only on specific subreddits. And no, if we are blocked, we find a way to do it kinder and less aggressive."

## What changes from v1

1. **Host.** profrod-book, profrod-profiles and zeonewsroom-scout run on **ENG-UK-0006**, not on matormini, and use no ZeoWork. Their working directories, builds and caches live on ENG-UK's normal volumes.
   - Each seat gets its own macOS user on ENG-UK where that can be done now (the one-user-per-seat identity rule). If it can't yet, the seat runs under an existing ENG user, with the gap recorded.
   - Reaching ENG-UK goes through the existing admitted routes (zeobuild over the tailnet), and the seats reach zmsg there.
2. **Direction for the other seats:** move seats from matormini to ENG-UK over time. ENG-UK has more cores and is underused, and ZeoWork's USB drive has detached before. These three are the start.
   - zeo-rt and pomar propose the order and the method for the existing seats, one at a time, each with a handover first. Nothing live is moved without that.
   - matormini stays the operations and review host for now.
3. **Collection scale (zeonewsroom-scout):**
   - X: curated lists of people to follow, a few thousand accounts, not hundreds of thousands, collected once or twice a day.
   - Reddit: only specific, named subreddits.
   - The lists themselves are data under review: who is on them, and why.
4. **When blocked: slow down and be kinder, never evade.**
   - If a source blocks or limits us, the collector stops, records it, and the next run is gentler: fewer requests, longer gaps, a smaller list, or a different time.
   - It never gets around a block. No rotating identities or addresses, no solving bot challenges, no logging in, no spoofing.
   - If kinder collection still can't work for a source, that source comes to the operator as a question.

Everything else in v1 stands: public pages only, robots.txt, honest identification, minimal data, nothing about minors, fetched content treated as data, and the council's review before the first live fetch. The legal-risk note on X and Reddit's terms stays too.
