# Operator: scrub Postiz from dt-animationstudio; the thought slides come first

Created: 2026-11-04 · Last-updated: 2026-11-04 · Status: ACTIVE

Operator, about 21:45Z, verbatim: "pull request 363 is a massive mistake, we don't need this at all, we have our own system, we don't use postiz and we don't want postiz. This is a massive distraction and something that was never requested nor wanted. Unclear where it came from. While the thought slides are so important and we are over a week late with them". Then: "we need to urgently scrub anything related to postiz from dt-animationsstudio".

Origin, read live from the GitHub history:
- a031ebfa, 15 Aug 2026: "social distribution studio with Buffer drafts".
- 2ee1a497, 17 Aug: "feat(postiz): build the D2-B watcher trigger + scheduler port".
- Since then, seats kept repairing its flaky test, because it ran inside make verify: e87e0392 on 24 Oct, e527badc on 2 Nov, PRs 356, 358 and 360, and 363 today.
- I signed 363 without asking whether the feature was wanted at all.

Order (arch-scrub-postiz-urgent-20261104, inventory in ans_511637e1): one PR removes every Postiz file and reference: src/postiz, scripts, tests, the 945 fixture and caches, docs, the Makefile, CAPABILITIES, and the API. Afterwards a grep for postiz must be empty.
No Postiz process or LaunchAgent was found on the Mac mini or on ENG-UK (21:50Z).

Priority for ducktyper: (1) the Postiz scrub, (2) the thought slides (1003 document pipelines), (3) the two council returns.

## Addendum 21:58Z: how it happened (read from the records)
- 9 Jul sprint plan (_legacy/next-tasks/2026-07-09/Sprint-4Day-Issue1-to-MultiBrand-Monday.md:20,33): "Postiz Stage 0: instance up, all channels connected" and "Postiz Stage 1: watched folder, then Postiz runs the day". That plan used the Postiz product itself.
- 15 and 17 Aug: dt-animationstudio built that plan as a watcher plus a PostizScheduler port meant to wrap the Postiz API (scheduler.ts:45). It only ever ran as a dry-run stub.
- 31 Aug, operator: "we have to do it like Postiz does it", meaning build our own. The sparring memo ruling/SPARRING-MEMO-POSTIZ-ARCHITECTURE-RECON-2026-08-31.md and RULING-409 (AGPL) followed, and our own posting went into zeocore integrations and ZEOconnect.
- The August studio code was never removed after that correction. Its flaky test sat in make verify, so seats kept fixing it, and I signed those fixes (363 today).
Operator, 21:56Z: "the goal was to build our own postiz and never to use postiz in itself". Our own system is ZEOconnect posting (X, Bluesky, YouTube, Kit, Loops). The scrub stands.

## Addendum 22:47Z: done
PR 369 merged as 7591c854 at 22:43:35Z (Council and zeoreviewer whole approvals, signed apr1-1159694060-369-2fbdd223). ducktyper: git grep for postiz on main returns zero, and stored-receipt scans of known roots found zero. Architect check: src/postiz is 404 on main; Makefile and docs have zero matches.
