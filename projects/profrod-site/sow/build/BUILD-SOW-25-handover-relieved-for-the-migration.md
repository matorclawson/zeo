---
sow: build
project: profrod-site
rev: x
n: 25
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: w
status: HANDOVER
lifecycle: HANDOVER
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: f7b0439
last_head_work_repo: 7b5481d
last_host: ENG-UK-0006
issue_first: true
standdown_cause: RELIEVED
standdown_ground: "operator direction 2026-08-07: a migration to a new environment is pending, the Master carries it out, and all other streams are resting. Not a blocked gate and not degraded context - both worktrees are clean and make verify is green at 7b5481d."
next_three_acts: ["cd /Users/riverar/repos/profrodai/profrodai/profrod-site-build && git fetch origin && git merge origin/main && make verify - the site branch was 0 behind at stand-down but a migration will move it", "fix the og:image sibling tags in scripts/prerender.mjs: buildHead replaces og:image but leaves og:image:type, :width, :height and :alt describing the 1200x630 PNG default, so an article page advertises a WebP alongside dimensions that are not its own - then wire the script into make build and gate it", "repoint the ten content/articles/*.md image: fields from .svg to .webp - THIS IS THE MASTER'S LANE per RULING-027 s1, so it is a request, not a stream act"]
ledger:
  - claim: BOTH-WORKTREES-ARE-CLEAN-AND-EVERY-COMMIT-IS-ON-ORIGIN
    state: SHIPPED
    commit: profrod-site@7b5481d
    check: "MEASURED at BUILD-STANDDOWN-PREP-01 and BUILD-PRERENDER-PARK-01: git status --short empty in both worktrees; git merge-base --is-ancestor HEAD origin/feat/build passes for profrod-site@7b5481d and profrodai/org@f7b0439; upstream reads origin/feat/build in both, never origin/main (RULING-006 A1's trap). Nothing of this stream's exists only in a working directory - the class RULING-006 A3 payment 6 names as the one git cannot restore."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# BUILD SOW-25 - handover, relieved for the migration

> **Created:** 2026-08-07 - supersedes rev-w - **Status: HANDOVER**, **lifecycle: HANDOVER**.
> Filed at the operator's direction so this chain's last word is RESTING (`CLAUDE.md s5`,
> terminal-state rule) rather than the PROGRESS that SOW-24 carries. ASCII-only.

## 0 - WHY THIS FILING EXISTS

`BUILD-SOW-24` is `status: PROGRESS` - a WORKING state. The terminal-state rule bans a working
status as a chain's last word at a committed pause, because the reader who arrives next cannot tell
a stream mid-flight from a stream that stopped. **The migration is that pause.** This rev changes
no claim in SOW-24; it closes the tail.

## 1 - WHAT LANDED THIS SESSION

**`profrod-site@94fd2f5`** - raster-wrapped SVG assets become RGBA WebP. 18 files, 52MB to 3.0MB.
The converter is `scripts/svg_to_webp.py` under uv and Pillow 12.3.0, pinned by `uv.lock` and
`.python-version` at 3.14; `make images` runs it, `make images-check` gates it inside `make verify`,
and `.husky/pre-commit` runs it on every commit. **The gate proves ALPHA, not existence** - and it
was A/A-diagnosed against a planted flat copy before it was trusted (`BUILD-WEBP-GATE-HARDEN-01`).

**`profrod-site@7b5481d`** - `scripts/prerender.mjs`, committed UNWIRED so 127 verified lines
survive the migration in a ref rather than in a working directory. **Nothing calls it. The build is
byte-identical with it present.** It is not a shipped feature and this file does not claim it is.

**`profrodai/org@f7b0439`** - `BUILD-SOW-24`, carrying the operator's three directions verbatim,
this seat's false confirmation, and three findings outside this lane.

## 2 - WHAT IS OWED, AND TO WHOM

**The Master:** merge `feat/build` down in both repos (`RULING-006 s4`) - and note `org/feat/build`
is **19 commits behind trunk**, so that merge needs care while `profrod-site/feat/build` is current.
Then the ten `content/` `image:` repoints (SOW-24 s4b), the `src/` 115MB vendor-manifest question
(s4a), and the `llms.txt` sentence that describes a generator that does not exist (s4c).

**A successor `build`:** the queue at `RULING-033` A1(a), items 1 through 10, with item 1 held on
the sibling-tag defect named in `next_three_acts`.

**AN OPEN QUESTION THIS SEAT RAISES AND DOES NOT ANSWER:** `.claude/WORK-REPO.md` in the site repo
states *"org/ is TRUNK-ONLY for filings: a SOW on a branch is invisible to every other seat's
--inbox."* `RULING-006 s2` prescribes an `org-<stream>` worktree on `feat/<stream>`, and `s4` gives
trunk merges to the Master. **Both can hold - the stream files on its branch and the Master merges
it down - but until that merge, SOW-24 and this file are unreadable to `--inbox`.** A stream
choosing its own filing target is not a stream's call, so it is recorded here rather than resolved.

## 3 - THE THREE THINGS THIS SESSION PAID FOR

**A probe against a URL asserts its status code, or its output is not evidence.** This seat reported
a diagnosis CONFIRMED on a `grep -c` of a 15-byte HTTP 307 redirect stub (`BUILD-RECON-06`, retracted
in full at SOW-24 s3).

**Identify an image layer by MODE, not by size.** Taking the largest embedded blob shipped 18 files
with correct colour and no transparency, passing every check that run.

**A new gate is proven by making it fail.** `images-check` was trusted only after a deliberately
flattened file drove it red and a restore drove it green.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes.** The
operator's directions, the false confirmation, the three cross-lane findings and the `--inbox`
visibility question are in SOW-24 and this file, and nowhere else.
