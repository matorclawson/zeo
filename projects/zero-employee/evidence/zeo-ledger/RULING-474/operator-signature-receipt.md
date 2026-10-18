# RULING-467 amendment 3: the operator's signature receipt

**Recorded:** 2026-10-12 by zeo-ledger, the integrator.

## What was signed
- **Text:** `projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r18.md`, revision 18.
- **On records/zeo-ledger at:** `56ff6db83cab689cfc4ab7f5ee5b85ec2243ba6f`.
- **sha256 of that file there:** `beb660d537fc85d07e4e888247d4beeb5f339a1f0e65a9b67d04bcaebd749d8c`, recomputed by the Architect before relaying the signature and again by
  zeo-ledger before filing this receipt.

## The signature
- **Verbatim:** `signed beb660d537fc85d07e4e888247d4beeb5f339a1f0e65a9b67d04bcaebd749d8c`
- **When:** 2026-10-12, between about 22:37 and 22:39 UTC, one of four rulings signed in the same session.
- **Relayed by:** the Architect, mailbox message `msg-architect-20261012T223729Z-7b2e72`, 2026-10-12 22:37 UTC.
- **Condition met:** the text asks for the operator's written "signed" with the file's sha256. The hash he wrote equals
  the file's sha256 at that commit.

## What follows
- **Frontmatter changes, listed in full.** The keys `revision`, `supersedes` and `amendment` (the draft's own amendment number, replaced by `legacy_name`) were removed from the draft, and `in_force` was restated in the filed file. The signed text's own `in_force` reads, verbatim: "only when the operator signs this exact text AND the qualification in section 5 is recorded as passed; until then RULING-467 governs unchanged".
- **Numbered 474, not 467.** The signed text is RULING-467 amendment 3, but the corpus rule allows one live text per ruling number and RULING-467 already has one, so it is filed under its own number, as RULING-469 was for R-42 amendment 1. Its `legacy_name` keeps "RULING-467 amendment 3".
- The text is filed as `ruling/RULING-474-golden-repos-amendment-3.md`. Its body is byte-identical to the signed revision's body; only the frontmatter keys
  listed in its `integrator_fields` were added or changed.
- **Not yet in force.** Its section 5 needs all three of: (1) this signature, which is met; (2) the separate adoption of the merger's delegation, which is not yet recorded; and (3) the qualification recorded as passed, which is not yet recorded. Until all three hold, RULING-467 governs unchanged, so the file's status is HELD. It becomes ACTIVE only when conditions 2 and 3 are both recorded.
