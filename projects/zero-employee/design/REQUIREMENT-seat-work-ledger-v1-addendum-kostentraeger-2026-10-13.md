Subject: The operator: every message and every piece of work carries a SOW reference (Kostenträger); none means no work
Priority: p1

The operator, verbatim, about 03:05 UTC: "just like in german controlling, everything must be attributable to a kostentraeger, when we send a message, it can't just be random communication, but it must have a reference to a specific SOW, without a SOW reference attached, a seat never does work. This way, ex-post, we can analyze which SOWs took the longest, required the most interruptions, had the most costs associated".
Binding requirements, added to the ledger and controlling design (one note, zeo-rt leading):
1. Messages: every zmsg send or reply carries a required `sow:` reference (a SOW id that exists in the ledger, or a named bootstrap SOW for operator asks that have none yet). zmsg refuses a message without one. Only p0 incident mail may use the standing INCIDENT SOW, and it opens a real SOW within an hour.
2. Work: a seat acts only under its ACTIVE SOW. Commits, PRs, worktrees, CI runs and session cost all carry that SOW id: in the trailer, PR body, worktree name, run label and cost row. No SOW means the runtime refuses.
3. Interruptions: a message that makes a seat switch records INTERRUPTED with the SENDER's SOW as the Kostenträger. The cost of the interruption is charged to the sender, not the receiver.
4. Ex-post analysis: per SOW, the lead time (start to done, active time against paused time), the number of interruptions and who caused them, the cost by Kostenart, rework and re-reviews, and the variance codes. The board ranks the worst first.
zeomessenger: the required sow: field and the refusal. zeo-rt: the ledger, the attribution and the refusal at runtime. zeoarchitect: the ex-post report. One design note to the council.
