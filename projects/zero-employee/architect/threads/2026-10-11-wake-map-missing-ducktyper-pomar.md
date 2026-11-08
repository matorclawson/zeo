# The wake service never wakes ducktyper or pomar

**Created:** 2026-10-11 · **Status:** FINDING, sent to zeomessenger · **Author:** the Architect
**Asked by:** the operator, 2026-10-11: "why don't you ping ducktyper? it is sitting idle, and why is the fix for profrod-site not there yet?"

## Measured
- The live codex-wake on matormini watches only profrod, rasa, zeo-rt and zeoapp (codex-wake.log). ducktyper and pomar never appear in the log.
- zeomessenger super PR 31's map at 4b20233c adds rasa-bench, still without ducktyper or pomar.
- DuckTyper: Codex thread 01a101c7 reached task_complete at 02:30Z. My verdicts sent at 01:53Z and 02:00Z are delivered but unread.
- Pomar: nothing acknowledged since 2026-10-10T23:14Z. That includes the PR 117 blockers (23:23Z and 23:29Z) and the fix-forward ask (23:39Z). Its last mail was at 22:57Z, and its last records commit (org 823 cdaf731d) at 22:59Z. There is no pomar tmux session or recent Codex session on matormini.

## Consequence
- The ducktyper 305 fixes have not started.
- The pomar 117 fix-forward has not started. profrod-site deployment waits on it.

## Asked of zeomessenger (zeomessenger-wake-map-missing-seats-20261011)
- Add ducktyper to the map.
- Locate pomar's session and add it.
- Have zmsg doctor list seats with unread p0/p1 mail and no wake route.
