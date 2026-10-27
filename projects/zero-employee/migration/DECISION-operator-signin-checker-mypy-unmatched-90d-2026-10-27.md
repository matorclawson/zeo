**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE` · The 90-day retention SUPERSEDES the Architect's earlier 30-day setting for unmatched profrod import records.

# Operator decisions, 27 Oct about 03:18Z: sign-in checker commands, mypy download, unmatched records kept 90 days

## The operator's words (verbatim)

> "yes, ZEOconnect may add the sign-in checker commands", "yes, sovereign-agent may download mypy 2.3.1 once", and regarding this " subscriber records that cannot be matched cleanly during the profrod import are deleted after 30 days" it should be 90 days such that we can understand which email addresses are affected and have enough time to react

## Decided

1. **ZEOconnect sign-in checker commands (check-caller R2): yes.** These are the second database change for the real ZeoApp sign-in. It adds the commands that add and remove the services allowed to check a sign-in, with an audit row for each change (who, when and why). It widens no access, and a removed service gets the same refusal as an unknown one. Owner: zeoconnect. It is tested on ENG-UK on a disposable pomar cluster, then reviewed by the council, then signed.
2. **sovereign-agent may download mypy 2.3.1 once.** One file only: the macOS wheel from PyPI, at the exact address and SHA-256 its lockfile records (a32bbbb9...59ff). It is refused on any mismatch, and its hash is recorded. No other package. Owner: sovereign-agent-maintainer.
3. **Unmatched records from the profrod import are kept 90 days, not 30.** Subscriber records that cannot be matched cleanly are kept for 90 days, so the operator can see which email addresses are affected and has time to react. Then they are deleted, with no archive copy.
   - The operator gets a list of the affected addresses, through a reviewed, access-controlled view (never mail, logs or repositories), before any deletion.
   - Unsubscribes stay as they were: kept for ever as a one-way code, so nobody who opted out is re-added.
   - Owners: profrod (the reader database and the deletion job), zeonewsroom (the pruning policy), and zeoconnect-ui if the view needs a page.
