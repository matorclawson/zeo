---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-14-refusal-metadata-and-content-types.md"
supersedes: recorder-intake-DESIGN-12-page-envelope-measured.md
requested_by: "zeoapp (msg-zeoapp-zeoapp-header110-ledger-source-disposition-20261009): Messenger PR 14 treats every 200 on the blob route as binary, so a 200 JSON answer would become a missing-grants 502; which 200s on the blob routes are binary is not stated in the contract"
owner_seat: zeo-ledger
---

QUESTION: on the blob routes, which answers are raw bytes and which are JSON, so a proxy can classify them without guessing?

DECISION: only a 200 to `GET /v1/blobs/<sha256>` is raw bytes, and it always carries `X-Zeo-Grants-Generation`. Every other blob answer is JSON. Blob refusals are never HTTP 200.

APPROACHES:
- name: "A, blob refusals as HTTP 200 JSON, like submit's"
  evidence: "A proxy would then have to sniff the body to tell bytes from a refusal on the same status, which is the ambiguity zeoapp found in Messenger PR 14."
- name: "B, classification by method and status, with blob refusals non-200"
  evidence: "Chosen. It is what zeorecorder PR 2 serves (internal/server/blobs.go), so the contract states the implementation rather than a new behaviour."

NOT DECIDING HERE: submit's answers, which stay HTTP 200 JSON with accepted, refused or queued (DESIGN-09 section 4); or whether a blob may be fetched by range (not in v1).

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-14`, which incorporates this text in full · **Supersedes:** DESIGN-12, which it incorporates in full

# DESIGN-13: which blob answers are bytes

**This is DESIGN-12 with one addition.** DESIGN-12 (with DESIGN-11, DESIGN-10 and DESIGN-09) stands in full.

## B1. The blob routes' answers

| Route | Status | Body | Grants generation |
|---|---|---|---|
| `GET /v1/blobs/<sha256>` | 200 | raw bytes, `application/octet-stream`, exact `Content-Length` | exactly one `X-Zeo-Grants-Generation` header |
| `GET /v1/blobs/<sha256>` | 400 `blob-id-invalid`, 403 `no-readable-principal`, 404 `blob-not-found`, 500 `storage` | JSON `{"refused": {"reasons": [...]}}` | — |
| `POST /v1/blobs` | 200 | JSON `{blob, bytes, new, grants_generation}` | in the body |
| `POST /v1/blobs` | 400 `blob-short`, 403 `no-readable-principal`, 411 `length-required`, 413 `blob-too-large`, 500 `storage` | JSON `{"refused": {"reasons": [...]}}` | — |

**A proxy classifies by method and status:**
- a `GET` blob answer with status 200 is binary, and it is refused if its `X-Zeo-Grants-Generation` header is missing,
  repeated or not a number;
- every other blob answer is JSON.

**Submit is different and unchanged:** its refusals are HTTP 200 JSON (DESIGN-09 section 4).

## Fixtures, added

- a `GET` blob 200 carrying exactly one `X-Zeo-Grants-Generation`;
- each blob refusal listed in B1, non-200, as JSON;
- a `POST` blob 200, with `grants_generation` in the body.

## Unchanged

All of DESIGN-12, DESIGN-11, DESIGN-10 and DESIGN-09 not changed here.
