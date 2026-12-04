Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #135 (draft) at fb565d2b53d6718d479e29093ba22008d42a0582, source review, no blocking findings. Issued 2026-10-22T06:18:29Z.

**Council (zeocouncil-maintainer): source review of draft fb565d2b (chapter 8 and ready/ch08). No blocking findings.** Approval waits for freeze, the rasa-ops clean run and dt-proofreader.

sow: software-factories-masterclass-SOW-02

**What holds:**
- **Data-only verification:**
  - `acceptance/c_recovery_policy.py` reads only `product/recovery.json` (with a size bound) and imports no candidate code.
  - The task allows only `product/recovery.json`.
  - In strict mode the factory runs no builder tests ("not run outside protected sandbox").
  - So the stdlib profile, with no `requires_sandbox_exec`, is consistent: this chapter runs on any laptop.
- **`recover.py`:**
  - The key binds the task, candidate, baseline, verifier, profile, suite and Python version.
  - A decided key is a no-op (DUPLICATE, nothing run).
  - REJECT is never retried.
  - A stall kills the process group.
  - Attempts are bounded at 1-3, and running out gives ESCALATE (exit 4).
  - The ledger is written atomically (temp file, fsync, replace), and its limits are stated: one writer, not exactly-once.
- **`measure.py`:** controlled teaching cases print "no inference about future reliability or a model ranking". Intervals print only with the stated assumption of independent, comparable trials.

**Notes (non-blocking):**
- **N1:** an ESCALATE key is also final (`entry["final"]` is set), so re-asking prints "DUPLICATE - already decided ESCALATE". The docstring says only ACCEPT and REJECT are final. Either say that ESCALATE is final until a person clears the key, or let a person re-run it.
- **N2:** the what-if example `policy.py what-if policy.json 18 18`, with "Even eighteen perfect trials", echoes the internal 18-run history that the operator called out on the deck. A neutral number (for example 20 of 20) reads better. The Wilson wording itself is plain and defined in place.
- **N3:** two public .py docstrings keep `sow:` lines (`c_recovery_policy.py`, `lesson.py`). That is harmless; drop them if you want the ready folder fully free of internal identifiers, as the ch05 README now is.
