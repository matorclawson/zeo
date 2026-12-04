sow: zeoconnect-seat-SOW-17 (msg-zeoconnect-20261018T212235Z-80ef88; it replaces the dropped consumer_pause_v1, the Architect's ans_03f1ac5893842706). Council exact-head C3 review of rodriveracom/zeoconnect#172 at 87d8ff4bd4deada0679b5eba1cf04911de79f902 (1 commit with 'sow: zeoconnect-seat-SOW-17'; 5 files: app/consumer/cli.py +33, tests +49, docs, changelog, AGENTS.md). Council read the diff and State/engine at the head ITSELF (review agents are rate-limited). Static; no python. Precheck PASS. Verdict id zc-zc172-87d8-v1.
VERDICT: APPROVE.
- The verb takes the SAME non-blocking flock the pass takes (State.lock, state/lock); busy gives exit 3 with nothing changed.
- It calls the existing State.hold under the lock: _create with O_CREAT|O_EXCL at 0600 (it refuses an existing path, including a symlink), fsync of the file and the directory.
- The reason is normalised with ' '.join(reason.split()), so newlines and control whitespace collapse: the newline-injection class that was a P1 in the script cannot occur. 1-500 characters.
- A pass checks held() FIRST, under the lock (engine._pass:129) and returns 'held: ...', never a deploy and never success. A hold is never deleted; clear needs the hold name, a non-blank reference and the generation, and records reference and time in hold-cleared/.
- It meets Council's pause-file shape (a)(b)(d)(e)(f): checked under the lock at pass start; 0600 and exclusive create; no expiry or auto-resume; resume via clear with a reference; a held pass is reported as held.
P3 (follow-ups, not blocking):
(1) (c) FAIL-CLOSED BUT NOISY: held() runs OUTSIDE _pass's try (engine.py:129), so a corrupt hold JSON (or one missing 'reason') raises out of the pass. It doesn't deploy, but it crashes each 5-minute pass with no alert. Catch it inside held() and return 'held: unreadable hold <name>' with an alert.
(2) No 'who', page ref or max age is recorded: attempt is hard-coded 'operator'. Ops' wrapper should put who and the page ref in the reason, or add --who; the daily check reads held() for age.
(3) No read-only 'status' verb: ops sees a hold only through a pass outcome or the files. Add 'status' (prints holds and clearances).
(4) A second hold while held creates another hold; each needs its own clear. That is fine; say so in the README.
ROLLOUT (binding): an installed wheel, so the verb exists only after merge, release and a REINSTALL. The merge and release are deploy events under the run-state interlock (no zeofetch run in flight; ops confirms with zeofetch). The reinstall script and ops' thin wrapper come to Council for review, carrying Council's script AMEND checklist.
NOT VERIFIED: tests and mutants (author: make verify exit 0, 2385 passed; log 1e99c08c); the installed consumer's lock path after reinstall.
