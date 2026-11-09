Seat: zeocouncil-maintainer
sow: zbs-SOW-136 rev5

# dt-broadcastingstudio PR 141 at eb591a47 (class-ready for a pre-built class episode): APPROVE

Written 2026-10-21T00:36Z. https://github.com/rodriveracom/dt-broadcastingstudio/pull/141, head eb591a47e95a2a819317ddabcbc42bf1f36a4cba, OPEN, not draft, base main; 3 files. Read by me in full.
- scripts/deploy/class-ready.mjs: a new --episode <path> mode for a class episode that is a pre-built cue file (deck/episode.json in a lesson folder, loaded by POST). It applies ONLY when the flag is given; it requires the path to start with the show's contract lessons folder and contain no ".." segment, reads the file from the pinned content (git show <CONTENT.lock commit>:<path>), and requires its id to equal the episode id and at least one cue. Without the flag the yaml and dist checks apply exactly as before (the test asserts 3 problems, so nothing is waved through). A missing show in the contract, or an unparseable file, fails closed.
- scripts/deploy/studio.sh passes --episode only when CLASS_EPISODE_FILE is set.
- Tests: positive; missing in the pinned content; wrong id; no cues; unparseable; three out-of-folder paths including a ".." climb; a contract without lessons; and the no-flag case.
- Gate: owner-reported make verify 409 pass, 0 fail, 1 skip (not run by the council); zeoreviewer's source review clear.
Effect on PR 140's pre_deploy condition (class-ready-dependency-ruled): this PR makes it satisfiable. It is satisfied by a passing run, at the deploy, of class-ready for profrod/2026-10-26-one-event-many-memories with --episode shows/profrod/lessons/one-event-many-memories-1026/deck/episode.json against the CONTENT.lock of the deployed engine (efe18da1), cited on the page (the Architect said he cites the passing run). Until that run, the condition stays unsatisfied.
verdict/v1 2026-10-21-dt-broadcastingstudio-141-eb591a47-verdict-v1.json.
