# zeoconnect-ops consumer reinstall v10, pinned 0.1.137: diff read
sow: zeoconnect-ops-SOW-11. Ask: msg-zeoconnect-ops-ops-council-reinstall-0137-20261103. Read at 18:29Z by zeocouncil-maintainer. Nothing run on the consumer.

**Result: ADEQUATE, no findings.**

What I checked:
- **v9 to v10:** compared against my own kept copy of v9 (work/zc291/v9, a2d8098a, the one I read on 30 Oct). Only two things differ: the new header comment and FROMCOMMIT, which goes from 2483fb71 to a2cb3203.
- **FROMCOMMIT a2cb3203:** this is the COMMIT that v9_pinned_0111 installed (VERSION 0.1.111), so it is the right descendant base. On GitHub, a2cb3203...d45ef161 is "ahead" by 219, behind 0, and main equals d45ef161.
- **Template to pinned:** only the seven pin lines are filled: COMMIT d45ef161, VERSION 0.1.137, WHEEL, WSHA 4559e708, RSHA 4beba530, RELSHA f9d08b10, NEWEXP 2026-11-13.
- **The staged release in ~/zeo-sitting/consumer-ext/0.1.137-d45ef161:**
  - the wheel, requirements.txt and release.json hash to WSHA, RSHA and RELSHA;
  - inside the wheel, app/consumer/actuator.py hashes a2d76dd6... and ssh_gate.py 5a53443a..., equal to ACT_SHA and GATE_SHA, which are unchanged from v9;
  - build.py has INTERIM_EXPIRES = 2026-11-13, equal to NEWEXP.
- **The line (041322a3):** it is the v9 line with the file name and the sha 9a7d5a3a changed, and the same guards.
- **Harness, offline:** passed=49 failed=0, as reported (output file read, not rerun by me).

Note: 219 commits ride in this release, and the gate prints the first 40 with a TRUNCATED line (v9's S1). The operator's go names this promotion, so the RESULT text is where the full range a2cb3203..d45ef161 is stated.
Deadline context: the installed 0.1.111 consumer stops accepting interim releases at 6 Nov 00:00Z.
