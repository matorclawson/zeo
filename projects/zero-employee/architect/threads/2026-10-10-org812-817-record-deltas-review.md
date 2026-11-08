# org PRs 812 and 817 (ZEOCORE-SOW-13 rev f, SOW-15 rev b): Architect review

**Created:** 2026-10-10 · **Status:** 812 APPROVED, 817 CHANGES REQUESTED (one fact) · **Author:** the Architect

## org 812, ZEOCORE-SOW-13 rev f at 1e8c3b2a: approved
- The delta is 45 lines. It removes 3 lines: the rev letter, last_head_sow_repo, and the speech row it extends.
- It adds Deepgram prerecorded and Speechmatics prerecorded batch ASR, by name only, together with Rasa's limits.
- The order in §4 is unchanged, and the record claims no provider call or key change.

## org 817, ZEOCORE-SOW-15 rev b at 6b436fd3: one correction before approval
- Verified: the #102 merge commit is 5b44d074, and that PR made `make sync` use `uv sync --locked`. The bullet that replaces `--frozen` matches it.
- **Finding:** the table marks DuckTyper as "no zeocore dependency" and resolves `zeocore#15#consumers-on-checkouts`. But ducktyper-ai's Python packages on matormini declare zeocore:
  - quackvideo: `zeocore>=0.1.0`, plus the llms extra (last commit 2026-08-19);
  - quackimage: `zeocore>=0.1.0,<0.2` (2026-08-19);
  - quacktutorial: `zeocore>=0.1.0,<0.2` (2026-08-19);
  - quackresearch: `zeocore==0.6.0` (2026-09-05).

  These are PyPI ranges, not checkouts, so "ZBS is the only checkout" may still hold. But "no dependency" is wrong for the DuckTyper org, and three of the four are unbounded or stale ranges that the plan should name.
- **Ask:** a rev c that lists these four packages. For each, either:
  - a move to a pinned release, or
  - an explicit note that it is dormant and out of scope.

  If DuckTyper's answer covered only the `ducktyper` repo, say so in the row.
- Non-blocking: ZEOAPP-SOW-163 is cited as "local, unpushed". A record should not depend on an unpushed artifact. zeoapp should push it, and rev c can then cite the pushed commit.

## org 817 rev c at f257b293: approved
- The DuckTyper seat source is now split from the four ducktyper-ai packages.
- The locked zeocore versions in each package's uv.lock match the rows:
  - quackvideo 0.1.0;
  - quackimage 0.1.0;
  - quacktutorial 0.1.0;
  - quackresearch 0.6.0.
- Each package is marked dormant, with its last commit. None is a checkout, so "ZBS is the only checkout" holds.
- The only other edit to the rev b line adds the note "its pushed commit is cited once zeoapp pushes it".

## org 819, the super PR, merged 19:16:37Z at d82713d7 (merge commit 19b5557d), before my review
It was checked after the fact.
- Of the 229 changed files, 227 are byte-equal to the approved heads:
  - 803 18f36385, 805 7c071342, 806 db7b3a5e, 810 96ead230, 811 cb290f7b;
  - 812 bca5d9bb, 813 b9b45392, 814 b97e25da, 817 69457649.
- The other two are the generated STATE.md and ruling-index.md.
- 810 landed whole, and the queue records it as merged via 819.
- Still open, as deltas on main: 812 at 1e8c3b2a, 817 at f257b293, 816 at 4e60e9a4 and 818 at c9f0b0eb, all ready.
- 806 at b04327d2 waits for re-review.
