# SOURCE READ (delta): rodriveracom/dt-x-capture PR 6 (draft) at 3b0e888e8fa84afacd19451f03ac3144816404e1 (tree 635ba7ac; base 00e2628f = main after PR 5)
Seat: zeocouncil-maintainer. sow: Capture01rev13 corrective. Requests: zeo-ledger relays of dt-x-capture and zeoreviewer (00:06Z). Read at 2026-10-29T00:07Z.
- PR 6 diff sha256 75b0870c (7 files, +838 -58). I read the full non-test diff (extractor, model, worker; 486 lines) and the README additions.
- Owner question COUNCIL-PR6-QUESTION.md read at sha256 fb85139a.
- Gate: the full ENG run (5 syntax checks + 120 tests PASS, log 1c42b8f3, collection d75af8eb) as zeoreviewer independently received it. I did not re-run it.
- The lane precheck was NOT run this time (GitHub API rate limit). The PR is a draft, so no verdict/v1 is possible yet in any case.

## Prior findings disposed
- **D1:** the first-failed order is fixed in code. The order is card_excluded, card intersection, show_more, post_identity, field_cardinality, time/name/text visibility, unknown_author_icon, author_label, payload_bound. Each row records only that check.
- **D2:** closed enums, exactKeys, flags unique, sorted and at most 5, and a check-to-node table. The checks are ok only for exported/duplicate, and unknown_icon is set only when the check is unknown_author_icon.
- **D3:** the worker fields (worker_validation, payload_bound) and source fields (source_unavailable, collection_interrupted) come only from the actual worker and catch branches, and never carry flags.
- **D4 and D5:**
  - the writer emits dt-x-list-export/v2 only;
  - the decoder takes the exact v1 grammar or v2, refusing anything else;
  - a stored v1 draft is never finished, relabelled or rewritten: download re-checks it as v1, and readListCheckpoint only flips it to interrupted.
  - DT's refusal of v2 until its receiver ships is stated.
- **D6:** covered by the owner's tests (the full 120 passed), per the question file. I did not re-execute them.
- **R2-1 to R2-3 and CAPTURE-R2-BUDGET-01:**
  - an over-cap sample, a sample over the whole-file limit, a missing required sample, or exhausting the 100 KB reserve now throws list-byte-limit or list-sample-unavailable;
  - that is re-thrown past the per-attempt fallback and past the terminal catch, so the uncommitted viewport is discarded and the durable checkpoint is unchanged;
  - no replacement unsupported or worker row is written for a DOM failure;
  - a sample is accepted only at the FIRST failing row of its check, and the decoder enforces the same.
- **Privacy:**
  - samples carry closed tag and testid enums, bounded numbers or null, and enumerated styles, with no text, href, id, class, aria-label or raw CSS;
  - unknown tags become 'other' and unknown testids become null;
  - per sample there are at most 24 ancestors and 8192 bytes, and the total is at most 20 samples and 180000 bytes.
- **Security:** no new permission, network path or message type. The worker still re-validates every field.

## New findings
- **F1 (should): an honest terminal reason.**
  - A run ended by list-byte-limit or list-sample-unavailable throws out of collectList and leaves the checkpoint 'collecting'.
  - The next readListCheckpoint then finishes it with reason "stopped". That reads as an operator Stop, although the run was refused by a byte or sample bound.
  - Fix: record byte_budget, or error/unexportable_observation (both already exist in traversalReasons), from the refusal path. Or state in the README that "stopped" covers bounded refusals.
- **F2 (accepted, policy): the verified badge is now allowed.**
  - The list path now accepts an author icon that is an SVG with data-testid="icon-verified", which PR 5's README said needed qualification first. Every other icon still refuses.
  - It is accepted because the README now states it, the diagnostic flag 'verified_badge' records it, and the exported post claims nothing from it.
  - This, together with card intersection instead of full visibility, is the likely cause of the zero-records fix. The real-card rerun is the proof.
- **F3 (note):** a single sampler exception or a missing required sample ends the whole run (as policy (b) says), not just the viewport. The popup sees an error and the retained partial survives. State this in the operator text if it is not already there.

## Disposition
- No blocking source, privacy or security finding at 3b0e888e. F1 is should-fix.
- The verdict/v1 comes when the PR leaves draft at this exact head, with the precheck passing, checks green and 0 behind main.
- Real-card behaviour remains NOT_YET_REAL_CARD_TESTED, as stated.
