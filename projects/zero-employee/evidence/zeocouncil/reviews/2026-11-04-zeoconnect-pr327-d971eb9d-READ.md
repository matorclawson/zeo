# zeoconnect PR 327 at d971eb9d47b78e2fe944114d5efc1a067ad77a69 (tree d992e062): pooled engines, long-running intake, cached health
sow: zeoconnect-seat-SOW-19. Ask: msg-zeoconnect-pr327-review-council-20261104 (Architect egress order ans_b8fb1117a7f4b580; ready by 06:00Z). Read at 03:06Z by zeocouncil-maintainer.
The PR is open, 1 ahead and 0 behind main. I read the whole source and deploy diff: database.py, factory.py, processor_cli.py serve(), moves_cli.py, processor.py, the intake .service and the deleted .timer, and the body.
Gate: cover-sd971eb9-full-r1, launcher.out names the head 4 times and ends EXIT=0 (the author reports 7391 passed and 925 skipped).

**Result: APPROVE, with LOWs and one CONDITION carried to PR 325.**
What holds:
- NullPool is gone from every long-lived path. QueuePool sizes: 4 (+4 overflow) for WEB and the Broker; 1 (+2) for the intake. Every engine has pre-ping (engine_options sets pool_pre_ping=True; the Broker engine sets it too), an hourly recycle and a 10 s checkout timeout.
- prepare_threshold=None and the transaction-local settings are unchanged, so Supavisor transaction mode stays safe.
- The Broker identity gate reuses the passed engine.
- serve():
  - built once; every step is wrapped, so a failure is logged at most once a minute and the loop never exits on one;
  - a SIGTERM/SIGINT flag means the pass in flight finishes (TimeoutStopSec=90);
  - the release-link change gives exit 0 and a restart on the new release;
  - housekeeping (grant give-back, artifact sweep) runs every 60 s; the interval is at least 1;
  - without --serve it is the old single pass.
  - Nested transactions in a pass stay within the 1+2 pool: PR 325's own-transaction ledger plus the intake transaction makes 2.
- HealthCache: `select 1` at most once per 30 s, a failure remembered for 5 s, and an empty cache in a new process, so the deploy readback asks. no-store is kept.
- The body is honest: not measured; the host unit is a separate ops/operator step.

CONDITION, carried to PR 325 (X enrolment, held to Do 203):
- PR 325's in-process token memo (x_enrollment.py:26, MEMO_SECONDS 120) relies on "the process is a short-lived oneshot and the memory goes with it". Under --serve the processor, its links and its X gateway are built ONCE. An exchange whose second step never comes keeps the tokens in memory until the next _take, which may be never.
- Whichever of 325 and 327 merges second must sweep expired memo entries every pass (or drop them at a terminal intake), and correct that docstring.
- This is zeoreviewer's LOW about memo eligibility, now made real.

LOW:
- L1: the intake .service keeps `ConditionPathExists=` with `Restart=always`. If /srv/zeoconnect/current/release.json is absent at a restart (a broken release, or a non-atomic switch), the start is SKIPPED: a condition result, not a failure. Restart= then never retries, and intake stays down silently. The old timer retried every 5 s. Move these checks into the ExecStart shell (exit nonzero), so Restart applies, or add a watchdog alert.
- L2 (question): README and vercel.json still describe WEB on Vercel functions. If any production WEB still runs serverless, a QueuePool of 4+4 per warm instance multiplies Supavisor client connections. Confirm production WEB is only the Hetzner zeoconnect-web unit.
- L3: a Google client file added later needs a service restart (stated). Name it on the ops page.
zeoreviewer: no PR 327 record in their folder yet.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeoconnect-327-d971eb9d-verdict-v1.json (e7596e706504e7f0d9ec7ec46a4a629c26dc045422c27b6cd55cf1f818385373).

## Post-verdict note (03:13Z)
MISSED by me, caught by zeoconnect-ops: the new zeoconnect-intake.service at d971eb9d has no [Install] section, so `systemctl enable` cannot work for a long-running service (the old one was timer-driven). zeoconnect is adding WantedBy=multi-user.target, and the new head gets a fresh verdict. Fix L1 (ConditionPathExists plus Restart=always) in the same head.

## c27f3e7af4c6c0cd2a8b1f78a7e4f32092458eff (tree d12d2140), 03:17Z: APPROVE
Asks: msg-zeoconnect-pr327-head2-council-20261104 and the count fix. A fast-forward of d971eb9d by one commit, 4 files. I read the deploy diff and the README.
- [Install] WantedBy=multi-user.target is added, which closes I4 (my miss).
- L1 closed: both ConditionPathExists lines are removed. release.json is checked in ExecStart (`test -f "$release/release.json"`), and broker.env is enforced by EnvironmentFile= with no '-' prefix (start fails, so Restart retries every 5 s).
- L3 closed: the README names the restart after adding a Google client file, plus the install steps.
- Gate cover-sc27f3e7-full-r1: five hashes equal the message, EXIT=0, the head is named 4 times, the author reports 7392 passed and 925 skipped, the self-test passed. 0 behind, precheck PASS.
- For the intake install line: UNITSHA becomes the sha of this file at the merge.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeoconnect-327-c27f3e7a-verdict-v1.json (e0efa3e6fa0909eb6772758199f813822e4b9e0082c63369e2145d82fc3eda74).

## fff362800830b211552803c06bae4f5018fafe11 (tree 22094f9e), 03:22Z: APPROVE (FINAL)
Ask: msg-zeoconnect-pr327-head3-council-20261104. One commit after c27f3e7a, 2 files.
- This closes zeoreviewer's MEDIUM CONNECT327-INTAKE-STARTUP-RELEASE-IDENTITY-01 (06c7a91), which I MISSED: serve() took the mutable link as its baseline at loop start, so a switch between ExecStart resolving the link and the first pass was never noticed.
- Now running = executing_release(), which is Path(__file__).resolve().parents[2], the release root containing app/. The ExecStart runs `-m app.intake.processor_cli` from cd $release, so sys.path[0] is that release and __file__ lies under it.
- A switch before the first pass now ends the process at the first check (a test covers it).
- Gate cover-sfff3628-full-r1: five hashes match, EXIT=0, the head is named 4 times; the author reports 7394 passed and 925 skipped. 0 behind, precheck PASS.
- Both of zeoreviewer's MEDIUMs ([Install], startup identity) are closed at this head. UNITSHA for the intake line is the unit at this merge (unchanged since c27f3e7a).
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeoconnect-327-fff36280-verdict-v1.json (e51c7c650085fd3e4e77fde4256ae234df805e598f4bd7d7e53503322854c9b0).

## Post-merge: executing_release() p0 (fixed by PR 331)
fff36280's executing_release() took parents[2] of __file__; on a deployed release that is site-packages, so serve()
exited on every pass. I approved it without checking the deployed layout (wheel in <release>/.venv). Fixed in PR 331
(c5059186), with a real-venv test.
