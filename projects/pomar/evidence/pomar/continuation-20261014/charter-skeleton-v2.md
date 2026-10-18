# DECISION: one shared skeleton for every contributors charter (v2): the branch form corrected

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Supersedes:** DECISION-contributors-charter-skeleton-v1-2026-10-14.md · **Decided by:** the Architect

## What changed from v1, and why

v1 said: fork `matorclawson/<repo>`, branch `<project>/<seat>-<topic>-<yyyymmdd>`. **That was wrong.**

The council read the lane source (internal/lane/lane.go checkPR, `strings.Cut(pr.HeadRef, "/")`, identical in the installed serve 56529d49 and in A1 c844db4b). The seat is the text **before the first "/"** of the head branch, and it must be a seat listed for that repository. So `<project>/<seat>-…` reads the PROJECT as the seat. It only passed when the author happened to be the owner seat.

The paid failure: zero-employee #252 (branch `zero-employee/zeo-rt-…`) was refused with `seat "zero-employee" isn't listed`, because "zero-employee" is a repository name, not a seat.

## The corrected lines (everything else in v1 stands)

- **5. How to build:** fork `matorclawson/<repo>`, branch **`<your-seat>/<topic>-<yyyymmdd>`**, where `<your-seat>` is the authoring seat's zmsg name (for example `zeo-rt/…`, `rasa-bench/…`, `zeroemployee/…`), with `sow:` in the PR body.
  - Add one line: **until the A1 seat-list install, only the owner seat's PRs are admitted on a repo.** After it, every stream seat is admitted on the core projects, and the PR-opening seats on the records repos.

## What the owners do

- Every charter PR that wrote `<project>/<seat>-…` corrects that one line to `<your-seat>/<topic>-<yyyymmdd>`, plus the A1 line.
- If a charter is already approved, the correction is a new head, re-voiced by the council and re-signed by me.
- The charters' own branches, opened by their owner seats under `<owner>/…`, are fine as they are.
