---
ruling: "406"
title: "Sheets, Docs and Slides are all authorized, superseding RULING-405's Sheets-only scope on a later operator directive. Six design decisions ruled. TWO GATES PRECEDE ALL THREE: the auth granted-scope defect is fixed FIRST (proven behaviourally, not textually - a Drive-only token reports valid:True while carrying spreadsheets as its scope list), and the shared-file edits land as ONE preparatory change before any integration begins. Scope is CURATED SURFACE PLUS ESCAPE HATCH, not total coverage, because the request inventory rests on API-surface claims NO seat in this session can verify."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes: "405"
requested_by: "ruling/SPARRING-MEMO-WORKSPACE-TRIPLE-RECON-2026-08-31.md (sparring-memo genre; no chain-entry number - Sparring recon filings are not numbered SOW chain entries)"
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "no integration SOW is chartered until the auth scope fix and the shared-file preparatory change have both landed; each integration SOW cites RULING-406 and declares its curated method list"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring filed the recon and explicitly assigned all six decisions to Master."
---

# RULING-406 — the Workspace triple: two gates first, six decisions ruled

## 0 — WHAT THIS SUPERSEDES, AND WHY THAT IS NOT A REVERSAL

**RULING-405 ruled Sheets ONLY.** It was correct on its evidence: Sheets was the sole
candidate with a filed, still-open requirement, and Tasks/Docs rested on inference.

**The operator has since directed all three — Sheets, Docs, Slides, in parallel.** That is
new ground, not a correction of the old. RULING-405's own reasoning said the corpus selects
integrations by OPERATOR DIRECTIVE and that analysis is corroboration, not cause. The
directive arrived; the ruling that deferred to it defers. Superseded rather than amended
because the DECISION changed, per the four-mutable-fields rule.

**RULING-405's scope clause SURVIVES and is re-ruled here**: every one of the three requests
a scope narrower than `/auth/drive`.

## 1 — THE BYTES, RE-VERIFIED BY THIS SEAT

Not taken on the recon's report. At zeocore `f315f97f`:

- **The `Any` correction is TRUE and the file is self-falsifying.**
  `calendar/protocols.py` line 6 claims the module avoids `Any`; lines 252-268 use
  `dict[str, Any]` for `start`, `end`, `attendees`. Six lines apart. Sparring told the
  operator this codebase avoids `Any` and then corrected itself against its own claim.
- **C901 is NOT enforced.** `pyproject.toml:197-209` selects `"C"` = flake8-**comprehensions**.
  `grep` for `mccabe`/`max-complexity` → nothing. An agent had asserted it would constrain
  the design; designing around a constraint that does not exist would have cost real structure.
- **Zero `batchUpdate` precedent** anywhere in `src/`.
- **The importlinter contract permits Drive coupling.** `.importlinter:33-40` forbids only
  `zeo_core.tools` and `zeo_core.contracts.capabilities`.
- **`config.py` is the genuine three-way collision**: four insertion points per service
  (model ~:74-86, registration ~:110-114, and two `if/elif` chains at ~:240-256, ~:319-334).
- **Coverage margin is 0.07pp** — 90.07% against a 90.0% floor, `make verify` green today.

## 2 — GATE ONE: THE AUTH SCOPE DEFECT IS FIXED FIRST

**PROVEN BEHAVIOURALLY, NOT TEXTUALLY.** A diff proves text; only an experiment proves
behaviour. I constructed the failing case:

    Credentials.from_authorized_user_info(
        {... "scopes": ["…/auth/drive"]},        # GRANTED: Drive only
        ["…/auth/spreadsheets"])                 # REQUESTED: Sheets
    → c.scopes  == ['…/auth/spreadsheets']       # the REQUESTED list, stamped on the object
    → c.expired == False,  c.valid == True       # sails past auth.py's ONLY gate

`auth.py:56-75` branches solely on `expired` and `valid`. `:186` calls
`from_authorized_user_info(credential_data, self.scopes)`, which sets **requested** scopes and
never validates **granted** ones. `grep` confirms no scope-sufficiency check exists anywhere
in the load path. All Google services share one credentials file (`config.py:316`).

So a cached Drive+Calendar+Gmail token is `valid`, **no re-consent fires**, and the first
Sheets/Docs/Slides call 403s at runtime. Three new services make it a six-way collision.

**RULED: the fix lands BEFORE any of the three integrations.** Validate granted scopes on the
load path; force re-consent when insufficient. Pre-existing, not introduced by this work — and
this work makes it acute. Shipping three integrations onto a known-broken first-run path is
the presence-over-behaviour failure this corpus exists to stop, and the filed ten-minute,
no-terminal, business-language install trace is exactly who hits it first.

## 3 — GATE TWO: SHARED-FILE EDITS LAND AS ONE PREPARATORY CHANGE

The three touch two append-only files (`pyproject.toml` entry-points, `google/__init__.py`
re-exports) and `config.py`, which needs four insertion points **each**.

**RULED: all shared-file edits land FIRST as a single small preparatory change** — three
config blocks, three entry points, three re-exports, together. Then the three proceed in true
isolation. Without this, three streams rebase over each other on the same four `config.py`
hunks, and parallelism becomes serialization with extra conflicts.

## 4 — THE SIX DECISIONS

1. **batchUpdate typing: HYBRID.** `dict[str, object]` in transport protocols,
   `dict[str, Any]` at the public boundary for open-shaped bodies. This is the convention
   read off bytes, not an aspiration read off a docstring. Holding these three to an
   `Any`-free standard would hold them **stricter than Calendar was actually held**, on the
   authority of a comment that its own file contradicts.
2. **Request builders: ONE PER API, explicitly NOT shared.** Docs must **reverse-sort** by
   index so earlier edits do not invalidate later ones; Slides must **preserve caller order**
   because request N+1 references an `objectId` created by request N. **Opposite policies.**
   A shared builder would have to implement both and choose at runtime — the abstraction is
   wrong at its root, not merely premature.
3. **All-mocked tests: HOLD.** Neutralize the Docs index hazard **by design, not by testing**:
   `replace_text` and `append_text` are the headline methods, both index-free by construction.
   Raw-index methods, if any, are second-class. No live-test carve-out is granted.
4. **Auth scope defect: FIXED FIRST.** Section 2.
5. **Drive coupling: each service builds its own `build("drive","v3")` handle in
   `initialize()`.** Not contract-forbidden (§1). None of the three can create-in-a-folder or
   delete natively; `delete_file` already exists at `drive/service.py:704`.
6. **Scope of "fully": CURATED SURFACE PLUS ESCAPE HATCH.** Lifecycle +
   read/write/manipulate/create-from-scratch as first-class methods, plus a raw-request
   escape hatch for anything uncovered. Charts, pivot tables, Slides' Sheets-chart embedding,
   and Drive `files.export` are explicitly **OUT**.

## 5 — WHY NOT TOTAL COVERAGE, STATED AS AN EVIDENCE LIMIT

Sparring's attestation named its own weakest evidence: **every API-surface claim came from
agents that could not browse.** Method inventories, request-kind membership and scope
classifications are unverified.

**I could not close that gap either** — live discovery documents are unreachable from this
session (SSL verification failure, checked, not assumed).

Under a **curated** surface that exposure is contained: the method list is decidable from the
operator's stated requirements. Under **total** coverage the request inventory IS the
estimate, so the size would be **genuinely unknown rather than merely large** — and no seat
in this session can bound it. Ruling total coverage would be ruling on an estimate neither
seat can check.

**Therefore, binding on every SOW author:** the curated method list MUST be verified against
live discovery documents before any SOW commits to an estimate. That verification is SOW
work, not a decision owed to anyone.

## 6 — WHAT THIS DOES NOT RULE

- **Not the sequencing among the three** beyond the two gates. If a sequence is wanted rather
  than a fan-out, Sheets first is correct on the recon's ground: `spreadsheets.values.*` is a
  separate, non-`batchUpdate`, plainly-typed API delivering read/write/create-from-scratch at
  ~1200-1600 lines without touching `batchUpdate` at all. Neither Docs nor Slides has that
  escape route.
- **Not the estimates.** ~3000/3800/4700 are the recon's curated figures and rest on the
  unverified surfaces above. No SOW inherits them as fact.
- **Not the existing full-`/auth/drive` grant**, which remains a real open question.
- **Not the 1:1 test ratio as optional.** It is Calendar's own precedent and the coverage
  floor has 0.07pp of margin: an integration landing without its tests breaks the gate for
  every other stream in the repo.

## 7 — EXECUTION ORDER THIS CLEARS

1. Auth granted-scope fix. **Blocking.**
2. Shared-file preparatory change. **Blocking.**
3. Master authors the SOWs and designs — assigned by the operator to this seat, not delegated
   to the streams. No stream builds before they exist.
4. The three integrations, in parallel or Sheets-first.

— MASTER (CTO), 2026-08-31
