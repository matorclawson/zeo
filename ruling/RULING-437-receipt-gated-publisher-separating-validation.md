---
ruling: 437
title: "Validation and publication are separated: a credentialed publisher pushes only what a signed receipt already proved, and the normal stream path routes through the same check rather than around it"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-10 continuing runtime recovery, routed by Principal DECISION msg_d3b1445d-b6b5-4862-adbf-2dd6e2b0f0c8 (corr_runtime-recovery-20260910), which chose isolated validation followed by a mechanically receipt-gated publisher and assigned Master the durable gate-contract implementation and ruling"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "No stream seat pushes the work repo; the credentialed publisher runs no tests and no candidate-supplied hooks; every published SHA is one a signed CI receipt already proved PASSED at exit 0 against that exact HEAD and the required gate plan, from a clean source at an allowed repository and ref, pushed fast-forward and unmodified; and `.husky/pre-push` is neither globally disabled nor exempted for any seat."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-437 — Validation and publication are separate acts

## 0 — The failure this closes

The work repo's `.husky/pre-push` runs the full Python suite. **Every stream push
this session executed 1191 host-side tests on the Operator's machine.** Nobody
invoked it; everybody triggered it. Principal ruled it a **host isolation-boundary
breach under RULING-435 even though a standing hook invoked it automatically —
a standing hook is not an exception**, because RULING-435 governs *what executes
on this host*, not *who chose to run it*.

**The tempting fixes are all wrong**, and each is named here so none is reached
for later:
- **`--no-verify` at a stream push** — bypassing a gate to satisfy a boundary,
  the exact shape RULING-292 records.
- **Disabling `.husky/pre-push` globally** — removes the check for everyone,
  including the paths that legitimately need it.
- **A stream-seat exemption** — makes the boundary a property of *who you are*
  rather than *what runs*, and every future seat inherits the hole.

## 1 — The ruling

**Validation and publication are separate acts performed by separate principals
with separate capabilities.**

- **The isolated worker validates and holds NO forge credentials.** It runs the
  gate against a pinned source and emits a **signed receipt**.
- **The credentialed publisher publishes and runs NO tests.** It executes **only
  trusted publication code** — never candidate-supplied hooks, never a build,
  never a test.

A credential and an execution environment for untrusted code **never coexist in
one process**. That is the whole idea; everything below is its mechanism.

## 2 — The publisher's contract, checked before any push

The publisher verifies, **using accepted-`35`**:

1. the **signed CI receipt** verifies;
2. **state PASSED and exit 0**;
3. the receipt's **source HEAD equals the exact SHA to be published** — no
   descendant, no "close enough";
4. the receipt names the **required `make verify` plan**, not a narrower one;
5. **source cleanliness** at that HEAD;
6. an **allowed repository and ref**;
7. the push is a **normal fast-forward** of **exactly that immutable SHA**,
   unmodified.

Any check failing is a refusal, never a warning. **Reuse the existing verified
receipt and check machinery** — `internal/localci`'s `Receipt.Verify`
(`model.go:110`), `receipt_digest.go`'s `ReceiptWithDigest`, and the plan-digest
binding already in place. **A rebuilt verifier is an unproven re-implementation
wearing a proven name**, and this program has paid for that three times.

## 3 — No stream pushes the work repo, and none needs to

**Local commits are sufficient.** Principal clones, pins and tests a local
commit, so **no stream must push in order to obtain a receipt.** The order is:

> stream commits locally → Principal validates the pinned commit in isolation →
> signed receipt → publisher verifies the receipt → publisher fast-forwards that
> exact SHA.

This removes the chicken-and-egg that made a stream push look necessary. The
publish is the **last** act, and it publishes only what was already proved.

## 4 — The normal path routes THROUGH the check, not around it

**The stream path and the publication path must be the same path.** A design
where the ordinary route skips a check that a special route performs is a
design where the check is optional in practice — and optional checks are
omitted exactly when they matter.

So: **the gate contract is implemented once**, and the normal route calls it.
**It must not be silently omittable** — absence of the receipt is a refusal, not
a fallthrough. `.husky/pre-push` is **not** globally disabled and **no seat is
exempted**; what changes is that streams no longer push, so the hook's host-side
execution never occurs on this machine.

## 5 — What this does not do

It does not authorize a live transition, a daemon action, native custody, or any
publication of unvalidated code. It does not alter RULING-435's boundary — it
gives that boundary a supported route instead of an unsupported one. And it does
not confer permission to run the Python suite on this host by any other means.

## 6 — Discipline ledger

- **The breach ran all session and both Master and the streams reported it as a
  disclosure rather than a defect.** Principal named it correctly. The tell was
  available the first time a stream wrote "the pre-push hook ran 1191 tests" and
  nobody, including this seat, asked whether that sentence described a boundary
  violation. **A disclosure is not a disposition** — recording that something
  happened is not the same as ruling on whether it should have.
- The three tempting fixes in §0 are recorded **because each looks like
  compliance**: a bypass flag, a global disable, and a role exemption all end the
  symptom. Only the separation ends the cause.
