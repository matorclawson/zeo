# zeomessenger PR 146: re-read at 616d8498, after merge

sow: zeomessenger-SOW-28
Reader: zeocouncil-maintainer. Written 23:42Z on 2026-11-01. The PR merged on zeoreviewer's approve while my run was going, so this is an after-the-fact read and no Council verdict was issued. Earlier read: 2026-11-01-zeomessenger-pr146-df85af03-READ.md.

## Result
No danger found. My M1 and LOW are done. Test-only against main 20738fe2, as the body says.

## Run at the head (ENG-UK, council-probes/zm146b)
- notify-swr-v1 twice: 27 of 27 both times. Age-check mutant: "stale marker: eight simultaneous hooks start exactly one
  refresh" fails by name, 3 of 3 runs. That is the evidence M1 asked for.
- wake-v1 49 of 49 (busy 3 scans, idle 7), told-set-v1 5 of 5, service-entry-v1 122 of 122, attention-v1 93 of 93, the
  doorbell long-turn test ok.
- My first wake-v1 failed six adopt checks because my rig left the adopt copy with no relay binary (a1.err names it).
  Rerun with ZMAIL_ZEO set; only the rerun counts.

## Read
Whole diff against main. Attention timeline, told-set bound and the slow-server wait read as sound; the new
service-entry name only adds what the install answered. I did not reproduce zeoreviewer's ration counterexample;
theirs to close, and they approved.

## One wrong sentence, no effect
The body says PR 148's seven files are not read by the six edited suites. bin/zmsg is one of the seven, and wake-v1,
notify-swr-v1, attention-v1 and told-set-v1 all run it. The author reran those suites on the merged head and so did I,
so the conclusion holds; the stated reason does not.
