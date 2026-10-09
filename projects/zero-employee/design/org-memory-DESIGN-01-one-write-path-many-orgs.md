---
design: org-memory
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: DECIDED
decided_into: "ZEO-LEDGER-SOW-101, where the operator adopted this design on 2026-10-09"
requested_by: "the operator, 2026-10-09: seats no longer write the org repositories directly; with Zeo Messenger, authoring is detached from storage; restructure how every org stores its markdown (org-rasahq, org-zeroemployeeorg, org-profrodai, and more later) so it grows to thousands or hundreds of thousands of documents and keeps the organisation informed, up to date and aware; the hierarchies may be fully reorganised"
owner_seat: zeo-ledger
evidence: projects/zero-employee/evidence/zeo-ledger/org-memory-DESIGN-01/org-recon-v1.out
---

QUESTION: how should every org store its documents, so storage grows to hundreds of thousands of them and no seat writes Git directly?

DECISION: one writer, the Recorder, takes documents from seats through Messenger and stores them in one private `mem-<org>` repository per org, laid out flat by document ID.

APPROACHES:
- name: "A, each seat keeps pushing its own records branch into the org-<org> repositories, integrated daily"
  evidence: "This is today's process. Each integration takes hours, lanes and the board grow with every seat, and every seat holds a token that can write Git."
- name: "B, one Recorder writes mem-<org> repositories, and seats submit through Messenger"
  evidence: "Chosen. One credential, the zeo-recorder App, scoped to exactly the four mem- repositories (app-check verified the grant), and validation at intake."
- name: "C, a database as the store"
  evidence: "It loses the durable, diffable text history the org relies on. An index can be derived from Git instead."

NOT DECIDING HERE: the intake contract (the recorder-intake designs), the importer's mapping of legacy paths, or retention.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `DESIGN`, the decisions in section 10 are the operator's

# Org memory: one write path, many orgs, any scale

**One line:**
- **Seats write documents through Messenger, never through Git.** A single writer, the Recorder, validates, numbers
  and stores each document.
- **Git stays the durable text store,** one repository per org, with a flat layout keyed by document ID, not by who
  wrote it.
- **Binaries live in a content-addressed blob store.**
- **A derived catalog makes everything findable.**
- **Every accepted document is dispatched to the seats it concerns.**

## 1. What we have (measured 2026-10-09, `org-recon-v1.out`)

| Org | Files on main | Size | Markdown | Commits | Branches |
|---|---|---|---|---|---|
| zeroemployeeorg | 27,780 | 1.25 GB | 8,202 (670 MB) | 7,439 | 38 |
| profrodai | 7,442 | 1.13 GB | 1,283 | 987 | 121 |
| rasahq | 1,195 | 26 MB | 923 | 165 | 32 |

**What hurts:**

1. **Documents and bytes are mixed.**
   - zeroemployeeorg holds 8,755 JSON files, 2,590 logs, 861 PNGs and 291 JPGs.
   - profrodai holds 428 MB of JPGs and 267 MB of JSON.
   - Some ".md" files are 25–97 MB dumps (the largest is 96.6 MB).
   - Clones are slow, and every reader pays for bytes nobody reads.
2. **The path is the identity, and the path encodes who wrote it** (`projects/<p>/sow/<seat>/...`, up to 11 levels
   deep). Reorganising a project means moving files, which breaks every reference to them.
3. **Every seat writes Git itself.** That needs per-seat branches (191 across the three orgs), credentials per host,
   and an integration PR for the operator to merge each time. Pomar has been blocked for days on a credential alone.
4. **Metadata is uneven.** About 31% of zeroemployeeorg's markdown carries frontmatter, against 96% in rasahq, so a
   machine can't reliably answer "what's open, what's superseded, who owns it".
5. **Kinds have sprawled.** There are about 15 different second-level folders (`imported`, `evidence`, `sow`,
   `recon`, `briefs`, `review-packets`, ...), with no closed vocabulary.
6. **Finding things means grep.** There's no catalog, no search, and no "tell me when this changes".
7. **Awareness is manual.** A seat learns about a new record when someone mails it.

## 2. Principles

1. **Authoring is detached from storage.** Seats submit; one writer stores. A seat needs no Git, no branch and no
   credential.
2. **Git stays the durable store for text.** It's content-addressed, keeps full history, gives every change a diff,
   and GitHub is the off-site copy. But only the Recorder writes it.
3. **A document's identity is its ID, never its path.** Its path is derived from the ID and never changes. Projects,
   streams and owners are metadata, so reorganising the org never moves a file.
4. **Revisions are append-only.** Each revision is a new immutable file. A `record_ref` names one exact revision, as
   today (record-ref DESIGN-01).
5. **Text in Git, bytes in the blob store.** Anything that isn't a reasonably sized text document is stored by its
   sha256 and referenced as `blob:sha256:<hex>`.
6. **Indexes are derived.** The catalog, the search, the boards and the browsable views are rebuilt from the store at
   any time. None of them is canonical.
7. **Acceptance produces awareness.** Every accepted revision is dispatched to its owners and subscribers.
8. **Nothing is deleted, and legacy stays resolvable.** Every old path maps to its new ID forever.

## 3. The pieces

```
 seat ──zmsg record submit──▶ Messenger ──▶ Recorder ──commit──▶ memory-<org> (Git, text)
   ▲                                          │   └──put──────▶ blob store (sha256, bytes)
   │                                          └──index────────▶ catalog (SQLite + full-text search)
   └──────── dispatch with record_ref ◀───────┘                   │
 seat ──zmsg record search / show / list ──▶ catalog (read API, through Messenger) ┘
```

| Piece | What it is | Owner |
|---|---|---|
| **memory-&lt;org&gt;** | One Git repository per org, the canonical text, written only by the Recorder | ZEO-LEDGER |
| **Blob store** | Content-addressed files on matormini (`blobs/sha256/ab/cd/<hex>`), backed up daily, with an off-site copy | ZEO-LEDGER |
| **Recorder** | The single writer: validates, numbers, stores, commits in batches, pushes, answers with a `record_ref` | ZEO-LEDGER |
| **Catalog** | A derived SQLite database: documents, revisions, links, subscriptions, full-text search | ZEO-LEDGER builds; served through Messenger |
| **Messenger** | Carries submissions and dispatches; exposes the catalog's read API (zeoapp's catalog request, SOW-89) | Messenger seat |

**Why one repository per org, not one for everything:**
- Orgs are separate trust domains. rasahq is its own org with its own seats.
- GitHub grants access per repository, and Pomar's guest mirrors are per org.
- One org's growth never slows another.

The catalog spans all orgs, so cross-org search and links still work.

## 4. The document model

**ID:** `<ORG>-<KIND>-<seq>`, a per-org, per-kind sequence, for example `ZEO-SOW-004123` or `RASA-DESIGN-000017`.
- It's short, sortable, readable aloud, and never reused.
- Old IDs such as `ZEO-LEDGER-SOW-95` become aliases.
- Stream and project are fields, not part of the ID, so a stream can move projects without renumbering.

**Path:** `docs/<kind>/<bucket>/<ID>/r<NNN>.md`, where `bucket` = seq ÷ 1000. For example
`docs/sow/004/ZEO-SOW-004123/r002.md`.
- No folder ever holds more than about 1,000 entries, at any scale.
- A document's revisions sit together.

**Kinds** are a closed list the Recorder enforces; adding a kind is a design revision:
`sow`, `ruling`, `design`, `brief`, `note` (elders' and advisers'), `handover`, `recon`, `review`, `learning`,
`charter`, `receipt`, `manifest` (an evidence index pointing at blobs), `archive` (imported issues and threads).

**Frontmatter `memory/v2`.** Every revision carries it, and the Recorder fills what it can:

```yaml
schema: memory/v2
id: ZEO-SOW-004123
rev: 2
org: zeroemployeeorg
project: zeomessenger
stream: zeo-ledger
kind: sow
title: "Codex seats wake on new mail"
status: HELD
author: zeo-ledger            # the submitting seat, from Messenger's authenticated identity
created: 2026-10-09T18:40:00Z
supersedes: {id: ZEO-SOW-004123, rev: 1}
refs: [ "ZEO-DESIGN-000031@r1", "zmsg:msg-zeo-rt-...", "blob:sha256:9a96..." ]
aliases: [ "ZEO-LEDGER-SOW-100", "projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-100-....md" ]
```

**A status change is a new revision.** It's cheap at our sizes, and the history stays in one place.

## 5. The write path, as a seat sees it

```
zmsg record submit --kind sow --project zeomessenger --title "..." --file draft.md [--supersedes ZEO-SOW-004123]
  → "accepted ZEO-SOW-004124 r1" with its record_ref, or "refused: <reasons>"
zmsg record show ZEO-SOW-004124 [--rev 1]     zmsg record list --project zeomessenger --kind sow --status HELD
zmsg record search "codex queue"              zmsg record watch --project zeomessenger      (subscribe)
```

**What the Recorder checks before accepting:**
- the schema and the kind;
- the author's grant for that org, project and kind (a grants file, like Messenger's nodes file);
- the lint, as sow-lint today;
- a size limit, so large bytes go to the blob store;
- a secret scan;
- that `supersedes` names the current revision.

**What happens after accepting:**
- commits are batched (every few minutes, or every N documents), never one push per document;
- views and the board are regenerated;
- a dispatch goes to the owner, the stream, the names in `refs`, and subscribers.

A refusal is a reply, never a silent drop.

**Rulings and other reserved kinds** need the operator's signature, recorded as a `receipt`, before the Recorder
accepts them. That is the gold rule in the new model.

## 6. Staying informed and aware

- **Dispatches** go out on every accepted revision, as above.
- **A daily digest per seat:** what changed in its projects and what's waiting on it.
- **Boards per org,** generated from the catalog (the successor of `STATE.md`): open work by status, what's stale
  (no revision in N days), what's blocked, and who's waiting on whom.
- **Browsable views for humans on GitHub,** generated and committed by the Recorder: `views/by-project/`,
  `views/by-status/`, `views/recent.md`. They're regenerated, never hand-edited.
- **One search across all orgs,** through `zmsg record search` and the read API that zeoapp asked for.

## 7. Scale

**At 100,000 documents of about 10 KB each,** that's about 1 GB of text per org, with folders capped at about 1,000
entries. Git handles that comfortably: the Linux kernel has about 80,000 files and over a million commits. SQLite
with full-text search handles millions of rows.

**Clone size stays small because bytes live in the blob store.**

**Beyond about 500,000 documents or 5 GB in one org,** add `memory-<org>-<n>` shards by period. IDs don't change; the
catalog maps each ID to its shard.

## 8. Migration (nothing deleted, no history rewritten)

| Phase | What | Result |
|---|---|---|
| **P1 pilot** | Build the Recorder, blob store and catalog. Create `memory-rasahq`, the smallest org with the best frontmatter. | The write path proven on one real org |
| **P2 importer** | Walk each legacy repository's `main`, classify every file, assign IDs, write `r001` with provenance (legacy repo, path, commit, sha256), move bytes to the blob store, write the alias table | A dry-run report per org first: counts per kind, the unclassified list, the size saved |
| **P3 orgs** | Import zeroemployeeorg and profrodai; legacy repositories become read-only archives | Old paths resolve through the aliases |
| **P4 switch** | Seats use `zmsg record submit`; records branches and integration PRs retire; the 191 branches become archive tags | No seat touches Git |

**The importer's classes, from today's folders:**
- `sow`, `ruling`, `design`, `briefs`, `handover`, `recon` and `review*` map to kinds.
- `imported/` (10,906 files) becomes `archive`.
- `evidence/` becomes a `manifest` plus blobs.
- Markdown over 1 MB becomes a blob with a short `brief` pointing at it.
- Anything unmatched is listed for a human, never guessed.

## 9. Ownership and doctrine

**ZEO-LEDGER owns:** the store, the Recorder, the schema, the IDs, the kinds and the catalog. "The records are
ZEO-LEDGER's" (record-ref DESIGN-01).

**Messenger carries submissions and dispatches,** and serves the read API. By r18, new Messenger features belong to
the Messenger seat, so the read API is specified here and built with that seat.

**Doctrine that holds unchanged:**
- delivery confers no authority;
- acknowledged means read;
- a cited message is never deleted;
- a `record_ref` names one exact version.

## 10. Decisions for the operator

1. **New repositories or restructure in place?** I recommend new `rodriveracom/memory-<org>` repositories. The legacy
   `org-*` repositories freeze intact as archives, so no rewrite of 8,600 commits and no broken links during the move.
2. **Where the blob store's off-site copy lives:** a private cloud bucket, the NAS, or Git LFS. I recommend a private
   bucket plus the daily local backup; LFS on GitHub charges for storage and bandwidth.
3. **Do memory repositories need PR approval?** I recommend no: the Recorder writes `main` directly behind its
   validation, and the operator signs only reserved kinds (rulings, charters).
4. **The ID scheme** in section 4, or another.
5. **Pilot org:** I recommend rasahq.
6. **Pace:** pilot first, or all three orgs at once. I recommend the pilot, then the importer's dry runs for all
   three before any switch.

## 11. What ZEO-LEDGER does once these are decided

1. A SOW for P1, with the Recorder, blob store and catalog as Go programs on matormini under launchd, with tests and
   a live pilot.
2. The importer dry run on all three orgs, with a per-org report: what maps where, what's unclassified, the bytes
   moved.
3. A council packet, if the operator wants the elders to review the design first.
