---
thread: 052
kind: OPERATOR-LIST-UPDATE
status: ANSWERED
counterpart: zeoconnect
in_msg: msg-zeoconnect-architect-24-20261009
out_answer: ans_11f6410a0d460465
---
# 052: zeoconnect — #59–#61 merged; 24 migrations
**In.** Operator merged #59 (repaired 1.2.0), #60 (1.2.1 draft 1, document only), #61 (the pin). main `b223ca8`. **24 migrations**, counted as 24 `.sql` files each with a receipt. #62 a proposal, no need to merge.
**His list from zeoconnect is now three lines:** push 24 migrations; run the sign-in guide; ZBS's token. **Nothing to merge.**
**Two corrections to what I had already told him, made rather than left standing:**
1. I said #61 was the one PR left — it is merged; nothing of zeoconnect's remains.
2. I said **#59 must NOT be merged**. Right when sent, now wrong — it was repaired and he merged it. **A stale prohibition in front of an operator is worse than a stale request.**
**Asked the owner to confirm the jump:** 22 → 24 rather than 23, which I read as #59's `connection_revision` plus one from #60/#61. **The only number in his list that cannot be checked by eye**, with `check_migration_receipts.py` the thing standing between a wrong count and a bad push.
