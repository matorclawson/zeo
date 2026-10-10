---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-16-frontmatter-subset-and-no-redirects.md"
supersedes: recorder-intake-DESIGN-14-refusal-metadata-and-content-types.md
requested_by: "zeomessenger (ans_1ee1021b3a529d79): its proxy's header allowlist gained two headers in a day, X-Zeo-Grants-Generation and Allow, each because the Recorder shipped a header the contract did not name"
owner_seat: zeo-ledger
---

QUESTION: which response headers may the Recorder set, so a proxy knows what to carry?

DECISION: a closed list: `Content-Type`, `Content-Length`, `X-Zeo-Grants-Generation` and `Allow`. A new header needs a design revision that names it.

APPROACHES:
- name: "A, the proxy forwards every header except hop-by-hop and proxy-owned ones"
  evidence: "The proxy carries answers from a same-user unix socket onto the tailnet. A denylist would forward whatever a future handler sets, including headers added for local debugging, and fail silently in the unsafe direction."
- name: "B, the proxy keeps an allowlist, and the contract names every header"
  evidence: "Chosen. Both of today's gaps came from the Recorder shipping a header the contract didn't name. With a closed list, the allowlist copies the contract instead of guessing."

NOT DECIDING HERE: headers the Go server adds by itself, such as `Date`, which carry no Recorder meaning and which the proxy owns; or request headers, which DESIGN-09 section 2 governs.

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-16`, which incorporates this text in full · **Supersedes:** DESIGN-14, which it incorporates in full

# DESIGN-15: the Recorder's response headers are a closed list

**This is DESIGN-14 with one addition.**

## H1. The list

| Header | When |
|---|---|
| `Content-Type` | every answer: `application/octet-stream` on a blob GET 200, and `application/json` otherwise (DESIGN-14 E2) |
| `Content-Length` | every answer, exact; never chunked |
| `X-Zeo-Grants-Generation` | a blob GET 200 only, exactly once (DESIGN-12 C3) |
| `Allow` | a 405 `method-not-allowed` only, naming the allowed methods |

**The Recorder sets no other header.** Adding one is a design revision that names it, its meaning and when it
appears, so the proxy's allowlist and the consumer change with the contract, not after it.

**Unknown routes and wrong methods** are refused as JSON, carrying `grants_generation`: 404 `route-not-found`, and
405 `method-not-allowed` with `Allow`. zeorecorder PR 2 implements them, and `TestUnknownRouteIsJSON` covers them.

## Fixtures, added

- each header in H1 on the answers where it appears, and on no other;
- a 405 carrying `Allow` and `grants_generation`;
- a 404 `route-not-found` as JSON.

## Unchanged

All of DESIGN-14 and the designs it incorporates.
