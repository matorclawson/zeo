**ZEO-RT's gaps, agreed in section 4 of the elders' ruling of 2026-09-27 17:21Z:** a start's source is settled before admission, its reachability is recorded, `source.json` gets the base SHA, and a log is checked against its result.

**1. Named refusals, before capacity is claimed.** The source is settled first, under the sync lock:
- the mirror is synced, when the manager syncs its own;
- the commit is pinned;
- reachability is judged at that sync.

A start that fails is refused (503) with one of two separate reasons, and nothing is created:
- **`mirror-unavailable`:** the mirror can't be synced, or isn't there;
- **`commit-unknown`:** the mirror doesn't have the commit, or doesn't reach it.

**2. Reachable, not just present:**
- **A head** must be reachable from a synced branch or pull request (`refs/heads/*`, `refs/pull/*`). A ref given as a raw SHA counts as a head.
- **A base** must be in its branch's history: `Source.Base`, default `main`.
- **The record:** the refs that reached the commits are recorded **with their tips at that sync** (up to 8, plus the total count). This goes in the entry, `source.json` and the signed result (`reach`), so a ref that moves later doesn't change what was accepted.
- **New in the mirror package:** `ErrNoMirror`, `ErrUnknownCommit`, `Reach` and `Reachable`.

**3. `source.json`:** a head-and-base start records the `base_sha` it named, not `"base": "main"`.

**4. `pomar attempt log`:**
- **What the log is checked against:** the served bytes are checked against the **`output_log` of the attempt's result document**, and are refused if their size or sha256 differs.
- **Signature:** with `-public-key`, the result's signature is verified first. Without it, the tool says the signature wasn't checked.
- **What it no longer trusts:** the log response's own `X-Pomar-Sha256` header. A header travels with the bytes it describes, so it proves nothing about them.

**Tests:**
- **`internal/mirror`:** before any sync, `ErrNoMirror`. A pull request's head on no branch is reached, and its ref and tip are recorded. A commit reached by three refs records all three. Each of these is refused with `ErrUnknownCommit`: a missing commit, a commit in the mirror that nothing reaches, a base not in `main`'s history, and a base on a branch the mirror lacks. The recorded refs are capped at 8, and the count is kept.
- **`internal/manager`, on a host with no free slot:**
  - refused before admission with `mirror-unavailable`: a mirror that can't be synced;
  - refused before admission with `commit-unknown`: a missing ref, a missing SHA, an unreached raw-SHA ref, an unreached head, and a base off `main`;
  - reaching admission (`cpu-slots`): a reachable pull request head, and a SHA in `main`'s history;
  - no refused start creates an entry;
  - `source.json` records `base_sha` for head-and-base starts, and `base` only for a branch with `git`.
- **The log:** checked with the pinned key; refused with another key; and refused when the served bytes and their header agree with each other but not with the signed result.

**Run on this host,** on the development manager built from this branch (then restored), against a real mirror:
- refused `commit-unknown`: an unknown head, and a base not in `main`'s history;
- refused `mirror-unavailable`: a mirror that isn't there;
- a real pull request's head against `main`: admitted, exited 0, and the guest saw the same changed files as the host. `reach` and `base_sha` are in `source.json` and the result;
- `attempt log`: checked against the result's `output_log`.

**Verified:** `make verify` on the committed head `3236b99`, with the hygiene deny-list: GREEN.

**Merged with `main` (after #34–#36) at `4587e0a`**, `make verify` GREEN. Both conflicts were two additions at one place, and both were kept. One change came with it: **a start while draining is now refused as `draining` before any fetch**, so settling the source never runs during a drain. The check under the admission lock still decides, and the test for it names an unsyncable mirror and gets `draining`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
