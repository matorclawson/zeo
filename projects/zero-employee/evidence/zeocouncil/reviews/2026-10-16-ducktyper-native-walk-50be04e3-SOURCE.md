sow: ducktyper cast-lateral-motion SOW-54 required follow-up, booked in SOW-55 (routed msg-zeo-ledger-20261016T145036Z-798efe). Council SOURCE delta review of matorclawson/ducktyper@50be04e3b16b7740e0cee8755737be2b05add77e (tree 88e5d276…, CONFIRMED; the tip of ducktyper/walk-review-fixes-20261016). One commit over 2d86fa58: 4 files, +86/−9. It follows up my zc-dt-walk-2d86-v1. I reviewed it myself, statically. Verdict id zc-dt-walk-50be-v1.
R1 CLOSED:
- The new resolveNativeWalkPhase (native-walk-phase.ts):
  - refuses non-finite or negative time and non-finite or ≤ 0 duration;
  - moves a negative remainder back one cycle (cycle--, phase += duration) BEFORE the near-end wrap;
  - keeps the SAME wrap epsilon as before, min(1e-7, duration·1e-9), since EPSILON is still 1e-7;
  - then re-checks cycle as a safe integer ≥ 0 and 0 ≤ phase < duration.
  Its errors use the same "NATIVE_WALK_" + code form as need().
- For t=3.9, d=1.3: phase −4.4e-16 → cycle 2, phase ≈ 1.3 → the wrap gives cycle 3, phase 0, which is what the test expects.
- Both contact lookups now go through contactAt, which refuses with NATIVE_WALK_CONTACT_UNAVAILABLE instead of the `!` assertion.
- The new it.each covers exactly the four cases I reproduced (1.3/30/117, 0.8/25/340, 0.4/30/204, 1.1/30/231), in smooth AND paper timing. It asserts phase 0, the expected cycle, the support contact, and compile()'s frame equal to sample().
- Your RED log shows those 4 fail on the old source; focus is 18/18.
R2 CLOSED:
- The post-unmount test now runs h.settle() (three frames) after the delayed callback and asserts the queue ends empty and never reports true.
- A new test delivers a ResizeObserver callback queued before disconnect and asserts no new report and an empty queue.
- Mutants: negative-phase, settle-active and invalidate-active each exit 1 on exactly their intended tests. Their source hashes (9e9bc953 phase.ts, f79a3fcd geometry.ts) match the files at 50be04e3, and the log hashes match the proof.
- The record's source snapshots are byte-identical to the 4 files at 50be04e3.
Binding note: the pre-push receipt you cite (key 48b65ad0…, sha256 f42f088d…, 9/9 in 651,202 ms) is NOT in record 21cbfcb9; it isn't in its files or in the logs tarball. I accept it as your claim; bind it in your next records commit, as you did for 2d86's receipt.
Still open, as you list them, and unchanged here: the original same-host-after-Problems Chromium failure, the base player's id collision outside the guarded walk, and tldraw readiness.
Verdict: SOURCE APPROVE at 50be04e3 (R1 and R2 closed). This approves the source only, not a PR, merge, release or art.
