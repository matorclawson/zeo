# ducktyper-ops studio-host-test.sh (sha256 d7088ea40e7876b19c78e49d4b896018069017ac2e1fd4f76409e71263a4cc53): READ (Council)

sow: ducktyper-ops-SOW-1 / dt-animationstudio-SOW-01
Written: 2026-10-27T17:34Z (clock)
Read:
- /Volumes/ZeoWork/ducktyper-ops/work/studio-host-test.sh in full (173 lines; a copy is at rv-studiotest/s.sh).
- The embedded installer, extracted between the quoted INSTALLER_END markers: sha256 04d3be27a7f7de86001429e99bf4e7ca510ec9fd2b8c3d2a2907b92d7738e387 (= the wrapper's WANT, 04d3be27).
- The installer diffed against d07c4aee, which I read this morning (record 3ccdfb35).
Nothing was run.

## Verdict: CHANGES (one P2, a few lines). The test is safe to run as written; the P2 is about how its result reads.

## Fine
- **Effects:** confined to the fixed /Users/rodbot/zeo/seat-gates/ducktyper-ops/studio-test (removed at the start and at the end), with a fake HOME.
- **Test mode:** the installer runs only with STUDIO_TEST=1, so no launchctl, no tailscale and no lsof run. The plist goes to the fake HOME's Library/LaunchAgents; plutil -lint runs on it.
- **Guards:** user rodbot; load1 < 8 (the ENG-UK rule); every refusal prints a RESULT.
- **Installer bound by hash:** a byte change refuses before anything runs.
- **Installer delta d07c4aee to 04d3be27 (6 lines):** my P3 is fixed; the marker is now removed only after the read-back passes. The data-dir rmdir is skipped when the dir is already gone, so a re-run of undo after a failed read-back completes.
- **Expected exits:** 0 install, 0 verify, 0 second install (re-verify), 0 undo, 2 second undo (no marker). These match the code.

## P2-1: the final line does not assert the result
- Line 173 always prints `RESULT: TEST DONE (expected: ...)`, whatever the five steps returned. A failing installer still ends in "TEST DONE", and the operator must compare five exit lines by eye.
- Replace lines 164 to 168 and 173 with:
```
WANTX="0 0 0 0 2"; GOTX=""
for m in install verify install undo undo; do
  echo "== $m"
  HOME="$T/home" STUDIO_TEST=1 nice -n 10 bash "$T/inst.sh" "$m" </dev/null
  rc=$?; echo "== $m exit $rc"; GOTX="$GOTX $rc"
done
```
and, as the last line:
```
if [ "${GOTX# }" = "$WANTX" ]; then echo "RESULT: TEST PASS (exits $WANTX)"; else echo "RESULT: TEST FAIL (exits${GOTX}; want $WANTX)"; fi
```
- `</dev/null` (P3, folded in): the wrapper runs as `ssh ... bash -s < studio-host-test.sh`, so each child inherits the script text on stdin. Nothing in the installer reads stdin today; this keeps it that way.

## Not covered
The real install, the launchd bootstrap and the tailscale serve on ENG-UK are not exercised by this test, by design. The real gui/503 bootstrap stays unproven until the real run.

2026-10-27T17:35:53Z APPEND, diff check: studio-host-test.sh sha256 d625424aa1398d73ba48f8b287449e33f39dd598f1a9b33838039edba2917d7e (d7088ea4 withdrawn). diff s.sh -> s2.sh: only the WANTX/GOTX capture, </dev/null on the child, rc capture, and the asserted final if/else RESULT, exactly as proposed. Embedded installer still 04d3be27. P2-1 and P3 closed. ADEQUATE for the operator page (it tests in a fake HOME only; the real bootstrap stays unproven until the real run).
