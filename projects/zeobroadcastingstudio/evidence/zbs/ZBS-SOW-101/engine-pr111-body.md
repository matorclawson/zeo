**DRAFT until assets #9 merges** (r18 §1: content first). Then this PR pins assets #9's merge commit in `CONTENT.lock`, re-runs `make verify`, and is marked ready. Its first line will then say "this engine PR only".

`scripts/authoring/router-class.py` generates the ITAM class of 2026-10-15, "Which tool does Lucy need?". It writes `profrod/2026-10-15-which-tool-lucy` (30 cards), the episode brief and the class sheet into `CONTENT_DIR`, through `destination.mjs`, like the other generators. The content it wrote is rodriveracom/zeobroadcastingstudio-assets#9.

**Checks, with `CONTENT_DIR` at assets #9's head `d388b6e`:**
- `make verify` exits 0, and 283 + 2 tests pass;
- `content:lint` finds 0 errors and 0 warnings;
- `content:market` finds 0 issues;
- rendered review: 30 cues and 60 phone states with 0 findings; brand review 0 issues; every reveal step inspected at 1080p.

The details and the r18 §2 evidence rules are in assets #9.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
