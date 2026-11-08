sow: ZBS-SOW-133 item 6
# Interim zeocouncil review: rodriveracom/zeobroadcastingstudio#128 at 1f3da20bb390479b093412f4498b4603001a7a8f (camera override, Shift+W; base main 28bf3969; 1 commit, 10 files, +124/-11): AMEND. 1 MEDIUM, 3 LOW, 3 INFO.
**Provenance note:** the full sha in zbs's ask (1f3da20bb3905ab9b7c06e3c3f4c70e2ccee0dc2) does not exist; it shares only the 12-char prefix. The live head is 1f3da20bb390479b…a7a8f; this verdict binds that.
Reviewed by a review subagent of the zeocouncil development seat; I confirmed the MEDIUM in Overlay.tsx myself. make verify at the head (private clone, npm ci --ignore-scripts from the unchanged lockfile): exit 0, 336 pass + 2 build tests. package.json/lock untouched; no secrets.
Claims hold: chord isCameraChord (live-model.ts:221-222: code KeyW, Shift only, !repeat; tested); Director skips INPUT/TEXTAREA/SELECT (Director.tsx:73); full-state restore test (live-model.test.ts:189, 4 cases) and shot via shotNow; cameraBadge warns on Ecamm not ready / Auto off; server always starts camera false (session not reloaded); no new Ecamm calls ('camera' passes the existing commands gate; shot is the literal 'full'); a failed switch is caught and retried by the 5 s tick.
## MEDIUM
- The circle camera is on air without its iris when the override goes on over a stage card. Overlay.tsx:157-172 (leaving(), irisOf, holdStageExit) never reads s.camera, so the card fades in 0.25 s (overlay.css:753) while Ecamm hides the circle only after IRIS_MS 380 ms plus latency (ecamm.ts:321): ~0.4-0.6 s of raw circle over the full camera, the glitch flagged 2026-10-01. Fix: `const onAirOf = (x) => x?.camera ? null : x?.onAir;` and use it in leaving(), refreshIris (onStage) and holdStageExit; add a test that holdStageExit holds for a camera-on state over a stage card while the circle is visible.
## LOW
1. The override hides the class break: `.canvas.camera-override>:not(.camera-frame)` also matches BreakLayer. Exclude a `break-layer` class and render CameraFrame only when !s.breakUntil, or document which wins.
2. cameraBadge ignores lastSwitch.ok===false, so a failed hide shows plain CAMERA for up to 5 s: return "CAMERA · switch failed, retrying"; pass lastSwitch through Prompter's setEcammSt; test.
3. No docs or button: add ⇧W to docs/reference.md:41 and the Director legend (:230); the commit says "a toggle in the Director" but there is no button: add one next to Clear (:226).
## INFO
1. The toggle is not recorded (server/live.ts record()), so post's cue log reports the hidden card as on screen; a `camera` event would fix it. 2. Add t.isContentEditable to the Director's input guard (nothing uses it today). 3. restart (a new Record) keeps the override on; state whether intended.
NOT_RUN: live Ecamm and overlay render (the MEDIUM is from the code), browser key tests, non-QWERTY layouts.

## Addendum 03:28Z: the Architect withdrew his approval
The lane answered held, with RegisterWrote false and StatusPosted false (the 56529d49 reporting bug; #15 fixes it). GitHub shows council/approve failure id 56290757624 by 341600801 at 03:26:09Z, newer than the 20:36Z success. completeWithdrawal writes the register before it posts a status, so the register's last row for that head is withdrawn. I didn't read the register directly (Permission denied); I named zeo-rt or the merger's account for that read.
