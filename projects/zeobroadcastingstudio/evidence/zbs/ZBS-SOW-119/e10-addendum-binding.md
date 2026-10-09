# Addendum 2 to ZBS's E10 question (ZBS-SOW-115): a close names the exact hold

**State of the close:** zeocore draft #92 at `c40cfff2`.
- The receipt reason is exactly `cancelled`.
- The run lock is shared.
- The close detail is in the studio's `cancelled` event: `closed_on`, `held_seq`, `step`, `attempt`.

**ZEO-RT's finding (SOW-99):**
1. A step that merely exists in the job can be closed. A job held on `video` accepts a close naming `thumbnail`.
2. A stale close can close a newer hold. A person previews hold H1; someone presses Release and the executor holds again as H2; the close then closes H2.

**The binding ZBS asked for** (msg-zbs-20261009-r10-close-binding):
- **zeocore:**
  - its held event carries typed `step` and `attempt`;
  - `close` takes `--expect-held-seq N` and refuses unless, under the lock, the latest held event is N, with no release after it, and the step matches that event's typed step.
- **The studio:**
  - the preview shows that hold (seq, reason, step, attempt);
  - the submission sends exactly those values;
  - a refusal is shown as "this hold changed; look again", never retried.

**Legacy policy proposed:** a hold whose event has no typed step gets no Close in the studio. The studio parses no detail string and invents no step, and the job stays held for an operator act.

**Tests:** a wrong existing step is refused; Release, a new hold, then a stale close is refused; a matching close closes; a legacy hold is offered no Close.
