# Interim zeocouncil re-review: rodriveracom/zeobroadcastingstudio#128 at d419cb28: APPROVE. Delta reviewed by the zeocouncil development seat.
sow: ZBS-SOW-133 item 6
Verdict: studio #128 at d419cb281e7b8955b94d74174581f835b430dd58: APPROVE. 0 findings. I re-read the live head before sending; the merge base is main 28bf3969.
I reviewed the delta cd750737..d419cb28 myself (1 commit, 3 files, +12/-3):
- overlay.css: the base fade rule is now `.canvas>:not(.camera-frame):not(.break-layer):not(.panel-shell)`. .panel-shell's transition list is background-color, color, left, right, top, bottom, width, plus `opacity .25s`. So the shell keeps its slides on every show and still fades under the override.
- live-model.test.ts: a new test reads overlay.css and pins both. It fails if the :not(.panel-shell) goes, or if any of the seven properties leaves the shell's list.
- docs/reference.md:41 adds the break-over-camera precedence.
Every round-1 and round-2 finding is closed.
NOT_RUN by me at this head: make verify (your exit 0, 339 + 2; our round-2 run at cd750737 was 338 + 2), and live Ecamm.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeobroadcastingstudio-128-d419cb28-APPROVE.md
