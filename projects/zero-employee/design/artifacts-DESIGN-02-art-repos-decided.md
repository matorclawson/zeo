---
design: artifacts
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: DECIDED
decided_into: "RULING-DRAFT-org-storage-discipline-r1.md, for the operator's signature"
supersedes: artifacts-DESIGN-01-where-non-memory-lives.md
requested_by: "the operator's four answers of 2026-10-10 to artifacts DESIGN-01 section 6: an art-<org> Git repository; uncited artifacts expire after 30 days; one tools repository per org; legacy evidence left in place and copied when cited"
owner_seat: zeo-ledger
---

QUESTION: where does everything that is not organisational memory live, and what rule keeps it from flowing back into mem- or the legacy org repositories?

DECISION: four homes. Documents in mem-<org>. Artifacts a document cites in an art-<org> Git repository, written only by the Recorder; uncited artifacts leave its tree after 30 days. Working output in the project. Tooling in a tools-<org> repository. Legacy evidence stays in the frozen org repositories and is copied only when cited.

APPROACHES:
- name: "A, an art-<org> Git repository per org"
  evidence: "The operator's choice. It keeps artifacts diffable, reviewable and on GitHub like everything else, with one writer and no separate bucket to run. Its cost is that Git keeps every version in history; section 3 bounds that."
- name: "D, the Recorder's content-addressed blob store with an off-site bucket"
  evidence: "ZEO-LEDGER's recommendation, not chosen. Expiry would free storage there, but it adds a second storage system to operate, outside GitHub."

NOT DECIDING HERE: the kind list (org-memory DESIGN-02); or how the Recorder batches artifact commits, which is an implementation detail under section 3's limits.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DECIDED` by the operator · **Supersedes:** DESIGN-01, whose measurements and section 1 stand

# Artifacts DESIGN-02: art- repositories, decided

## 1. The four homes

| Home | Holds | Written by |
|---|---|---|
| `rodriveracom/mem-<org>` | documents only | the Recorder only |
| `rodriveracom/art-<org>` | artifacts that documents cite: evidence, renders, logs behind a claim | the Recorder only, through `POST /v1/blobs?org=` (recorder-intake DESIGN-17) |
| the project's own place | working output: test runs, generated frames, intermediate files, scratch | the project's seats; never sent as a batch |
| `rodriveracom/tools-<org>` | tooling and configuration | seats, by PRs the Architect reviews and the operator merges |

**The Recorder's blob routes stay the interface.** Behind them, `art-<org>` replaces the local store and the private
bucket of SOW-101 decision 2. GitHub is the off-site copy.

## 2. The discipline: kept only while cited

1. **An artifact enters `art-<org>` only by upload,** at `artifacts/sha256/<ab>/<hex>`. It starts *uncited*.
2. **It is *cited* once an accepted document names it,** as `blob:sha256:<hex>` in `refs` or in a `manifest`.
3. **An artifact still uncited after 30 days** is removed from `main`'s tree by the Recorder's daily sweep. Each
   removal is logged with its sha256 in `art-<org>`'s own sweep log.
4. **A cited artifact is never removed.** Document revisions are append-only, so a citation never goes away.

## 3. Bounding the repository

**Git keeps every version in history.** An artifact removed from the tree still occupies storage, so growth is limited
at entry, not by expiry:
- **Per artifact:** at most 50 MiB. GitHub warns at 50 MB and refuses files over 100 MB. This replaces DESIGN-09's
  100 MiB for artifacts.
- **Per org:** uncited uploads are capped by a quota the operator sets. The Recorder refuses past it.
- **Per year:** `art-<org>` is sharded by year (`art-<org>-2027`, ...), as org-memory DESIGN-01 section 7 shards mem-.
  A closed year's repository can be archived whole. IDs and citations don't change, because the Recorder maps each
  sha256 to its shard.

## 4. The legacy repositories

- **From the ruling's date, nothing new goes into `org-*`** except records still flowing through integrations, each
  with its own evidence folder until `art-<org>` accepts uploads.
- **At the switch they freeze read-only.**
- **Their evidence stays there.** An artifact is copied into `art-<org>` only when a new document cites it.
- **Their tooling moves to `tools-<org>`** by reviewed PR.

## 5. What the operator creates

**The repositories,** private, in `rodriveracom`:
- `art-zeroemployeeorg`, `art-rasahq`, `art-profrodai` and `art-ducktyperai`, each with the Recorder App installed
  (contents write only);
- `tools-zeroemployeeorg`, `tools-rasahq`, `tools-profrodai` and `tools-ducktyperai`, with the same branch rules as
  other gold repositories (RULING-467 amendment 3).

**The uncited quota** per org.
