---
sow: autonomous-delivery-t1
n: 3
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
done_when: SOW-02's permission floor and receipt routing are superseded by the as-built
  App floor, the withdrawn permissions are removed everywhere they govern implementation,
  and section C is releasable without any App change or Operator click
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: msg_fe070df7-1859-41ed-a3dc-a46428f9c393
---

# SOW-03: APP-V0 permission floor and receipt routing

## Status and delta from SOW-02

**Append-only successor. SOW-02 is NOT edited in place** — Principal
`msg_fe070df7` (zep4) rules no in-place edit authorized, and SOW-02's bytes
stay exactly as approved at SHA-256
`41a6cd44b3969babf1185fad641dc71525dabd183531ace014ee320e1463f3fc`.

This SOW supersedes SOW-02 **only** for its permission floor and receipt
routing. Everything else in SOW-02 governs unchanged: the A–E structure, the
twenty-four mandatory adversarial probes, the repository-wide lease, the
credential-custody boundary, the non-goals, and the done-when.

## The defect

SOW-02's floor granted `pull_requests: read`. **Section D of the same
document submits a SHA-fenced merge.** A merge cannot be submitted with
read access.

This is not two documents disagreeing about a permission. It is one
document unable to perform the act it charters, and it would have
detonated at the first real merge submission — the worst possible moment,
with a live credential and a governed fixture in flight.

The second half compounds it: SOW-02 required `issues: write` to file the
bootstrap MergeReceipt, and the registered App (ID 4796237, verified
as-built `msg_7b3d8e52`) has **no Issues access at all**. That line was
unexecutable independently of the first.

Found by Sparring preflight `msg_4b8f2e69` reading the floor against the
section it enables. The Master's earlier report had it weaker — as a
discrepancy between SOW-02 and the registered App — which would have been
cured by changing either one. The internal-inconsistency reading is the
correct one and admits only one cure.

## The floor, as it now governs

Exactly, and no more:

- `contents: write` — SHA-fenced merge endpoint and repository content read;
- `pull_requests: write` — inspect PR head, base, state, author and merge
  result; **submit** the SHA-fenced merge; file the MergeReceipt as a
  pull-request comment;
- `checks: write` — create and reread the two exact-head Check Runs;
- implicit `metadata: read`;
- **Issues: NO ACCESS.**

`pull_requests: read` and `issues: write` are **WITHDRAWN** and are not
requested. They are removed everywhere they govern implementation — the
floor section and SOW-02 section D's receipt-filing sentence both.

Check Runs remain the sole decisive provider projection; commit statuses
are not emitted in parallel. Tokens stay down-scoped by repository and
permission for each effect. The App is installed only on governed selected
repositories and is never placed in a bypass list. Permission expansion
remains a new packet and an Operator approval event.

## Receipt routing

Two receipts, two identities, and the split is a correction of shape rather
than a workaround:

1. **The bootstrap MergeReceipt is a pull-request comment**, filed by the
   App under `pull_requests: write`. It records request ID, exact head,
   observed merge commit, certification receipt, App slug and integration
   ID, and a controlled outcome — and no credentials and no raw provider
   response.
2. **The organizational packet-thread receipt is filed by the INVOKING
   SEAT under its own identity**, and binds the PR-comment receipt.

The second point is the one worth keeping. The App is a **capability
mechanism** and never a seat, reviewer, decision maker or authority source
— SOW-02 says so in its own desired-invariant section, and R-AD1 binds it.
A packet-thread receipt filed under App identity would have blurred exactly
that boundary: it would read, in the durable record, as the App accounting
for itself. Routing it to the invoking seat keeps the App a tool and the
accountability with a binding that can be held to it.

The permission gap forced the more correct design. That is worth recording
rather than presenting the routing as a concession to a missing scope.

## Shared-path fence (Makefile)

Per `msg_fe070df7`: zeo-app draft PR #40 currently changes the
repository-shared `Makefile`. **APP-V0 does not mutate `Makefile` while
that draft is open.** Any APP-V0 Makefile addition waits for PR #40
disposition, a refreshed base, and explicit cross-project lease
reconciliation.

This NARROWS SOW-02's executable lease — it grants nothing. It confers no
zeo-app authority on this seat and no runtime authority on the zeo-app
seats. `packaging/github-app/**` and `packaging/macos/**` remain distinct
and are unaffected.

## What is unchanged, stated so nothing is assumed relaxed

Sections A and B are **ACCEPTED as an integrated checkpoint, not packet
closure** (`msg_fe070df7`), merged at work main
`78664a4f6f14753dc237246bc7128bd181199595`.

All live App registration, key creation, live provider mutation, real
merge, ruleset change and Operator settings work remain **DISABLED**
through exact-head implementation acceptance and a separate Principal call.
The private key never enters any agent's context. The twenty-four probes
remain mandatory in full.

## Done when

- Section C, D and E implementation cites this floor and no other.
- No implementation path requests `pull_requests: read` or `issues: write`.
- The MergeReceipt lands as a PR comment; the packet-thread receipt is
  filed by the invoking seat under its own identity and binds it.
- No `Makefile` mutation occurs while zeo-app PR #40 is open.
- Sparring confirms byte-equivalence with its accepted amendment at exact
  head.
