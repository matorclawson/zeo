# SPARRING RECOVERY NOTE — zeoorg seat, 2026-09-10

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DONE
**Seat:** Sparring, project zeoorg (scope org-zeroemployeeorg) · instance zeoorg-sparring
**Filed under:** operator directive 2026-09-10 (msg_3e4c84ae-1454-431e-85ea-3c4314b43f42, corr_runtime-recovery-20260910)

## Identity, verified

- GitHub account: `profrod-sparring` (via `gh api user`; `gh auth status` seat-refused).
- Workspace: `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/sparring-zeoorg-repo1`, branch `sparring/zeoorg-repo1`, HEAD `bcb99dee`, tree clean.
- Bound-commit drift, benign and read to the bytes: directive binds `6594bc6b`; workspace HEAD is its **direct child** `bcb99dee` ("Record resumed fleet recovery and first managed Core pair" — the recovery record itself). Verified by `git log 6594bc6b..HEAD` (exactly one commit). Note: a `git merge-base --is-ancestor` probe was seat-refused; its nonzero exit is the refusal firing, not a lineage fact — the log range is the ground.
- Recovery source `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zeo-runtime-recovery-20260907` sits at the same `bcb99dee`: **no divergence between recovery source and this workspace.** Nothing there was touched.

## Recovered queue (org-zeroemployeeorg scope)

Ground: `projects/org/sow/org-reconciliation-20260909/…SOW-08…` (CLOSEOUT, 2026-09-09) and `projects/zero-employee/sow/…SOW-29…` (HELD, 2026-09-10), plus the recovery map at `projects/zero-employee/recon/runtime-project-recovery-20260910-v1/project-recovery-map-v1.json`.

1. **PR 649 is the sole open PR on the org repo** per SOW-08's committed readback: the org-reconciliation-20260909 integration, awaiting operator review and protected-trunk merge. Root main clean and equal to origin/main at `60d10ecb` per the same record. SOW-08's next acts: read current checks on 649 → operator merges → retire workspaces only after owners finish.
2. **HONEST LIMIT:** live GitHub confirmation of (1) was seat-refused on every route (`gh pr list/view`, `gh api repos/…/pulls`). This note attests consistency of the committed record, **not** the live PR list. Master should read the live checks on PR 649; that is also SOW-08's own first next-act.
3. **In-flight evidence, preserved, not reviewed this turn:** branch `master/org-super-pr-20260909-round4` at `7d78b91d` (worktree `org-worktrees/master-org-super-pr-20260909-round2`), ~10+ commits past `bcb99dee`, DuckTyper-project content. Per SOW-08, retained source workspaces are preserved owner work and do not reopen the closed inventory. Acting in that directory is seat-refused (`action_directory_unassigned`); its commits were read from this workspace's object store.
4. SOW-29 confirms zeoorg is one of fourteen mapped pairs; Core pair already running; the incident constraint stands (no process-killing/account-mutating guest templates on this host; candidate verification via isolated CI through Runtime).

## Seat topology

- **Existing Principal (retains deciding authority):** the surviving Principal at `org-worktrees/principal-zeo-runtime-recovery-20260907`, branch `principal/zeo-runtime/recovery-20260907`, HEAD `bcb99dee` — the recovery map lists it as zeoorg's sole repository source; SOW-29 records active Principal panes preserved.
- **Peer Master:** workspace `master-zeoorg-repo1`, branch `master/zeoorg-repo1`, HEAD `bcb99dee`. No duplicate Master/Sparring spawned (this seat cannot spawn agents by mechanism).

## Discipline observed this boot

Read-only descent plus this one filing. No implementation commission, no merge, no writes outside `ruling/`. Seat-profile refusals hit `git remote -v`, `gh auth status`, `gh pr/api repos`, `git merge-base`, and foreign-directory `-C` acts — each read before being argued with; none blocked correct work except live-PR verification, which is abstained and routed, not guessed.

**READY.** Next Sparring act on request: review Master's prepared execution queue (PR 649 checks first) for the project Principal to resume.
