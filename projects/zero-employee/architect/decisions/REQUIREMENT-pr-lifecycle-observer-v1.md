**Created:** 2026-10-16 · **Last-updated:** 2026-10-16 · **Status:** ACTIVE (an operator requirement; zeoarchitect writes the lifecycle contract, the council builds the observer, zeomessenger gives it a sender identity)

# REQUIREMENT: one PR lifecycle, driven by events

## The operator's words (2026-10-16, about 01:50Z, verbatim)
> "shouldn't mator-approver work with like an observer pattern, where if it detects that the pr has been opened, it triggers a message for the council notifying it of its existence such that they review? we must move into more procedural approaches that are consistent"

## The problem, measured
Every step after a seat opens a PR depends on someone remembering to send a message: author → council → Architect → merger → authors. Tonight the operator found:
- **ducktyper:** 3 open PRs that nobody had routed, in a repository the merger doesn't even serve;
- **zeoconnect:** 2 open PRs that were never sent to the second voice.

Merging itself works: 12 automatic merges on 10-15. Routing is the manual, forgettable part.

## The lifecycle (one state machine for every PR in every served repository)

| State | Entered when | Who is notified automatically | With what |
|---|---|---|---|
| OPENED | a ready (non-draft) PR appears, or a draft turns ready | **the council** (a review request) | repo, PR, head, base, author seat, files changed, CI state, the fork and prefix check |
| REJECTED-AT-INTAKE | the head isn't from the matorclawson fork, the branch prefix isn't a listed seat, or the repo isn't served by the merger or council | **the author seat** (what to fix), plus the Architect if the repository isn't served | the exact rule broken |
| HEAD-MOVED | a new head on an open PR | **the council** (re-review or carry), and any earlier approval is void | old and new head, the diff summary |
| COUNCIL-APPROVED | the council's verdict is registered | **the Architect** (second voice) | the verdict and the record path |
| CHANGES-REQUESTED | a request-changes verdict | **the author seat** | the findings |
| READY | both voices are in, and CI is green at the head | (the merger acts on its own) | |
| BLOCKED | ready, but the merger refuses (a missing check, base moved, not in scope) | **the author seat**, plus the Architect | the merger's own decision code |
| MERGED | the merger merged | **the author**, plus the seats it unblocks (from the PR's declared dependants) | the merge commit |
| STALE | no transition for 48 h | **whoever the next actor is** (one reminder, then the Architect) | the state, and since when |
| MANUAL-LANE | a RasaHQ repository, council-approved, with the comment posted | **the operator's page** (an automatic line) | link and head |

**Rules:**
- **One notification per transition.** No repeats, and no ack mail (the mail-volume rule).
- **p1 for "you must act", p2 for FYI.**
- Each notification carries `sow:` from the PR body or branch. An `unattributed` value is itself a REJECTED-AT-INTAKE reason.
- The transitions are recorded as events, the SAME events `zeo survey` stores (REQUIREMENT-zeo-pr-survey-v2: opened, head_moved, approved, merged…). **ONE event vocabulary, not two.** Once zeo survey exists, the survey store is the event source and the council's serve is one consumer.

## Who builds it
1. **zeoarchitect:** the lifecycle contract (states, transitions, the payload schema `zeo.pr-event/v1`, the notification rules), as a short design. The council reviews it. Reuse zeo-cli/v1's grammar.
2. **zeocouncil (serve):** the observer.
   - Its Reconcile already lists PRs every 5 minutes. It derives the transitions, records them, and sends the notifications.
   - Read-only on GitHub: it never comments, labels or merges.
   - Drafts are ignored until they turn ready.
   - It's idempotent: a restart re-sends nothing already sent (a journal of sent notifications).
3. **zeomessenger:** a service sender identity for serve (e.g. `zeocouncil-serve`), so notifications are attributed and rate-limited.
4. **zeo-ledger / zeo-rt:** `zeo survey` uses the same event names, and later becomes the event source.

## Done means
Tested on recorded fixtures:
- a PR opened, a draft turning ready;
- a head moving after approval (the approval voids);
- a non-fork head and a bad prefix (REJECTED-AT-INTAKE);
- the merger refusing (BLOCKED);
- a merge;
- 48 h of silence (STALE);
- a restart (no duplicate sends).

Then one live week, with the Architect counting whether any PR went un-notified. The target is zero.
