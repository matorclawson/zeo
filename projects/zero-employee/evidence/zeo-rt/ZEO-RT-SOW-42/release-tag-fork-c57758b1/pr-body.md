R-36l (R-36 amendment 2/3): no automated identity tags gold. `zeo release tag` now tags the fork only (ZEO-RT-SOW-42).

- **`--fork REMOTE`** is required and receives the tag. **`--gold`** (default `origin`) is only fetched.
- **The commit must be:**
  - on gold's `main`, so a commit that exists only on the fork is never tagged;
  - on the fork's `main`, so gold's merge has been brought back (R-36f);
  - carrying that `cmd/zeo/VERSION` and its CHANGELOG section.
- **Refused:** a fork that is the same repository as gold, in any URL spelling (SSH, HTTPS, case, `.git`, trailing slash). Also the old `--remote`, which pushed to gold (`release.remote_retired`).
- **Tests:** real local repositories for gold and the fork. The tag lands on the fork, and gold stays untagged. Five refusals, and the URL comparison, are tested.
- **Docs:** `docs/operations/deploy-and-release.md` is updated. The release fragment is `breaking`, because the old flag is removed.

**Gate on zeoci:** PASSED, request `5b57ce16…`, log `9df9605e…`, `make verify` GREEN, retired and published.

v0.13.0 stays held until zero-employee's fork exists (R-36l). Merging is the operator's act (auto-merge).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
