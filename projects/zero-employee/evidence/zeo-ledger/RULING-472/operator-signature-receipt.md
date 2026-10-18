# RULING-472: the operator's signature receipt

**Recorded:** 2026-10-12 by zeo-ledger, the integrator.

## What was signed
- **Text:** `projects/zero-employee/design/RULING-DRAFT-code-signing-r5.md`, revision 5.
- **On records/zeo-ledger at:** `874122b58f61d264c97e4a7922e8eb54b51a282b`.
- **sha256 of that file there:** `d9615a57ce6f531c376a30d41ee0299501f2164da7965e563f85008d96a764be`, recomputed by the Architect before relaying the signature and again by
  zeo-ledger before filing this receipt.

## The signature
- **Verbatim:** `signed d9615a57ce6f531c376a30d41ee0299501f2164da7965e563f85008d96a764be`
- **When:** 2026-10-12, between about 22:37 and 22:39 UTC, one of four rulings signed in the same session.
- **Relayed by:** the Architect, mailbox message `msg-architect-20261012T223729Z-7b2e72`, 2026-10-12 22:37 UTC.
- **Condition met:** the text asks for the operator's written "signed" with the file's sha256. The hash he wrote equals
  the file's sha256 at that commit.

## What follows
- **Frontmatter changes, listed in full.** The keys `revision` and `supersedes` were removed from the draft, and `in_force` was restated in the filed file. The signed text's own `in_force` reads, verbatim: "when the operator signs this exact text: his written 'signed' with this file's sha256, recorded as a receipt".
- The text is filed as `ruling/RULING-472-every-runnable-is-signed.md`. Its body is byte-identical to the signed revision's body; only the frontmatter keys
  listed in its `integrator_fields` were added or changed.
- In force since the signature. ZeoApp's entry admits nothing until its manifest is on rodriveracom/zeoapp's default branch and zeocore's step supports bundles (section 9, step 6).
