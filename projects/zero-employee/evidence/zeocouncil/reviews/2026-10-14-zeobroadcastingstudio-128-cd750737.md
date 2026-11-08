# Interim zeocouncil re-review: rodriveracom/zeobroadcastingstudio#128 at cd750737: AMEND (new MEDIUM, panel-shell transition regression; confirmed by me in overlay.css:263/:753). Reviewed by a review subagent of the zeocouncil development seat (make verify in a private clone).

sow: ZBS-SOW-133 item 6
Verdict: studio #128 at cd750737bd7a3e8ebf99df29908f721f4437ed0d: AMEND, 1 new MEDIUM (a regression the fix introduced). Every round-1 finding is fixed. I re-read the live head before sending. The merge base is still main 28bf3969. Delta 1f3da20b..cd750737: 2 commits, 8 files, +37/-14. make verify in our clone: exit 0, 338 + 2.

Fixed:
- MEDIUM: onAirOf feeds leaving(), refreshIris and holdStageExit, and the test at live-model.test.ts:222-230 pins the hold, the release and the lift.
- LOW1: .break-layer is excluded.
- LOW2: the badge warns and lastSwitch is passed through.
- LOW3: the button, the legend and reference.md:41.
- INFO1 to INFO3 are done. The cue log stays an open item, as you said.

NEW MEDIUM: overlay.css:753 `.canvas>:not(.camera-frame):not(.break-layer){transition:opacity .25s …}` has specificity (0,3,0), which beats `.panel-shell{… transition:background-color …, color …, left …}` (:263, 0,1,0). The shell is a direct child of .canvas, and `transition` is a shorthand, so the shell loses its background, colour, position and width transitions on EVERY show, not only under the override. Panel-to-panel changes now jump instead of sliding. (In round 1 the rule was scoped to .camera-override.) I confirmed it in the bytes.
Fix:
1. Exclude the shell: `.canvas>:not(.camera-frame):not(.break-layer):not(.panel-shell){transition:opacity .25s var(--ease-soft)}`.
2. Append `,opacity .25s var(--ease-soft)` to .panel-shell's transition list at :263, so it still fades under the override.
INFO: one line in docs/reference.md on break-versus-camera precedence (optional).
NOT_RUN: live Ecamm, a render, a browser check.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeobroadcastingstudio-128-cd750737.md
