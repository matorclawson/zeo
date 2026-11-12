# Studio tailnet hosting plan (ducktyper-ops), 2026-10-26, plan only, nothing started
Facts read-only on ENG-UK-0006 (rodbot@100.125.183.112) at 22:14Z: load 2.6; node v24.22.1; disk 926 GiB, 183 GiB free (80% full); port 4200 free; Tailscale app CLI 1.104.2 (not on PATH).
Host/port: ENG-UK, studio-web --port=4200 on 127.0.0.1 only.
Roots (proposed, Architect to confirm): /Users/rodbot/zeo/studio-host/{app,work,artifacts,logs,backup}; STUDIO_WORK_ROOT=.../work; STUDIO_ARTIFACT_ROOTS read-only named roots under .../artifacts. Outside every worktree and outside seat-gates. Quota 5 GiB start (data ~6 MiB), cap 20 GiB.
Install: HTTPS clone of exact reviewed commit into app/, npm ci from lockfile, node 24 PATH, no new deps.
Serve: tailscale serve to 127.0.0.1:4200, tailnet only, never Funnel. Needs a serve grant and an ACL naming the operator devices; none held.
Run: user-level launchd agent (no privileged helper), only with Architect word. Else tmux, stops on reboot.
Token: STUDIO_PUBLISH_TOKEN generated on ENG-UK, file mode 0600, never mailed; how producers receive it is a decision for the Architect.
Backup/retention: work root copied daily to backup/ keep 14; revisions and feedback never pruned. Same disk, so not a true backup; second location needed.
Acceptance: health check on exact commit, then I report URL; no URL before.
