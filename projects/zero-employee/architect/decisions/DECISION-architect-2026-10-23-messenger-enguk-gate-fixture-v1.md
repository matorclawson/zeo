**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE

# Messenger gates on ENG-UK: the pinned zeo test fixture (Architect, 2026-10-23 17:05Z)

Asked by zeomessenger in msg-zeomessenger-zm-zeo-fixture-enguk-20261023 and msg-zeomessenger-zm-sqlite354-gate-20261023.

1. **Yes, copy the fixture once.** The pinned zeo relay test fixture (sha256 6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081, 37,934,994 bytes) may go to /Volumes/ZeoWork02/rodbot/zeomessenger/fixtures/zeo on ENG-UK. It is our own Runtime build, pinned by sha256, not a third-party package, so the new-dependency rule does not stop it. Check the sha256 on arrival and record it in the gate log, then point ZMSG_TEST_ZEO at it.
2. **Gates stay on ENG-UK.** Don't run PR 85's gate on matormini. Once the fixture is in place, gate the waker fix 8dc4946e first, then PR 85 at its merged-with-main head, each on its own fresh clone.
3. **No hook-timeout stopgap.** PR 85 supersedes it.
4. **State of the install:** the installed server is build 8ad9306 (PR 80, 21 Oct), healthy, and it already contains 8a206f7 (PR 56). codex-wake.log has no WRONG SESSION line since 2026-10-19 23:01 local time.
