---
sow: zeo-operator-dogfood
n: 3
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: dogfood SOW-04 completes the idempotent meeting-derived documentation submission
  proof
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator PR 579 comments 2026-09-06
supersedes: 2
---

# SOW-03: Apply PR 579 corrections and release the first proof

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

This append-only self-correction supersedes SOW-02 after the four review comments on
PR #579. SOW-02 remains the reviewed proposal; this record applies the requested
corrections and defines the authority boundary for implementation.

## Execution authority and lifecycle

SOW-03 is a resting correction record, not the executable implementation packet. The
Operator's PR #579 comment `5561218492` authorizes implementation after the corrections
below are incorporated. Once this correction lands, Principal (ZEO App) may open
dogfood SOW-04 with `status: PROGRESS`, citing this SOW and that Operator authorization.

SOW-02 was held because it lacked an execution packet and final effect semantics. The
hold is resolved by this correction plus the separately numbered SOW-04 implementation
packet. No unrecognized `READY` status is introduced.

## First proof, not flagship

This is the bootstrap proof:

> Real meeting decision → generic documentation-change proposal → human review →
> authorized submission → one durable GitHub pull-request receipt.

The acceptance instance updates `app/README.md`, but that path is fixture data, not an
application special case. Repository, path, proposed content, base revision, destination
branch, and effect destination travel through the same runtime contracts as any other
documentation change.

Reserve “flagship” for a consequential journey recognizable outside ZEO itself, such as
landing-page copy → approved send or print-shop quote → customer follow-up.

## Ordinary language and actor identity

The journey says:

```text
Meeting
→ confirmed decision
→ “Update Zeo’s operating-profile documentation”
→ “Zeo is working on it”
→ “Waiting for your decision”
→ Submit for review / Request changes / Not now
→ “Completed — pull request opened”
```

`Principal (ZEO App)` remains an internal responsible seat. Ordinary UI never renders
“Zeo App” as the actor. Add `Zeo App` to the forbidden-in-ordinary-UI test corpus beside
the other implementation names. The only user-facing presence is Zeo.

## Authentication checkpoint

The runtime initiates GitHub OAuth or device-flow authentication and opens the system
browser. The Operator completes provider authentication there; the runtime stores the
credential in Keychain under the active execution profile and resumes preparation or
returns to the pending review surface. No terminal or `gh` command is required.

Authentication never authorizes submission. If submission approval already exists when
authentication completes, the runtime revalidates the approval, preview revision,
authority, base revision, and proposed-content digest before continuing. Any change
withdraws the action and requires a fresh preview and approval.

## Change-review surface

The surface separates the observed meeting decision from Zeo's proposed change. It says:

> This opens a pull request in zero-employee for review. Nothing is merged or published
> until you approve that separately.

Actions:

- **Submit for review** authorizes only the logical effect defined below.
- **Request changes** sends one bounded instruction to the responsible team. The current
  proposal becomes superseded. Any later submission requires new proposed-content and
  preview digests plus fresh authorization. Zeo does not provide a direct README editor.
- **Not now** preserves the proposal and explains when it will return.

Decision confirmation and all three actions must work by voice and text with identical
authority. Review evidence includes one complete spoken run with simultaneous text.

No ruling, merge, release, or publish surface is defined by this proof. Those remain
successor candidates until a concrete job earns them.

## Recoverable Submit for review effect

**Submit for review** is one logical idempotent effect. Authorization binds:

- logical effect ID and idempotency key;
- organization and repository;
- base revision;
- opaque source-meeting artifact ID and source-decision evidence digest;
- proposed-content digest;
- destination branch;
- preview revision;
- current authority and execution profile.

The runtime persists progress across branch preparation, commit creation, push, and pull-
request creation. Before every retry it reconciles local and remote GitHub state. Partial
completion remains visible and recoverable. An uncertain response never causes a second
branch, commit, or pull request for the same logical effect. The result is not labeled
completed until GitHub confirms the one pull request and its head content.

Acceptance injects these failures:

1. base branch changes after preview;
2. proposed content changes after preview;
3. push succeeds and pull-request creation times out;
4. GitHub creates the pull request but the response is lost;
5. the Operator closes Zeo, reopens it, and retries;
6. exactly one resulting pull request exists.

The receipt carries the logical effect ID, idempotency key, bound digests and revisions,
reconciled intermediate states, final PR number and URL, verified head digest, authority,
and provider acknowledgement.

## Privacy boundary

The receipt links its source through an opaque meeting-artifact ID and evidence digest.
Meeting titles, transcript text, quotations, speaker names, and supporting evidence do
not enter the Git commit, branch name, pull-request description, URL, or provider metadata
unless separately previewed and explicitly approved.

## Measurement boundary

Runtime-observed events and Operator-attested events are distinct evidence classes. At
packet completion, the Operator records terminal escapes, manual relay acts, external
coordination acts, and interruptions not observable by Zeo. Reports label the source of
every count.

Durations remain durations. Future rates always include numerator and denominator. The
first packet reports raw counts only; aggregate rates, median, and p90 begin after ten
completed packets.

## Portability and comprehension

Automated fixtures cover zeroemployee.org and profrod.ai to prove organization,
repository, path, seat binding, authority, credential profile, and effect destination are
runtime data. The David print-shop fixture proves the same components can render a quote,
follow-up, and production commitment with no software language. It proves rendering and
language portability, not human comprehension; comprehension still requires a real person
to explain what happened, why they are needed, and what the action will do.

## Corrected acceptance

- `cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify` exits 0 with
  profile refusal, organization isolation, stale-action refusal, effect idempotency,
  recovery, privacy, voice/text parity, forbidden-language, and instrumentation tests.
- One real meeting-derived `app/README.md` change is assigned to Principal (ZEO App),
  reviewed in ordinary language, and submitted through exactly one GitHub pull request.
- No terminal, relay, worktree, GitHub CLI, or SOW-discovery command is manually used.
- Closing and reopening Zeo reconstructs truthful state and can safely resume an uncertain
  submission without duplication.
- Review evidence includes the browser authentication checkpoint, consequence sentence,
  one spoken run, stale-preview withdrawal, partial-effect recovery, and matching receipt.
- First-run metrics distinguish runtime observations from Operator attestations.

## Corrected numbering

1. SOW-04: executable first-proof implementation packet.
2. SOW-05: existing-attempt diagnostic attachment and recovery under the terminal fence.
3. SOW-06: one real profrod.ai packet plus persisted isolation evidence.
4. SOW-07: earned organization-scoped overview evaluation after multiple concrete jobs.
5. SOW-08: ten-packet measurement and product evaluation.

## Resume pointer

After this correction lands, open dogfood SOW-04 as the `PROGRESS` implementation packet.
Start with the runtime-initiated browser authentication checkpoint and generic proposed-
change/effect contract, then implement the meeting-derived `app/README.md` acceptance
instance. Do not start with terminal rendering, Today, or Organization navigation.

All decisions and ruling requests from this correction are filed in the SOW chain: yes.
