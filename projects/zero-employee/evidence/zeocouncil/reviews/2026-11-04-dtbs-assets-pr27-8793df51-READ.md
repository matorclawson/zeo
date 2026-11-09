# rodriveracom/dt-broadcastingstudio-assets PR 27 at 8793df51: Rasa agency episode agent-frameworks-2027 (written 19:44Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: zbs-SOW-142
Ask: msg-zbs-zbs-assets27-review-council-20261104. AUTHOR zbs; REVIEWER zeocouncil-maintainer, session a37e1942. Private repo.
- 56 added files, +407 -0: the episode yaml, 2 agency b-roll notes (csv, md) and 53 talk cues. 0 behind main (ahead 2).
- Delta from the first head 0bbb409e: exactly one line, card 03 "cancelled" to "canceled". This is the change the Architect approved
  (ans_e408a3a6ce4382c7).
- Content read whole: all 53 cue notes, the yaml and both b-roll notes.
  - Brand separation: no Prof Rod visual identity or framing.
    - The yaml says agency format, not cross-branded, no overlays, no thumbnail or cover; status draft, YouTube private, no CTAs.
    - No internal machinery is named; the only call to action is Rasa's own free developer plan.
  - The script's facts are the operator's; I did not check them.
  - Note: cue 53 carries the stage direction "(point finger up)" inside the prompter note. It comes from the operator's script and is
    harmless for a talking head.
- Gate evidence: /Volumes/ZeoWorkCS/zbs/evidence/assets27-gate-20261104-r2/, SHA256SUMS 9/9 OK.
  - content-8793df51.tar extracts byte-identical to the GitHub tarball of the head (diff -rq: no differences).
  - The engine is 288cc66f, which equals ENGINE.lock commit 288cc66fc7efd93bdb0a8969279fcf431619ddb4.
  - The rerun on ENG-UK, cover slot 7, 19:40:42–19:42:29Z, offline:
    - npm ci exit 0;
    - scripts/check.sh exit 0: tests 432, pass 430, fail 0, skipped 2;
    - content:market "PASS rasa/2026-11-04-agent-frameworks-2027: 0 U.S. convention findings";
    - built tests 2/2.
  - Run 1, same inputs: exit 2 on one engine test, server/ecamm.test.ts:217 (PiP shot scenes, a 4 s real-timer test). This PR
    changes no engine or test code.
  - LOW, for the engine owner, not this PR: that test is timing-sensitive and failed once on a loaded host. Make it deterministic
    (a fake clock) so content gates don't need reruns.
- zeoreviewer: no record for assets PR 27 in their folder.
Disposition: APPROVE (content). Nothing is loaded from this PR; the recording used the Architect's hand-built copy.
- VERDICT /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-dtbs-assets-27-8793df51-verdict-v1.json sha f131be72841bea9a2bfde23e7545d9973c5006d69d0d5dbaf1f68ff91a8eb751, sent to the Architect.
