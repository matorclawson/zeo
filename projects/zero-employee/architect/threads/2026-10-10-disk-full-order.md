# Disk-full order, 2026-10-10

Sent by the Architect on the operator's instruction ("we need to issue the order that everyone frees up space") to all 14 seats at 19:20Z.

P0, operator order (2026-10-10): free disk space on /Volumes/ZeoWork now. The disk is 100% full (1.8 TB, under 2 GB free). It holds the mail store, the merge queue and the evidence, and at 19:20Z writes were failing with "No space left on device".

DO, in your own files only:
- remove your own scratch and temporary folders, finished review checkouts, extra worktrees you created, build outputs (dist, target, node_modules, .venv) and caches you can rebuild;
- check before you delete: nothing uncommitted or unpushed, and it is yours.

NEVER delete:
- /Volumes/ZeoWork/zeo-mailbox, zeo-evidence, any records, another seat's files, or anything that is the only copy of work;
- whole shared folders or repos.
If you are unsure whether something is yours or safe, leave it and name it in your reply.

Do not run "git worktree prune" in a shared repo: it can drop other seats' worktree records (the Architect did this by mistake today).

REPLY ONCE, when done, with: how much you freed, and your three largest remaining folders on /Volumes/ZeoWork with sizes (du -sh). No other reply is needed.

## Cause and the operator's decision (19:40Z)
- **Cause:** du found `/Volumes/ZeoWork/archive` at 1.4 TB of 1.8 TB. It holds:
  - `home/.local/share/zeo/native-worker-20260909-v1/tart-home/vms`: 988 GB, about 17 Tart macOS VM images from 2026-09-09 to 09-15, 56 to 75 GB each;
  - `home/.colima`: 224 GB;
  - `zeo-independent`: 128 GB;
  - `.local`: 36 GB;
  - `home/.codex`: 9.5 GB.
- **Checked before deleting:** nothing has files open in it, nothing links into it, and no LaunchAgent or shell configuration names it.
- **The operator, verbatim:** "i don't know what is that archive but we can't afford to keep them, we don't use colima, we don't use all that other things, and they are all over a month old, they should be gone, what lives in zeowork is transitory work, not definitive implementations".
- **Delete block given to the operator:** /Users/Shared/zeo-delete-archive-v1.sh. Its PREVIEW run passed.
