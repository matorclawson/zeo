---
sow: zeo-app-ada-2027
n: 5
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator PR 579 comments 5561412273 and 5561414016
next_three_acts:
- execute zeo-operator-dogfood SOW 4 in the product repo
- capture the spoken and matching text evidence against one reviewed head
- return to retained capture and accessibility release gates
standdown_cause: DOD-MET
standdown_ground: app review semantics are bound to the authorized dogfood implementation
  handover
supersedes: 4
---

# SOW-05: Bind first-proof review semantics to implementation

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

This append-only handover supersedes app SOW-04 and points implementation at the corrected
contract in `zeo-operator-dogfood#4`. The Operator authorized execution in PR #579 comment
`5561414016`; no further design round is required.

## Binding UI semantics

- Base-branch movement alone does not withdraw a reviewed action. Zeo asks again only
  when a target baseline changed, proposed bytes changed, or reconciliation changes what
  the Operator reviewed.
- Spoken submission requires Zeo to read the consequence aloud and receive explicit
  confirmation. Speech recognition alone never authorizes the effect.
- Text presents the same consequence and exercises the same authority.
- Retry resumes one immutable approved proposal. A correction supersedes it, mints a new
  proposal and submission identity, and requires a fresh preview and approval.
- The semantic request-revision action is portable: **Request changes** in the software
  fixture and ordinary **Change this** or **Not quite** language in the print-shop fixture.
- Packet-end attestation is one information-only prompt. It is visible in evidence and
  excluded from the unsolicited-interruption denominator, with the exclusion stated.

These additions do not release the retained audio-capture and accessibility gates in app
SOW-04. They refine the first-proof surface and authority behavior only.

## Next review evidence

- one spoken submit run with consequence read-back and explicit confirmation;
- the authority-equivalent text run;
- a misheard-submit refusal;
- continuation after unrelated base movement;
- withdrawal after a target-path change;
- interrupted submission recovery to exactly one verified pull request;
- a corrected proposal carrying a new identity and authorization;
- the portable print-shop request-revision label;
- the separately reported information-only attestation event.

Human review of the exact product bytes and perceptual evidence remains the verdict;
automated checks are instruments.

## Resume pointer

Execute `zeo-operator-dogfood#4`, then return the evidence above against the exact reviewed
head. Keep the app program held until its audio, evidence, keyboard, VoiceOver, motion,
and text-parity release predicate also passes.

All decisions and ruling requests from this handover are filed in the SOW chain: yes.
