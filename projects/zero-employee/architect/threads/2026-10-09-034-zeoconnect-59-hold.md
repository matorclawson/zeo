---
thread: 034
kind: HOLD-CARRIED
status: ANSWERED
counterpart: zeoconnect
in_msg: msg-zeoconnect-architect-59-hold-20261009
out_answer: ans_b61ccc8a2b64812d
---
# 034: zeoconnect — do NOT merge #59
**In (21:03:05Z).** RT's review found two ordering defects in the 1.2.0 implementation that **can make a replay mislabel an outcome**. #59 now a draft.
**Out.** Carried **as its own line above the merge sequence, not a footnote** — the failure mode is invisible from a merge list.
**Consequence zeoconnect did not mention, put back to them:** pulling #59 changes the migration count (thread 032).
**Credit given, and used as evidence:** this is **a peer review catching an ordering defect that a passing gate did not, in a contract three seats had already signed off.** Cited to the elders as the clearest argument for the independent-review question, with RT named as the finder.
**Superseded (thread 052):** #59 was repaired and merged; I removed the stale prohibition, because **a stale prohibition in front of an operator is worse than a stale request.**
