---
design: importer
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: SUPERSEDED
decided_into: "importer-DESIGN-02-documents-only-rules.md"
requested_by: "the operator, 2026-10-10: migrate everything into the mem- repositories, with the new architecture there (org-memory DESIGN-01 section 8, P2)"
owner_seat: zeo-ledger
evidence: projects/zero-employee/evidence/zeo-ledger/importer-DESIGN-01/
---

QUESTION: how does each legacy org repository's file become a document, a stored blob or nothing in its mem- repository, without anyone guessing?

DECISION: OPEN until org-memory DESIGN-02 settles the kind list and the artifact store has a ruling; the operator answered the listed groups on 2026-10-10 (section 3). Decided here: fixed path rules, a dry run before any write, IDs assigned per kind in path order, a refused header that never refuses the document, and every uncovered file listed.

APPROACHES:
- name: "A, classify by each document's own header (genre, kind)"
  evidence: "Measured on the listed rasahq files, only intake carries a usable genre. 372 drafts and the knowledge-hub files carry none, and about 31% of zeroemployeeorg's markdown has no header at all (org-memory DESIGN-01 section 1)."
- name: "B, fixed path rules, with what they miss listed for a human"
  evidence: "Chosen. Over the four orgs' 36,629 files, the rules place 34,487, and list 2,142 with a reason (the dry-run reports in the evidence folder). The same commit always gives the same plan."
- name: "C, a model reads each file and picks a kind"
  evidence: "That is guessing, which DESIGN-01 rules out. Its answers are not reproducible from the commit."

NOT DECIDING HERE: the write itself, which is P3 and follows these answers; or the Messenger mailbox history, which arrives through export/v1 (SOW-113), not through this importer.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SUPERSEDED-BY importer-DESIGN-02` · **Tool:** `zeo-recorder import-dryrun`, zeorecorder PR 4

# Importer DESIGN-01: how legacy files are classified

## 1. The rules, in order

1. **A dot directory, or `CLAUDE.md`, `AGENTS.md` or `GEMINI.md`:** listed as repository configuration.
2. **Anything under `evidence/` or `receipts/`:** evidence, stored as blobs and listed in one `manifest` per folder.
3. **Non-markdown inside a document folder** (`sow/`, `recon/`, `imported/` and the rest of rule 5): that folder's
   evidence, handled the same way.
4. **Markdown over 1 MiB:** stored as a blob, with a `brief` pointing at it.
5. **Otherwise, the deepest folder that names a kind decides:**
   - `sow`, `ruling` and `rulings`, `design`;
   - `handoff`, `handover` and `handovers` give `handover`;
   - `recon`;
   - `review`, `reviews` and `review-packets` give `review`;
   - `briefs` and `brief` give `brief`;
   - `learnings` gives `learning`;
   - `imported` gives `archive`;
   - `charter` and `charters` give `charter`.
6. **Anything else is listed** with its reason, and stays in the legacy archive until someone decides.

**Each document's ID** is `<PREFIX>-<KIND>-<seq>`, assigned per kind in path order.

**A refused header does not refuse the document.** Its bytes import as they are, and the refusal is listed.

**Provenance on each `r001`:**
- the legacy repository;
- the path;
- the commit;
- the git blob id;
- the legacy path as an alias.

## 2. The dry runs

| Org | Prefix | Commit | Files | Documents | Evidence | Large markdown | Listed | Blob store |
|---|---|---|---|---|---|---|---|---|
| rasahq | RASA | `c961bee7` | 1,214 | 96 | 552 | 0 | 566 | 540 blobs, 22.6 MB, 12 manifests |
| zeroemployeeorg | ZEO | `b8d54998` | 27,898 | 7,196 | 19,335 | 42 | 1,325 | 15,374 blobs, 1.09 GB, 326 manifests |
| profrodai | PROFROD | `b05d3c47` | 7,442 | 1,226 | 5,984 | 9 | 223 | 4,918 blobs, 784 MB, 24 manifests |
| ducktyperai | DT | `7a5fa360` | 75 | 35 | 11 | 1 | 28 | 12 blobs, 2.5 MB, 1 manifest |

**11 headers are refused:** 6 in zeroemployeeorg and 5 in profrodai, all duplicate keys.

**No file exceeds the 100 MiB blob limit.**

**The mapping files are not committed,** because zeroemployeeorg's alone is 6.7 MB. Each is reproducible from its
commit with the tool, and its sha256 is in the evidence.

## 3. The operator's answers, 2026-10-10

**Asked about the listed files** (2,142 across the four orgs), the operator answered in his own words. Recorded here,
each with its consequence.

**1. Publishable content: a new kind, `content`.** rasahq's drafts, knowledge-hub pages and editorial notes (388)
become `content`. This revises org-memory DESIGN-01's closed list.

**2. mem- holds only documents.** In his words: "We have to be careful what we define as 'evidence' as generated output
or tests is also evidence. We do need a separate repo for all that chaos of evidence, thousand of other things, etc,
but we need there a ruling and discipline, else, mem- also risks getting polluted, and the old org- will continue
being fed with a mix of things. It is clear that the projects need a place to store that information that is not
organizational memory somewhere and we must plan for that and prepare how they will do it and where."

Consequences:
- **Rules 2 and 3 no longer import anything into mem-.** Evidence and bytes beside documents become *artifact
  candidates*, held back until the artifact store has a ruling.
- **Tooling and configuration are not imported.**
- **A separate design and a ruling** decide where projects keep what is not organisational memory, and the discipline
  that keeps both stores clean. That includes stopping the legacy `org-*` repositories being fed.

**3. Request kinds are unified, not multiplied.** In his words: "in org-zeroemployeeorg we had something similar
called briefings, intake sounds more self-evident, but in any case, for both cases it is about having some form of
input for new requests, here, we have to have something unified and not just have dozens of kinds that are too broad
and with many similarities".

Consequences:
- **One kind for every input of a new request,** named `intake`. It absorbs `brief`, rasahq's `upstream/` and
  `ruling-request/`.
- **The whole kind list is reviewed for overlap** in org-memory DESIGN-02, before any write.
- **Markdown over 1 MiB** needs a pointer kind other than `brief`. DESIGN-02 decides it.

**4. The founding files are generated navigation, for ZEO-RT.** In his words: "This came from the old sow-lint, where
we were regenerating everything programmatically and it was a pure command line tool, it was used for the various
actors to navigate and know where they belong, how things are structured, etc, this is something that should be
rather absorbed by zeort and implemented. Now all this should be handled programmatically."

Consequences:
- **`README`, `FOUNDING`, `SEATING`, `TOPOLOGY`, `GOVERNANCE` and the ruling index are not imported as documents.**
- **ZEO-RT is asked to absorb** generating them, as DESIGN-01 section 6's derived views.

**5 and 6, the `_legacy/` notes and the strategy, brand and `tmp/` files,** are folded into DESIGN-02's kind review.
