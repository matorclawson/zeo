---
design: artifacts
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: SUPERSEDED
decided_into: "artifacts-DESIGN-02-art-repos-decided.md"
requested_by: "the operator, 2026-10-10: mem- holds only documents; generated output and tests are evidence too; projects need a separate place, under a ruling and discipline, for what is not organisational memory, or mem- gets polluted and the legacy org- repositories keep being fed; plan where and how"
owner_seat: zeo-ledger
evidence: projects/zero-employee/evidence/zeo-ledger/importer-DESIGN-01/
---

QUESTION: where does everything that is not organisational memory live, and what rule keeps it from flowing back into mem- or the legacy org repositories?

DECISION: OPEN for the operator. Recommended: approach D. Four homes, each with one writer and one rule, and one discipline: an artifact is kept only while a document cites it.

APPROACHES:
- name: "A, one art-<org> Git repository per org, beside mem-"
  evidence: "It repeats today's problem one repository over. Git keeps every version of every binary forever, so 1.1 GB of zeroemployeeorg evidence and profrod's 448 MB of JPGs would make clones slow again, and nothing stops it filling with whatever a seat produces."
- name: "B, the org's content-addressed blob store, with no rule on what goes in"
  evidence: "Storage is solved (sha256, write-once, off-site bucket, SOW-101 decision 2), but without a retention rule it becomes a dump that nobody can prune, because nobody knows what is still needed."
- name: "C, everything stays in each project's own work repository"
  evidence: "Work repositories are code; their CI and reviews are not built for evidence. Records citing evidence would point into repositories that rewrite, rebase and delete branches."
- name: "D, four homes, one discipline: documents in mem-, cited artifacts in the blob store, working output in the project, tooling in a tools repository; an artifact no document cites expires"
  evidence: "Measured on the four legacy orgs: of 36,629 files, documents are 8,553; evidence and bytes beside documents are 25,882 files, about 1.8 GB; tooling and configuration are about 1,500. Each class has a different reader, writer and lifetime, and D gives each its own."

NOT DECIDING HERE: the off-site bucket's provider, already decided as a private bucket in SOW-101; or the kind list, which is org-memory DESIGN-02.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SUPERSEDED-BY artifacts-DESIGN-02`; the operator chose approach A · **Recommended was:** approach D

# Artifacts DESIGN-01: where everything that is not memory lives

## 1. What there is to place

**Measured by the importer's dry runs** (importer DESIGN-01 section 2), the four legacy orgs hold four different kinds
of thing:

| What | Example | Files | Who reads it, and for how long |
|---|---|---|---|
| **Documents** | SOWs, rulings, designs, content | 8,553 | everyone, for good |
| **Evidence a document cites** | a gate log behind a SHIPPED claim, a render a reviewer judged | part of 25,882 | the reader checking that claim, for as long as the claim matters |
| **Working output** | test runs, generated frames, intermediate JSON, `tmp/`, retries | most of the 25,882 | the seat that made it, for days |
| **Tooling and configuration** | stream instruments, hooks, agent and skill files, `roles/`, `authoring/` | about 1,500 | seats running them; changed like code |

**The legacy repositories mixed all four in one Git history.** That is why they reached 1.25 GB, and why nobody can
prune them.

## 2. Recommended: four homes, one discipline (approach D)

| Home | Holds | Written by | Rule |
|---|---|---|---|
| **`mem-<org>`** | documents only | the Recorder only | DESIGN-01 and the closed kind list |
| **The org's artifact store:** the Recorder's per-org blob store, with its off-site copy | evidence a document cites | the Recorder only, through `POST /v1/blobs?org=` (recorder-intake DESIGN-17) | **kept only while cited** (section 3) |
| **The project's own place:** its work repository's CI artifacts, its worktree or scratch | working output | the project's seats | never sent to mem- or the artifact store as a batch. A seat uploads the one file a document cites |
| **`rodriveracom/tools-<org>`:** a tools repository per org | tooling and configuration | seats, through reviewed PRs, like code | reviewed by the Architect, merged by the operator, never by the Recorder |

## 3. The discipline: kept only while cited

1. **An artifact enters the store only by upload, under one org.** It starts *uncited*.
2. **It becomes *cited* when an accepted document names it,** as `blob:sha256:<hex>` in `refs` or in a `manifest`.
3. **Uncited artifacts expire after 30 days.** A daily sweep removes them, logging each removal with its sha256.
4. **Cited artifacts are kept for good** and copied off-site. A citation is never removed, because document revisions
   are append-only, so a cited artifact never expires.
5. **The Recorder refuses at upload:** a single artifact over 100 MiB, and an org's uncited total over a quota the
   operator sets.
6. **A document may cite at most 256 artifacts** (DESIGN-09's refs bound). Larger evidence sets go in a `manifest`.

**What it gives:** nothing persists because someone produced it; it persists because a document says it matters.
mem- cannot fill with output, because output is never a document, and the store cannot fill with output, because
output nobody cites expires.

## 4. The legacy repositories

- **From the ruling's date, nothing new goes into `org-*`** except records still flowing through integrations, until
  the switch (DESIGN-01 P4). No new evidence, tooling or working output.
- **At the switch they freeze read-only.** Their history stays resolvable through the aliases.
- **Legacy evidence is not bulk-copied.** It stays in the frozen archive, where Git keeps it. An artifact is copied
  into the store only when a new document cites it, so nothing is moved that nobody reads.
- **Legacy tooling moves to `tools-<org>`** by a normal reviewed PR, owned by the seats that run it.

## 5. What changes for a seat

- **To record work,** submit a document: `zmsg record submit`.
- **To back a claim with evidence,** upload the file (`zmsg record blob put --org <org> <file>`) and cite its
  `blob:sha256` in the document's `refs`.
- **Everything else stays where the work happens:** CI, the worktree, scratch. It is never pushed to an org
  repository.
- **To change a tool,** open a PR on `tools-<org>`.

**CLAUDE.md section 6's "proven instruments live in `tools/stream-instruments/` in the private org repo"** becomes
"... in `tools-<org>`". The ruling amends it.

## 6. For the operator to decide

1. **The approach:** D as recommended, or A, B or C.
2. **The expiry for uncited artifacts:** 30 days recommended.
3. **The tools repositories:** one per org (`tools-zeroemployeeorg` and so on), or one shared `zeo-tools`.
4. **Legacy evidence:** left in the frozen archive and copied on citation (recommended), or bulk-copied now.

**Once decided, ZEO-LEDGER drafts the ruling** for the operator's signature, with the Architect's review, and builds
the cited-or-expired sweep into the Recorder.
