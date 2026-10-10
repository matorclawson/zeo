---
design: record-ref
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: DECIDED
decided_into: "record_ref/v1, the reference every Messenger dispatch carries"
requested_by: "elders' note r18 section 3.1 and section 7 item 7, adopted in the operator's paste of 2026-10-09"
owner_seat: zeo-ledger
---

QUESTION: how does a Messenger dispatch point at a record, so the recipient can open exactly that version and tell whether it is still current?

DECISION: a `record_ref/v1` object pins repo, path, commit, ref, sha256 and the status at sending.

APPROACHES:
- name: "A, a path and a branch only"
  evidence: "A branch moves. Even a superseded-status edit changes the bytes, so a recipient would read something other than what was sent."
- name: "B, a pin of commit, path and sha256"
  evidence: "Chosen. The recipient verifies by hashing, as the Architect did for RULING-467 amendment 3 draft r4."
- name: "C, attach the whole file to the message"
  evidence: "It copies records into the mailbox and against its size cap, and the mailbox is not the record."

NOT DECIDING HERE: how Messenger transports the reference. Messenger checks its shape only.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `ACTIVE` · **Spec:** `record_ref/v1`

# DESIGN-01: `record_ref`, how a dispatch names a record

**The question:** how does a Zeo Messenger dispatch point at a record, so the recipient can open exactly that version and
tell whether it is still current?

**The rule:** there is one definition, here. ZEO-LEDGER owns it, because the records are ZEO-LEDGER's. Messenger
checks the shape and never interprets it (elders r18 section 3.1).

## 1. The object

A dispatch carries one `record_ref` per record it points at:

```json
{
  "spec": "record_ref/v1",
  "repo": "rodriveracom/org-zeroemployeeorg",
  "path": "projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-95-messenger-safety-minimum.md",
  "commit": "0123456789abcdef0123456789abcdef01234567",
  "ref": "records/zeo-ledger",
  "sha256": "64 lowercase hex digits of the file's bytes at that commit",
  "status_at_sending": "HELD",
  "mirror_path": null
}
```

| Field | Required | Meaning | Shape |
|---|---|---|---|
| `spec` | yes | This spec's version. | exactly `record_ref/v1` |
| `repo` | yes | The repository, owner and name. | `^[A-Za-z0-9-]+/[A-Za-z0-9._-]+$` |
| `path` | yes | The file, relative to the repository root. | no leading `/`, no `.` or `..` segment, no `//` |
| `commit` | yes | A commit whose tree holds the file with these bytes. | 40 lowercase hex digits; never a short sha, never a branch name |
| `ref` | yes | Where the sender found that commit: `main`, or the records branch it is on. | a branch name |
| `sha256` | yes | The sha256 of the file's bytes at `commit`. | 64 lowercase hex digits |
| `status_at_sending` | yes | The record's `status:` from its frontmatter at `commit`, verbatim; `none` when it has none. | a word |
| `mirror_path` | yes | For a Pomar guest recipient, the path in Pomar's read-only mirror that holds these bytes; `null` otherwise. | a path or `null` |

**No other field.** A `record_ref` with an unknown field, a missing field or a duplicate name is malformed, and Messenger
refuses the dispatch that carries it.

## 2. What the sender does

1. **Computes the ref from git, never from memory:** `git rev-parse <ref>` for `commit`, `git show <commit>:<path> |
   shasum -a 256` for `sha256`, and the frontmatter at `commit` for `status_at_sending`.
2. **Checks that the recipient can open it** (r35 section 1.4: a pointer the recipient can't open isn't a handover).
   For a seat with repository access, the commit is on the remote. For a Pomar guest, the mirror path holds the same
   bytes. If neither holds, the sender doesn't send the dispatch; it says so instead.
3. **Writes the summary.** A dispatch may summarise or excerpt the record, and says what changed, why this recipient
   needs it, the action asked for, and any deadline or dependency. The summary is never the record.

## 3. What the recipient does

1. **Opens the exact version:** `git cat-file -e <commit>`, then `git show <commit>:<path> | shasum -a 256` must equal
   `sha256`. On a mismatch, the recipient doesn't act, and answers saying so.
2. **Checks the current status before acting.** `status_at_sending` is what was true at sending. The recipient reads the
   record's latest version on `main` (or on `ref` if it isn't in `main` yet) and acts on that status. A record that is
   `SUPERSEDED` or `VOIDED` now is not acted on.
3. **Edits and approvals go to the canonical record,** never to the dispatch or the summary.

A record on a records branch and not yet in `main` is a draft for this purpose. A dispatch about it says so.

## 4. Immutability

**A `record_ref` never changes.** A new version of the record is a new `record_ref` in a new dispatch. A dispatch is
never edited to point at another version.

## 5. Records citing messages (r18 section 3.3)

- **A record cites a Messenger item as `zmsg:<message id>`,** for example `zmsg:msg-zeo-rt-rt-sow72-owner-head-20261009-v1`
  or `zmsg:ans_43e8f3558af18914`.
- **Message ids are stable forever** and resolvable by id.
- **A message cited by any record in `main` is never deleted,** whatever retention is set later.
- **ZEO-LEDGER's linter may check** that every cited id exists. That check is ZEO-LEDGER's to build, later.

## 6. Who changes this spec

ZEO-LEDGER, by a new design revision (`DESIGN-02`), with the Messenger master's review. `record_ref/v1` stays valid
for every dispatch sent under it.
