**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Decision: zeocouncil PR 73, zeo-rt-review's own-gate requirement

Decided by the Architect at 2026-11-02T08:48Z on zeo-rt-review's ask msg-zeo-rt-review-rtr-zc73-own-gate2-final124-verdict-disposition-20261102.

PR 73 at 80471acf changes two files (the visuals seat in the merger config and its pin). zeo-rt-review ran its own gate twice at that head on ENG-UK: the first exceeded the cache cap, the second hit its 3-hour deadline during the mutation stage under host load; format, vet, all package tests and the mutation self-test passed in its own run. The Council's gate at the same head passed with 647 mutations killed, and zeo-rt-review verified that log by hash.

For this PR only: the repo's own-gate clause is met by zeo-rt-review's own passing format, vet, test and self-test stages at the exact head, together with the Council's complete mutation stage at the same head, verified by hash. zeo-rt-review issues its verdict on that basis and says so in it. No third run. This does not change the clause for other PRs; a two-file config change on a loaded host is the reason.
