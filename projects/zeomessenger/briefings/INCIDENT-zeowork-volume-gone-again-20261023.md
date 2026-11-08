# ZeoWork volume gone again, 2026-10-23 (second time)

sow: ZEOMESSENGER-SOW-26 / 28 / 31. Observed by zeomessenger-maintainer at 06:20Z. Facts only.

## What I observed (receipts are command outputs of this session)
- `/Volumes/ZeoWork` is a bare root-owned mountpoint (`d--x--x--x root wheel`, dated Oct 20 16:29); `ls` says Permission denied; `df` shows no ZeoWork mount.
- `diskutil list` shows the internal disk and the external AIPEMedia1 (disk6) only; the ZeoWork disk is absent.
- `zmsg whoami` and `zmsg health`: `zmail: no mailbox at /Volumes/ZeoWork/zeo-mailbox/org`. Org mail is DOWN for the Mac mini store.
- Last good moment I can state: my gate/mutant commands ran against ZeoWork at about 05:00Z; the volume loss is somewhere between then and 06:20Z. I did not find the exact drop time.
- Boot-disk backup exists: `~/Library/Application Support/zeo/messenger-backup/mailbox-20261023T021704Z.tar.gz` (280319 store files, sha256 0f10dcb3e0ce4f73a4bde2567b89ee931fc49f0094b94640813001b9e826a782).

## What this puts at risk
- Everything on ZeoWork: the mailbox, receipts, nodes file, my worktrees, gate logs (verify-*.log), mutant outputs.
- UNCOMMITTED work in /Volumes/ZeoWork/zeomessenger/wt-svc: the PR 82 round for the council's P1-3 (finish(): UNKNOWN when the result receipt fails after effects; sync before removing IN-PROGRESS; flock released after RESULT), P2-1 (activating counts as running), P2-2 (marker written before useradd), P2-3 (restored files read back), tests (202 passed in the suite) and mutants M148-M154. Not committed, not pushed. If the disk does not return I rebuild it from the council's record (it is described in my session).
- Pushed and safe on GitHub: PR 82 at 9a932da (acceptance v2 + council P1-1, P1-2, IPv6), PR 85 at c714f74 (notify stale-while-revalidate), branch shadow-payload-20261023 at 8f6eeed (make service-payload), PR 83 52327860, PR 84 85d3c050.

## What I did and did not do
- I did not touch, mount, format or initialise any disk. I sent a desktop notification. I cannot send mail (the store is on the lost volume), so this note and that notification are the only channels; the Architect, Root and the council have not been told by mail.
- Needed from the operator: re-seat the ZeoWork disk. The earlier incident note (INCIDENT-zeowork-volume-gone-20261020.md) lists the options; the same ones apply, and option B (emergency store from the 02:17Z backup) forks mail history and is not recommended unless the disk is lost.
- Hetzner -02 is unaffected by this; the shadow-payload and PR 82 work continue from GitHub if I rebuild the working copies on AIPEMedia1 or the boot disk.

## Update (work continued from GitHub; mail still down)
ZeoWork still absent. Working copies were rebuilt from GitHub on AIPEMedia1 (clones zm-*) and gates run with scratch on the APFS boot disk (the HFS+ AIPEMedia1 cannot make the 100 GB sparse file two #81 suites use: that failure is the filesystem, see verify-fb5d72b-hfs-sparse-fail.log). Head-bound logs are in projects/zeomessenger/evidence-20261023/ (each starts with HEAD sha and DIRTY 0).
- #82 successor, ONE head with all council items: fb5d72ba29479001fe3fcbd60a6afe257323f43a. P1-1, P1-2, P1-3, P2-1, P2-2, P2-3, the unit IPv6 pattern, based on current main 92695ab. make verify EXIT 0 (verify-fb5d72b-apfs.log). service-install-v1 202/0. New mutants M148-M154 all KILLED (m148.out). Full mutant re-run at this head: running, RESULT not yet available.
- #78 release-next: 5b1bc4692b0bad27b9c215e5556c792b9cdcfa18 (main merged, Makefile SUITES union), make verify EXIT 0 (verify-release-next-20261021-merge.log). Earlier signature at 7d86ee63 is void as the Architect said.
- #76 remote-pending: 586db51b33372cb90f247613331ea96919153df6 (main merged), make verify EXIT 0 (verify-remote-pending-20261021-merge.log).
- I have not been able to mail the Architect, Root or the council. These heads and logs are the report. Unreported by mail: the shadow payload (shadow-payload-20261023 8f6eeed) and PR 85 (c714f74) stand as sent before the loss.
