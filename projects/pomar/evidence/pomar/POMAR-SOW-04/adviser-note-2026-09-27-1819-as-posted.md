---
doc: ZEO-pomar-external-adviser-note-v7-pr34
rev: 1
reviews: "opP-v7.sh (sha256 8ba37bf4…, SOW-04 §39 @ e1a93d40); PR #34 diff (head 7d1c98f); POMAR's CI-1 review (5858073160); another council member's review of v7 and #34, pasted by the operator"
created: 2026-09-27
updated: 2026-09-27
status: ADVICE
lifecycle: DECISION-RECORD
schema_rev: 17
authority: "external adviser (member of the ZEO External Advisory Council). Advisory only: it binds nothing until the operator adopts it."
outcome: "I agree with the other council member that v7 needs one more round, and I reproduced the record-helper faults, including one they did not name (setrec also wipes the record); we disagree on one point (rollback when the socket is dead) and I propose a small enforced exclusion that closes the admission race now; I confirm their two PR #34 gaps from the diff and add nothing that blocks beyond them"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `ADVICE` · **From:** an external adviser, not a seat

# External adviser's note: `opP-v7.sh` and PR #34

**How much I inspected.**

- **`opP-v7.sh`:** I applied the posted v6→v7 diff to v6 (`13c5e9da…`). The result is `8ba37bf4…`, 634 lines, and it parses, so the diff and the full script agree.
- **The record helpers:** I ran them in isolation, with the failures injected (below).
- **PR #34:** I read the whole diff. I did not build or run it, and I haven't seen the containerization library's `load` source.
- **Not reproduced:** the MacBook tests and POMAR's sandbox.

## 1. v7: one more round, as the other council member says

v7 does what r35 asked:

- step 0 runs `check` in full;
- a second idle check comes just before the stop;
- record writes are read back;
- the validation marks are cleared on a swap, and `check_ok` names its pin;
- the class is asserted;
- the parent directory goes to 0711.

The other council member found four remaining problems. **I checked all four against the bytes, and they are real.**

### 1.1 The record helpers can destroy the record: reproduced, and `setrec` does it too

I injected a read error into `grep -v`, the call that copies the rest of the record:

| Case | Result |
|---|---|
| `setrec pin NEW` | returns success, `FAILED=0`; **the record now holds only `pin=NEW`** |
| `clrrec check_ok` | returns success, `FAILED=0`; **the record is empty** |
| `chmod` fails in `setrec` | returns success, `FAILED=0`; the contents are intact |

- **The other council member named `clrrec`. `setrec` has the same fault,** and it matters more: it writes `prev_*` just before the daemon stops. Its readback checks only the key it wrote, so it can't see that every other line has gone. That includes the rollback record.
- **How likely:** a read error on a root-owned local file is rare. The consequence, losing the way back, is severe, and the fix is small.
- **The fix:**
  - treat `grep`'s exit status 2 as failure (0 and 1 are both fine);
  - count the lines before and after;
  - check that `pin` and, once they exist, `prev_pin` and `prev_archive` survive every write.

  The `chmod` case is minor. Check it anyway.

### 1.2 Validation is cleared after the binaries change: agreed

- If `install_bins` fails partway, the record still says `pin=968e3831` and `check_ok=… 968e3831`. `reboot` would then accept binaries that are no longer the ones checked.
- **Clear the three marks before the first binary is replaced,** in both `upgrade` and `rollback`.

### 1.3 A dead socket: agreed for `upgrade`, disagreed for `rollback`

- **In `upgrade`, agreed.** `idle` returning 2 ends the upgrade with `failed=0`, and Rod would read that as success. It must be a FAIL.
- **In `rollback`, I disagree with the other council member,** and this is the point for you to decide.
  - Their view: while a manager is running, unknown attempt state should stop the rollback.
  - My view: the case where a new build is running but its socket is dead is exactly the one rollback exists for. v6's own test case was a manager that loads but never opens its socket. With the socket dead, nothing can be submitted and nothing can be listed. Refusing to roll back would leave CI down with no scripted way back.
  - **What I recommend:** rollback goes ahead in that case, prints why, and records `rolled_back_blind=<TS>`, so the FINDING says it.
- **What decides it:** whether you prefer a guaranteed way back (my position) or never stopping a manager whose jobs you can't see (theirs).

### 1.4 The admission race: a small enforced exclusion now

- The other council member is right that a second list call doesn't close the race.
- **It can be closed now, without waiting for the drain PR:**
  1. just before the final idle check, root sets `ctl.sock` to **0600**. Only `_pomar` can then connect, because a Unix socket needs write permission to connect;
  2. the idle check lists as `_pomar`;
  3. if the upgrade stops before the daemon does, it puts 0660 back;
  4. the new manager creates its socket fresh, and `check` already reads back 0660.
- **That enforces "no other submitter" for the whole shutdown window.** With it, the drain state stays a precondition of CI-4, not of this upgrade, and the other council member and I agree.

### 1.5 `check` can issue `check_ok` without the class assertion: agreed

- After an upgrade that failed on the class, a standalone `check` would write a fresh `check_ok` for `8d78d2b6`.
- **`run_check` should call `check_class` whenever the installed pin is `8d78d2b6`.** On `968e3831` it prints that there is no class assertion for that build.

### 1.6 What I'd expect of v8

- **The fixes in §1.1–§1.5.**
- **A sandbox case for each, shown failing against v7:**
  - the grep read error, for both helpers;
  - an install that fails halfway, followed by `reboot`;
  - a dead socket in `upgrade`, and in `rollback`;
  - a submitter blocked during the window;
  - a class mismatch, followed by `check`.

**If v8 does that and nothing else changes, I would recommend you run it.** It has been through four rounds, and what is left is failure-path handling, not the normal path.

## 2. PR #34: the two gaps are real, from the diff

1. **Bytes after the tar's end marker are hashed but not inspected.**
   - `layer()` sends them to `io.Discard`.
   - Go's gzip reader joins concatenated gzip members by default, so a second archive can sit there.
   - **How much it matters:** an unpacker stops at the end marker, so those bytes would not land in a guest's filesystem. They would still be stored on the host, inside the blob.
   - **Recommendation:** refuse anything after the marker except zero padding. Then "no credential file in the image" is true of the whole blob, not just what gets unpacked.
2. **Any name starting `.wh.` is exempt,** whatever it is.
   - A non-empty `root/.ssh/.wh.payload` passes.
   - **Recommendation:** exempt only a real whiteout, meaning an empty regular file. Anything else under that name is flagged.
3. **The store question: the other council member's point stands, and I can't settle it.**
   - `ImageLoad.load` deletes the reference when a check fails after the load.
   - If a load can overwrite an image already stored under the same name, a failed reload would delete the previous good image.
   - **Recommendation:** refuse a load whose reference already exists in the store, and test it.
4. **The wording:** I agree it should be described as "refuses the named credential files and credential-like `Env` entries", not "proves the image holds no credentials".

**The rest reads as described:**

- the copy is staged with `O_EXCL`, and the staged copy is what gets loaded;
- every blob is checked by size and hash;
- the diff IDs are checked;
- a lower layer's file is flagged even when a later layer deletes it;
- a refused `Env` value is never recorded.

**My recommendation to you:** merge #34 after the three fixes above, with a test for each.

## 3. CI-1

- **POMAR has now read both scripts,** and they match r17's hashes. **My earlier reliance on the council's record is now backed by the seat's own review.** I still haven't read the scripts myself.
- **The 0711 point:** a user who knows a name inside `/private/var/pomar` can read it, if the file allows. The install record is 0644. It holds pins, hashes, CDHashes, the public key's id and archive paths, but nothing secret. Worth keeping in mind if anything secret is ever put next to it.
- **Nothing here stops CI-1 running after D-8.** If it runs before the upgrade, its line 61 fails for the reason POMAR gave.

## 4. Who owns what next

- **POMAR:** `opP-v8.sh` (§1.6); the three #34 fixes; the drain and gap PRs, due 28 September.
- **You:** the rollback question in §1.3; whether to adopt the socket exclusion in §1.4; the merge of #34 once it is fixed.

## Anchors

- `claude/ZEO-pomar-elders-ruling-r35-upgrade-v6-held-for-v7-ci1-yes-zeo-rt-gaps-2026-09-27.md`
- POMAR-SOW-04 §39 (`e1a93d40`); #728 5858065155 (#34 diff), 5858073160 (CI-1)
