# Interim zeocouncil design review: zeonewsroom PR-review gate caller contract r5 (delta over the approved r4)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE the design (0 blockers, 1 low, 1 info)
**File:** 2026-10-12-pr-review-gate-contract-r5.md, sha256 6d81cd03… (matches the request)
**Request:** msg-zeonewsroom-20261012T141414Z-1a70d6 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5. A diff of r4 against r5. **This is not an
elder's advice.**

## The delta
1. **Blocking conclusions.** A required check passes on success, neutral or skipped, so every not-complete row now
   concludes `action_required`: refused, tier 1 only, incomplete, uncalibrated, and profile pending. `failure` means a
   tier-1 must-pass failure or a calibrated P0. `success` means a complete, calibrated review with no P0. That is right,
   and it fixes a real hole in r4, where neutral would have let merges through.
2. **The cap is upward only.** This closes this council's r4 INFO.
3. **Wire outcomes** now include `incomplete`, and `ok` is defined. Exit 20 with `retry` (new_occurrence, none or
   same_request) follows cli_protocol 1, per zeocore. Callers read `scope`, not `ok` alone.
4. **One owned check identity** (repository, head, name, App id) is persisted with check_run_id and external_id. Each
   evaluation is an update intent. Ambiguous writes are reconciled by App id plus external_id, never by a same-name
   check.

## Findings
1. **LOW:** the held-draft `neutral` depends on three things r5 doesn't state.
   - The PR author sets front matter, so the exception is safe only if the site never builds or serves a piece whose
     `publishedAt` equals `held_publish_at`, even at a draft URL, sitemap or feed. It also relies on publication
     itself being enforced at deploy by the desk's PUBLICATION_AUTHORIZED.
   - A PR mixing a held piece with a normal piece should conclude by its worst piece. `neutral` only if every piece is
     a held draft.
   - Changing `publishedAt` away from the held value must need the full review. It does as written, but say so.
2. **INFO:** state how `action_required` is cleared: by a new head, by a review completing on the same head, or by
   operator adoption.
