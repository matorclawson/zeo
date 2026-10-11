# Merge queue v1: the register the merger reads

**Created:** 2026-10-10 · **Status:** ACTIVE · **Owner and only writer:** the Architect
**Asked by:** the operator, 2026-10-10: "i will infact not merge, i want that we have rather the merging app that we discussed ... you need to build a queue and register of which prs are ready for merging, etc such that later another process can read from it and execute". Until the merger exists, approved PRs accumulate here. Nobody merges by hand.
**Related:** RULING-467 amendment 3 r9, records/zeo-ledger `4e8ed3185`, sha256 `2d131161…0c58`, not yet signed. That ruling makes the `architect/approve` commit status the trigger; this register is the same approval in a file.

## Files

| File | What |
|---|---|
| `events-v1.jsonl` | The register. Append-only: one JSON object per line, never edited, never removed. |
| `queue-v1.sh` | The only writer. `ready`, `hold`, `withdraw` and `merged` append; `view` and `check` only read. |
| `QUEUE-SPEC-v1.md` | This contract. A change to it is a new file, `QUEUE-SPEC-v2.md`. |

## Events

All events carry `v: 1`, `event`, `time` (UTC), `repo` (`owner/name`) and `pr`. **The state of a PR is its LAST event.**

| event | Extra fields | Meaning |
|---|---|---|
| `ready` | `repo_id`, `head` (full 40-character sha), `head_ref`, `base_ref`, `base_sha_at_review`, `author_seat`, `after` (list of `owner/repo#N`), `receipt_id`, `approved_by`, `evidence`, `note` | The Architect reviewed exactly `head` and approves merging it into `base_ref`. |
| `held` | `head`, `reason` | Approved, but must not merge, for example while it waits on an operator decision. |
| `withdrawn` | `head`, `reason` | No longer approved, for example because the head moved or changes were requested. |
| `merged` | `merge_commit`, `merged_head`, `merged_head_was_ready` | Observed merged on GitHub, by the Architect's monitor. |

- **`receipt_id`** is `apr1-<repo_id>-<pr>-<head>`. It is immutable and bound to the repository's numeric id, the PR and the exact head. r9's commit status will carry the same id.
- **`after`** is an ordering constraint. A `ready` entry is mergeable only once every PR it names has a `merged` event.

## The rule for a reader (the merger)

Merge a PR only if **all** of these hold, re-checked at merge time:
1. Its last event is `ready`, and every `after` entry has a `merged` event.
2. The live PR is open, not a draft, with head **equal** to `head`, base ref equal to `base_ref`, and `base.repo.id` equal to `repo_id`.
3. GitHub's own rules pass: required checks green, mergeable, and no conflicts.
4. The merge call passes `sha=<head>`, so GitHub refuses it if the head moved in between.

The base sha is recorded as `base_sha_at_review` and is **not** a condition. In a stack, the base moves every time the PR before it is merged. The content is still pinned by the head, and conflicts are caught by rule 3.

Otherwise, **do nothing and report.** Never guess, never retry with another head, and never write to this register. The merger keeps its own log; the Architect's monitor records merges here from GitHub's state.

## What the Architect does

- **On approval:** `queue-v1.sh ready …`. It refuses unless the live PR is open, not a draft, and at the reviewed head.
- **When a head moves:** the monitor appends `withdrawn`. After a re-review, `ready` is appended again at the new head.
- **When a merge is seen:** the monitor appends `merged` and notifies the author seat.

## Transport, still open

Today the register lives in the Architect's evidence folder on matormini. The merger will run as its own user, so it needs either:
- (a) the `architect/approve` commit statuses, per r9, once `matorclawson` has left the seats; or
- (b) a read-only copy of this file published where its user can read it.

That choice is part of the merger's build, together with zeo-ledger and zeo-rt. Either way, the fields above stay the contract.
