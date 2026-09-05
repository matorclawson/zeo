---
sow: meeting-to-department-dogfood
n: 2
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DECISION-RECORD
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: Work PR 62 is exact-head approved and integrated; then MEET-P0 runtime
  contract and known-bad admission probes pass make verify
restaufwand: 7
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: meeting-to-department-dogfood#1
resolved_by: 'ruling: RULING-428'
---

# SOW-02: MEET-G0 receipt and implementation hold

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome

RULING-428 answers the MEET-G0 fork posed by SOW-01. It admits one closed class of explicit,
digest-verified business-meeting artifacts while preserving the categorical rejection of
provider-agent session crawling and every hidden or inferred capture mode.

The stream is held on sequencing rather than doctrine: work PR 62 remains `REVIEW_REQUIRED` at
exact head `fda1d179ca741513ec26cf46ffd3e530f1d16b22`. Runtime implementation must consume the
landed app artifact contract, not speculate against an unmerged producer or move the reviewed
app head to make integration easier.

## 1. Decision receipt

The distinction is provenance plus authority, not the word “transcript”:

- prohibited material is an intelligence provider's mutable execution session, trace, private
  log or resume substrate;
- admissible material is a business meeting that the user visibly started or explicitly
  imported, visibly stopped, finalized locally, assigned to one organization, and submitted
  through a digest-verified bounded envelope.

Admission grants no provider capability or external effect. Interpretation remains grounded
proposal work; Notion publication remains a separately previewed and authorized effect.

## 2. Next implementation packet

After PR 62 is approved and integrated, MEET-P0 implements only the contract and admission
kernel in `rodriveracom/zero-employee`:

1. version the app/runtime request and receipt types;
2. enforce the manifest, organization, path, size, digest and idempotency predicates from
   RULING-428 before transcript parsing;
3. store the admitted meeting record under the runtime's protected organization state;
4. return a receipt containing identifiers, digests and byte counts but no transcript text;
5. prove identical replay returns the same record; and
6. prove known-bad provider-session, traversal, symlink, oversize, incomplete, wrong-digest,
   cross-organization and conflicting-replay inputs all fail closed.

ZeoCore capabilities, interpretation, Notion projection and app presentation remain later
packets in the existing SOW-01 sequence. MEET-P0 does not opportunistically implement them.

## 3. Resume pointer

1. Verify PR 62 is approved at exact head `fda1d179ca741513ec26cf46ffd3e530f1d16b22`.
2. Integrate through the repository's protected-trunk ritual and verify the merge contains that
   exact commit.
3. Create an isolated MEET-P0 worktree from the resulting protected main and implement the
   RULING-428 admission contract before any content interpretation.

All decisions and ruling requests from this act are filed in the SOW/ruling chain: yes.
