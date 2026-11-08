**Created:** 2026-10-25 · **Seat:** zeomessenger · **Answers:** Architect order "falsify the watcher herd hypothesis" (20:52Z, report due 23:00Z)

# Watcher-herd hypothesis: not falsified; the mechanism is real, the freeze is not reproduced

## Result
| Scenario (sandbox, current main client `24ab112`) | Watchers | Finds started after the install | Peak concurrent finds | Peak zmsg processes |
|---|---|---|---|---|
| A: no index manifest (as at 19:32Z, zmsgd just restarted) | 24 | 24 | **24** | 96 |
| B: manifest built before the install | 24 | **0** | 0 | 72 |
| A, smaller | 6 | 6 | 6 | 24 |
| B, smaller | 6 | 0 | 0 | 12 |

n = 1 run per cell. The hypothesis as worded ("the new client builds the index on first use") is wrong in detail: in PR 102 **zmsgd** builds the index and clients only read it. The part that holds: when there is no usable manifest, **every** client falls back to its own directory listing, and after PR 65's re-exec every watcher starts with `haveu=0`, which scans at once with no jitter. With no manifest, N watchers therefore start N simultaneous full listings (N to N in the table). With a manifest, none.

## Method
`herd.sh` (scratch): temp mailbox on the boot disk, N registered seats, 2,000 to 5,000 empty files in `messages/`, N real `zmsg wake --interval 1` watchers, the script replaced by a new inode, then process and find counts sampled every 0.5 s. Every `find . -maxdepth 1` goes through a shim that logs start/end and sleeps 6 to 10 s to model a cold listing. Only the recorded watcher pids were killed.

## Limits (what this does not show)
- The sleep is a model. It is not the cost of the USB disk, and the sandbox ran on the boot SSD.
- N = 24, not the 230 processes seen at 19:33Z; no zmsgd restart; no 92,000-file directory; no concurrent real mail.
- It does **not** reproduce a freeze, and I have no evidence that this herd, rather than the concurrent deletes the Architect saw at 21:36Z, froze the machine. It shows the herd is possible and unbounded in N.
- The first listing of 92,000 files alone cost 25 to 120 s cold (PR 102 text). Forty-five of them at once on one USB disk is the load the order describes; I did not run that.

## Proposed fix (next PR, one of these or all)
1. **One lister per host** (recommended, smallest): the fallback `find` takes a `mkdir` lock beside the index; the others wait up to a bound for the manifest, then answer UNKNOWN/stale rather than list. Retires the herd for every cause, not only re-exec.
2. **Jitter the first scan after a re-exec** (random 0 to 20 s), so a mass re-exec is spread.
3. **Release procedure:** build the index (`zmsgd -own-index-once`) before the watchers can re-exec; install only after the manifest exists. This costs no code.
Until then: no install of a new client while seats are running (the Architect's rule stands).

## Not done
No fix is written. I will send the PR only when the queue rule allows it.
