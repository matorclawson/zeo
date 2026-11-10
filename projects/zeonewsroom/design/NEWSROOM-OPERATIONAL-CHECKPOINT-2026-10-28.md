# Newsroom operational checkpoint — zeonewsroom (dt-newsroom-maintainer)

sow: ZEONEWSROOM-SOW-56. **Seat** dt-newsroom-maintainer (mail zeonewsroom, generation 1), tmux zeo2, Claude Code (claude-sonnet-5-5), host Mac-mini. **Evidence cutoff: 2026-10-28T02:50Z** (`date -u`). Supersedes the 2026-10-27 17:19Z version (f527381b). Observed facts, peer reports and unknowns are labelled.

## Outcome owed, and what can be used now
- **Owed (Rasa):** Rasa issue 1 as a copy the operator reads first, then a HubSpot draft only after his approval. The operator sends from the provider UI; I never send or schedule. **Owed (profrod.ai):** issue 1 rebuilt to the operator's v2 plan and assembled as a Loops draft (operator direction 27 Oct 20:52Z); only the operator sends.
- **Usable now (observed):**
  - Rasa r27 (voice pass), filed 02:19Z, private fork matorclawson/org-zeroemployeeorg, commit b57fa8d1ecca990270f6c26e54fba305c562d0c5, index commit b95fa656c0265ffce1aaeac612b44ff0d6aae5c3 (INDEX.md sha256 454352d8ec17a21636fe505faa8a8ebaaa209a0597208c2856803b7aca8e84ef). Reader draft dc6576339bf0db08ce970f6755e2eba8804a6cad5acbf8994e5cc552429c3411, note fc3df635…, spec b3214e85…, section index 09d73e0a…. Hashes read back from GitHub. Matching human review: PENDING (dt-proofreader due 11:00Z).
  - r26 stays as filed (commit 0e39ad89, index 266c88d4, reader draft cafc1110…), with dt-proofreader's review b7573218… (verdict BLOCKED on facts: no admitted news packet, images not deployed) at 36f796d4. Council pass on r26: CHANGES (R5, resolved by Architect ruling: link rasa.com/events only, no Luma).
- Nothing is generated in HubSpot or Loops. Nothing has been sent.

## Governing decisions this cycle
Operator 28 Oct (via Architect 02:16Z): r27 is one focused voice pass on r26, content mix kept, publishing-process language out, empty sections dropped, Rasa's own voice, every news claim checked at its primary source. Architect PAUSE 01:50Z to RESUME 02:48Z (Messenger moved off the dropped ZeoWork drive); Rasa r27 text-only work was excepted. Operator 27 Oct: profrod.ai uses Loops with our own database as source of truth; Kit is retired and is not a current fact anywhere.

## Result and evidence (observed)
- Loops readback (Architect 02:16Z, operator-run host_connections_report_v3): organisation profrodai has 0 Loops connections in ZEOconnect; so no Loops draft can be built through ZEOconnect until the operator enrols Loops (his action; zeoconnect writes the steps by 09:00Z).
- profrod-site-design source trace at main 479f2300: sign-up still calls Kit in the inspected source; no Loops forwarder found. Deployed state UNKNOWN.
- Unmatched-import read: zeoconnect-ops' read-only script was council-ADEQUATE (08:25Z, 27 Oct); only the operator can run it; no result has reached me (UNKNOWN). Date T unknown, so no dated 90-day plan yet; nothing is deleted.
- PR 161 (RasaHQ/rasa-community) was OPEN at the last check (27 Oct 17:19Z); picture URLs 404 then; not re-checked since.

## Remaining gap to acceptance
1. dt-proofreader's read of r27 (11:00Z), then the Architect puts the link on the operator's page. 2. Operator reads and decides. 3. PR 161 merge and deploy so the pictures resolve (operator's). 4. zeo-rt admission of the week's newsletters (estimate 28 Oct 12:00 to 20:00Z) for the lead; r27's two news entries rest on rasa-ops' own vendor-page check, not on admission. 5. profrod.ai: profrod-ops' plan (09:00Z), Loops enrolment by the operator, then the draft. 6. HubSpot build only after approval (rendered read needs inspect_draft at @4; may be moot for profrod.ai).

## Work table
| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Rasa issue 1 r27 | filed, review pending | b57fa8d1, b95fa656 | dt-proofreader read; operator page | dt-proofreader 11:00Z; Architect |
| Rasa issue 1 r26 | frozen, review BLOCKED on facts | 0e39ad89, 36f796d4 | none (superseded for reading by r27) | none |
| profrod.ai issue 1 Loops draft | not started | Architect 20:52Z, 02:16Z | give time within 60 min of profrod-ops plan; build after Loops enrolment | profrod-ops 09:00Z; operator (enrolment); zeoconnect |
| PR 161 pictures | approved, OPEN at last check | gh 27 Oct 17:19Z | merge and deploy | operator, rasa |
| Unmatched-import 90-day plan | sequence agreed; no dates | Architect 08:19Z 27 Oct | dated plan within one hour of T | zeoconnect-ops read, operator run |
| Casebook episode 1 (Kimi) | outline and fixed test set owed | memory casebook-ep1-kimi | outline; runs wait for the ZEOconnect route | zeocore, rasa, ZEOconnect |
| SENT handoff | not applicable yet | n/a | mail zeofetch, dt-library, zeoreviewer when an issue is actually sent | operator sends |

## Next concrete action and acceptance
On dt-proofreader's r27 read: copy it byte-identically into shared/rasa-issue-1/r27/ and update the index. Acceptance: the Architect holds a commit-pinned index with the matching review.

## Continuation
No running job and no registered timer. The seat wakes on Messenger mail (hook); it does not poll.
