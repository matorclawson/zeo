---
design: importer
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: DECIDED
decided_into: "zeorecorder import-write (branch zeo-ledger/importer-write, 7abf07f); the staged local repositories under /Volumes/AIPEMedia1/code/zeroemployeeorg/orgmem"
supersedes: importer-DESIGN-02-documents-only-rules.md
requested_by: "the operator, 2026-10-10: migrate the thousands of documents and prepare everything for the other two repositories agreed for each org; set it all up locally, to be initialised on GitHub later"
owner_seat: zeo-ledger
evidence: projects/zero-employee/evidence/zeo-ledger/importer-DESIGN-03/staged-import-verification.txt
---

QUESTION: how does an imported document carry its memory/v2 metadata while keeping the legacy bytes exact, and what goes into each org's three repositories?

DECISION: each revision is two files, r001.md holding the legacy bytes exactly and r001.meta.json holding everything the import adds; mem-<org> takes the documents, tools-<org> the tooling at its legacy paths with a provenance manifest, and art-<org> starts as an empty laid-out store.

APPROACHES:
- name: "A, rewrite each document's frontmatter to memory/v2"
  evidence: "It changes the bytes, so a record_ref over the imported revision no longer equals the legacy blob, and 11 legacy headers cannot be parsed at all (importer DESIGN-01). Provenance would rest on a transformation instead of identity."
- name: "B, legacy bytes exact, metadata in a sidecar"
  evidence: "Chosen. Every written file's git blob equals its legacy blob: 9,108 documents and 1,479 tooling files, zero mismatches. The metadata is still machine-readable and complete."

NOT DECIDING HERE: how the Recorder writes new revisions after the import, which carry memory/v2 in their own frontmatter as DESIGN-01 says; or the push, which waits for the operator's repositories.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DECIDED` · **Supersedes:** importer DESIGN-02, whose rules stand unchanged

# Importer DESIGN-03: the staged import

## 1. mem-<org>

| Path | What |
|---|---|
| `docs/<kind>/<bucket>/<ID>/r001.md` | the legacy bytes, exactly |
| `docs/<kind>/<bucket>/<ID>/r001.meta.json` | memory/v2: `id`, `rev`, `org`, `project`, `stream`, `kind`, `lifecycle` when added, `title`, `status`, `author` null, `author_assurance` `imported`, `created`, `aliases`, and `provenance` (legacy repository, commit, path, git blob, sha256), plus any `frontmatter_refusal` |
| `index/aliases.tsv` | each legacy path, its ID and kind |
| `index/import-<commit>.tsv` | the full plan, including artifacts left in place, excluded files and listed files |
| `state/sequences.json` | the next sequence per kind |
| `README.md` | the layout and the source |

**Project and stream** are read from the legacy path: `projects/<project>/<kind folder>/<stream>/`.

## 2. tools-<org>

**Every file classed as tooling and configuration** sits at its legacy path, with its mode. `MANIFEST.tsv` records each
file's legacy git blob, sha256, size, mode and reason.

**The navigation files are not here;** ZEO-RT generates them.

## 3. art-<org>

**An empty store, laid out:** `artifacts/sha256/`, `sweep/log.jsonl`, `state/uncited-quota.json` (null until the
operator sets it), and a README stating the storage rules.

**No legacy evidence is copied** (artifacts DESIGN-02).

## 4. Staged, not pushed

**The twelve repositories are local git repositories with one commit each** and no remote.

**`mem-<org>` already exists on GitHub** with the operator's README and the pilot's `RECORDER.md`. The push bases the
import on that history; it does not replace it.
