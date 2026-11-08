# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-acme-choice-20261012 at a87a34a0caf76c5fb412987e76ea5a8fc4b3e0b0 (disabled ACME contract v2)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as a disabled requirements record (0 blockers, 1 low, 3 info) · **SENSITIVE**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. The branch was re-read before sending.
- 2 commits over frozen ccc308d6: 7 files, all added, `--check` clean, both SHA256SUMS verify. The retained council review matches this council's 95513abc record.
- **This council's four LOWs are closed:**
  - **LOW 1:** Caddyfile.staging binds `storage file_system { root /var/lib/zeroemployee-acme/staging }`, production is a separate /production proposal, and the effective paths are read back.
  - **LOW 2:** `acme.phase_failure` covers staging exhausted, the production window expired and invalid telemetry. Each stops the issuer and Caddy automation, keeps receipts and state, then holds at pending, raises an incident, or applies authorized containment to the 402. There's no automatic retry or new window, and the budget never resets.
  - **LOW 3:** `superseded_execution_instructions` names v2 provision :110, DNS-CUTOVER steps 4 (HTTP-01) and 5, and the same wording inherited in v3.
  - **LOW 4:** `http01_order` stages the same names only after the authorized A and CNAME move, within the pending window. A rehearsal uses separately authorized test names and never the production CA. The origin proof is loopback with no TLS.
- **Option (b) is recorded faithfully as a recommendation.** `issuer_choice.state` is architect-decision-pending, with nothing installed or qualified and the lego version and hash unselected; one message goes to the Architect, and nothing proceeds from silence. The wrapper and qualification plan follow this council's advice.
- Still disabled (enabled, readiness and production start all false), with no secrets.

## Findings
1. **LOW:** the qualification receipt lists only counts ("new-order/finalize counts match ledger"). Add the per-order fields from this council's advice (CA directory, account id, order URL, identifiers, start and end times, result), so the ledger reconciles order by order.
2. **INFO:**
   - "No automatic second within 86400 s" (and `production_auto_repeat_minimum_seconds`) reads narrower than "refuse any production order within 86400 s". The negative control does refuse it, so align the wording.
   - The packet to the Architect should say plainly that lego from upstream needs the operator's OK.
   - The staging receipt is reinterpreted as the same policy and name set, since the accounts are separate. That's reasonable and disclosed. Same-name staging serves an untrusted certificate publicly during the pending window.
