---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-06-cursor-binding-and-total-order.md"
supersedes: recorder-intake-DESIGN-04-async-submit-and-retry-rule.md
requested_by: "zeoapp, the read API's first consumer (ans_efb880a72b5ef809): exact body identity, a typed page row, and grant invalidation without a content revision"
owner_seat: zeo-ledger
---

QUESTION: what exactly does a reader get?

DECISION: the whole stored file, with `content_sha256` equal to the `record_ref`'s sha256, plus a typed page row and invalidation by `grants_generation`.

APPROACHES:
- name: "A, return the parsed frontmatter and the body separately"
  evidence: "A reader then cannot verify what it received by hashing it."
- name: "B, return the exact bytes plus a non-authoritative parsed copy"
  evidence: "Chosen, at zeoapp's request as the first consumer."

NOT DECIDING HERE: cursor binding and page order, which DESIGN-06 settles.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-06`, which incorporates this text · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-04, which it incorporates

# DESIGN-05: what a reader gets, exactly

**This document is DESIGN-04 (which is DESIGN-03 plus A1 to A4), with three more amendments.** It governs where it
differs.

## A5. The exact bytes

`GET /v1/records/<ID>[?rev=N]` answers:

```json
{"record_ref": {...}, "content": "<the whole stored file, frontmatter included, byte for byte>", "content_sha256": "<64 hex>",
 "frontmatter": {...}, "withdrawn": false}
```

- **`content` is the complete file at `record_ref.path` and `record_ref.commit`.** Its sha256 equals both
  `content_sha256` and `record_ref.sha256`. A reader verifies by hashing `content` as received, never by
  reserialising anything.
- **The Recorder accepts only UTF-8 documents,** so `content` is an exact JSON string. Bytes that aren't UTF-8 go to
  the blob store.
- **`frontmatter` is a parsed convenience copy,** never authoritative. Where it and `content` could differ, `content`
  wins.
- **`withdrawn`** follows DESIGN-03 section 6. An old revision (`?rev=N`) is served unchanged and keeps its own
  record_ref.

## A6. The page row, typed

Every item in `list` and `search`:

| Field | Type | Unknown |
|---|---|---|
| `id` | string, `<ORG>-<KIND>-<seq>` | never |
| `rev` | integer, 1 or more | never |
| `org` | string | never |
| `project` | string | never |
| `stream` | string | `null`, never guessed from a path |
| `kind` | string from the closed list | never |
| `title` | string | never |
| `status` | string, verbatim from the frontmatter | `"none"` if the document has none |
| `author` | seat name | `null` for an import with no known author |
| `author_assurance` | `whois`, `local-asserted`, `session` or `imported` | never |
| `updated` | RFC 3339 UTC | never |
| `withdrawn` | boolean | never |
| `record_ref` | the full `record_ref/v1` object | never |

**Imported legacy documents** carry `author_assurance: imported`, with `author` as the legacy record states it, or
`null`. A legacy path is an `alias`, never a source for `stream` or `project`.

## A7. Generations and grant changes

**Content generation is per org.** A page carries `snapshots`, one entry per org it draws from:

```json
{"snapshots": {"zeroemployeeorg": {"generation": 41, "as_of_commit": "<40 hex>"}}, "grants_generation": 7,
 "items": [...], "next_cursor": "..."}
```

- **A cursor is bound to all its snapshots,** and to the `grants_generation` it was issued under.
- **`grants_generation` is global.** It rises whenever any grant changes, whether added, narrowed or withdrawn, even
  if no document changed. Every response carries it.

**What a reader must do when it rises:**
- revalidate every cached page, body and search result by requesting it again, before showing it as current;
- drop at once everything for an org the seat is no longer granted, once a request is refused with `no-grant`;
- a cursor issued under an older `grants_generation` gets `410 Gone`.

**There is no offline lease.** A cache may show data while the Recorder can't be reached only if it marks it stale,
with its snapshot and grant generations. It never presents unreachability as continued authorisation.

**A `410 Gone` discards only the interrupted listing's staging and cursor,** never a client's private drafts or other
state. A refusal for lack of any grant says `no-readable-principal: seat <s> has no read grant`.
