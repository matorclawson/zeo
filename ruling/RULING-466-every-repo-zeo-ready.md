---
ruling: 466
legacy_name: R-35 amendment 1
genre: ruling
title: "Every repo is zeo-ready before a stream starts in it: each org keeps its own record, the repo says it is run under zeo, and one command launches a stream"
authority: operator        # the operator's direction of 2026-09-24; the elders wrote the terms
scope: org
binds: [all-streams, master, zeo-rt, zeo-ledger]
status: ACTIVE
amends: "RULING-NNN-every-repo-zeo-ready-R35-2026-09-24.md, in full; this is the complete new text"
supersedes: "R-32b's first bullet, where the elders filled in a records home without recon (the PROFROD charter rev 1, §2); the stream boot template's manual launch steps, once R-35c ships"
requested_by: "operator 2026-09-24: 'we must fix it at the root, not just patch it, we must have a proper zeo setup … we have many other repos that must be in a similar situation … the profrod org is a separate one … it never had zeroemployeeorg'"
created: 2026-09-24
updated: 2026-09-24
landing_commit: self
conformance: "no stream starts in a repo that lacks its committed zeo entry; every stream's records go to its own org's records repo; a stream is launched by one operator command whose output names the charter and its sha256"
source_text: R-35 amendment 1
source: "org-zeroemployeeorg#729 comment 5807947313"
source_posted_by: rodriveracom
source_posted_at: 2026-09-24T04:55:44Z
source_sha256: 7d594fabab7cde292b9f6b345d76a68fa017bd9f1ea37becfa4508b5f52151dc
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

# Every repo is zeo-ready before a stream starts in it (amendment 1)

**What changed from R-35 as first issued.** R-35 was written from the elders' assumptions about matormini, and `profrod-up-v1.sh`, built on them, stopped at its first step. A read-only probe of matormini (operator, 2026-09-24 05:51) then showed:

- profrodai's records repo is **`rodriveracom/org-profrodai`**, checked out at `/Volumes/AIPEMedia1/code/profrodai/org`. R-35 said the launcher would refuse any owner other than `profrodai`; that would have refused the right repo.
- **A seat belongs to a tmux pane,** not to a window or a folder. The operator sets it with `tmux set-option -p @zeo_seat <seat>` and `exec zsh -l`. The shell then points `GH_CONFIG_DIR` at `~/.config/gh-<seat>` and git's SSH at `~/.config/zeo-tmux-seats/ssh-<seat>.conf`. A new window has no seat, and git is switched off in it. R-35 had the launcher open a new window.
- matormini's launcher is `/Volumes/ZeoWork/bin/zclaude <name> <dir> [gh-seat]`. It reads `~/.config/gh-<seat>`, not `~/.config/zeo-seats/<seat>` (that layout is the MacBook Pro's).
- The `zeo` binary already has `zeo seat use <seat>`, which the pane hook calls.

R-35a, R-35c and R-35e are corrected to match. R-35b and R-35d are unchanged. **The elders' error, recorded:** a launcher was written for a machine the elders had not read. From this amendment on, a launcher is written only from a probe of the machine it runs on.

## The fork

The PROFROD launch failed three times in one hour, and each failure had a root cause:

1. **The repo had no zeo entry.** profrod-site carries an `AGENTS.md` and nothing that says it is run under zeo. A new session therefore met the org's instructions as a pasted block and as files from an unknown folder. It refused them, correctly: nothing in the repo vouched for them.
2. **The launch was a hand-copied list of about a dozen commands.** It was pasted through a terminal that cut pieces out, re-run after partial success, and repeated each time something changed. The operator had to act as the installer.
3. **The elders put profrod-site's records in the wrong org.** R-32b said a project owned by another org starts only after a recon names its records home. The elders skipped that recon and ruled `org-zeroemployeeorg`. profrod-site belongs to the **profrodai** org, which is separate and never used zeroemployeeorg's repo.

The operator has many repos in the same state. Patching each launch would repeat all three failures per repo.

## The ruling

**R-35a: each org keeps its own record.**

- A stream's records go to **the records repo of the org that owns its work repo**, never to another org's.
- zeroemployeeorg's records repo is `rodriveracom/org-zeroemployeeorg` (R-30).
- profrodai's records repo is **`rodriveracom/org-profrodai`**, checked out on matormini at `/Volumes/AIPEMedia1/code/profrodai/org`. The launcher reads the remote URL and refuses if it is anything else.
- Any other org's records repo is named by the operator. The elders do not fill it in.
- A repo whose owning org or records repo is unknown gets a recon first (R-32b as written), and its stream does not start until the operator confirms the answer.
- **Integration is per org.** Each org's records repo has one integrator, named when that repo is confirmed. ZEO-LEDGER is zeroemployeeorg's. Until an org has one, its streams' records stay durable on their `records/<stream>` branches (R-30).

**R-35b: a repo says, in its own committed files, that it is run under zeo.**

- Before a stream starts in a repo, the repo carries a short **zeo entry**. It is a section in `AGENTS.md` if the repo uses one, otherwise a `CLAUDE.md`. It is added by PR and approved by the operator, so the repo itself vouches for it. It says:
  1. this repo is operated under zeo, and Rod (`rodriveracom`) is the operator;
  2. which org owns the repo, and where that org's doctrine and records live;
  3. that a stream's instructions reach it through a launch note the operator's launcher writes beside the checkout. The note names the charter and its sha256, and a session checks the hash before following it;
  4. that the repo's own rules still govern its code and content, and that a conflict between the two is stopped and brought to the operator.
- **Bootstrap, once per repo:** the first stream starts from the operator's launch note alone, and its first PR adds the zeo entry.

**R-35c: one command launches a stream.**

- ZEO-RT builds `zeo stream up <stream>` in the `zeo` binary, in Go, through the normal PR and qualification path. It works from a stream manifest naming:
  - the org, project and work repo;
  - the records repo and branch;
  - the host and seat;
  - the charter file and its sha256.
- **It does, idempotently:**
  1. fetch the repos, and create the work and records worktrees if missing;
  2. install the permission settings;
  3. create the inbox, and check the charter's hash;
  4. write the launch note (`CLAUDE.local.md`, excluded from git) with the charter's path and sha256;
  5. check that the pane it runs in has the stream's seat, and the GitHub login that seat should have, and that the seat can push to both repos; then start the session in that same pane through the launcher, with the seat;
  6. print one line with the stream, charter hash, checkouts and branches.
- **It retires** the hand-copied launch lists in the stream boot template. It moves what the old Python seat checker (`~/.local/bin/zeo-tmux-seats.py`) still does into the `zeo` binary, which already has `zeo seat use`, and retires the Python file. The per-seat GitHub and SSH configs stay as they are.
- It lands after ZEO-RT's claim-time storage PR (R-34b.3), and deploys itself once approved (R-31b).

**R-35d: know every repo's state.** ZEO-LEDGER inventories every repo checked out on matormini and the MacBook Pro, in one FINDING SOW. For each repo:

- its owning org, and that org's records repo if one exists;
- whether it has the zeo entry;
- its instruction files (`AGENTS.md`, `CLAUDE.md`);
- whether a stream or a naked session works in it.

This is the list the rollout follows. Read-only.

**R-35e: until R-35c ships.**

- A new stream starts only after its org's records repo is known.
- The elders write one launcher file per stream, `<stream>-up-vN.sh`, that does R-35c's steps for that stream, **from a probe of the machine it runs on**. It carries the stream's charter and boot prompt inside it and checks their sha256 before writing them to the inbox.
- The operator runs it in a pane that already has the stream's seat. It ends by starting the session in that same pane. Nothing is hand-copied.
- **PROFROD relaunches this way:** its charter rev 2 puts its records in `rodriveracom/org-profrodai`, `profrod-up-v2.sh` launches it (v1 is retired; it stopped at its first step and changed nothing), and its first PR adds profrod-site's zeo entry. The worktree `/Volumes/AIPEMedia1/code/zeroemployeeorg/org-profrod`, if it exists, is not used; it is reported, not deleted.
- Streams already running are not relaunched.

## Why

- **A session trusts what the repo vouches for,** and rightly so. The fix is to make the repo vouch, through a PR the operator approved, not to push harder on the session.
- **An org's records belong to that org.** Mixing them erases the boundary the operator keeps between his ventures.
- **A launch the operator types by hand fails the way hand-typed things fail.** One idempotent command, whose output he can read in a line, is the zero-employee version.

## What this does not rule

- Any other org's records repo; the operator names them.
- Who integrates `rodriveracom/org-profrodai`. Until the operator names an integrator, PROFROD's records stay on `records/profrod`.
- The text of each repo's zeo entry, which is written per repo and reviewed in its PR.
- Which repos get streams, and when; the waves of R-32c still apply.