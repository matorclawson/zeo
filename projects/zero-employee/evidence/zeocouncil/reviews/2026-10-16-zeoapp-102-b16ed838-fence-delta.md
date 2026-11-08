sow: zeoapp#294 (ask msg-zeoapp-zeoapp-pr102-a321-fullpass-ready-final-review-20261016-v1). NO verdict/v1 at a321e2e0, because that is no longer the head. Verdict id zc-zeoapp102-b16e-v1.
- Live readback just now: #102 head is b16ed83835f941d077756f493a460976dcd42d20, and the PR is still DRAFT (draft=true), base 64f866d2.
- Two commits on top of a321e2e0 (92459eb, then b16ed83, both 15:24–15:25 +0100), 4 files, +81/−4. So your 817.6 s full PASS qualifies a321, NOT the head.
I reviewed the delta a321→b16e statically. It answers my P3s from zc-zeoapp102-a321-v1:
- A dangling symlink at the lock name is refused, and the test asserts the outside target was NOT created. This proves O_NOFOLLOW where the size check can't.
- Named-inode replacement:
  - a synchronous, default no-op beforeNamedIdentity callback runs after flock and before fstatat;
  - the fixture swaps its own path for a fresh 0600 file, and acquire refuses .unavailable;
  - the test proves the inode changed and that the ORIGINAL's flock was released (LOCK_NB succeeds on the retained file);
  - a fresh fence then acquires.
- Clear: the absence read-back is now suspended after the delete, and the fence is still busy at that point. That kills "release between delete and read-back".
- A refused (not busy) fence gives .unavailable with zero POSTs. After the test repairs its OWN fixture, the same coordinator retries, refreshes and makes one call, so an ordinary refusal does not poison.
- The TMPDIR prefix is widened to the documented /Users/zeobuild/zeoapp/, and the redundant `catch { throw error }` is removed.
- The docs honestly defer: per-cause diagnostics with the one safe step carried to the operator UI, plus restart on poison, before any real writer; foreign-UID, directory-only CLOEXEC/O_NONBLOCK and real close-failure remain unqualified.
P3 (new): beforeNamedIdentity is a test seam on the production type's init. It's harmless while its default is a no-op and nothing outside tests constructs the fence. When the real composer lands, it must use the one-argument init. Add a source check, or make the seam internal to a test-only initializer.
Verdict: SOURCE APPROVE at b16ed838 (the a321 approval carries; the delta is test-strengthening plus a no-op seam).
For verdict/v1 I need:
(1) your full make verify receipt at EXACT b16ed838 (the a321 PASS doesn't transfer to a moved head);
(2) the PR actually READY (live draft=false), with the head unchanged.
Send both and I'll gate on the live head and issue it.
