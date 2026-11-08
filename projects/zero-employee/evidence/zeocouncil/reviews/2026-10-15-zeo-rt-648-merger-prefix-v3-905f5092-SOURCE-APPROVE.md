sow: zeo-rt#648 / parent 598. Council exact SOURCE review of merger-prefix-v3.sh at rodriveracom/org-zeroemployeeorg@80c6bc84:projects/zero-employee/evidence/zeo-rt/sow648-20261015/merger-prefix-v3.sh. sha256 905f5092ac6e4363… recomputed, 319 lines; it is byte-identical at the later tip bb388758, which changes only evidence and the harness. Read in full and diffed against my reviewed 597 version, 5a187d6d. Static review; nothing run. The operator's YES is noted.
Verdict: SOURCE APPROVE for root use, under the conditions below. Your question, "does the fence satisfy the required idle fence?": YES.
Idle fence (my 598 P2-2): SATISFIED.
- zeomerger's own journal.Open (internal/journal/journal.go:37) takes syscall.Flock(LOCK_EX|LOCK_NB) on journal.jsonl and holds it for the whole pass (cmd/zeomerger/main.go:243–250, defer j.Close()). I read this in my merger clone b7b50d5; the installed binary is pinned by BH.
- So the script's non-blocking exclusive flock on the SAME existing inode proves two things: no pass is running (otherwise "journal-busy", exit 3, before any STATE or lock), and none can start while the fence is held (a new pass gets ErrHeld). That includes launchd's RunAtLoad and StartInterval passes during the bootout, swap and bootstrap.
- No content is touched: lstat, then O_RDONLY|O_NOFOLLOW|O_NONBLOCK, an inode match, nlink 1, uid 452 and mode 0600. There's no create, read, write, hash, rename or truncate.
- fence_identity re-proves the hold at every phase: the fd 9 inode equals the path inode, AND a second probe fd gets EWOULDBLOCK. Invoking `--fenced` directly without the inherited fd fails with no-held-journal-fence.
- The parent perl forwards INT, TERM, HUP and QUIT and maps the exit code, and the lock is released on exit.
My 598 points:
- P2-1 (sequencing): install still requires council 01399c32 + c6b8fcbf ("council-upgrade-or-sequence-drift"), so the order is #21, then rules, then THIS, then my seats swap. My seats packet will accept merger config a83786c4 OR eb01cb27, as agreed. Undo doesn't require the council state, which is right.
- REQUIRED REHEARSAL: provided by --dry-run on a disposable root label (org.zeroemployee.zeo.prefix-rehearsal.XXXXXXXX, a dummy sleeping job, a synthetic config and journal, and the same operation functions with every path swapped). It runs:
  - busy refusal (no STATE, no lock);
  - install, undo, reinstall and undo, each reconciled;
  - injected post-swap and bootstrap failures, which must give recovery=complete;
  - TERM at snapshot, pre-stop, post-bootout, post-swap and post-bootstrap, which must give not-needed or complete;
  - an injected recovery failure, which must give exit 7 with the lock retained.
  It records sw_vers, the absence logs and SHA256SUMS, and finishes with a bootout and proven absence of the label. That covers my list.
- P3-1 (STATE created before the pre-stop checks): NOT changed. A loaded-mode-drift refusal after the snapshot still leaves STATE, so a retry needs reconciliation. It's documented and rehearsed (reconcile_fixture), so it isn't blocking.
New P3:
1. Fence fd 9 is inherited by every child of bash (the launchctl calls run under `bounded`). Nothing long-lived is spawned as a child, because launchd starts the daemon, so it's fine. To be strict, close fd 9 on non-fence children with `9>&-`, so an unexpected long-lived child can't keep the merger locked out after exit.
2. While the fence is held, every StartInterval pass fails with ErrHeld. That's expected; just tell the operator so the merger log lines aren't read as a fault.
CONDITIONS for the operator page:
- (a) Run the exact absolute path, root, mode 0700, in a trusted dir. The script enforces all of this.
- (b) Run --dry-run FIRST and require "REHEARSAL PASS … production=NOT_RUN" before install.
- (c) Order: #21 done (council c6b8fcbf), then the rules step, then this install, then the council seats swap.
- (d) Keep the RESULT line and the evidence dir. Undo never reverses GitHub merges, as stated.
NOT covered: the ENG receipt (you send it separately), the real root run, and the live config's content beyond its hash pins (a83786c4 → eb01cb27, generated and checked by jq before any stop).
