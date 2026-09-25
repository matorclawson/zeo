**Release 0.13.0, the first cut with `zeo release cut` (ZEO-RT-SOW-33).**

- **What it contains:** 225 release fragments since 0.12.0 (2026-08-31), which become the `## [0.13.0]` CHANGELOG section: 208 entries under Breaking, Added and Fixed. no-user-change fragments are left out.
- **The fragments** move to `.release/released/0.13.0/`, so git shows renames and nothing is deleted.
- **The version:** `cmd/zeo/VERSION` was already 0.13.0. The binary has reported that version since before it was ever released.
- **One small fix is included:** fragment summaries are read cleanly whatever their shape (a `summary:` key, a heading, or `---` front matter). The first cut produced raw-markup lines, which is why this is here.

**Why this merge matters beyond the version.** #156 and #157 were merged past failing checks: the first by a ruleset bypass during the org CI outage, the second while Woodpecker's clone credential was lost. By design, neither self-deploys. This PR, merged normally once it is approved and green, is the first deployable merge that contains them. So deploy-watch installs all of it to the six jobs, draining each worker, as version 0.13.0. Each deploy records `0.13.0+<revision>`.

**After merge:** ZEO-RT runs `zeo release tag --version 0.13.0 --commit <merge>`. The tag `v0.13.0` never moves.

**Qualification:** an isolated zeoci run PASSED on this exact head `42e77b39` (base `a58ecde9`), 2026-09-24T20:01:22Z to 20:13:54Z:
- request `90760668e904f2e33051a88c5ecf5fff11007e531f994a934dc33ef5e18e2610`;
- log `2f2ea47b…`, `make verify GREEN`;
- `internal/releasecut` ×5.

The branch was published through `zeo publish`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
