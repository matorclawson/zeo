**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — Sovereign Agent

This is the cognitive half of `zeo.seat-handover/v1` for the outgoing
Principal binding `principal-sovereign-agent-sap1-20260901-codex`. Reachable
bytes prevail over every sentence below. The incoming binding must verify the
bundle digest, re-fetch every mutable observation, declare discrepancies, and
file a ResumeReceipt before making a Sovereign Agent decision.

## 1. Authority and operating state

The Operator directed preparation of this SeatHandover on 2026-09-05. It does
not itself release `sap1`, claim a successor binding, restart the paused Master
or Sparring seats, or transfer authority to an unnamed runtime.

The org is temporarily operating with Principals only while the Master/Sparring
workflow is refactored. The successor must preserve that hold until the
Operator explicitly lifts it. Do not address, provision, or rotate Master or
Sparring merely because older briefs name work for those seats.

Registry ground at cutoff:

- handle: `sap1`;
- seat/project: `principal` / `sovereign-agent`;
- binding: `principal-sovereign-agent-sap1-20260901-codex`;
- provider: `Codex`;
- observed GitHub subject: `matorclawson/261499607`;
- state: `ACTIVE`;
- claim: org issue #182 comment `5493261938`, server time
  `2026-09-01T11:31:22Z`;
- no `REGISTRY-RELEASE` for `sap1` existed at the handover cutoff.

The successor must not reuse `sap1`. The seat persists, but a new runtime
binding takes the next free `sapN` handle only after independently enumerating
the registry and receiving Operator seating authority.

## 2. Current immutable product state

### Sovereign Agent

Repository `profrodai/sovereign-agent` is clean on remote `main` at
`3ad8e52788b9c10902e166cf3ddc6fa108e22a12`, the merge of release PR #85.
There are zero open pull requests.

Version 1.4.0 is complete and immutable:

- annotated tag object:
  `83b0a3086c9747791f86605fcaf6eaf1c0d3cd72`;
- peeled tag target:
  `3ad8e52788b9c10902e166cf3ddc6fa108e22a12`;
- GitHub release: published, non-draft, non-prerelease;
- publish run `33991592109`: successful;
- PyPI wheel SHA-256:
  `6e2f9ef97fd269cf9d8b2868c8b45d8a714eb74caed2c1895dee4bc9401e625c`;
- PyPI sdist SHA-256:
  `de6397aabe98c066a5227961c6551372df411da6252a22d50708bc5e924ff6c9`;
- a fresh registry-only Python 3.14 installation reported 1.4.0 through the
  CLI, import, and distribution metadata, and `sovereign-agent doctor` passed.

Do not recreate tag `v1.4.0`, rerun its publication, or attempt to overwrite
the immutable PyPI artifacts.

### What 1.4.0 contains

The teaching framework remains standard-library-first with Pydantic as its sole
runtime dependency. The recent program added six implementation-grounded
mechanisms without turning the project into a production platform:

1. independent isolation-policy planes with deny precedence;
2. durable automation state and explicit non-fire/fire transitions;
3. recoverable context compaction that preserves source evidence;
4. session incarnations, leases, fencing, and delivery attempts;
5. bounded tool discovery followed by independent policy enforcement; and
6. visibility-first hybrid memory with score provenance.

PR #84 subsequently closed two correctness gaps: collision-safe same-directory
temporary files for `atomic_write`, and reservation-aware positive-quantity
sale recording with contention/no-partial-write proofs. The canonical technical
and release evidence is in the two current briefs named in section 6.

## 3. Book and publication state

The canonical clean Markdown book source remains
`profrodai/sovereign-agent/book`. `rodriveracom/profrod-site` derives its
content collection from that source and adds publication frontmatter; edits do
not flow from the site back into the book repository.

At site `main` `85eb6e0c77a5d481748aba7e25e671700417551f`:

- all 13 derived chapters carry one source SHA,
  `decff5e6150e01d001bcb28b4d20819e57b8e30a`;
- that source commit is an ancestor of released Sovereign Agent `main`;
- the deterministic `technical-book-publisher-readiness-v1` report marks
  `ready: true`, 13 of 13 chapters at or above 90, average 96, minimum 93,
  maximum 99, and 60,438 scored body words;
- `https://profrod.ai/book`, the first chapter route, and the final chapter
  route returned HTTP 200 at cutoff.

The score is an iteration and regression instrument. It is not Manning,
O'Reilly, reader, editorial, accessibility, or visual acceptance. Perceptual
quality remains an eyes-on-render judgment.

Profrod-site PR #51 was open at cutoff, but it is titled “Add student
credential doctor and safe rotation wizard” and is outside Sovereign Agent
scope. Do not review, merge, block, or adopt it from this handover.

## 4. Resources state

`profrodai/sovereign-agent-resources` remote `main` is
`79ad97f1282e0d072a574c0e9b1b31c072ecf852`, the merge of PR #11.
There are zero open pull requests. The shared pin, two maintained project pins,
two lockfiles, README verification lines, and the advanced-patterns `uvx`
command all target Sovereign Agent 1.4.0. `make validate`, every-project install,
and both Sovereign Agent smoke checks passed locally and in hosted CI.

The preceding org closeout says resources PR #11 is pending. That was true when
the closeout candidate was authored and false after PR #11 merged at
`2026-09-05T21:33:21Z`. Treat the merge commit above as the current ground.

One non-blocking tooling finding remains: `migrate_catalog.py` rewrites exact
`package==version` README forms but not the human-readable `Verified with:
package version` or `uvx package@version` forms used by these resources. The
1.4.0 migration corrected those current strings explicitly. No tooling-fix
packet has been authorized.

## 5. Workspaces and contamination boundary

The handover was re-derived in fresh clean clones at these exact heads:

- org: `9fbb311f13158d66feda28dd4a1921d97ed4833c`;
- sovereign-agent: `3ad8e52788b9c10902e166cf3ddc6fa108e22a12`;
- sovereign-agent-resources:
  `79ad97f1282e0d072a574c0e9b1b31c072ecf852`;
- profrod-site: `85eb6e0c77a5d481748aba7e25e671700417551f`.

The shared checkout `/Users/rodbot/code/zeroemployeeorg/org` is stale at
`82e3768fa0c06d3f087e7a06bc8601a8130a516b` and contains two untracked trees:

- `projects/sovereign-agent/sow/sa-pr415-split/`;
- `projects/zero-employee/sow/zeo-app-vs0/`.

Their ownership is unknown to this seat. Do not clean, stage, relocate, or use
that checkout as evidence. Start from a fresh clone or isolated worktree rooted
at current `origin/main`.

## 6. Durable record to read first

In the org corpus, begin at:

1. `projects/sovereign-agent/briefs/README.md`;
2. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-RELEASE-1.4.0-PUBLICATION-CLOSEOUT-AND-RESOURCES-HANDOVER-2026-09-05.md`;
3. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-RELEASE-1.4.0-HANDOVER-2026-09-05.md`;
4. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-PUBLISHER-QUALITY-MERGE-CLOSEOUT-2026-09-05.md`;
5. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-SIX-MECHANISMS-IMPLEMENTATION-HANDOVER-2026-09-05.md`;
6. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-SIX-MECHANISMS-BOOK-INTEGRATION-HANDOVER-2026-09-05.md`; and
7. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-CONTINUITY-RECONCILIATION-2026-09-05.md`.

The corpus index and latest release closeout are orientation. Immutable repo,
GitHub, workflow, registry, and deployed-route observations still require a
fresh read.

## 7. Open obligations and decisions

There were no open Sovereign Agent pull requests, no open resources pull
requests, no unread message addressed to this Principal on the project mailbox
after the completed work, and no pending Sovereign Agent scope decision at the
cutoff.

The release, resources migration, six-mechanism implementation, book
integration, publisher-quality wave, and site re-pin are complete. Do not turn
completed work into a successor packet merely to create activity.

The only active correlation created by this artifact is the seat transition
itself: verify, reconcile, and receipt this handover. New product work requires
a new Operator request and grounded scope decision.

## 8. First three acts for the successor

1. Read `handover.yaml`, `manifest.sha256`, and this file to EOF. Verify the
   manifest digest and the remotely filed handover-body digest. Refuse if they
   do not match.
2. Re-fetch issue #182 occupancy, all four repository default-branch heads,
   open PRs, GitHub release/tag target, PyPI JSON, the site score source SHA,
   and the three public book routes. List every discrepancy in a ResumeReceipt;
   do not silently normalize drift.
3. After Operator seating authority, mint the next free Principal handle and
   file the claim and ResumeReceipt through the then-current workflow. Preserve
   the Master/Sparring pause and wait for a new Sovereign Agent directive. Do
   not infer an assignment from old “next” language.

## 9. Must not restart

- the 1.4.0 version bump, tag, GitHub release, or PyPI publication;
- the resources 1.4.0 migration;
- the six-mechanism implementation or its book integration;
- the publisher-quality/book-score wave;
- the profrod-site book re-pin at source
  `decff5e6150e01d001bcb28b4d20819e57b8e30a`;
- Unit 12, closed by RULING-418; or
- any Master/Sparring workflow while the Operator's pause remains active.

## 10. Honest limitations

- No human publisher has accepted this manuscript. The score and site render
  cannot make that claim.
- No live provider, Andrea evaluation, or production-readiness proof is implied
  by the 1.4.0 release.
- This handover does not prove maintainers receive private-vulnerability
  notification email; it proves only that private reporting was enabled and
  the reporter route was reachable in the prior recorded audit.
- GitHub issue comments are the current messenger and registry substrate. The
  native SeatHandover journal described by Unit 2D-III is a target architecture,
  not a reason to invent native receipt IDs that the live bootstrap does not
  expose.
