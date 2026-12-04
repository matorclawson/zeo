# zeoconnect-ops consumer_reinstall_v11_pinned_0143 (2e104b3a...) — feed composite step 1 — READ

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Ask: msg-zeoconnect-ops-council-reinstall-0143-20261104. Read at 04:14Z. Snapshot: work/reinstall-0143/SNAP.sha256.

## Result: ADEQUATE
- Template: consumer_reinstall_v11.sh in the folder is sha256 2ebf8c65..., my ADEQUATE v11. The delta
  (v11_to_pinned_0143.diff, 20 lines) changes only the nine pin lines and the default STAGE directory.
- Pins checked by me against the live Mini feed entry ~/.local/share/zeoconnect-consumer/feed/000143-4c1e5fc4fca4:
  WSHA dad4b4ae (wheel), RSHA 6fe85ce5 (requirements.txt), RELSHA 6db1381d (release.json) all equal;
  release.json commit = COMMIT 4c1e5fc4, which is the merge of PR 326 (parents fc71ec23, 7968a279).
- FROMCOMMIT d45ef161: the installed consumer .venv is zeoconnect 0.1.137, whose feed entry is
  000137-d45ef1613e8c and whose state receipt names d45ef161. Equal.
- ACT_SHA a2d76dd6 and GATE_SHA 5a53443a equal app/consumer/actuator.py and ssh_gate.py extracted from the 0.1.143
  wheel. PR 326's switch pins feed_seen 666708aa, pomar_source 56a209cf and source_factory 9fed1e66 also equal the
  wheel's files.
- Harness passed=54 failed=0 is author-reported; I did not rerun it.

## Note for the sequence (not a defect in this line)
0.1.143 (4c1e5fc4) carries PR 327's intake code WITHOUT PR 331's fix: the wheel has no app/release_identity.py.
That is harmless while production runs the old timer (the oneshot path never calls serve() or executing_release()).
The intake service install (v4, CHANGES sent) must pin a release that carries PR 331.
