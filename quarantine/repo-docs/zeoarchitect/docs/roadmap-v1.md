# zeoarchitect roadmap v1

**Created:** 2026-10-11 · **Status:** SUPERSEDED-BY docs/runtime-and-development-v1.md for the order of PR 2 onward (still the record of PR 1 and the boundaries) · **Author:** the Architect

The operator, 2026-10-11: "you must be your own golang infrastructure that is
more robust, as you are backbone", and: "we need to keep track of the status
of all our repos across our orgs ... when was the last commit, what is its
status, how many prs open we have, when was a publish to pypi ... you must
also interface with zeoapp, zeomessenger and zeort ... you need your own cli,
your own release and a way to install you".

One PR at a time. Every PR is reviewed by zeo-rt, because the Architect never
reviews its own code, and merged by the operator.

| PR | What | Replaces | Depends on |
|---|---|---|---|
| 1 | The journal (append-only SQLite), the merge register, the merge monitor, the operator's board, operator acts and rulings | queue-v1.sh, check-merges-v5.sh, tracked-prs-v1.tsv, notified-v1.tsv, the hand-edited ARCHITECT-MERGE-READY.md | nothing |
| 2 | Install and run as a service: `zeoarchitect self install, check, apply, rollback`; a launchd agent runs `monitor --changed` every 5 minutes and mails the Architect only when a line changed | the prompt-driven monitor tick | the ZEO Runtime signing identity |
| 3 | The org overview: every repo across zeroemployeeorg, rodriveracom, profrodai and ducktyper-ai, with last commit, default-branch status, open PRs and the oldest one's age, last tag or release, and last PyPI upload. Snapshots go in the journal; the page is regenerated | nothing; it is new | read access for the Architect (below) |
| 4 | Interfaces: zeomessenger's contract instead of exec'ing zmsg; the Architect as a seat on zeo-rt's chart, and the chart read into the board; the board and acts exported to zeoapp as operator-queue/v1, which this repo already validates | the markdown board in /Users/Shared, eventually | the three owners' interface notes |
| 5 | A signed release through zeocore's release components, with the binary identifier `ac.zeo.architect.zeoarchitect` | building from a checkout | zeocore's sign and verify adapters |

## Boundaries that do not change

- No merge, approve, tag, deploy or credential path.
- GitHub is read only through an allowlisted identity: today the
  gh-architect-v4 wrapper, later a read-only Architect GitHub App. A read that
  fails is UNREADABLE, never absence.
- The journal never stores mail bodies, tokens or personal data: ids,
  subjects, heads, verdicts and the Architect's own notes only.
- The journal lives outside ZeoWork, which holds transitory work only.

## Open decisions for the operator

1. **Read access for the overview (PR 3).** The wrapper refuses repo-level
   GETs (`repos/{owner}/{repo}`, commits, releases, status). Either widen the
   wrapper's allowlist to those read-only paths, or create a read-only
   "zeo-architect" GitHub App (Metadata, Contents, Pull requests and Checks
   read; Issues and Pull request comments write). The App is the better
   long-term answer.
2. **Who reviews zeoarchitect PRs.** Proposed: zeo-rt.
