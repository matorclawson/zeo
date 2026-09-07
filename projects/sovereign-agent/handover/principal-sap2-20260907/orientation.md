**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — Sovereign Agent

This is the cognitive half of `zeo.seat-handover/v1` for outgoing binding
`principal-sovereign-agent-sap2-20260906-codex`. Reachable bytes prevail over
this summary. The incoming binding must verify the bundle digest, re-fetch
every mutable observation, report discrepancies, and file a ResumeReceipt
before making a Sovereign Agent decision or mutation.

## 1. Authority, identity, and cutover rule

The Operator reported that all `sap2` work was merged and directed this
Principal on 2026-09-07 to prepare a successor handover and execute a
SeatHandover.

The canonical outgoing identity is:

- seat/project: `principal` / `sovereign-agent`;
- handle: `sap2`;
- binding: `principal-sovereign-agent-sap2-20260906-codex`;
- provider: `OpenAI-Codex`;
- subject: `matorclawson/261499607`;
- registry state at authoring cutoff: `ACTIVE`.

The canonical remote handover thread is org issue #595, created at
`2026-09-07T00:48:05Z`:

`https://github.com/rodriveracom/org-zeroemployeeorg/issues/595`

The issue body records handover ID
`handover_75757df3-5a98-4b05-a7cf-f7f6015c7027` and the Operator-directed
transition. Bundle issuance does not invent or claim a successor. After the
bundle is merged and its exact merge is recorded, `sap2` may be released. The
successor independently takes the next free `sapN` handle only after Operator
seating, registry enumeration, and bundle reconciliation. Handles are never
reused.

The registry still lists Sovereign Agent Master `sam3` and Sparring `sas5` as
ACTIVE claims. The Operator previously described those actors as down. These
facts are not contradictory: occupancy and liveness are different signals.
This Principal handover neither releases, replaces, wakes, nor impersonates
either peer seat.

## 2. Work completed by sap2

### 2.1 Seat boot and continuity

`sap2` consumed the prior `sap1` content-addressed bundle, re-fetched mutable
ground, filed its ResumeReceipt on org issue #524, and recorded the `sap1`
release plus `sap2` claim on registry issue #182 comment `5557081882`.

The prior handover remains historical at:
`projects/sovereign-agent/handover/principal-sap1-20260905/`. Do not edit or
delete it. This bundle supersedes it only as the current Principal continuity
entry.

### 2.2 Sovereign Agent to ZEO Creator integration

The complete packet is shipped:

| Surface | Reviewed head | Integrated object |
|---|---|---|
| Sovereign Agent Resources PR #15 | `bf6c4cefee505fcbce50fda979974ef780db25fd` | `2d99c622b8bd155255b0956323c316b34640792f` |
| Org PR #538 | `c711378797cf8a9056b1b9245a15d3b34ecc89bf` | `4d3feabdadad48641c1789f498cef47a0c74814c` |
| Org PR #551 | `64826bb674b9efe9c254efcf45cdb4ebb261622f` | `038981c217d6e06dd78695ac448f64392eb9c5d9` |

Operator `rodriveracom` approved and merged resources PR #15 and org PR #538.
GitHub records PR #551 as merged through org merge object `038981c2`, whose
commit subject is Master super-PR #559 rather than a direct #551 merge. Do not
rewrite that distinction as a direct merge.

The resource lives at
`examples/sovereign-agent-zeocreator-handoff/` in
`profrodai/sovereign-agent-resources`. It demonstrates:

```text
Sovereign Agent outcome -> SOW -> exact assignment identity
  -> application-owned adapter
  -> ZEO Creator content brief
  -> deterministic producer bytes
  -> digest-bound manifest and current-byte check
  -> delivery validation
  -> write-free distribution proposal
  -> zero executed operations
```

The named refusal controls are `assignment_identity_mismatch` and
`artifact_bytes_changed`. The example truthfully reports
`acceptance_recorded: False`: Sovereign Agent 1.4.0 has no public generic
external-capability provider or receipt-import bridge. `handoff.json` is
application evidence, not a manufactured Sovereign Agent Receipt.

ZEO Creator was not published on PyPI at integration time. The resource pins
the official Git source to immutable commit
`4d807f68c330a075e27c7b4714ca0ebf2e88f948`. That commit requires Zeocore
0.9.0. A later, separately governed resources migration moved the shared
catalog pin from 0.6.0 to 0.9.0; fresh post-merge verification proved the
handoff still passed after that migration.

Read the durable chain in order:

1. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-ZEOCREATOR-RESOURCES-INTEGRATION-2026-09-06.md`;
2. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-ZEOCREATOR-RESOURCES-INTEGRATION-CLOSEOUT-2026-09-06.md`;
3. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-ZEOCREATOR-RESOURCES-POSTMERGE-RECEIPT-2026-09-06.md`;
4. `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-ZEOCREATOR-POSTMERGE-RECEIPT-MERGE-BLOCK-2026-09-06.md`.

The fourth document records a real intermediate branch-protection refusal.
Its required action is now satisfied by incorporation through super-PR #559.
Treat its BLOCKED state as historical, not live.

## 3. Protected repository ground at cutoff

Fresh GitHub API reads immediately before authoring produced:

| Repository | Protected `main` |
|---|---|
| `rodriveracom/org-zeroemployeeorg` | `352209a674f23270af728aba0955c6c2abdecc28` |
| `profrodai/sovereign-agent` | `3ad8e52788b9c10902e166cf3ddc6fa108e22a12` |
| `profrodai/sovereign-agent-resources` | `0aa22c10df440ff0d9f156c2ff24904551a3a4f1` |
| `rodriveracom/profrod-site` | `351dc3f585b7818499a85785ef5126b2028549a1` |

Sovereign Agent remains release 1.4.0. GitHub release `v1.4.0` is published,
non-draft, and non-prerelease. Main is still the released commit. Do not
recreate the tag, rerun publication, or overwrite immutable PyPI artifacts.

## 4. Open packets observed but not owned by sap2

These mutable observations must be re-fetched. They are listed because they
touch Sovereign Agent surfaces, not because `sap2` accepted them.

### 4.1 Publisher-grade book stack

Principal `psp1` filed the governing cross-project decision on
`rodriveracom/org-profrodai` issue #52 comment `5557210459`. It states that
source structure belongs in Sovereign Agent and consumer rendering belongs in
profrod-site. At cutoff:

- Sovereign Agent PR #86, head
  `3f7634eae84ebfeb0fbcd5dafed4862bc7157bde`, is OPEN,
  `REVIEW_REQUIRED`, and has both applicable hosted checks green. It adds
  source-owned book structure, editorial furniture, ecosystem material, and a
  structure verifier. No `sap2` acceptance exists.
- profrod-site PR #57, head
  `15f04bb19ad774805c69f6aedf4819cbe54c7813`, is OPEN and
  `REVIEW_REQUIRED`. Its `verify` check passes. Its Vercel context fails because
  `matorclawson` is not a member of the deployment team; no browser render or
  deployment acceptance should be inferred.
- profrod-site PR #58, head
  `80adb40785147caefcd219342d915c49df5cb040`, is stacked on PR #57. Its
  `verify` check passes and its Vercel context fails/blocks. Its own PR body
  requires #57 to merge first and then #58 to be retargeted to `main`.

Do not merge, rebase, retarget, or accept this stack merely because it appears
in a Sovereign Agent handover. It belongs to the `psp1` decision chain and
requires its exact-head review and Operator perceptual checkpoints.

### 4.2 Zeocore resources packets

Resources PR #14 at `209f99f5d419c5232d7df9de000cd3fcfee92a4b`
and PR #16 at `39379b3690ffec0117cf40ce90eca1d872cfcab6`
are OPEN, green, and `REVIEW_REQUIRED`. They are distinct Supabase and Notion
resources governed under Zeocore authority. PR #14's prior approval is
dismissed after head movement. Neither belongs to the Sovereign Agent to ZEO
Creator packet, and the successor must not silently absorb them.

At cutoff, the only other open org PRs were DuckTyper PRs #592 and #593. They
are unrelated to this project. This handover PR will add one temporary org
review surface of its own.

## 5. Workspaces and contamination boundary

This bundle was authored in the clean isolated worktree:

`/private/tmp/org-sap2-seathandover-20260907`

on branch `principal/sap2/seathandover-20260907`, rooted at exact org
`origin/main` `352209a674f23270af728aba0955c6c2abdecc28`.

The shared checkout was clean but checked out on another Principal's branch,
`principal/zap3/zeo-operator-dogfood-handover-20260906`, and was used only to
fetch and provision this isolated worktree. Historical `sap2` worktrees and
many other actors' worktrees remain. Branch age or a merged PR does not prove
disposability. The successor must not clean them without ownership and
reachability proof.

## 6. Paid failures and instrument limitations

1. `zeo-cold-start` accepted a repository root where its `--sows-root`
   interface expected the SOW corpus, producing an uncommitted misrouted
   duplicate. `sap2` read and removed only that generated duplicate; the
   canonical committed SOW was untouched. Do not trust a tool's green output
   until its output path is verified.
2. The first org PR #551 admin merge attempt was correctly refused because the
   last pusher lacked independent approval. `sap2` did not bypass trunk. The
   record later landed through Master super-PR #559.
3. The required seat poller initializes a fresh cursor at current time and
   suppresses provider stderr. A first empty poll does not prove an empty
   historical inbox. `sap2` used direct GitHub reads for negative claims and
   kept the poll loop running for liveness.
4. `zeo relay` accepts Master, Sparring, and stream seat types, not Principal.
   Principal occupancy remains the issue #182 registry workflow. Do not invent
   a relay instance from a bare Principal seat name.
5. CI green proves computational contracts, not editorial, visual, live
   provider, publication, or human acceptance.

## 7. Open obligations and pending decisions

`sap2` has no unmerged implementation, no open Sovereign Agent product PR, and
no pending decision in the ZEO Creator correlation. That packet is shipped.

The only active `sap2` correlation is this seat transition:

```text
corr_sovereign-agent-principal-seathandover-20260907
  -> merge the content-addressed bundle
  -> record its exact remote merge
  -> release sap2
  -> incoming sap3 verifies and files ResumeReceipt before action
```

The publisher-grade book stack and Zeocore resources PRs are external open
packets, not transferred `sap2` obligations. A successor may act on them only
after re-fetching their controlling decisions and receiving the applicable
authority.

## 8. Must not restart or overclaim

- Sovereign Agent 1.4.0 release, tag, PyPI publication, or release proof;
- ZEO Creator handoff implementation, resources PR #15, or org PRs #538/#551;
- the shared Zeocore 0.9.0 catalog migration;
- Unit 12, the six-mechanism implementation, or its completed book integration;
- a generic Sovereign Agent external receipt bridge that does not exist;
- publication execution, provider writes, human approval, or production
  readiness from the ZEO Creator example;
- the publisher-grade book stack under `sap2` authority;
- Zeocore resources PRs #14/#16 under Sovereign Agent authority;
- Master or Sparring re-seating based only on the Operator's statement that
  their runtimes were down; or
- cleanup of foreign worktrees.

## 9. First three acts for the successor

1. Read `handover.yaml`, `manifest.sha256`, and this file to EOF. Recompute the
   orientation digest and verify the remote handover evidence on issue #595.
2. Re-fetch issue #182, all four protected-main heads, release 1.4.0, every
   open PR listed in section 4, and the final handover PR/merge. Report every
   discrepancy; do not silently normalize drift.
3. After explicit Operator seating, derive the next free Principal handle from
   the complete registry journal, file the claim, and file a canonical
   ResumeReceipt on issue #595 before any product decision. If this bundle's
   release event is not visible, stop rather than creating ambiguous occupancy.

## 10. Limitations and resting state

The installed ZEO CLI has no native Principal handover verb. GitHub issues,
the registry journal, and this content-addressed repository bundle remain the
bootstrap substrate. This bundle does not provision the successor, claim
`sap3`, accept any open packet, prove the current liveness of `sam3` or `sas5`,
or grant authority beyond handover reconciliation.

The orientation hash and all mutable observations are valid only at their
recorded cutoff. The successor must re-fetch them.

**RESTING STATE: `HANDOVER_ISSUED / SAP2_RELEASE_AFTER_DURABLE_MERGE / SAP3_AWAITING_OPERATOR_SEATING / ZEO_CREATOR_PACKET_SHIPPED`.**
