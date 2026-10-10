---
design: org-memory
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: DECIDED
decided_into: "the closed kind list the Recorder enforces at submit and the importer follows; adopted by the operator on 2026-10-10 (ZEO-LEDGER SOW-127)"
requested_by: "the operator, 2026-10-10: 'we have to have something unified and not just have dozens of kinds that are too broad and with many similarities'; content as a new kind; one kind for every input of a new request (importer DESIGN-01 section 3)"
owner_seat: zeo-ledger
evidence: projects/zero-employee/evidence/zeo-ledger/importer-DESIGN-01/
---

QUESTION: what is the closed list of document kinds in mem-, so that each kind means one thing and no two overlap?

DECISION: adopted by the operator on 2026-10-10: eleven kinds, down from thirteen plus two proposed. One kind per purpose, with anything that is a stage of work carried by the document's lifecycle field, not by its kind.

APPROACHES:
- name: "A, DESIGN-01's thirteen kinds plus content and intake"
  evidence: "Fifteen kinds. brief and intake both mean input for a new request; handover and recon are already SOW lifecycles (CLAUDE.md section 14 lists HANDOVER and RECON as lifecycle values); note and learning are both reflective writing. That is the overlap the operator asked to remove."
- name: "B, eleven kinds, one per purpose, lifecycle carrying the stage"
  evidence: "Chosen as the recommendation. It merges brief into intake, handover and recon into sow, and learning into note. The 4,954 SOWs, 1,599 archive items and 1,142 rulings measured in the dry runs keep their kinds; 716 documents change kind (422 briefs, 67 handovers, 82 recons and 145 learnings)."
- name: "C, very few kinds (document, record, archive) with tags for the rest"
  evidence: "It moves the overlap into free tags, where nothing enforces a closed vocabulary, and loses the reserved-kind rule (rulings and charters need the operator's receipt)."

NOT DECIDING HERE: the frontmatter fields of each kind beyond kind and lifecycle; or the navigation views, which ZEO-RT generates.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DECIDED`, the operator adopted approach B on 2026-10-10

# Org memory DESIGN-02: one kind per purpose

## 1. The recommended list

| Kind | Purpose | Absorbs | Reserved |
|---|---|---|---|
| `intake` | an input asking for new work: a request, a brief, a briefing, an upstream report, a ruling request | `brief`, `briefs/`, `intake/`, `upstream/`, `ruling-request/` | |
| `sow` | a record of work: plan, progress, finding, handover, recon, closeout, distinguished by `lifecycle` | `handover`, `recon` | |
| `design` | a decision memo: question, decision, approaches, not deciding here | | |
| `review` | a verdict on a named subject: a PR, a design, a draft | | |
| `ruling` | the operator's ruling | | yes |
| `charter` | a seat's or a body's charter | | yes |
| `receipt` | a signature or approval: "signed" with a sha256 | | |
| `note` | reflective or advisory writing: elders' and advisers' notes, learnings, postmortems, strategy, brand | `learning` | |
| `content` | publishable material: article drafts, knowledge-hub pages, editorial | (new) | |
| `manifest` | an index of artifacts in `art-<org>`, for a set too large for one document's refs | | |
| `archive` | an imported legacy item kept as it was: issues, threads, old cards | | |

**Lifecycle carries the stage.** A SOW's `lifecycle` (`HANDOVER`, `RECON`, `DECISION-RECORD`, ...) already says what
kind of work record it is. A separate kind would say it twice.

## 2. What it changes in the dry runs

| Legacy | Documents | New kind |
|---|---|---|
| `brief` (`briefs/`) | 422 | `intake` |
| `handover` | 67 | `sow`, with `lifecycle: HANDOVER` when it has none |
| `recon` | 82 | `sow`, with `lifecycle: RECON` when it has none |
| `learning` | 145 | `note` |
| `intake/`, `upstream/`, `ruling-request/`, listed until now | 110 | `intake` |
| rasahq's drafts, knowledge-hub and editorial, listed until now | 388 | `content` |
| `_legacy/` cards and postmortems, listed until now | 52 | `archive` |
| strategy and brand, listed until now | 11 | `note` |

**A lifecycle the importer adds is a new revision's field,** never an edit of the legacy bytes. `r001` stays byte for
byte. The importer records the mapping in the provenance.

**Markdown over 1 MiB is not a document.** It is an artifact candidate under the storage ruling, left in the legacy
archive and copied to `art-<org>` when cited. So no pointer kind is needed.

## 3. Decided

**The operator adopted the eleven kinds as recommended on 2026-10-10,** with `intake` as the name for request input.


1. **The list:** eleven kinds as recommended, or a change to it.
2. **The name for request input:** `intake`, as the operator leaned. zeroemployeeorg called it "briefings".

**Once decided,** the Recorder enforces the list at submit (recorder-intake DESIGN-09 section 3), and the importer's
rules follow it.
