`zeo mirror refresh|verify`: a git mirror that never loses a commit (R-36b fork mirrors, and the history half of R-36k's gold mirror; ZEO-RT-SOW-42).

- **`zeo mirror refresh --source URL --dest DIR [--journal FILE]`**
  - fetches the source's branches and tags into a staging namespace first;
  - keeps the old commit of any ref the source **force-moved**, under `refs/zeo-preserved/<stamp>/`;
  - keeps any ref the source **deleted**, and reports it;
  - runs `git fsck --connectivity-only`;
  - appends one journal line: counts, updated, preserved, deleted at source, and the sha256 of all refs.

  The first refresh creates the bare mirror.
- **`zeo mirror verify --dest DIR --scratch DIR`** restores the mirror into an absent scratch directory and checks every branch and tag arrived with the same commit.
- **Tests:** local repositories cover fast-forward, force-push, deletion at the source, the journal, restore, and an unreachable source.
- **Smoke test:** read-only against `rodriveracom/zeonewsroom`. The refresh and the restore matched GitHub (1 branch, 0 tags).

The gold mirror's API side (rulesets, settings, threads) waits for the read-only mirror App and R-36j item 7. This PR is only the git history part.

**Gate on zeoci:** PASSED, request `41bcfe9a…`, log `1a2eff13…`, `make verify` GREEN, retired and published.

Merging is the operator's act (auto-merge).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
