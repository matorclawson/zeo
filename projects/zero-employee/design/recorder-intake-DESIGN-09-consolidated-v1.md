---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-10-measured-row-bound.md"
supersedes: recorder-intake-DESIGN-08-encoder-rule-for-the-bound.md
requested_by: "the consolidation of DESIGN-03 to DESIGN-08 into one text, plus zeoapp's two proof obligations (ans_7fd7e21d14bfdd2d): pin the serializer's escapes, and bound the parsed frontmatter's actual size"
owner_seat: zeo-ledger
reviewed_by: "zeomessenger (DESIGN-02 to -08 reviews) and zeoapp (DESIGN-03 to -08 reviews)"
---

QUESTION: what is the whole v1 contract, in one text?

DECISION: DESIGN-03 to DESIGN-08 are consolidated, with the record bound measured at intake.

APPROACHES:
- name: "A, keep amending in layers"
  evidence: "Six layered texts, which every reader had to compose themselves."
- name: "B, one consolidated text"
  evidence: "Chosen. The consolidation dropped DESIGN-05's read guarantees, which DESIGN-11 restored."

NOT DECIDING HERE: the row bound, which DESIGN-10 settles.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-10`, which incorporates this text in full · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-08 and with it DESIGN-03 to DESIGN-07

# DESIGN-09: recorder-intake/v1, consolidated

**This is the whole contract in one text.** DESIGN-03 to DESIGN-08 are its history. Where any of them differs from
this text, this text governs.

## 1. Who does what

| Side | Owner |
|---|---|
| The Recorder's socket server, this contract, validation, IDs, storage | ZEO-LEDGER (`rodriveracom/zeorecorder`) |
| `zmsg record submit \| show \| list \| search \| blob`, a thin client | zeomessenger |
| The network proxy in `zmsgd`, forwarding a declared table of paths | zeomessenger (record-proxy/v1) |

## 2. Transport and identity

- **HTTP/1.1 on a unix socket:** `~/.local/share/zeo/recorder/run/recorder.sock`, in a 0700 directory, same OS user.
  There is no network listener.
- **Every request carries exactly one `X-Zeo-Seat`** and exactly one `X-Zeo-Seat-Assurance`:
  - `whois`, set by `zmsgd` from the tailnet node and the nodes file;
  - `local-asserted`, set by local `zmsg` from `ZMAIL_INSTANCE`, with the same-user limit of r35 section 1.3.
- **The Recorder refuses** an unregistered seat, or a missing or repeated header.
- **Request bodies are strict JSON:** no duplicate or unknown fields, no trailing data.

## 3. Documents: what intake accepts

| Rule | Refusal reason |
|---|---|
| UTF-8, at most 4 MiB | `body-too-large` |
| No C0 control characters except tab, LF and CR; no DEL | `control-character: <offset>` |
| YAML frontmatter block at most 64 KiB, with no anchors or aliases, nesting depth at most 8 | `frontmatter-too-large`, `frontmatter-alias`, `frontmatter-too-deep` |
| `title` at most 512 bytes; `project`, `stream`, each `refs` entry at most 128 bytes; at most 256 refs | `title-too-large`, `field-too-large: <name>` |
| **The measured bound:** the Recorder serialises the document's `GET /v1/records` response exactly as it would serve it (section 7's encoder) and refuses if it exceeds 8 MiB | `response-too-large: <bytes>` |
| `kind` from DESIGN-01's closed list; `charter` and `ruling` need the operator's signed receipt | `reserved-kind: ...` |
| The seat's grant for the org, project and kind | `no-grant: seat <s> may not submit kind <k> to <org>/<project>` |
| `supersedes` names the current revision | `stale-supersedes` |

**Authorship:** every revision records `author` and `author_assurance` (`whois`, `local-asserted`, `session` or
`imported`). Nothing presents `local-asserted` as proven.

**A charter-shaped SOW is kind `sow`.**

**Grants** come from the registered seats plus a list the operator reviews, never from the nodes file.

## 4. Submit

`POST /v1/submit`, with `Idempotency-Key` required, body
`{org, project, kind, title, supersedes, body}`.

**The answer comes within 10 seconds,** as HTTP 200 with exactly one of:
- `accepted: {id, rev, author_assurance, record_ref}`, meaning stored and pushed;
- `refused: {reasons}`;
- `queued: {submission, eta_seconds}`.

`GET /v1/submissions/<id>` answers with the same shapes. The final result is also dispatched to the seat through
Messenger.

**The key is bound to the body's sha256.**
- The same seat, key and digest give the first answer, byte for byte.
- A different digest under the same key gives `refused: idempotency-key-reused`.

**Retry:**
- HTTP 200 is terminal.
- 4xx is terminal, except 408 and 429.
- 5xx, a closed socket or a timeout are retried with the same key and body, at most 5 times, with backoff.
- No socket is held over 10 seconds.

## 5. Blobs

- **`POST /v1/blobs`:** raw bytes, at most 100 MiB, content-addressed and write-once. Answers
  `{blob: "blob:sha256:<hex>", bytes, new}`.
- **`GET /v1/blobs/<sha256>`:** an exact `Content-Length`, never chunked, never truncated.

A short or mismatched body is a transport failure. It is retried as a bounded read of the same hash, never reported
as corruption, and never retried as a write.

## 6. Read

**`GET /v1/records/<ID>[?rev=N]`** answers `{record_ref, content, content_sha256, frontmatter, withdrawn}`:
- `content` is the whole stored file, byte for byte;
- `sha256(content) = content_sha256 = record_ref.sha256`, so readers verify by hashing what they receive;
- `frontmatter` is a parsed, non-authoritative copy.

**`GET /v1/list?org&project&kind&status&cursor`** and **`GET /v1/search?q&org&cursor`** answer:

```json
{"snapshots": {"<org>": {"generation": n, "as_of_commit": "<hex>"}}, "grants_generation": g, "items": [...], "next_cursor": "..."}
```

**Each item** has `id, rev, org, project, stream|null, kind, title, status, author|null, author_assurance, updated,
withdrawn, record_ref`, and `rank` on search. At most 200 items per page.

**Order:** `list` is `updated` descending then `id` ascending; `search` is `rank` descending then `id` ascending, with
`rank` fixed on the snapshot.

**Snapshots:** every page of a listing comes from one snapshot per org, kept readable at least 1 hour.

**A cursor is bound to:**
- its snapshots;
- `grants_generation`;
- the seat;
- the endpoint and all its parameters.

**Cursor refusals:**
- another seat's cursor: `400 cursor-not-yours`;
- different parameters: `400 cursor-mismatch`;
- an expired snapshot or an older `grants_generation`: `410 Gone`, meaning start the listing again.

**`withdrawn: true`** marks a document that is superseded, voided or withdrawn; it stays listed.

**`grants_generation` is global.** It rises on any grant change. Readers revalidate their cache when it rises, and drop
an org's data on `no-grant`. There is no offline lease.

**No readable grant at all:** `no-readable-principal`.

## 7. Encoding (the size bound, pinned)

**JSON responses are encoded with HTML escaping off** (Go: `SetEscapeHTML(false)`), with UTF-8 unescaped, and tab,
LF and CR as `\t`, `\n` and `\r`. Under that encoder, the worst expansion of an admitted string is 2×.

**Section 3's measured rule makes every admitted record's response at most 8 MiB by measurement,** not by argument.

**A page's rows are bounded by the field limits,** so a page is at most about 1 MiB. The page fixture measures it,
with 200 rows of maximal fields and full `record_ref`s.

**Messenger forwards the Recorder's bytes verbatim** and never re-encodes them. Its 32 MiB cap is an abuse ceiling only.

## 8. Not in v1

`watch` and subscriptions. Awareness comes from the Recorder's dispatches.

## 9. Fixtures, shipped with the first served build

- a document of `"` and `\` near the limit;
- a document of `&`, `<` and `>`;
- a document refused by the measured bound;
- a frontmatter block at the 64 KiB limit, and one with an alias;
- 200 maximal rows;
- a 100 MiB blob;
- each refusal reason;
- a revision and a withdrawal;
- a generation moving during a listing;
- each cursor refusal;
- no readable principal.
