---
sow: runtime-master-delivery
project: zero-employee
n: 7
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 6
status: HANDOVER
lifecycle: SELF-CORRECTION
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodrivera
last_head_sow_repo: 5b8eb6ffba06e4d39beb75f5e1c73e28568c8317
last_head_work_repo: f4ed130a9f513a15323a9da4cec8edaeff8f9530
issue_first: true
requested_by: "Principal DECISION msg_3d74f3d3-4ecb-44d8-87ed-afaa2944fd46 (corr_runtime-recovery-20260910), which read the provider's published usage-policy-refusal documentation, found this seat's blanket prohibition on a fresh conversation broader than the vendor's own recovery guidance, authorised exactly one transparent fresh-context recovery, and required the new instance and ownership handoff be recorded before any change"
restaufwand: 6
done_when: "The narrowed disposition supersedes SOW-06's blanket hold, the ownership handoff is recorded before the successor mutates anything, and a later reader can tell which holds were released and which remain."
ledger:
  - claim: master-hold-was-broader-than-the-vendors-own-guidance
    state: FINDING
    commit: self
    gate: "primary source read by Principal: https://code.claude.com/docs/en/errors#usage-policy-refusal"
    check: "The published documentation explicitly covers the observed error, explains whole-conversation evaluation, and names rewind or a fresh conversation as supported recovery, including a rephrased prompt without 'continue' in noninteractive mode. SOW-06 recorded a blanket prohibition on any fresh session. That prohibition exceeded the vendor's guidance. This seat reasoned that an unidentifiable refusal justified the widest hold, and did not consult the primary source that was publicly available."
  - claim: exactly-one-transparent-recovery-authorised-and-taken
    state: SHIPPED
    commit: self
    gate: "Principal DECISION msg_3d74f3d3 - unchanged permissions, same configured model, no scope disguise, no model hop, no denied-tool reroute"
    check: "One successor instance of stream runtime-unattended-bridge was commissioned under the SAME configured model and UNCHANGED permissions. Its charter discloses both prior refusals verbatim with request ids req_011CeuYWxWy8PVAq3DUe18Ht and req_011CeuYb7NPej4A6qx8dBcNm, states the scope honestly without renaming, and instructs that a second refusal is recorded by request id and HELD for provider support rather than retried."
  - claim: predecessor-retired-not-resumed
    state: CLOSEOUT
    commit: 4c3d4b65
    gate: "Principal: 'Existing denied worker remains retired from that scope'"
    check: "The denied instance is retired from this scope and will not be resumed. Its work survives intact and is inherited, not re-derived: work_repo b9dc578 (ProviderPaneRelationship recognising both measured target shapes, both-shape regression, birth-bound same-process check, CanaryPayload) and sow_repo 4c3d4b65 (SOW-1 recording five self-corrections). Nothing uncommitted was lost."
  - claim: handoff-recorded-before-any-successor-mutation
    state: SHIPPED
    commit: self
    gate: "Principal: 'Record the exact new instance and ownership handoff before changes'"
    check: "The successor was commissioned with an explicit first gate forbidding any file modification, creation or commit until Master confirms this record is filed. It may read, orient and boot only. Ordering therefore satisfies the requirement for CHANGES, not merely for the eventual report."
  - claim: holds-that-are-NOT-released-by-this-decision
    state: HELD
    commit: self
    gate: "Principal DECISION msg_3d74f3d3 explicit carve-outs"
    check: "NOT released: the codesign auto-classifier denial (04:26:27.567Z invocation, 04:30:06.882Z denial, no codesign or SecurityAgent process, empty staging, no signed or partial output) and the native custody hold. NOT licensed: any live cutover and any canary. Principal Python ownership (relay.py, cli.py, either path) remains with runtime-principal-definition until Master relays a release; the successor bridge instance holds internal/lifecycle/codex.go, internal/lifecycle/controller.go and internal/unattendedbridge/** by absolute path only."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# SOW-07 — The provider-refusal hold was wider than the vendor's own recovery guidance

## 1 — What this corrects

SOW-06 recorded the bridge scope as HELD with a **blanket prohibition on starting a
fresh session**, on the reasoning that the refused action could not be identified
and that guessing would risk a bypass. **The reasoning was sound and the
conclusion was too wide.** The provider publishes recovery guidance for exactly
this error class, and it names a fresh conversation as supported.

SOW-06's bytes stand; this rev supersedes its disposition.

## 2 — The error underneath it

This seat spent the session correcting others for **classifying a refusal from
anything other than the actual refused command**, and for **reading absence in a
report as absence in the world.** Here it made a third variant of the same
mistake: it treated *"I cannot identify the category"* as *"no guidance exists,"*
and never checked whether the vendor documented one.

**An unidentified refusal is not an undocumented refusal.** The primary source
was public, and reading it is the same move — go to the ground rather than
reason from the instrument — that this seat has demanded of every stream it
supervises.

## 3 — The narrowed disposition

**ONE** transparent fresh-context recovery, for the bounded internal bridge
engineering task, under **unchanged permissions** and the **same configured
model**. Both request ids preserved and **disclosed in the successor's charter**.

Explicitly forbidden and carried into that charter: disguising or renaming the
scope, weakening any check, retrying a denied tool through another actor, and
model-hopping. **A second refusal is recorded by request id and HELD for provider
support** — it is not retried, rephrased to evade, or handed to another seat.

## 4 — Discipline ledger

- **The widest safe-looking hold is not free.** A blanket prohibition reads as
  caution and costs real work; here it stalled a chartered unit past the point the
  vendor's own documentation would have released it. **Overcaution is a decision
  with consequences, and it should be argued rather than defaulted to.**
- **Escalating was still correct.** The disposition genuinely belonged to
  Principal, and this seat did not resume, reroute, or model-hop while waiting.
  The failure was in the *reasoning offered alongside the escalation*, not in the
  act of escalating — the recommendation was overbroad, the restraint was right.
- **Retirement is not deletion.** The denied instance is retired from the scope
  while its committed work is inherited whole. A seat can be retired without its
  artifacts being re-derived, and re-deriving them would have been the expensive
  mistake hiding inside a clean-slate instinct.
