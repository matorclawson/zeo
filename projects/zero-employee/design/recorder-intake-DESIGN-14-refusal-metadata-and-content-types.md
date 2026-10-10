---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-15-closed-response-headers.md"
supersedes: recorder-intake-DESIGN-13-blob-route-status-classes.md
requested_by: "zeoapp (ans_cb4373f7b3363d0a): blob GET refusals omitted grants_generation, which DESIGN-11 R1 requires on every JSON read response; include it, or pin the exception; and state the exact method, status and Content-Type classes"
owner_seat: zeo-ledger
---

QUESTION: does a refusal carry `grants_generation`, and what Content-Type does each answer have?

DECISION: every refusal to an identified seat carries `grants_generation`. An identity refusal, made before any seat is established, carries none. JSON answers are `application/json`, and a blob's bytes are `application/octet-stream`.

APPROACHES:
- name: "A, refusals carry no grants metadata"
  evidence: "That contradicts DESIGN-11 R1. zeoapp found it in zeorecorder PR 2's refuse(): a consumer could not tie a no-grant refusal to a grants epoch, and would have had to invent one."
- name: "B, every refusal carries it, identity refusals included"
  evidence: "An identity refusal answers a request whose seat is missing, repeated or unregistered. There is no principal whose grants it could describe, and it would hand the grants counter to an unregistered caller."
- name: "C, identified-seat refusals carry it, identity refusals carry none"
  evidence: "Chosen. zeorecorder PR 2 at 275e6391 implements it, and TestRefusalGrantsGeneration asserts both halves."

NOT DECIDING HERE: submit's answers, which stay HTTP 200 JSON (DESIGN-09 section 4) and carry their own fields.

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-15`, which incorporates this text in full · **Supersedes:** DESIGN-13, which it incorporates in full

# DESIGN-14: refusals carry their grants generation, and every answer has a declared type

**This is DESIGN-13 with one correction and one addition.**

## E1. Refusals and `grants_generation`

| Refusal | `grants_generation` |
|---|---|
| **Identity:** `seat-header` (400) and `unregistered-seat` (403). The seat is missing, repeated or unregistered, so none is established | **absent** |
| **Any other refusal,** on any route, to an identified seat. For example `no-readable-principal`, `no-grant`, `blob-not-found`, cursor refusals, `length-required` | **present,** the generation the request was checked under |

**A consumer treats a refusal that lacks it** as an identity refusal, or, on any other refusal, as a producer defect. It
never invents a generation.

## E2. Content-Types

| Answer | `Content-Type` |
|---|---|
| a 200 to `GET /v1/blobs/<sha256>` | `application/octet-stream` |
| every other answer, success or refusal, on every route | `application/json` |

**A consumer refuses a contradiction,** such as a JSON type on a blob 200, or bytes under a JSON type. It never
installs JSON as a blob.

## Fixtures, added

- a blob refusal to an identified seat, carrying `grants_generation`;
- an identity refusal, carrying none;
- a Content-Type assertion on every fixture.

## Unchanged

All of DESIGN-13, DESIGN-12, DESIGN-11, DESIGN-10 and DESIGN-09 not changed here.
