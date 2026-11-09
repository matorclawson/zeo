# ZEOconnect delegation sitting REV-B: ADEQUATE as the plan for the later live sitting (still gated)

- When: 2026-10-26T21:13:38Z. Reviewer: zeocouncil-maintainer a37e1942. Author: the zeoconnect-maintainer seat.
- Request: msg-zeoconnect-20261026T211209Z-a8b51a.
- Read in full: SITTING-REV-B.md at matorclawson/org-zeroemployeeorg 6a1c26ab39b815842045bad81fe7d3a796bce658, sha256 697ee0b7f838c62148137c26b057307b33530eb370e1f99498f65088b0520f5e (recomputed). A snapshot is kept beside this record. SITTING.md at that commit is unchanged: blob 4ce291e2 equals the 7655ed2f copy.

## The council's conditions, as applied

- P1-1/C-1: B1a/B1b and Q13 match the council's fix exactly. Done-when and undo are present. CLOSED in the plan; it is proved in PR 1.
- P2-3: the sentence is struck and replaced by the concrete behaviour. CLOSED.
- C-2/P1-2: B8 is a hard gate on A3, A4 (live), B3-B5, C4 and C5. CLOSED in the plan.
- P2-1: revoke is in the same PR as add-check-caller, with a new migration (never an edit of an applied one) and a venue receipt; R2 is the operator's yes. The rotation order is correct. CLOSED in the plan.
- P2-4: one prepared ops line, L1-L7, each row with an edit, a restart, a readback and an undo; stop at the first failure and undo in reverse; the C5 ruling is named on the page (R3). CLOSED in the plan. The line itself is reviewed when ops prepares it.
- P2-2: Q14 is answered together with a dated rotation step B6a, and the readback prints not_after in UTC with the days left. CLOSED in the plan.

## New

- N1 (P2), B8.1 is too narrow: it dedicates only "the process that holds Messenger's check credential".
  - Messenger is also the RELYING PARTY. After a valid check, zmsgd itself carries out conversation.write and attention.write as the person, and it owns that data.
  - If zmsgd and its store stay under rodbot, any seat can act on Messenger's data directly and bypass the check. The delegation would then protect nothing on the Messenger side.
  - B8.1 must read: "the Messenger service that verifies delegations and carries out delegated actions, its check credential and its data store run as a dedicated non-login account." The same applies to B8.2 for the App backend process, not only its refresh store.
  - This is the council's C-2 made precise. It is not a new requirement.
- Council answers to the ASKs addressed to it:
  - B8a, the account form:
    - on macOS, a hidden service account (IsHidden 1, UserShell /usr/bin/false, no password, no admin group, no sudoers entry), created by the operator through a prepared and council-reviewed line;
    - on ENG-UK, the same form.
    - The exact dscl or sysadminctl form is the line author's, reviewed before paste.
  - B8d/B8e, the exclusion test, recorded as a readback:
    - as rodbot AND as each other seat user on that host (for example zeobuild on ENG-UK): reading the store fails with EACCES; listing its 0700 directory fails; `sudo -n -u <account> true` fails;
    - `ps -o user` shows the service as the account;
    - `id <account>` shows no admin or staff-write group beyond the defaults;
    - the account has no login shell.
  - B8f: the Architect records "B8 holds" in the org tree after the council has read B8.1-B8.4 back. The council's readback is a record item.
- N2 (INFO): the Architect's 21:11Z ruling (msg-architect-20261026T211109Z-adc987) supersedes section 2 for 27 Oct.
  - The page shows REAL organisational data, read-only, on the tailnet staging origin, with a fixture sign-in and no delegation.
  - The identity-only revision comes after the C-5/C-6 hardening PR and before PR 1.
  - Council conditions T-1 to T-3 (record 378b) bind that page.

DISPOSITION: ADEQUATE as the plan for the later live sitting, with N1 adopted.
- Not paged until all of these hold: PR 1 and PR 2 reviewed and merged (plus the identity-only revision); R2 and R3; the ops line reviewed; B8.1-B8.5 hold as widened by N1.
