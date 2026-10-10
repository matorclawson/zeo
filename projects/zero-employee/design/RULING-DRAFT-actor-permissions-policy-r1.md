---
genre: ruling-draft
title: "One actor permissions policy for every seat, generated from one reviewed source: seats work on forks and open fork-to-gold PRs, the Architect approves, only the merger merges, only the operator administers; no per-seat exceptions"
authority: operator
status: SUPERSEDED-BY RULING-DRAFT-actor-permissions-policy-r2.md
revision: 1
drafted_by: zeo-ledger
created: '2026-10-10'
updated: '2026-10-10'
amends: "ruling/RULING-467-golden-repos.md, its conformance sentence 'the only pull requests into golden repos are the architect's batches'"
depends_on: "RULING-467 amendment 3 draft r12, for the merger; until it is in force, only the operator merges"
requested_by: "the operator, 2026-10-10: 'each claude seat seems to have different permissions on what they are allowed to do, some of them can't even open prs! We need to unify this and have a very structure policy by actors'; his rulings on the Architect's proposal v3 (forks; the merger as a zeocore app; 'we are a single institution with unified rules and best practices, we must unify everything and re-use components'; Codex seats under the same policy); and his answer to ZEO-LEDGER that golden repos stay under his accounts and only the merger merges (ZEO-LEDGER SOW-147)"
in_force: "when the operator signs this exact text: his written 'signed' with this file's sha256, recorded as a receipt. Section 3's merger row binds only once amendment 3 r12 is in force"
---

**Created:** 2026-10-10 · **Status:** `SUPERSEDED-BY r2`, never in force · **Design:** the Architect's actor permissions proposal v3 · **Amends:** RULING-467 · **Depends on:** amendment 3 r12

# Ruling draft: one actor permissions policy

## 1. Who owns what

- **Golden repositories stay under the operator's accounts** (`rodriveracom`, `zeroemployeeorg`).
- **Forks are owned by `matorclawson`,** one per golden repository, as RULING-467 already says.
- **A seat's "own fork" is its own branch prefix in that fork,** `<seat>/...`. GitHub allows one fork of a repository per
  owner account, so seats share the fork and are kept apart by its rules: each seat's role App may update only its own
  prefix.
- **Only the merger merges into gold** (amendment 3 r12).
- **`matorclawson`,** the Architect's identity, approves and administers nothing on gold.

## 2. One source, every layer generated

- **`actors.yaml`, in the tools repository,** names every actor, its role, its repositories and its branch prefix. It is
  changed only by reviewed PRs: the Architect reviews, and the operator rules.
- **Every enforcement layer is generated from it,** never edited by hand:
  1. GitHub: App permissions per role, and rulesets per repository, on gold and on the forks;
  2. ZEOconnect's role topology, which decides who may receive which push or PR token;
  3. each Claude seat's `.claude/settings.json`;
  4. each Codex seat's configuration, with no `danger-full-access` and no approval `never`.
- **A drift check fails when any layer differs from what the policy produces.**
- **A runtime that cannot enforce the policy holds:** it does not run unrestricted.

## 3. What each role may do

| Capability | Every seat | Architect | Merger | Operator |
|---|---|---|---|---|
| read what it works with | yes | yes | yes | yes |
| edit and commit in its own worktree | yes | its own repository only | no | — |
| push to its own branch prefix on the fork | **yes** | its own repository only | no | — |
| open and update a PR from its prefix into gold | **yes** | its own repository only | no | — |
| comment on its own PRs and threads | yes | yes, on every seat's | no | — |
| approve, by the `architect/approve` status | no | **only it** | no | — |
| merge into gold | no | no | **only it**, under amendment 3 r12 | break-glass only |
| force-push, delete branches or tags, rewrite history | no | no | no | reserved |
| settings, rulesets, secrets, Actions secrets | no | no | no | **only the operator** |
| deploy, publish, release, and tags on gold | no | no | no | **only the operator** |
| read or print credentials (`.env`, `*.pem`, `security`, `gh auth`) | no | no | no | — |
| destructive local commands (`rm -rf`, `git clean`, `reset --hard` outside its own worktree) | no | no | no | — |

**The records seat (zeo-ledger) and the runtime seat (zeo-rt)** are seats like every other. Their own lanes (for example
zeo-ledger's records lanes, D2 v14) are entries in `actors.yaml`, not exceptions.

**Release tags on forks** stay as RULING-467's R-36l rules them. Tags on gold are the operator's alone, as RULING-467
already says, so R-36l needs no change.

## 4. No exceptions; legacy paths expire

**There are no per-seat exceptions.** Each of these legacy paths keeps running only as a named, expiring transition,
until one unified mechanism replaces it:
- seats pushing branches straight to gold, until the forks and their rulesets exist;
- profrod's Hetzner deploy chain;
- zbs's studio deploy;
- rasa's in-memory `.env` keys;
- zeoapp's build venue.

**Each transition is listed in `actors.yaml`** with its owner and an expiry date the operator sets. A transition past its
expiry fails the drift check.

**One deploy mechanism, one release path, one credential path (ZEOconnect) and one toolset** replace them, reusing
existing components. zeo-rt and zeocore design them.

## 5. The limit, named

- **Every seat on matormini runs as one macOS user** and, today, as one GitHub account.
- **So Claude and Codex settings are guard rails, not a boundary.** A seat could step around its own settings.
- **The boundary is GitHub's rulesets today,** and per-seat principals tomorrow (council item 11).
- **No push- or merge-capable token goes to a shared caller** before those principals exist.

## 6. Amendment to RULING-467

**Its conformance sentence**, "the only pull requests into golden repos are the architect's batches", becomes:

> pull requests into golden repos come only from a seat's branch prefix on the `matorclawson` fork, opened through that
> seat's role App, or from the Architect's batches

**Everything else in RULING-467 stands,** including that nothing enters a golden default branch without an approved exact
head and a green required check, with no bypass. Who merges is amendment 3's.

## 7. Coming into force

1. **The operator signs this exact text.**
2. **zeo-rt and the Architect build `actors.yaml` and its projections,** run first as a dry run whose output the operator
   sees.
3. **The operator applies the GitHub rulesets** from a paste-ready guide, gold and forks.
4. **The baseline goes live for every seat at once:** zeocore and zeocreator can then open PRs.
5. **The merger row binds when amendment 3 r12 is in force.**
