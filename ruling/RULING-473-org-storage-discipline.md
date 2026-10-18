---
ruling: 473
genre: ruling
title: "Org storage discipline: documents in mem-, cited artifacts in art-, working output in the project, tooling in tools-; the legacy org repositories take nothing new"
authority: operator
scope: org
status: ACTIVE
landing_commit: self
drafted_by: zeo-ledger
created: '2026-10-10'
updated: '2026-10-12'
amends: "CLAUDE.md section 6, 'Proven instruments have ONE home', whose home becomes tools-<org>; and ZEO-LEDGER SOW-101 decision 2, the private bucket, replaced by art-<org>"
requested_by: "the operator, 2026-10-10: mem- holds only documents; a separate place for what is not organisational memory, under a ruling and discipline; his answers to artifacts DESIGN-01 (artifacts DESIGN-02); revised on the Architect's review of r1 (ans_477a4cd924c27785); and on the Architect's review of r2 (ans_e0d78a6fad01e225), one stale line and the moment section 3.1 takes effect; and on the Architect's ruling ans_55c9538294ba09f5, the stale tools- line fixed"
source_text: "projects/zero-employee/design/RULING-DRAFT-org-storage-discipline-r4.md, revision 4"
source_file_sha256: 7aba4facee60093bafbfdecfac4d6ab0249241fc2ab003ef898e0ca162672dfa
source_commit: 9c4b3b177bdf29ca26c816e3c06f11537a5273a8
adopted_by: "the operator signed this exact text on 2026-10-12 between about 22:37 and 22:39 UTC: \"signed 7aba4facee60093bafbfdecfac4d6ab0249241fc2ab003ef898e0ca162672dfa\", relayed verbatim by the Architect (msg-architect-20261012T223729Z-7b2e72); receipt at projects/zero-employee/evidence/zeo-ledger/RULING-473/operator-signature-receipt.md"
in_force: "since the operator signed it, 2026-10-12 about 22:37 to 22:39 UTC; section 3.1 takes effect at the Recorder's first qualified write, and until then records keep flowing to org-*"
numbered_by: "zeo-ledger, the integrator"
integrator_fields: [ruling, genre, scope, status, landing_commit, source_text, source_file_sha256, source_commit, adopted_by, in_force, numbered_by, integrator_fields]
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-12 · **Status:** `DRAFT` revision 4, not in force · **Supersedes:** r3 · **Design:** artifacts DESIGN-02

**What r4 changes, on the Architect's ruling ans_55c9538294ba09f5, and only this:** r3's section 1.4 said `tools-` PRs
are merged by zeomerger "as they are today". That was never true. zeomerger isn't live yet, the `tools-` repositories
don't exist yet and aren't in its scope, and their first content is the Recorder's one-time import of the cutover, not
a PR. Section 1.4 and section 3.4 now say how `tools-<org>` gets its first content and how it changes after that.

**What r3 changes, on the Architect's review of r2 (ans_e0d78a6fad01e225):**
- section 1.4: `tools-` PRs are reviewed by the council and merged by zeomerger, as they are today, not by the Architect
  and the operator;
- `in_force`: signed now, and section 3.1 takes effect at the Recorder's first qualified write. Until then, records keep
  flowing to `org-*`;
- nothing else changes.

**What r2 changes, on the Architect's review of r1:**
- the 50 MiB artifact limit names the Recorder change that makes it, instead of disagreeing with the Recorder's
  100 MiB;
- removal is said plainly to clear the tree, not history;
- `art-` repositories are private and take no credentials or other people's contact data;
- a citation is permanent, even when the citing document is superseded or voided.

# Ruling draft: org storage discipline

## 1. Four homes

1. **`mem-<org>` holds documents only,** of the closed kinds, written only by the Recorder.
2. **`art-<org>` holds artifacts that documents cite,** written only by the Recorder, through its blob routes. Every
   `art-` repository is private.
3. **Working output stays where the work happens:** the project's work repository and its CI, its worktree, its
   scratch. It is never pushed to an org repository as a batch.
4. **`tools-<org>` holds tooling and configuration.** Its first content is the Recorder's one-time import of the
   legacy tooling, in the cutover. After that it changes only by PRs that the council reviews and zeomerger merges,
   once the merger App is installed on it and it is in the merger's configuration. Until then, no change lands there.

## 2. Kept only while cited

1. **An artifact is uncited until an accepted document names it.**
2. **An uncited artifact is removed from `art-<org>`'s tree after 30 days,** and each removal is logged. **Removal
   clears the tree, not history:** the bytes stay in the repository's Git history. It is not deletion.
3. **A citation is permanent.** A cited artifact is never removed, even when every document citing it is later
   superseded or voided. Superseded and voided revisions stay resolvable, and so does what they cite.
4. **An artifact is at most 50 MiB,** below GitHub's 100 MB refusal. The operator sets each org's uncited quota.
   `art-<org>` is sharded by year.
5. **No credentials and no other person's contact data,** in any artifact. Git history keeps bytes for good, so
   prevention is the only remedy.

## 3. The legacy org repositories

1. **From this ruling, `org-*` takes nothing new** but records flowing through integrations: no tooling and no
   working output.
   - **Transition:** a record's own evidence folder still goes with it, until `art-<org>` accepts uploads.
   - **From that day,** evidence goes to `art-<org>` only.
2. **At the switch, `org-*` freezes read-only.**
3. **Legacy evidence stays there,** and is copied into `art-<org>` only when a new document cites it.
4. **Legacy tooling moves to `tools-<org>`** in the cutover's one-time import (section 1.4), and by reviewed PR after it.

## 4. Amendments

- **CLAUDE.md section 6:** proven stream instruments live in `tools-<org>`, and are copied from there, never rebuilt
  from memory.
- **SOW-101 decision 2:** artifacts' off-site copy is `art-<org>` on GitHub, not a private bucket.

## 5. Enforcement

- **The Recorder refuses:**
  - an artifact over 50 MiB;
  - an upload past the quota;
  - an upload without a submit grant on the org;
  - a text artifact matching a credential pattern or carrying contact data, such as an email address, other than an
    allowlisted org address.
- **The Recorder's limit for artifacts falls from 100 MiB to 50 MiB** in the same zeorecorder change that moves its
  blob routes onto `art-<org>`, with a recorder-intake revision naming it. Until then, nothing is written to `art-`.
- **The integration's D2 lanes refuse** tooling and working output in records branches into `org-*` from this
  ruling, and evidence too once `art-<org>` accepts uploads.
- **The Architect's review refuses** a PR that adds them anywhere this ruling forbids, or that adds credentials or
  another person's contact data.
