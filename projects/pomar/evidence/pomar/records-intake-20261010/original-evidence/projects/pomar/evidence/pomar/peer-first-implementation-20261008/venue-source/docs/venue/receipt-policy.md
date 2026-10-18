# Migration receipt policy (venue evidence)

**Basis:** #722 external adviser note 8 §4 (2026-10-08), adopting the operator's
direction that the non-production venue is a local PostgreSQL run under Pomar
(org #789). `scripts/check_migration_receipts.py` refuses every migration
without a receipt. This page says what a receipt may be written from, and what it
must say.

## The rule

**A receipt records an execution that happened.**
- **What runs does not certify.** `make venue-qualify` writes no receipt, and Pomar
  issues no policy decision or migration approval.
- **A seat writes each receipt by hand,** citing the signed result. No receipt is
  ever written to get past the guard.

## What a receipt may cite

**A Pomar attempt's signed result** for the `ci-zeoconnect-venue` class, running the
frozen input produced by `make venue-packet` (`zeoconnect.venue-input/v1`). A
receipt may cite it only when all five conditions hold:

1. **The artifacts are retained and cited, not summarised.**
   - **All three** are kept in the org record (ZEO-LEDGER, under
     `projects/zeoconnect/`): the frozen packet, the original signed result, and its
     named output, `venue-result.json`. A Pomar guest is disposable, so any one
     missing makes the receipt unverifiable later (adviser note 9 Q3).
   - The receipt cites all three by sha256, and the attempt identifier.
   - A paraphrase is a retyped claim.
2. **The chain runs receipt → result → bytes.** `venue-result.json` carries each
   migration's sha256, as run. The receipt's `sha256:` must equal both that value
   and the guard's digest of the file being deployed.
   - **How the signature reaches the bytes** (agreed with the Pomar owner, org #789
     6060436034). The migration digests need not be fields of the signed document
     itself. Pomar's signature binds the admitted source, the named input digests
     (including the `zeoconnect.venue-input/v1` packet's sha256) and each retained
     output's name, byte count and sha256. The chain is therefore signature →
     `venue-result.json` → migration digests → file.
   - **One command walks the whole chain** from the retained artifacts alone:
     `scripts/venue_verify.py --packet … --result … --signed …
     --signature-verifier <Pomar's verifier>`. It checks the original signature;
     that a signed input carries the packet's sha256; the result's name, byte count
     and sha256 against the signed output; that every migration digest in
     `venue-result.json` equals the packet's and all applied; that the venue
     matched production; and that the packet's migrations and `uv.lock` are the
     ones being deployed. **The receipt cites that report's sha256,** not a prose
     account of it. Only a `PASS` verdict permits a receipt; `PENDING` (no
     signature verifier) and `FAIL` do not.
   - **Hash construction:** sha256 over each file's raw bytes, lowercase hex, with
     no canonicalisation or normalisation.
   - **Nothing regenerates the packet after it is signed.** The verifier reads the
     retained packet file. A regenerated packet would break the chain silently,
     with every artifact still looking valid.
3. **The venue is matched to production before it runs** (adviser note 9 Q4,
   amending note 8 §4).
   - Production's versions were read first and are recorded in
     `docs/venue/production-target.json`: PostgreSQL 17.11, `supabase_vault` 0.3.1,
     `pgcrypto` 1.3 (2026-10-08, one read-only select on the empty project).
   - The packet carries that file's sha256 and versions, so the Pomar guest is
     configured to match them.
   - The runner compares the venue with them. A different server **major**
     version, or a different installed `supabase_vault` or `pgcrypto`, makes the run
     fail. A different server minor version is recorded, not fatal.
   - The receipt's `venue:` names both the venue's and production's versions.
   - **Before the first production migration**, production's versions are read
     again and compared with the target. A change stops the push until it is
     reviewed on #722.
4. **The `result:` cites behaviour, not only "it applied".** It names:
   - the migration status;
   - the custody role and grant check (`custody.passed` and its exit code);
   - the rebuilt `revolut_enrollments_status_check` definition;
   - the 12 deferred PostgreSQL tests, with the count passed out of 12.

   A run in which any of these failed produces no receipt for the migrations it
   concerns.
5. **Partial and failing results are consumed, never retried into success.** A
   failed run is evidence too. It is retained and cited when the fix is made.

## Receipt template

```
migration: <file name>
venue: Pomar ci-zeoconnect-venue attempt <id>; PostgreSQL <server_version>;
  supabase_vault <installed> (available <available>); pgcrypto <installed>;
  production target PostgreSQL <17.x>, supabase_vault <…>, pgcrypto <…> (matched);
  authorised by the operator 2026-10-08 (#789, #722 notes 8 §4 and 9)
date: <attempt date, UTC>
sha256: <migration sha256, equal to venue-result.json and to the file>
result: applied; custody check passed (exit 0); revolut_enrollments_status_check
  = <definition>; PostgreSQL tests 12/12 passed
evidence: packet sha256 <…>; signed result sha256 <…>; venue-result.json sha256 <…>
  (<org record paths>); scripts/venue_verify.py report sha256 <…>, verdict PASS
```

## Before the first receipt (adviser note 7 §3)

- Re-read `tests/test_migration_receipts.py` for the R16-2 cases and the
  guard-ordering assertions, and paste that reading on #722.
- Paste the migration output for the `revolut_enrollments_status_check` drop and
  re-add.
