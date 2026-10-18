# RULING: the requester implements; every core project publishes a contributors charter (v1)

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** ACTIVE · **Decided by:** the operator; written up by the Architect

## The operator's words (2026-10-14, about 23:35 UTC on 10-13)

"we have core infrastructure that always requires something from someone: zeort, pomar, zeocore, zeoconnect, zeomessenger, zeoledger just to name the obvious ones, and they are flooded with requests of things to implement, rather what we should have is that the seat requiring it, should discuss it with the seat, with you and the council, but the requester should implement it and do a pr for review ... just like in any open source software, where one just don't says "i need x" but rather "i need x, i thought it would be useful for others, here is the pr with x following the contribution rules" and perhaps that's the first step to add to all our projects that follows AX best practices: a contributors charter on how other seats should contribute to the project?"

## What this decides

1. **The seat that needs a change builds it.** A seat that needs something from a core project does not file "please build X". It:
   1. writes a short proposal (an issue or design note in that project): what, why, and who else gains;
   2. agrees on the shape with the project's owner seat, with the council reviewing and the Architect sequencing. The goal is to respect what the product is and how it is built;
   3. implements it on its own fork, following that project's contributors charter;
   4. opens a PR for review: owner and council, then the merger.
2. **Owner seats become maintainers.** They guard the product's shape:
   - they answer proposals quickly;
   - they review contributed PRs;
   - they keep the architecture coherent and the gate strict.
   They are no longer the only builders.
3. **Exceptions, where the owner co-designs or implements:**
   - security- and custody-critical paths: credentials, signing, auth, row security, migrations that touch secrets;
   - release and deploy machinery;
   - anything the owner names in its charter as owner-only.
   For these, the requester still writes the proposal and the tests, and the owner decides who writes the code.
4. **Credit and cost go to the requester:** its SOW and its Kostenträger. Review time is booked to the owner as maintenance.

## Every core project publishes a contributors charter

Every core project gets a `CONTRIBUTING.md` at the repository root (a "contributors charter"), written for agents first (the AX standard). It is linked from `AGENTS.md`, and states:

- **How to propose:** where proposals go, and what they must say (need, design sketch, who else gains, risks).
- **What is welcome:** the shape the product keeps, the extension points, and what is out of scope.
- **Owner-only areas,** and why.
- **How to build:**
  - fork and branch naming;
  - the gate (`make verify` and what it runs), and that heavy work runs on ZeoWork;
  - tests, including mutations where the project uses them;
  - docs and changelog fragments;
  - no new dependency without the operator's OK;
  - exit codes and `--json` conventions.
- **How to submit:**
  - one PR at a time, stacked on the fork;
  - the PR body format;
  - the evidence: verify log with the head first, a bundle and SHA256SUMS where the project uses them;
  - the review route: owner, then council, then the merger.
- **Response times the owner commits to:** for example, a proposal answered within 4 hours and a PR reviewed within 1 working day.

## First projects

zeo-rt (zeoruntime), pomar, zeocore, zeoconnect, zeomessenger, zeo-ledger's records conventions, zeocouncil, zeoarchitect, zeoapp, zeonewsroom, zeocreator.

**First deliverable:** each owner opens ONE PR adding `CONTRIBUTING.md`, linked from `AGENTS.md`, within one working day. The council reviews them for consistency. A shared skeleton keeps the format the same across projects.

## Already happening

rasa-bench built zeocore's first model-operation types itself, as zeocore draft PR #127, instead of asking zeocore to. That is the pattern this ruling makes the rule.
