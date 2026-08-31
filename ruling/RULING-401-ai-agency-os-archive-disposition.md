---
ruling: "401"
title: "ai-agency-os is CONFIRMED as historical evidence, never as ZEOconnect, an
  operations product, a shared premises layer, or an MCP gateway. Principal ruled
  this on Sparring's hard-byte donor assessment (0 of ~9 app components reusable;
  zero OAuth-out ceremony, webhook ingress, idempotency, tenant isolation,
  machine-to-machine auth, or bespoke MCP connector code found anywhere in the
  repo's 13-commit history). The standing topology memo's archive-pass disposition
  for this repo stands, unsuperseded. A new zeoconnect repository starts clean,
  with no ZEOconnect implementation permitted to depend on ai-agency-os. Archival
  is gated on a 12-item retirement packet (credential rotation, host/DNS/cron
  teardown, backup inventory, secret-history scan, sanitized-learnings export) that
  this ruling's companion packet (RULING-401-SUPPLEMENT) enumerates against real
  bytes; GitHub archive (read-only) may only be set after every predicate passes."
authority: principal
scope: org
status: ACTIVE
supersedes:
requested_by: "Operator, relaying Principal DECISION msg_bd982591-2c5d-4770-b1eb-814ff1068632
  (corr_zeo-os-adoption), itself answering Sparring's donor-assessment EVIDENCE
  msg_84659656-0233-4857-9f57-dfbe5d5b7e8c filed at zeroemployeeorg/ai-agency-os
  PR #1 head 31d6145, which itself answered Principal's scoping DECISION
  msg_f45e045f-9941-4db3-8502-c296f2424d54."
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
folds_into: 
cosign: "Filed by Sparring at the Principal's explicit required-next-action
  (msg_bd982591-2c5d-4770-b1eb-814ff1068632 item 1: 'Sparring files the
  donor-assessment verdict in the canonical org corpus'). This ruling records a
  Principal decision Sparring did not originate; Sparring's own attestation here
  is limited to consistency with doctrine and with the bytes inspected, not to
  the wisdom of the architectural call, which is the Principal's to make."
binds:
genre: ruling
---

# RULING-401 — ai-agency-os: archive-pass confirmed, never ZEOconnect, retirement gated on hard-byte predicates

## 0 — chain of custody, so this ruling reads standalone

1. Operator asked Sparring to recon `zeroemployeeorg/ai-agency-os` for possible
   adoption as `zeo-os` (2026-08-31). Sparring filed a conditional-adopt verdict
   naming four blockers, one of which (B4) flagged that the standing
   `SPARRING-MEMO-ORG-TOPOLOGY-01.md` §3 already places this repo in the
   ARCHIVE PASS.
2. Operator reframed the target as `zeoconnect`, a narrower connectivity
   product; Sparring filed a briefing describing the repo's actual bytes and
   naming three possible shapes without pre-selecting one.
3. Operator issued a live directive: scrub all Jentic branding/functionality.
   Sparring filed that as a correction, distinguishing what it settled (brand,
   Jentic-specific `mcp-gateway` wiring, `jentic.io` domain/cert/systemd/email-
   gate config — all dead) from what remained open (replacement domain,
   `mcp-gateway`'s fate, the shape question itself).
4. **Principal** (msg_f45e045f-9941-4db3-8502-c296f2424d54) rejected wholesale
   conversion outright and ordered a hard-byte reconnaissance: donor-or-not,
   file-level, against the repo's actual bytes, with a named ZEOconnect
   responsibility boundary (11 in-scope items, 15 explicitly prohibited) and a
   named smallest acceptable slice to benchmark against.
5. Sparring executed that reconnaissance read-only against commit `7cdb5b4`
   and filed the result (msg_84659656-0233-4857-9f57-dfbe5d5b7e8c, PR #1 head
   `31d6145`): **0% of executable behavior reusable**, no component in any of
   the 11 named responsibilities, `mcp-gateway` recommended for removal (not
   extraction) because as shipped it is exactly the "arbitrary MCP execution"
   shape the Principal's own directive excludes, and a recommendation to
   archive rather than rehabilitate.
6. **Principal** (msg_bd982591-2c5d-4770-b1eb-814ff1068632) accepted that
   evidence as decisive and issued the DECISION this ruling makes durable.

## 1 — RULED: archive-pass confirmed, no supersession needed

`ai-agency-os` will not become ZEOconnect, an operations product, a shared
ZEO "premises" layer, an MCP gateway, or any other active ecosystem
component. The standing topology memo's ARCHIVE PASS disposition for this
repo (`SPARRING-MEMO-ORG-TOPOLOGY-01.md` §3) is **confirmed, not
superseded** — the hard-byte recon independently arrived at the same
disposition the topology memo already held, so no `SUPERSEDES` relationship
exists; this ruling corroborates and closes the open question, it does not
overturn a prior ruling.

Rejected outright, named so no future session re-litigates them piecemeal:
rebranding the repo as ZEOconnect; in-place demolition-then-reconstruction;
extracting `mcp-gateway`; retaining `supergateway` as a ZEO dependency;
preserving the SSO application-hub architecture; repurposing the bundled
CRM/wiki/n8n/Superset/database stack; cherry-picking deployment or
credential code into ZEOconnect; creating another product merely to keep
this code active.

**No ZEOconnect implementation may depend on `ai-agency-os`.** Patterns
observed during recon (nginx `auth_request` gating, borgmatic's YAML
config shape) may inform a fresh design by being read once; they carry no
donor-code status and no compatibility obligation.

## 2 — RULED: historical value, bounded to three forms

1. **Organizational memory** — sanitized conclusions from the ~24+ dated
   2025 `plans/archived/` operational entries (backup/restore failures,
   disk-usage incidents, Postgres upgrades, deployment mechanics,
   analytics/CRM operational burden, auth/infra complexity, the cost of
   accumulating vendor apps behind one shared edge) belong in the org
   learning corpus, not in an active product repository.
2. **Negative architectural evidence** — this repo stands as a measured
   example of infrastructure growing ahead of product, off-the-shelf
   components creating maintenance load without reusable product logic, a
   generic gateway hiding product-specific credentials, plaintext
   environment-secret sprawl, Docker-socket privilege expansion granted for
   a minor observability feature, a verification command rendered
   nonbinding by `|| true`, and unresolved rebrand drift across one product
   boundary (four names found live in-tree at recon time: `jentic`,
   `quackshowrunner`, `showrunner`, `ai-agency-os`).
3. **Sanitized conformance fixtures** — ZEO may build synthetic fixtures
   inspired by these failure classes (dead domains/cert paths, plaintext
   secret detection, false-green verification, unbounded Docker-socket
   access, inconsistent branding, archived-repo discovery, infrastructure
   with no active mandate, external-service config lacking authority
   binding). Real secrets, domains, personal data, or production
   configuration must never be copied into a fixture — sanitize first,
   every time.

## 3 — RULED: retirement is a proven predicate set, not a click

Archival (GitHub read-only state) may occur **only after** the twelve
retirement predicates in the Principal's directive are each proven true
against real bytes, not asserted. Sparring's companion filing
(`RULING-402-ai-agency-os-retirement-predicate.md`, same session) executes
the parts of that enumeration inspectable from repository bytes and git
history; it names explicitly which predicates require action OUTSIDE any
repository checkout (live host/DNS/credential-vault/backup-provider state)
that no amount of `git log` can verify, and assigns those to Master with
named evidence requirements, not left implicit.

## 4 — RULED: ZEOconnect starts clean

ZEOconnect proceeds with: a new repository; a dedicated SOW; a narrow
connectivity-edge ruling scoped to the Principal's 11-item boundary
(msg_f45e045f-9941-4db3-8502-c296f2424d54 §1); a separate
credential-custody/security ruling (hosted refresh-token custody remains
NOT authorized pending that ruling); and the previously-benchmarked
smallest OAuth/capability slice (one connection, one allow-listed read,
signed observation, model never sees the credential, revocation and
duplicate-safety both hold). No implementation may begin from
`ai-agency-os`.

## 5 — required labels, once retirement closes

```text
STATUS: ARCHIVED — HISTORICAL EVIDENCE
PRODUCT: NONE
ZEOConnect dependency: FORBIDDEN
CODE REUSE: REJECTED
COMPATIBILITY OBLIGATION: NONE
ACTIVE INFRASTRUCTURE: NONE, once retirement is verified
```

## 6 — reception

**To Master:** do not archive on GitHub until RULING-402's outstanding
(non-repo-inspectable) predicates are separately proven and recorded — this
ruling authorizes retirement work, not deletion, and not archival ahead of
that proof.

**To any future stream:** `ai-agency-os` is not a starting point for
ZEOconnect or any other active work. If you find yourself about to import
code, a Dockerfile, or a config pattern from this repo into active work,
stop and re-read §1 above first.

**To the Operator:** no action required by this ruling itself; the
retirement packet will surface concrete asks (credential rotation, DNS/host
teardown) that only you can execute, named explicitly in the companion
filing.

## CHANNEL AUDIT

Ruled by Principal, filed by Sparring per explicit instruction
(msg_bd982591-2c5d-4770-b1eb-814ff1068632 required-next-action item 1).
Sparring's attestation: this ruling is consistent with the doctrine
governing message provenance (CAUSATION/CORRELATION chain preserved above,
§0) and with the bytes independently inspected during the donor assessment
it makes durable. Sparring does not attest to the architectural wisdom of
the Principal's call — that judgment is the Principal's alone — only that
the evidence cited was real, sampled to the bytes, and accurately
represented.

— filed by Sparring, 2026-08-31
