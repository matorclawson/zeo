---
ruling: 471
genre: ruling
title: "One actor permissions policy for every seat, generated from one reviewed source: seats work on forks and open fork-to-gold PRs, the Architect approves, only the merger merges, only the operator administers; no per-seat exceptions"
authority: operator
scope: org
status: ACTIVE
landing_commit: self
drafted_by: zeo-ledger
created: '2026-10-10'
updated: '2026-10-12'
amends: "ruling/RULING-467-golden-repos.md: its conformance sentence 'the only pull requests into golden repos are the architect's batches', and R-36c's App ownership and key custody"
depends_on: "RULING-467 amendment 3 draft r12, for the merger; until it is in force, only the operator merges"
requested_by: "the operator, 2026-10-10: 'each claude seat seems to have different permissions on what they are allowed to do, some of them can't even open prs! We need to unify this and have a very structure policy by actors'; his rulings on the Architect's proposal v3 (forks; the merger as a zeocore app; 'we are a single institution with unified rules and best practices, we must unify everything and re-use components'; Codex seats under the same policy); and his answer to ZEO-LEDGER that golden repos stay under his accounts and only the merger merges (ZEO-LEDGER SOW-147); and his decision that release promotion is his standing rule per target (msg-architect-release-promotion-decision-zeo-ledger), with ZEOconnect's one standing-approval design (org PR 810, d857902a); and his decision 5 on seat App ownership (msg-architect-app-ownership-decision5-zeo-ledger); revised on the Architect's review of r3 (msg-architect-actor-ruling-r3-findings); revised again on ZEOconnect's ask (msg-zeoconnect-20261011T225845Z-e0e342) to cite the exact revision of the standing-approvals design, so the operator's signature adopts that revision; and the operator's key-holder decisions of 2026-10-11, relayed by the Architect (ans_355db392f0b5b858): results not tokens, ZEO-RT works as the proxy, cut the direct product route now; sources ZEOconnect 1.4 draft 18 at org c93659f9 (projects/zeoconnect/design/contract-proposals/1.4-github-keymaster-draft-18.md) and ZEO-RT SOW-200 to SOW-203 (f42eada2), SOW-211 (4a610766) and SOW-215 (6cd72e2a); and the operator's option A of 2026-10-12, relayed by the Architect (msg-architect-20261012T002905Z-7bff59): the mator-pr App opens seat PRs on gold for the Broker, from ZEOconnect 1.4.1 draft 1 at org 83e1dc45 (projects/zeoconnect/design/contract-proposals/1.4.1-prs-under-the-identity-ruling-draft-1.md)"
source_text: "projects/zero-employee/design/RULING-DRAFT-actor-permissions-policy-r7.md, revision 7"
source_file_sha256: b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da
source_commit: 5335416a4877484bc159ece04bced5955a074a7f
adopted_by: "the operator signed this exact text on 2026-10-12 at about 01:09 UTC: \"signed b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da\", relayed verbatim by the Architect (msg-architect-20261012T011115Z-25d003); receipt at projects/zero-employee/evidence/zeo-ledger/RULING-471/operator-signature-receipt.md"
in_force: "since the operator signed it, 2026-10-12 about 01:09 UTC. Section 3's merger row binds only once amendment 3 r12 is in force"
numbered_by: "zeo-ledger, the integrator"
integrator_fields: [ruling, genre, scope, status, landing_commit, source_text, source_file_sha256, source_commit, adopted_by, in_force, numbered_by, integrator_fields]
---

**Created:** 2026-10-10 · **Status:** `DRAFT` revision 7, not in force · **Supersedes:** r6 · **Design:** the Architect's actor permissions proposal v3 · **Amends:** RULING-467 · **Depends on:** amendment 3 r12

# Ruling draft: one actor permissions policy

**What r7 changes, on the operator's option A of 2026-10-12:** the seat role Apps are installed on the forks only, so
they cannot open a PR on gold. One more App, `mator-pr`, opens and edits seat PRs on gold for the Broker, with pull
requests write and metadata read only. Section 6's conformance sentence names it, section 6b adds it, and guarantee
check 1 covers it. Section 3's row for opening and updating a PR keeps its meaning. This is the revision put to the
operator for signature.

**What r6 changed, on the operator's key-holder decisions of 2026-10-11:** section 6b. One holder per role App,
ZEOconnect's released Broker running as ZEO-RT's protected service user, which reconciles decision 5 (ZEOconnect's
custody) with the 2026-10-11 decision (ZEO-RT's principal); seats get results, never tokens; ZEO-RT's zeo is every
seat's one front door; products are admitted only from their own service user. Sections 2 and 3b speak of the holder's
operations instead of tokens, to match.

**What r5 changed, on ZEOconnect's ask:** section 3b cites the standing-approvals design by its exact landed revision,
d, with its path, commit and sha256, instead of org PR 810 at revision a.

**What r4 changed, on the Architect's review of r3:**
- the Architect's identity approves only through the `architect/approve` status, and administers nothing;
- a runtime holds only once its seat's projection has been applied with the operator's authorisation;
- every generated baseline carries the wake and heartbeat hook, under the operator's host-independence principle.

**What r3 changed:** the operator's decision 5. The seat Apps are owned by his `rodriveracom` account as public Apps,
installed on `matorclawson`'s forks, with their keys only in ZEOconnect's custody. It amends R-36c (section 6b).

**What r2 changed:** release promotion is the operator's standing rule per target, not a per-release act (section 3a),
and standing approvals of every kind follow one model (section 3b).

## 1. Who owns what

- **Golden repositories stay under the operator's accounts** (`rodriveracom`, `zeroemployeeorg`).
- **Forks are owned by `matorclawson`,** one per golden repository, as RULING-467 already says.
- **A seat's "own fork" is its own branch prefix in that fork,** `<seat>/...`. GitHub allows one fork of a repository per
  owner account, so seats share the fork and are kept apart by its rules: each seat's role App may update only its own
  prefix.
- **Only the merger merges into gold** (amendment 3 r12).
- **`matorclawson`,** the Architect's identity, approves only through the `architect/approve` status (amendment 3 r12),
  and administers nothing on gold.

## 2. One source, every layer generated

- **`actors.yaml`, in the tools repository,** names every actor, its role, its repositories and its branch prefix. It is
  changed only by reviewed PRs: the Architect reviews, and the operator rules.
- **Every enforcement layer is generated from it,** never edited by hand:
  1. GitHub: App permissions per role, and rulesets per repository, on gold and on the forks;
  2. ZEOconnect's role topology, which decides which push or PR operations the holder performs for whom;
  3. each Claude seat's `.claude/settings.json`;
  4. each Codex seat's configuration, with no `danger-full-access` and no approval `never`;
  5. every seat's wake and heartbeat hook, so it receives its mail and shows as alive wherever it runs.
- **A drift check fails when any layer differs from what the policy produces.**
- **A runtime that cannot enforce the policy holds,** once that seat's projection has been applied with the operator's
  authorisation. Until then, every seat keeps working under its current instructions and named transitions; this ruling
  pauses no one before its projection is applied.
- **Where a seat runs makes no difference.** In the operator's words: "it should not make a difference where an actor is
  running, as long as they are within tailscale". So every seat on every host gets the same generated baseline, wake and
  heartbeat included. A seat without them shows as drift.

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
| promote a reviewed, signed release to a target | no | no | no | **the operator's standing rule** for that target (section 3a) |
| other deploys, and tags on gold | no | no | no | **only the operator** |
| read or print credentials (`.env`, `*.pem`, `security`, `gh auth`) | no | no | no | — |
| destructive local commands (`rm -rf`, `git clean`, `reset --hard` outside its own worktree) | no | no | no | — |

### 3a. Release promotion

- **The operator sets a standing rule once per target** (PyPI, the website, the studio, the App, ZEOconnect itself, and
  others), as an append-only, receipted record in ZEOconnect's web page.
- **A release that has passed review, CI and signing is then promoted automatically under that rule,** by a protected
  promotion executor, with no per-release click.
- **Neither the authoring seat nor any builder promotes.**

### 3b. One standing-approval model

**Budgets for billed computation (council item 12), the role policy behind the holder's operations, and release promotion**
are one class of record: set by the operator, append-only, receipted. ZEOconnect's standing-approvals design is that model, and this ruling
cites it rather than defining a second one: `projects/zeoconnect/design/standing-approvals-one-design-proposal.md`, revision d, as landed
by commit `32b206b6`, sha256 `1b0617000bb6fe674a32ab66588f6e867f5e85625cf69770e68cdfad2066948f`. Signing this ruling
adopts exactly that revision; a later revision of the design is adopted only by a later ruling.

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

> pull requests into golden repos come only from a seat's branch prefix on its `matorclawson` fork, opened and edited
> by the Broker through the `mator-pr` App on that seat's behalf, or from the Architect's batches

**Everything else in RULING-467 stands,** including that nothing enters a golden default branch without an approved exact
head and a green required check, with no bypass. Who merges is amendment 3's.

### 6b. R-36c, App ownership and keys

**R-36c's "each App is owned by `matorclawson` and private" becomes:**
- each seat role's App (`mator-master`, `mator-steward`, `mator-principal` and any later role) is owned by the operator's
  `rodriveracom` account, as a public App ("Any account");
- it is installed only on `matorclawson`'s account, meaning only on the forks;
- `matorclawson` cannot generate or hold its keys.

**R-36c's per-device Keychain keys become** keys held by one holder per role App: ZEOconnect's released Broker,
running as ZEO-RT's protected service user (ZEOconnect 1.4 draft 18, section 8). That is ZEOconnect's code, as decision
5 put custody with ZEOconnect, under ZEO-RT's principal, as the operator decided on 2026-10-11. The holder pins each App's
installation ids and mints only against those (the keymaster decisions, ZEO-LEDGER SOW-142 and SOW-143).
- **Results, not tokens.** A seat gets the result of an operation, never a token. Each token is minted for one call,
  scoped to one repository, and never leaves the holder.
- **One front door.** ZEO-RT's `zeo` is every seat's one front door to the Broker, for every class of operation, with
  GitHub first. A seat that calls the Broker directly is refused with `door_required`.
- **Products from their own service user.** A product (`kind: app`) is admitted only from its own operating-system
  service user, `zs-<product>`. The direct product route is cut for every class.
- **No role-App key in a seat's Mac user, a guest or a Pomar environment.** An App keyed to one person's own user
  (`za-architect`, the release operator) keeps the per-user Keychain rule.
- **One gold-reaching role App, `mator-pr`.** It is owned by `rodriveracom`, has pull requests write and metadata read and
  nothing else, and is installed on the golden repositories that the roles name. It only opens and edits PRs, for the
  Broker, on a seat's behalf. Its permissions give it no push, no merge and no status. GitHub would let it submit a
  review, so that is held two other ways: the Broker offers it no review operation, and gold's rulesets do not accept a
  review from it as a required approval. Its key is in the holder like every role App's.
- **The merger App** stays outside the Broker, in the merger's own custody.

**The guarantee that changes, named.** A private App owned by `matorclawson` could only ever be installed on
`matorclawson`'s account, so it could never reach a golden repo by construction. A public App owned by `rodriveracom`
could be installed on the operator's own golden repos. That guarantee is now held by three checks instead of one fact:
1. an installation readback, at qualification and in the drift check, showing each seat App installed on
   `matorclawson`'s account and nowhere else, and `mator-pr` installed on the named golden repositories and nowhere else;
2. the holder minting only against the pinned fork installation ids, one repository per call;
3. gold's rulesets: only the merger updates `main`, and every change arrives by PR (amendment 3 r12), so even a
   mistaken installation on gold cannot push.

**The gain:** `matorclawson`, the Architect's identity, can no longer generate a seat's key.

**Unchanged from R-36c:** one App per role, tokens scoped to one fork and the work's permissions, no Administration,
no commit-status or checks write, Workflows permission for the steward's App on public forks only, and each actor's git
author set to its role's App identity.

## 7. Coming into force

1. **The operator signs this exact text.**
2. **zeo-rt and the Architect build `actors.yaml` and its projections,** run first as a dry run whose output the operator
   sees.
3. **The operator applies the GitHub rulesets** from a paste-ready guide, gold and forks, and creates the seat Apps
   under `rodriveracom`, installed only on `matorclawson`'s account; the installation readback confirms it.
4. **The baseline goes live for every seat at once:** zeocore and zeocreator can then open PRs.
5. **The merger row binds when amendment 3 r12 is in force.**
