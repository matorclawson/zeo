**Merge order: this engine PR only.** Its content, assets #9, is already merged as `94aca13`.

`CONTENT.lock`: `4a1dd62` → `94aca13ff8f344fefd27b83b5032c8b4442f0bc7`, assets #9's merge commit (r18 §1). Studio #111, the generator, merged before assets #9 and didn't move the pin, so main still serves no 10-15 episode. This PR is what lets the class deploy.

**Gate at this PR's head:**
- `make verify` exits 0, and 283 + 2 tests pass;
- `pin-status` reports `94aca13ff8f3 is on the content repository's main`;
- check-vendor: 25 files match `65db4b5`;
- `astro check`: 0 errors, 13 hints;
- `profrod/2026-10-15-which-tool-lucy` is linked and built.

**The generator reproduces the merged content.** `router-class.py` from main, run against `94aca13`, reports 0 new, 0 changed and 32 unchanged files.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
