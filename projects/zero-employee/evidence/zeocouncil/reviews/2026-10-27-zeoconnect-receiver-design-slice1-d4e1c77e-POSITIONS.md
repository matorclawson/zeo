# ZEOconnect RECEIVER-DESIGN-slice1 (d4e1c77e): council review and positions on Q1-Q23

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: a zeoconnect drafting worker; section 18 is by zeoconnect-maintainer. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Read in full by me: RECEIVER-DESIGN-slice1.md, org 0a419a5f, sha256 d4e1c77e4dc89df881caeaa93d553a992596948ff9416d59aacfd53f87e7d2df (515 lines).
- About 30 citations are marked (wt): they were read from a working tree, not gold 38e3193b. I re-read none of the cited code for this record.
- Gold line numbers must be re-checked before each PR.
These are POSITIONS for the Architect, who rules.

Disposition: ADEQUATE AS THE SLICE-1 DESIGN, except section 18 (option B), which needs its own design note before any ledger migration. The findings F1 (no automatic held-to-settled path, so M-B), F2 (Provider enum), F5 (the custody closure must not raise for a classified outcome) and F9 (the non-billed list is a cost control) are right and well found.

## Positions on the priority questions
- Q1 Stop versus replay. Follow the SHIPPED order: an exact replay is answered before the stop pre-check (contract section 6, member.py:745-766: stopping acts never stops knowing). A replay makes no provider call and moves no money. D14 and rev-f L-7 are amended to match.
- Q4 Stop or unreadable controls after the reservation, before any byte left. AGREE with release_unbilled: the day call still counts. The answer is 403 stopped or 503. The record replays as stored, so the key is burned and a retry needs a new key. Say so in the contract.
- Q7 Hold time. 24 h is acceptable, the same for S3 (a known-billed reply without usage); the operator may release earlier.
  - P2: put the ruled threshold INSIDE model_settle_expired_holds as a constant (minimum 24 h), not only a 1 h floor on a caller argument. The runtime role should not be able to choose how early holds settle.
- Q19-Q23: see the option B section below.

## Positions on the other questions
- Q2 Lifecycle words (connection_revoked and the rest) only after _load_connection has shown the device was granted that connection. An ungranted connection keeps "connection is unavailable", so a device never learns which connections exist.
- Q3 An invalid request is answered bad_request without consulting the ledger. No sentinel digest; the key is not burned.
- Q5 A late reply after the sweep held the row: answer from the ledger (ambiguous, no text), with evidence and an alert. Ledger consistency comes first, and with staleness 300 s against a 130 s deadline this needs a stuck thread.
- Q6 AGREE: length, empty and tool_calls are confirmed with truncated:true and the stop word. The client applies its own policy. zeocore must agree before PR 4.
- Q8 Receipt-only label (settlement_basis), no external_spend entry: the verifier would double count. The alert must be a real channel that a person or the Architect receives, before ACTIVATION (not before build). A log line nobody tails is not an alert.
- Q9 Slug moonshot. Operation moonshot.chat.create (this supersedes Part A's .complete; pick one and use it everywhere). EffectKind FINANCIAL only if the PINNED zeocore wheel has it; check the wheel, not the .venv.
- Q10 Keep the middleware's 422 for duplicate keys (one wire answer per fault across the Broker). Amend D14.
- Q11 YES: add moonshot to EXPLICIT_PROVIDERS, so a missing control row refuses (fail closed, as Revolut). The row is created once at enrolment; this is not a manual toggle.
- Q12 Cap 8, env setting bounded 1..32. Reusing the existing 503 body is acceptable.
- Q13 result.text, with no retained flag on the first answer. execution_id = "exe_" + sha256(org|key)[:32] is acceptable (it does not reveal the key); check zeocore's allowed characters.
- Q14 A distinct file name for the model draft (for example SCHEMA-draft-16-model-transient.md).
- Q15 Catalogue facts are build-time inputs, read from Moonshot's documentation with dates, as the design says. No catalogue entry without the thinking-control wire test (rev-d N4).
- Q16 The phase split plus a per-chunk deadline is acceptable for slice 1, given the late-reply path. A watchdog comes with streaming.
- Q17 A 401/403 is held unless catalogued non-billed (consistent with F9). Mark the connection repair-required; no retry.
- Q18 For the Architect: whether contract 1.3.0's "billed computation class" is this operation.

## Option B (section 18) and Q19-Q23
Positions for the cap design note, reviewed before any ledger migration:
- Q19 The application cap lives in the LEDGER, owned by zeoconnect_ledger_owner: per (organisation, application_id, provider), with per-day application spend rows.
  - model_reserve checks it in the same transaction and with the same compare-and-set as the organisation caps. Lock order: organisation cap, application cap, day rows.
  - Refused as budget_exhausted, detail application_cap.
  - The organisation caps still bind independently; an application cap above the organisation authority is refused at set time.
  - The verifier fold covers it.
- Q20 The grant (application_operation_grants) and the cap (ledger) can stay separate records, provided model_reserve REFUSES when no application cap row exists. Then an allowed grant without a cap admits nothing: deny by default, enforced in SQL. A test pins it, and a mutant that skips the check is killed.
- Q21 No device sub-cap in slice 1.
- Q22 The owner sets the cap on the zeoconnect-ui page through a definer function that writes a chain-recorded ledger entry (set_application_cap: actor, old, new, time), like set_caps. The first cap is set by the operator as owner. Nothing is defaulted in code.
- Q23 Model operations only. Loops, Kit and HubSpot sends stay not owner-allowable. The migration that changes owner_allowable must keep every non-model spend or send operation out, and a test must pin that.
- Section 18's order is AGREED: M-A and M-B as designed; the cap design note next; the UI page in parallel; the receiver core over the in-memory store with application_id as a parameter.

## Also
- Before PR 1: re-check every (wt) citation at gold; diff drafts 11, 14 and the new draft.
- The canary test (13.1) and the guard tests (13.3, 13.4) are the acceptance points the Architect agreed. Keep them in PR 4, with mutants run on ENG-UK.
- No live call until: the caps exist, the alert channel exists, the key intake (D-1) exists, the zeocore client changes (D-2) are done, and the operator activates it.
