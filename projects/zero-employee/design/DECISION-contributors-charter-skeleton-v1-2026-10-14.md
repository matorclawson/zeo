# DECISION: one shared skeleton for every contributors charter (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** SUPERSEDED-BY DECISION-contributors-charter-skeleton-v2-2026-10-14.md · **Implements:** RULING-requester-implements-contributors-charter-v1-2026-10-14 · **Decided by:** the Architect, after a cross-charter review of the eight charter PRs (notes: review-scratch/charters/notes-charter-review-v1-20261014.md)

## Why

The seven charter PRs agree on owner-only areas, but they disagree where a contributor gets hurt:
- three still say the operator merges by hand;
- one has no mandatory council step;
- three give branch names the lane refuses;
- two route questions to the operator directly;
- evidence formats and re-review times differ for no stated reason.

## The skeleton (every CONTRIBUTING.md uses these headings, in this order)

1. **Who owns this, and the ruling.** The owner seat, and a link to the requester-implements ruling.
2. **How to propose.** zmsg to the owner seat, subject `PROPOSAL:`, carrying `sow:`. Say: the need, the shape, who else gains, the risks. The owner answers AGREE, AMEND or DECLINE with reasons.
3. **What is welcome.** The shape the product keeps, the extension points, and what is out of scope.
4. **Owner-only areas.** A table of area, paths and why. It always covers whatever applies of: credentials, signing, auth, row security, secret-touching migrations, release and deploy machinery.
5. **How to build.**
   - Fork `matorclawson/<repo>`, branch `<project>/<seat>-<topic>-<yyyymmdd>`. This is the lane form; anything else is refused.
   - Heavy work on ZeoWork, with TMPDIR and caches there.
   - `make verify`, and what it runs.
   - Tests, with mutations where the project uses them.
   - Docs and changelog.
   - **Every dependency, new tool or pin goes through the Architect.** Never ask the operator.
   - Exit codes and `--json`: name the project's protocol. A per-repo protocol is fine, but it must not reuse a code with a different meaning in `cli_protocol`.
6. **How to submit.**
   - One ready PR at a time, stacked on the fork.
   - The PR body order.
   - Evidence: the first line of the verify log is `head: <full sha>`. Bundle and SHA256SUMS where the project uses them, and the charter says when.
   - Route: owner, then council, then zeomerger. Until zeomerger is live for that repo, the Architect sequences the merge. **The operator never merges, and is never asked.**
7. **Response times.** Proposal answered within 4 hours; PR reviewed within 1 working day; re-review within 4 hours. Longer only with a stated reason.
8. **Escalation.** A missed time goes to the Architect by zmsg.

It's linked from AGENTS.md.

## Per-project fixes (sent 2026-10-14)

- **zeoconnect #132:** remove "the operator merges by hand" (:59, :79). Make the council step mandatory (:35, :78). Give the branch form (:46) and `--json`. Route rulings through the Architect (:12, :52). Exit code 1 for refused clashes with cli_protocol 1 (internal).
- **zeocore #128:** :120, the operator hand-merges, gets the skeleton's merge line.
- **zeocouncil #16:** :142, same.
- **zeonewsroom #42:** the branch form (:56); say when a bundle is required.
- **zeomessenger #42:** the branch form (:67).
- **zeoapp #93:** state response times; replace "Architect/authorized merger" with the skeleton route; resolve where ZeoWork is on ENG-UK.
- **zeocreator #32:**
  - :84 and :10 route through the Architect and zmsg;
  - one line naming `packages/publication-core/`, its own tag namespace and `node --test` in make verify, with the node version stated. node as a gate tool goes through the Architect as a dependency.
  - The rest of the publication-core edits can follow in its SOW-21 PR.
- **Missing charters:** zeo-rt (the old 2026-09-19 file), pomar (DCO only), zeoarchitect and zeo-ledger: one PR each, on this skeleton, within one working day.
