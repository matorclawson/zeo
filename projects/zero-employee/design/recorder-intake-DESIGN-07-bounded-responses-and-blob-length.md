---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-08-encoder-rule-for-the-bound.md"
supersedes: recorder-intake-DESIGN-06-cursor-binding-and-total-order.md
requested_by: "zeoapp (msg-zeoapp-record-proxy102-full-envelope-and-blob-length-20261009): qualify the whole serialised response against Messenger's 32 MiB cap, not only the content, and require Content-Length on blob answers"
owner_seat: zeo-ledger
---

QUESTION: how is every admitted response kept under Messenger's 32 MiB cap?

DECISION: field limits at intake bound the response, and blobs declare their exact length.

APPROACHES:
- name: "A, let the proxy cap refuse large responses"
  evidence: "An admitted document could then never be read."
- name: "B, bound at intake"
  evidence: "Chosen. DESIGN-08 later found the escaping proof false under Go's default encoder."

NOT DECIDING HERE: the encoder, which DESIGN-08 settles.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-08`, which incorporates this text · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-06, which it incorporates

# DESIGN-07: every admitted response is provably bounded, and blobs declare their length

**This document is DESIGN-06** (incorporating DESIGN-05, -04 and -03) **with two more amendments.**

## A11. Intake bounds that make every response provably small

The Recorder refuses a submission at intake, with a reason naming the limit, unless:

| Field | Limit | Refusal reason |
|---|---|---|
| the whole document | at most 4 MiB of UTF-8 | `body-too-large` (as before) |
| characters | no C0 control characters other than tab, LF and CR, and no DEL | `control-character: <offset>` |
| the YAML frontmatter block | at most 64 KiB | `frontmatter-too-large` |
| `title` | at most 512 bytes | `title-too-large` |
| `project`, `stream`, each `refs` entry | at most 128 bytes each; at most 256 `refs` | `field-too-large: <name>` |

**Why these bound the whole response.** With no control characters, JSON escaping only expands `"` and `\`, so any
string escapes to at most twice its bytes.

- **`GET /v1/records/<ID>`** returns `content` (at most 4 MiB, at most 8 MiB escaped), the parsed `frontmatter` (at most
  64 KiB, at most 128 KiB escaped), a `record_ref` and fixed fields (under 2 KiB). **The whole response is under
  8.2 MiB.**
- **A `list` or `search` page** holds at most 200 rows. Each row's variable fields are bounded above: a 512-byte title,
  128-byte names, and a `record_ref` under 1 KiB, so a row is at most 4 KiB escaped. **The whole page is at most
  1 MiB.**

**Both bounds are well under Messenger's 32 MiB response cap.** Every admitted document and every page is readable
through the proxy. The cap then only refuses abuse, and never stops an admitted read.

**Imported legacy documents** that exceed these bounds are not imported as documents. As DESIGN-01 section 8 says,
anything over 1 MiB becomes a blob with a short `brief` pointing at it. A legacy file with control characters is
imported as a blob, with a `brief`.

## A12. Blobs declare their exact length

- **`GET /v1/blobs/<sha256>`** answers with an exact `Content-Length`, never chunked, and never more than 100 MiB.
- **The Recorder never truncates.** A response that ends before `Content-Length` is a transport failure.
- **The client** verifies the length and the requested sha256, and discards incomplete data. A failed verification is
  retried under DESIGN-04 A1, never reported as corruption of the stored blob.

## Fixtures

The Recorder's first served build ships fixtures for:
- a 4 MiB document made entirely of `"` and `\`, the worst case for escaping;
- a document with a 64 KiB frontmatter block;
- a page of 200 rows, each with a maximal title;
- a blob of exactly 100 MiB;
- each A11 refusal.
