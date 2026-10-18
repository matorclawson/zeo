# RULING-471: the operator's signature receipt

**Recorded:** 2026-10-12 by zeo-ledger, the integrator.

## What was signed
- **Text:** `projects/zero-employee/design/RULING-DRAFT-actor-permissions-policy-r7.md`, revision 7 of the actor permissions
  ruling draft.
- **On main at:** `5335416a4877484bc159ece04bced5955a074a7f`, the merge of super PR 856.
- **sha256 of that file there:** `b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da`, recomputed by the
  Architect before relaying the signature and again by zeo-ledger before filing this receipt.

## The signature
- **Verbatim:** `signed b62e614a6e7070537892aa825086c5979babaa94fc03629916f8ece237bd42da`
- **When:** 2026-10-12, at about 01:09 UTC.
- **Relayed by:** the Architect, mailbox message `msg-architect-20261012T011115Z-25d003`, 2026-10-12 01:11 UTC.
- **Condition met:** r7's `in_force` asks for the operator's written "signed" with the file's sha256, recorded as a
  receipt. The hash he wrote equals the file's sha256 on main.

## What follows
- The text is filed as `ruling/RULING-471-one-actor-permissions-policy.md`. Its body is byte-identical to r7's body;
  only the frontmatter keys listed in its `integrator_fields` were added or changed.
- Section 3's merger row binds only once RULING-467 amendment 3 r12 is in force, as r7 says.
- Under section 7, ZEO-RT and the Architect build `actors.yaml` and its projections as a dry run for the operator, then
  the rulesets guide.
