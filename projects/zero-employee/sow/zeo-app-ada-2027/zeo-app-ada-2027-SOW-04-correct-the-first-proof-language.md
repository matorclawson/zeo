---
sow: zeo-app-ada-2027
n: 4
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: dogfood SOW-04 is accepted and retained capture and accessibility gates
  pass
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator PR 579 comments 2026-09-06
supersedes: 3
---

# SOW-04: Correct the first-proof language and release predicate

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

This append-only self-correction supersedes app SOW-03 and incorporates the PR #579
review. The detailed execution contract lives in `zeo-operator-dogfood#3`.

## Terminology correction

The next journey is the **first proof**, not the flagship proof. A ZEO meeting producing
a ZEO README change is the correct low-risk bootstrap, but the award-level flagship
remains a recognizable consequential journey such as landing-page copy → approved send
or print-shop quote → customer follow-up.

Meetings is the first complete journey. The product remains operating an organization
through Zeo.

## User-facing language correction

The ordinary journey says “Zeo is working on it,” never “Zeo App is working on it.”
`Zeo App` is internal product/seat vocabulary and joins the forbidden-in-ordinary-UI
test corpus. Internal ownership may remain `Principal (ZEO App)` but the rendered actor
is Zeo or an ordinary named person/team.

The change review includes this consequence sentence:

> This opens a pull request in zero-employee for review. Nothing is merged or published
> until you approve that separately.

**Submit for review**, **Request changes**, and **Not now** have voice/text parity and
identical authority. One spoken run is required review evidence.

## Authentication and effect correction

The runtime starts GitHub OAuth/device flow, the Operator completes it in the system
browser, Keychain stores the execution-profile credential, and the temporary surface
resumes. Authentication alone never authorizes submission.

Submission is one logical idempotent effect with persisted intermediate state and remote
reconciliation. It binds organization, repository, base revision, opaque source IDs and
digests, proposed content, destination branch, preview revision, authority, effect ID,
and idempotency key. Completion requires verifying exactly one matching pull request.

Meeting titles, transcripts, quotations, speakers, and evidence remain absent from GitHub
metadata unless separately previewed and approved.

## Profile and navigation boundaries retained

- Meetings remains the initial and default destination.
- No Today, Attention, Work, Organization, or History entry ships in this proof.
- Operator profile may use tmux beneath the runtime boundary; the consumer App Store
  profile exposes no tmux discovery or attachment capability.
- Interactive terminal UI remains outside this proof.
- The David print-shop fixture proves language/rendering portability, not comprehension.

## Explicit release predicate

This app-program record remains `HELD` while the dogfood first proof is underway. It is
released only when:

1. dogfood SOW-04 is accepted with the authentication, proposed-change, voice/text,
   close/reopen, idempotency, privacy, and receipt evidence defined by dogfood SOW-03;
2. durable original-audio preservation and the public sandboxed system-audio feasibility
   proof or launch-level refusal are complete; and
3. seekable evidence plus keyboard, VoiceOver, Reduce Motion, and text-parity acceptance
   are complete.

No green first-proof result silently closes the retained audio or accessibility gates.

## Next review evidence

- runtime-initiated browser authentication with Keychain-backed resume;
- observed decision versus proposed change;
- exact consequence sentence;
- voice and text operation of every decision action;
- stale preview withdrawal;
- injected partial-submission recovery with exactly one PR;
- close/reopen reconstruction;
- privacy-safe receipt;
- runtime-observed versus Operator-attested first-run counts.

## Resume pointer

Implementation authority and numbering are defined by `zeo-operator-dogfood#3`.
The next executable record is dogfood SOW-04, not attachment/recovery. This app chain
remains held until the explicit predicate above is satisfied.

All decisions and ruling requests from this correction are filed in the SOW chain: yes.
