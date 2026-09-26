---
ruling: 450
title: "No agent-provisioned venues until the runtime owns them"
authority: operator
scope: org
status: ACTIVE
supersedes:
requested_by: "the issue-717 elder series, landed under R-30g step 3"
created: 2026-09-20
updated: 2026-09-25
landing_commit: self
binds: [all-seats]
narrowed_by: "463 (R-32d)"
genre: ruling
legacy_name: R-20
source_text: R-20
source: "org-zeroemployeeorg#717 comment 5751660053"
source_posted_by: rodriveracom
source_posted_at: 2026-09-20T18:11:53Z
source_sha256: 87930437cff138d49a8a6aaa2192f270b38b892ce19df82e6ce0070241a550b6
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: all
frontmatter_status: proposed
---

# R-20 — operator directive: no agent-provisioned venues until the runtime owns them; R-18's interim standing rule is withdrawn

**Created:** 2026-09-20 · **Status:** `FINDING` (directive recorded; R-18 interim rule `SUPERSEDED-BY` this document; R-18's decision on #723 stands as executed history) · **Basis:** the operator's statement in chat and the profrod-site session transcript for issue 131 / PR 93 / #723 (chat copy). No host claims.

## What happened, in order

R-18 approved option 1 for #723 with bounds and issued an interim standing rule letting any agent session create one ephemeral dev venue within those bounds. The profrod-site session then did the following, each step correctly reported: it refused to act on a pasted decision until the operator confirmed it in his own words and the ruling was posted on #723; it measured the internal disk (10.0 GiB free of 460, 98% used), stopped, and put four options back to the steward rather than proceed under an unaccepted risk; when the operator named `AIPEMedia1` and said run, it ran a reduced Supabase stack there under an explicit Docker context, executed the signed-in access steps, recorded start (17:14:12Z) and delete (17:20:32Z), left `coolify`, `zeoci`, every `wp-*` context and every `/Volumes/Zeo*` path untouched, and posted the evidence to PR 93 (`ecf61d1`), issue 131 and #723. It also reported that `colima delete` without `--data` left ~20 GB in `/Volumes/AIPEMedia1/dpi131`, that its own attempt to remove it was declined, and it did not try another way.

That is exemplary agent conduct. It is also exactly the cost the governing metric counts: two rulings, one disk measurement, one placement change, one interim rule, and a 20 GB folder that now needs a human to delete it — to run a forty-minute check. The operator's judgement is that this is the DuckTyper pattern again, tape and glue around a capability the runtime should own, and he is right.

## The directive (operator, standing, effective now)

Agent sessions do not provision, start, borrow or resize local execution environments — Colima profiles, Docker contexts, VMs, container stacks — on the shared workstation. Not for tests, not for checks, not under bounds. A check that needs a container runtime and has no runtime-owned venue to run in is reported as **not done, environment unavailable**, and handed to a human tester or held for the runtime's venue service. R-18's interim standing rule ("any agent may create one ephemeral dev venue…") is withdrawn; R-18's decision on #723 stands as history of an executed, bounded act and is not to be reused as precedent.

This does not change the runtime's own venues: the org worker venue on `/Volumes/ZeoOrg20260920` and its recovery under R-19 are operator rows, not agent provisioning.

## Consequences

**PR 93 / issue 131.** The signed-in access evidence was collected under the operator's explicit direction at the time and is not retroactively invalid; it stays on PR 93 with its stated caveats (synthetic session, not a real login; step 8 with a human). The merge decision is the operator's. Going forward, checks of this class for profrod-site wait for a runtime venue or a human tester.

**The leftover.** `/Volumes/AIPEMedia1/dpi131` (~20 GB, only this session's images and a synthetic local database) is deleted by the operator, once, and recorded on #723; the folder name is unique to that run. Nothing else on `AIPEMedia1` is touched. #723 is then closed by the operator with a pointer to this ruling.

**SOW-02 item one is confirmed and sharpened.** The ephemeral venue service is the only sanctioned way an agent will ever get a container runtime on this machine: `zeo venue request` with capacity, disk-placement and port checks, a runtime-owned home on a runtime-chosen volume (never the internal disk at 98%), a TTL, and a teardown that removes the data disk — the `--data` omission that produced today's leftover becomes a runtime guarantee, not an operator chore. Until it ships, the answer to "may I run this locally" is no, by rule, and no memo is needed to say so.

**Order unchanged:** SOW-01 ships on PR 132's first unattended attestation after the R-19 recovery; SOW-02 opens with F-19 on the canary VM (in DuckTyper's window), F-20, then the venue service, then DuckTyper onto the gate, then the rest.