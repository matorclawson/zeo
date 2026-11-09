# RasaHQ/rasa-community-resources #114 at adb515852d20241e76acc4c169fb347cd6782441 (draft): CHANGES (one lock defect); the consumer source is ADEQUATE

sow: ephemeral-ui-readonly-SOW-01. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static. Live: OPEN, draft, base 2293a0df, commits d0c0f31b, 43454646 (.ui.wire to .ui, equivalent re-export at zeocore main 8d30f09f) and adb51585. No check runs.
FIXED:
- The prior P1 package set: 224 registry name/version pairs, and every url, hash, size and upload-time, equal the sibling helpdesk lock exactly. Zero new names.
- The P2 event loop: asyncio.to_thread under one 9 s wait_for, below tool_timeout 10; cancel calls fail(); the late publish is refused under the RLock.
- The bounded stdout (selector loop, MAX+1, 5 s monotonic deadline, killpg in finally). Refusal now needs exit 65 plus the exact marker. C0/DEL are escaped. The README states the host obligations. Tests for an operation or source.kind mismatch were added.
- The timestamp format matches Core's 20-character Timestamp at 8d30f09f (no Core version pinned yet).
## Blocking
- P1 (Council missed this at d0c0f31b too): uv.lock has no [options] prerelease-mode = "allow" (the sibling has it at :13-15, as do all rasa-pro locks at base) and lacks 5 dependency markers the sibling has (numpy in both contourpy versions, scikit-learn and scipy; click and h11 under uvicorn). It is inconsistent with pyproject [tool.uv] prerelease = "allow" and with CI scripts/check_project.py:186 (uv sync --locked --prerelease=allow). --locked is expected to fail (stated, not run), and a plain uv sync would re-resolve fresh, undoing the package fix. Fix: copy the sibling lock byte for byte except the root project block, so the diff against the sibling is exactly that block, and attach a uv lock --check (or the CI sync) receipt at the exact head.
## P3 (not blocking)
- test_turns.py:210: the release.is_set assertion is vacuous; assert the elapsed time instead.
- :216-217: the 0.02 s sleep; wait on a done event.
- Turn-level refusal reasons are not observable.
- core_process.py:66/70: killpg before the final wait closes the reuse window.
- TMPDIR presence is not checked in the constructor (fails closed).
- State the unlinked temp file in the README.
- No test for the marker with a wrong exit code.
When fixed: re-read the live head, then post "Council: source review ADEQUATE at exact head <sha> (draft; runtime, Core conformance and host wiring NOT_RUN)".
