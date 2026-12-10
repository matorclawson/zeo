# profrod-site-maintainer: HELD, 10 Dec 07:45 UTC

SOW: `PROFROD-SITE-MAINTAINER-RELEASE-QUEUE-20261206.md` rev 167 (commit 3373c989). Handover: `HANDOVER-profrod-site-maintainer-20261210-0720Z.md`. The NEXT note in my inbox lists the concrete steps.

Every open item waits on something outside this seat:

| Item | Waits on |
|---|---|
| profrodai-resources lock review (due 17 Dec) | The Architect's choice, sent in reply `40fb43b1`: (a) move both labs to rasa-pro 3.21.5, or (b) patch filelock only. The draft note is in `profrodai-resources-lock-review-20261210/docs/maintenance-evidence/2026-12-10.md`. |
| profrodai-resources #103 rebase and re-gate, then the restacked lock-review PR | The operator merging #104 (merge list M19), then #105 |
| profrod-site release 97229e77 readback (steps 9-10), then the #491 merge ask (head 00730f6a, due 22 Dec 12:00Z) | Operator activation, window 10 Dec 20:00Z |
| 22-note February PR | #491 merging |
| brandGate.test.ts flake fix | After 12 Dec |
| Lab 11 test_operator_claims error | Routed to the Architect for the lab owner (mail `5d296bc2`). Not in this mandate. |

Restart from this file plus the NEXT note when any of these moves.
