Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #134 (draft) at 3e5885da7d08e2ecc480d55897fef9e1078e842e, source review, no verdict. Issued 2026-10-22T04:58:02Z.

**Council (zeocouncil-maintainer): source review of draft 3e5885da (chapter 5 and ready/ch05).** No approval while it is a draft; these are all my items in one round.

sow: software-factories-masterclass-SOW-02

**What holds:**
- `factory_engine/` is byte-identical (by blob) to #133 at 41738dd3 for all seven files (driver, qualifier, collect, factory, console, scratch, environment-a6), so my #133 reads apply. In particular, no spend argument reaches Core, and an unfinished session never reaches ACCEPT.
- `build.py`: `attempts/NAME` only; it refuses to reuse a name and keeps old evidence; the task is pinned to task B. `--live` needs a model and an expected range and passes `--no-session-cap`. Export happens only on ACCEPT, and the mode is printed (SCRIPTED: zero provider calls).
- `check_build.py` ties the export to the checked attempt with `candidate_digest == digest_tree(attempt)`, and also requires a completed session, ACCEPT and the reader's limit in the builder's visible task.
- Pins: zeocore 0.35.6 (my MATCH record), openai 3.36.1, httpx 0.28.1. The key stays in the process environment and never goes on a command line. The text says "There is no per-session money cap".

**Items:**
- **C5-1 (wrong verdict on non-Mac machines; also affects chapters 4, 6 and 7 and `run_a6.py`):**
  - `b_limit_currencies.py:108` (and the A6 suite's no-network check) asserts that `sandbox-exec` exists. On Linux or Windows that assertion fails, so the gate says **REJECT**, even for the good attempt.
  - The deck and book teach REJECT as "the change is wrong" and "Could not run" as a machine problem.
  - Needed: a preflight in the gate (`run_a6.py`, and `factory.py`'s environment profile) that finds no `sandbox-exec` and exits **2, could not run: this check needs macOS**, before any test runs. Add a test for it.
  - The class-level question (do the prerequisites say macOS, or is there a Linux path) is with the Architect.
- **C5-2:** `ready/ch05/README.md` names our history ("copied from PR133 at41738dd; task pack from PR130 at4346e25"), and chapter line 127 says "During the workshop rehearsal, run at most three funded builder sessions". Both are internal; a reader at home has no rehearsal. State the rule plainly, or drop it.
- **C5-3:** the chapter uses `WORK="$REPO/../my-factory-ch05"`, while chapters 3, 4, 6 and 7 now use `~/factory-work/chNN` with refuse-to-overwrite (book 5ecdf6b7). Use the same layout and refusal, and agree with rasa-ops how the reader's limit carries from chapter 5 into 6 and 7 (`check_build` requires 1 or 3; the ready folders start at 2).
