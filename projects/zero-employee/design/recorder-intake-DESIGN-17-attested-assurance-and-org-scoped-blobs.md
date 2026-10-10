---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: DECIDED
decided_into: "recorder-intake/v1, the contract rodriveracom/zeorecorder implements; zeorecorder PR 2 at f42ef9c"
supersedes: recorder-intake-DESIGN-16-frontmatter-subset-and-no-redirects.md
requested_by: "the Architect's first review of zeorecorder PR 2 and PR 3 (msg-architect-zeorecorder-2-3-r6-architect-review): whois was caller-asserted; blobs were readable across orgs and confirmed guessed content; read-only seats could upload; JSON routes need a body deadline; and numbers where a string is expected"
owner_seat: zeo-ledger
---

QUESTION: what does the Recorder actually know about a caller, and what may a seat learn about an org it cannot read?

DECISION: `whois` only from Messenger's proxy, as the kernel attests its user; `local-asserted` is attribution, not a gate; blobs belong to one org, and the grant is checked before the store is touched; uploading needs a submit grant.

APPROACHES:
- name: "A, trust both identity headers, as PR 2 first did"
  evidence: "The socket is reachable by every local seat, all one user, so any of them could send any seat with assurance whois. The Architect found it, and the operator has asked for hard gates."
- name: "B, attest the caller's user with LOCAL_PEERCRED, and accept whois only from a proxy user that is neither root nor the Recorder's own"
  evidence: "Chosen. The kernel's answer cannot be forged by a request. Under today's shared user, nothing is attested beyond that user, and the design says so instead of pretending."
- name: "C, one global blob store, any read grant reads any blob"
  evidence: "A seat with read on one org could fetch another org's blob by its hash, and confirm a guessed document by hashing it and asking. The mem- repositories are per org for exactly this reason."

NOT DECIDING HERE: the separate socket a proxy running as its own user will need, or per-seat users. Each comes when that account exists.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DECIDED`, in force as part of `recorder-intake/v1` · **Supersedes:** DESIGN-16, which it incorporates in full

# DESIGN-17: attested assurance, and blobs scoped to an org

**This is DESIGN-16 with five changes, on the Architect's review.**

## A1. What the Recorder knows about a caller

**The kernel tells the Recorder the user ID of the process on each connection** (`LOCAL_PEERCRED`). A request cannot
forge that.

- **`whois` is accepted only from the configured proxy user,** and only when that user is neither root nor the
  Recorder's own user. Otherwise the request is refused: 403 `assurance-not-attested`, an identity refusal, so it
  carries no `grants_generation`.
- **Today every seat and Messenger's proxy run as one user,** so no proxy is configured and `whois` is always refused.
  Remote seats reach the Recorder through the proxy only once the proxy runs as its own user, on a socket that user can
  reach. That socket is not decided here.
- **`local-asserted` is attribution, not a gate.** Any process of the shared user can name any registered seat. Grants
  decide what a named seat may do; they do not prove who named it. The operator's hard gate, under the shared user, is
  the user itself.

## A2. Blobs belong to one org

- **Both blob routes take exactly one `org` query parameter:** `POST /v1/blobs?org=<org>` and
  `GET /v1/blobs/<sha256>?org=<org>`. Missing or repeated: 400 `org-required`. Not a valid org name: 400 `org-invalid`.
- **The store is per org.** The same bytes under two orgs are two blobs.
- **Reading needs a read grant on that org,** checked before the store is touched. Otherwise: 403
  `no-grant: seat <s> may not read <org>`, the same answer whether or not the blob exists. A seat cannot confirm a
  guess about an org it cannot read.
- **Within an org it can read,** a seat can confirm a guessed blob by its hash. That gives it nothing it could not read
  anyway.
- **The upload answer** is `{blob, org, bytes, new, grants_generation}`.

## A3. Uploading needs a submit grant

`POST /v1/blobs?org=<org>` requires a submit grant on that org. A read-only seat is refused: 403
`no-grant: seat <s> may not submit to <org>`.

## A4. Strings stay strings

**The frontmatter reader follows YAML 1.2's core schema** (DESIGN-16 F1). So an unquoted `01234567` is the integer
1234567, its leading zero lost, and `123e4567` is a float.

**Submit therefore refuses** a non-string in any field that memory/v2 types as a string, with
`field-type: <name>`. This covers every `refs` entry and `supersedes.id`. It never turns a number back into a string,
because that cannot restore a lost zero.

## A5. JSON request bodies have a deadline

**Every JSON route sets a read deadline of 10 seconds from the request's start** before reading its body, so no socket
is held over the contract's 10 seconds. Blob routes keep their own five-minute transfer deadline.

## Fixtures, added

- `whois` refused with no proxy, with the proxy set to the Recorder's own user, and from any other user;
- a blob under org B: refused to a seat that reads only org A, both when the blob exists and when it does not;
- `org` missing, repeated and invalid, on both routes;
- an upload by a read-only seat refused;
- `refs: [01234567]` refused as `field-type: refs` (with submit, in part 2);
- a JSON body sent slower than 10 seconds cut off (with the JSON routes, in part 3).

## Unchanged

All of DESIGN-16 and the designs it incorporates.
