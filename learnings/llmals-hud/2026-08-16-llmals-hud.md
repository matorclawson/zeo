- date: 2026-08-16
  stream: llmals-hud
  sow-ref: llmals-hud-SOW-58-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A HELD (RESTING) chain can be silently reopened by a design-memo filed
    directly by the operator, carrying placeholder identity fields ("resolve
    live") and a WORKING status, without any agent boot session. The board's
    "latest" tooling does not distinguish this from an ordinary revision, so
    a chain can read RESTING to the board while its true supersedes-chain
    tail is a live, unexecuted plan.
  ground: >
    LLMALS-HUD-SOW-18-self-correction-guard-and-fingerprint.md is HELD
    (RESTING); "LLMaLS-HUD SOW-19 ... .md" supersedes it, status DESIGN,
    authored 2026-08-10, filed to the repo 2026-08-15 (commit c415de1) with
    sow_worktree/work_worktree/last_host all literal "<resolve live>" strings.

- date: 2026-08-16
  stream: llmals-hud
  sow-ref: llmals-hud-SOW-58-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    `zeo --locate <stream>` can report "latest" by the highest `n:` value on
    disk rather than by walking `supersedes:` pointers, so a file renamed to
    a high `n:` during a schema migration (--promote) can outrank a
    chronologically and logically later file with a lower `n:`, mis-pointing
    "next n"/"latest status" at a mid-chain file instead of the true tail.
  ground: >
    `zeo --locate llmals-hud` reports latest=llmals-hud-SOW-57 (n:57,
    2026-07-14, promoted from LLMALS-HUD-SOW-13-e2-port-plan.md) while the
    true supersedes-chain tail is SOW-19 (n:19, supersedes SOW-18 n:18) —
    confirmed by grep -H '^supersedes:' on both files. Same defect class as
    the hud-recovery batch's zeo --locate bug this session.
