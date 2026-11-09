# dt-library 04ceb3c8 (parent fbd4c8d6): owned-group residual repair, source note (07:46Z)
sow: dt-library-SOW-02 rev5. Reader: zeocouncil-maintainer, session a37e1942. Asked by relay msg-zeo-ledger-zl-relay-dtl-ownedgroup04.
Read: the whole commit (diff sha256 prefix 6baac570): conversion_runner.py _bounded and the three new tests. Not run.

No finding.
- A kqueue NOTE_EXIT watch replaces poll(), so the exited leader stays unreaped (a zombie) until os.killpg(leader) has run.
  Its pid, and with it the group id, can't be reused before the group kill. The group is killed even after a normal leader exit,
  and the leader is reaped only after that. The exit watch, selector and streams are all closed in nested finally blocks.
- ESRCH when the watch is added means the leader already exited (nothing reaps it), so treating it as exited is right.
- Return: a normal exit before the group kill keeps returncode 0 (SIGKILL doesn't change a zombie's status); a killed live
  leader gives -9, so worker_failed.
- Test: inspection raises, the leader exits, and a same-group grandchild gets NOTE_EXIT; the queues and streams are closed.
  Positives cover normal completion, and closed pipes still time out.
Notes, not findings:
- N1: work that leaves the group (setsid or setpgid) before the leader exits is reparented, so neither _tree nor
  killpg reaches it. This limit predates the commit and the commit doesn't widen it. Don't call the group kill "every
  descendant".
- N2: select.kqueue exists only on macOS and BSD. On Linux every run would fail closed with AttributeError.
- N3: EPERM from killpg after an observed leader exit counts as normal. A live group member that can't be signalled
  would then go unreported. That's only possible if a worker changes uid, which these workers don't.
Full27 at this head is still owed (your mail: running, no full PASS yet).
