---
sow: zeo-operator-dogfood
n: 2
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: make verify exits 0 and one real meeting-derived app README change reaches
  a receipted GitHub pull request without manual terminal coordination
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator PR 576 post-merge comments 2026-09-06
supersedes: 1
---

# SOW-02: Narrow the first-consumer proof to one meeting-derived documentation change

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

This revision responds to the two post-merge reviews on org PR #576. It supersedes
SOW-01's whole-control-plane acceptance surface without deleting that design record.

## Correction to SOW-01

SOW-01 contained the right product thesis but combined six independently difficult
proofs: a flagship job, an organizational overview, execution-session integration,
terminal recovery, two real organizations, and aggregate attention metrics. It also
quietly changed the comprehension persona from David to Rod.

The controlling boundary is `CONCRETE_JOB_BEFORE_GRAMMAR`. Rod is the first dogfood
operator; Lucy and David remain the comprehension test. No Today, Attention, Work,
Organization, or History destination is added by this SOW. Meetings remains the app's
initial and default destination.

## The one concrete job

| Required fact | SOW-02 binding |
|---|---|
| Originating evidence | One real ZEO product meeting admitted as an organization-scoped meeting artifact, with a confirmed decision and supporting evidence. |
| Actual work | Update `app/README.md` to document the agreed Operator-profile versus consumer-profile execution boundary. |
| Responsible seat | Principal (ZEO App). The ordinary UI describes the responsible team or person, never the internal seat identifier. |
| Operator decision | Review the proposed documentation change and choose **Submit for review**, **Edit**, or **Not now**. |
| Exact external effect | On **Submit for review**, the runtime performs the already-authorized branch, commit, push, and GitHub pull-request creation sequence against `rodriveracom/zero-employee`; the app does not execute shell commands or hold GitHub credentials. |
| Durable result | A receipt identifies the organization, source meeting and decision, repository, pull-request number and URL, submitted commit/tree digest, authority used, effect time, and final provider acknowledgement. |

The user-facing journey is:

```text
Meeting
→ confirmed decision
→ “Update Zeo’s operating-profile documentation”
→ “Zeo App is working on it”
→ review proposed change in ordinary language
→ Submit for review
→ “Completed — pull request opened”
→ durable result and evidence
```

Closing Zeo must not terminate execution. Reopening Zeo reconstructs the truthful
state from the runtime and never from a SwiftUI-owned progress timer or cache.

## First three temporary surfaces

The minimum grammar is earned in this order:

1. **Authentication checkpoint.** “Sign in to GitHub so Zeo can submit this for review.”
   It states what is blocked, what the Operator must do, and that Zeo will resume the
   same work afterward. A denied or unavailable credential performs no effect.
2. **Change review.** Shows the observed meeting decision separately from Zeo's proposed
   documentation change. Primary action: **Submit for review**. Secondary actions:
   **Edit** and **Not now**.
3. **Ruling or release request.** Shows the exact question, consequence, evidence, and
   one named action such as **Approve merge** or **Publish**. It is defined for the next
   packet and is not required to complete this SOW.

The authentication component is built first because it proves blocked → Operator →
resume → vanish with no irreversible effect. The complete dogfood still requires the
real **Submit for review** decision and pull-request receipt.

## Execution-profile boundary

The execution-session adapter is a profile capability, not a universal app feature.

- **Operator profile:** a development/internal distribution may use the existing tmux
  backend for execution. SOW-02 permits only a diagnostic reference to the underlying
  attempt; it does not require embedded terminal rendering, discovery, attach, or
  recovery UI.
- **Consumer/App Store profile:** contains no tmux discovery or attachment capability.
  Runtime-compiled surfaces cannot request it, and unsupported actions fail closed.

The runtime may continue work after the app detaches. The app may reconstruct progress,
decisions, results, and receipts through the versioned runtime boundary.

## Terminal fence carried into later work

If a later SOW earns interactive terminal inspection, all three conditions are binding:

1. A terminal is never a sidebar destination.
2. It opens only from a work item's **Show details** diagnostic drill-down.
3. Every manual intervention produces a runtime receipt and increments the terminal-
   escape and manual-intervention counters. Operator rescue is measured as a product
   defect, not treated as free labor.

No app surface may inject arbitrary model-generated shell input. Stop, restart, re-seat,
merge, publish, or send remain typed, freshness-checked runtime actions with explicit
authority and receipts.

## Two-organization and comprehension proofs

SOW-02 proves architecture isolation with automated fixtures for `zeroemployee.org`
and `profrod.ai`. Organization, repository, seat binding, authorization, credential
profile, and effect destination must be runtime data, and persisted records must be
isolated. One real profrod.ai execution is deferred to SOW-04 below; SOW-02 makes no
public multi-organization claim.

A third fixture represents David's print shop. Its work is a quote, customer follow-up,
and production commitment. It must render through the identical component grammar with
zero software-delivery terms. This is the second-instance comprehension test that two
software/content organizations cannot provide.

Ordinary UI says “Documentation update,” “Zeo App is working on it,” “Waiting for your
decision,” “Submit for review,” and “Completed — pull request opened.” It never exposes
ProjectOrganization, WorkPacket, DeliverySession, occupancy, authorization object,
provider session, branch mechanics, or effect state.

## Instrumentation contract

SOW-02 emits event records and a first-run raw-count report. It does not claim a median,
p90, or rate from one packet. Aggregate evaluation begins after ten completed packets.

| Metric | Definition |
|---|---|
| Time to orientation | Zeo invocation to the first truthful display or spoken answer covering the current outcome, progress, decision, or blocker. |
| Zeo coordination share | Coordination acts completed through Zeo divided by all observed coordination acts. |
| Terminal escape rate | Completed packets requiring manual terminal intervention divided by completed packets. |
| Manual relay acts | Count of Operator transfers of information between seats or tools. |
| Interruption | Count of occasions where Operator action is required before execution can continue, classified by authority, missing information, failure, or information-only. |
| Resolution time | Confirmed packet creation to accepted durable result. |
| Stale surface | A displayed actionable state older than the canonical runtime revision. |
| Open-to-find-nothing | App opened while presenting no current outcome, progress, decision, or blocker. |

Avoided-question rate is not scored until a later SOW defines its counterfactual and
observation window.

## Acceptance

- `cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify` exits 0 with
  organization isolation, stale-action refusal, app/runtime reconstruction, profile
  capability refusal, print-shop language, and instrumentation tests included.
- One private, real ZEO product meeting completes the exact `app/README.md` journey above.
- The Operator issues no tmux, relay, worktree, GitHub, or SOW-discovery command during
  that journey.
- Closing and reopening Zeo during execution preserves the work and reconstructs its
  current state.
- The resulting GitHub pull request and runtime receipt agree on repository, PR identity,
  submitted content digest, authority, and provider acknowledgement.
- A first-run report contains raw counts for every metric defined above, including
  time-to-orientation and open-to-find-nothing.

## Ordered successors

1. SOW-03: existing-attempt diagnostic attachment and recovery, under the terminal fence.
2. SOW-04: one real profrod.ai packet plus persisted isolation evidence.
3. SOW-05: after multiple journeys create useful shared state, evaluate an organization-
   scoped overview. If earned, the organization is the window/workspace identity and
   each organization owns its own Today; Organization is not a generic sidebar row.
4. SOW-06: ten-packet dogfood evaluation using the defined event model.

## Resume pointer

The next implementation packet starts with the authentication checkpoint fixture and
the meeting-outcome-to-document-change contract. It must not start with terminal
rendering, a Today screen, or a general organizational dashboard.

All decisions and ruling requests from this correction are filed in the SOW chain: yes.
