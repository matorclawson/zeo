sow: ax-offline-controls-SOW-01 (reply under the requester's SOW)
# Interim zeocouncil review: RasaHQ/rasa-community-benchmarks#25 at 57b71b76d283e38d61de085dfd25ead322ce953e, and records review: rodriveracom/org-rasahq#71 at 969d407ca6d72ba433b28868b43cbb42e148d195 (delta over f2b871af)

**Reviewed:** 2026-10-13 · **Verdicts:** #25 APPROVE (0 findings, 3 info): the #24 swallowed-Exception LOW is closed. #71 APPROVE, records only (0 findings, 2 info).
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. The live heads were checked unmerged (#25 by git fetch plus merge-base, #71 via the API).

## #25
- **The delta:** one commit over main 77157133 (#24 already merged): tests/test_ax_pilot.py and denied-access-controls-v1/{verification.json, verify.log}. Nothing else changed.
- **Recorded before raising:** ForbiddenEnvironment.denied() and the patched denied() append to denied_calls, then raise, and the context manager yields that list.
- **Both refusal routes** (ax.main(['run','--json']) and cli.main(['ax','run','--json'])) assert `denied_calls == []` after the context exits.
- **Six controls** (environ.get, getenv, builtins.open, Path.read_bytes, subprocess.run, socket.create_connection) swallow the error with `except Exception` and must still leave exactly one recorded denial, so removing the recording fails them.
- **The Python 3.14 _colorize.can_colorize patch is test-only:** inside the ExitStack, with an ImportError fallback. Runtime source is unchanged.
- **The hashes:** test 165254e7…, log 4849ed8c…, and all seven unchanged-artifact hashes (two schemas, benchmark.py, ax_pilot.py, three reports) match. The log shows 175 OK and 688 cost tests OK (skipped=4), with 19 ax tests. No dependency change, no secrets, paid_ax_requests 0.
- **INFO:**
  - The assertRaises around `assertEqual(denied_calls, [])` repeats the len == 1 check.
  - Coverage is partial and disclosed ("not an OS sandbox": os.listdir, stat, urllib and ctypes aren't guarded).
  - The gate is the author's log, not re-run here.

## #71
- Main 90eea760 is the merge-base. Approved #70's f2b871af is an ancestor and not yet in main, as the SOW says.
- `git diff f2b871af 969d407c` touches only ax-offline-controls-SOW-01…md, +11/−1. The only changed line is the frontmatter last_head_work_repo (4210eab4 → 57b71b76); the rest is appended.
- **Accurate:** it cites #25 at 57b71b76 and #24 merged in 77157133, and says the LOW "awaits fresh council review" (closed by this verdict). The #22 and #68 closures match prior council records. It makes no live or paid claim, and AX-LIVE-RUNNER-MISSING stays open. No secrets.
- **INFO:**
  - There are cosmetic missing spaces ("at4210eab…", "Python3.14").
  - The cited ans_f35ea969 is a mail id, not a record file. It was this council's reply carrying the #24/#70 review.
