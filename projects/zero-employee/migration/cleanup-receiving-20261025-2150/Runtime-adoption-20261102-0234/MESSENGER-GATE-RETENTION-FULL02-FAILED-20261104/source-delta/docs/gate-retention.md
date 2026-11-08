# ENG gate worktree retention

`scripts/eng-gate.sh` starts a short background retention pass on startup and
again after its final `EXIT` line. A valid `ZMAIL_INSTANCE` and a worktree inside
that seat's directory are required. Without them the existing gate runs as
before. Registration and retention logs live in the sibling
`.eng-gate-evidence-<seat>/`, never in the hashed source or `gate.log`.

Registration requires the full `.head`, matching `HEAD_AFTER`, `DIRTY no`, and
a terminal `EXIT`. It saves a byte-exact receipt and a source fingerprint. No
unregistered tree is removed. The helper never changes `started-*`, `slot-*`,
mail, claims, deployed helpers, or running jobs.

The optional `ZEO_GATE_PR_REPO=owner/repo` and `ZEO_GATE_PR_NUMBER=123` bind a
PR. Before 48 hours the API must positively report a merge of the recorded head.
Closed unmerged and force-pushed PRs keep the 48-hour rule. After 48 hours a
terminal tree is eligible independently of PR status. A changed source, receipt,
head, inode, owner or symlink retains the tree. Live or unknown `lsof` inspection
and start/slot markers also retain it. The single known ENG warning for the inaccessible zeobuild MetalToolchain mount is accepted only in its exact form and outside that filesystem; other warnings retain custody.

Before removing a tree, retain its receipt, JSON/log/output files, `FULLGATE*`
and `SHA256*` in a sibling archive and re-read every archived digest, including
the original receipt SHA256. Recheck process absence immediately before removal.
A durable `.deleting` record precedes deletion; interrupted deletion is never
automatically resumed. The evidence remains for manual reconciliation.

Background work has a three-second process alarm and two-second sweep budget.
It does not wait in the gate's foreground or affect its exit status. A partial
archive never permits removal. Errors go only to the separate retention log;
that log retains one previous generation after 64 KiB.

A maintainer can invoke a bounded pass explicitly:

```
/usr/bin/python3 -I -S -B scripts/gate-retention.py sweep \
  --root /path/to/zeo-rt/.eng-gate-evidence-zeo-rt --seat zeo-rt --budget 30
```

The existing scheduler may use that same command. This PR creates no daemon,
LaunchAgent or timer: a tree that reaches 48 hours while the lane is idle waits
for the next wrapper start or explicit scheduler pass. Adoption of a periodic
scheduler call is separate from source merge. Existing pinned launchers and
pre-existing unregistered worktrees are unchanged.
