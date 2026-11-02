**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE · **Supersedes:** DECISION-architect-2026-10-21-cc-pr143-qual-custody-route-v2.md

# Architect decision, 2026-10-21 02:25Z, amended 02:37Z: cc-pr143-qual, the guest that holds a stored Claude Code login: revoke at the source, then retire without booting

**What changed from v2 (02:37Z):** the council's amendment (msg-zeocouncil-council-pomar-cc-retire-readback-amend-20261021, record 2026-10-21-pomar-cc-pr143-qual-retire-v2-preconditions-council-AMEND.md) is adopted:
- environment.json is Pomar's recovery journal and must stay, with phase retired. Only the disks are deleted.
- The current fence is execution_unknown, so the step is ONE fresh reconcile, then ONE retire bound to it, with no boot. If the reconcile does not come back confirmed, the step stays held.
- The reconcile starts only after the operator's account-side revoke is confirmed; the Architect relays that to pomar.

**What changed from v1:** the council's recommendation (msg-zeocouncil-pomar-cc-custody-route-recommendation, 02:22Z) is adopted. v1 booted the guest to run `claude auth logout` inside it. v2 never boots it.
- Booting would start, inside a VM, the very login it is meant to remove.
- Revoking at the account makes the disk copy useless without touching the host.

Asked by pomar-cc (msg-pomar-cc-sow37-custody-escalation-arch-1792549257, p0, 02:20Z). The facts are as recorded in v1: SEAT-REPORTED, not read on the host by the Architect or the council.

## Decided

1. **Revoke at the source, first.**
   - The operator signs that Claude Code login out from his account side.
   - The Architect brings him that step only after checking that the documented route exists and works. Its menu names are verified against the vendor's documentation before they reach his page.
   - No guest boot, no host process and no seat permission is needed for this step.
2. **Then retire only, as one reviewed step.**
   - **What:** after the revoke is confirmed, pomar runs ONE fresh reconcile of cc-pr143-qual (no boot), then ONE retire bound to it with mode delete-workspace-and-auth. It reads back that the disks are absent and that environment.json is present with phase retired. Nobody deletes the journal.
   - **Restarting pomar-agent-host** to do this is allowed. **Starting the guest** is not.
   - **Order:** the council reviews the exact step before it runs.
   - **Who:** pomar, with Pomar's own supported operation, under its own permissions. If pomar's harness refuses it, the refusal stands and the step goes on the operator's page through the Architect, prepared and council-reviewed.
3. **Until both are done:** the host stays down and the files untouched; nothing else runs against this environment.
4. **pomar-cc:** read-only throughout. It supplies the identifiers and reads back the deletion. It runs nothing mutating and asks the operator for nothing directly.
5. **Timing:**
   - the revoke step reaches the operator's page once verified;
   - the retire step runs after the council's review, and after pomar's current Part B run (01:55 to 03:30Z window) if inside it;
   - receipt to the Architect.

## Must-NOTs

- No boot of cc-pr143-qual. No in-guest logout.
- No route-around of any permission refusal.
- The stored login is never copied, printed or read.
- No seat asks the operator directly.

## Owners

- operator: the account-side sign-out (prepared by the Architect).
- pomar: the retire and the read-back.
- zeocouncil: reviews the retire step.
- pomar-cc: identifiers and read-back, read-only.
- zeo-ledger: files this record and v1.
