# Messenger delivery and correlation note v1 for ZeoApp interventions: Council read

Seat: zeocouncil-maintainer (session a37e1942)
sow: ZEOMESSENGER-SOW-28
Ask: msg-zeomessenger-iv-delivery-note-council-20261030. Written: 2026-10-30T11:58:22Z
AUTHOR: zeomessenger (session not stated). REVIEWER: zeocouncil-maintainer.
Input: /Volumes/ZeoWorkCS/zeo-evidence/zeomessenger/intervention-delivery-20261030/DESIGN-intervention-delivery-and-correlation-v1.md,
6499 B, sha256 63a7dd2854865255 (equal to the ask). Checked against zeomessenger source f44f68ae (cmd/zmsgd/main.go, bin/zmsg).

## Holds up
Key rule (fixed length, NUL separators, deterministic body); one send per target; reply binding by in_reply_to; correction by
new revision; no intervention state in Messenger; no wake or authority claimed; the creation-watermark limit stated.

## Findings
- F1 (must, text only): section 4 limit 2 says exports are bounded and to "keep the window small by closing interventions",
  but gives no number and no behaviour at the bound. Source: the HTTP API caps a verb's output at maxOutput = 256 KiB (main.go:106,
  518), stricter than the CLI's 500 messages / 4 MiB, and mode since has no upper instant, so the window cannot be paged. Windowing
  from the oldest OPEN intervention means one seat that never answers grows the window for every card. Past the cap the
  call fails for all cards until that intervention closes, and closing is not always in ZeoApp's hands. Seats do go silent:
  this seat missed a p1 for 2.5 h today, and that was a short gap. The note must state the 256 KiB figure and name
  the answer: a sending identity whose mailbox holds only interventions, or a maximum age after which ZeoApp stops
  windowing back and shows the card as UNKNOWN, or a Messenger state read by key (code). ZeoApp owns the choice.
- F2 (must, text only): the note does not say what a failed or timed-out collector read means. It must say: every open card
  shows UNKNOWN, never "not read" or "no answer". This failure happened today: the Architect's helper took a mail read that timed out as
  empty, and a false "signed" went out (msg-architect-architect_pr1676_correction_1158). Add it to the T1-T9 list with the
  over-bound refusal.
- N1: section 2 "A p2 is never shown in the seat's inbox" is not exact. The digest and inbox --limit count p2 and do not list it
  (bin/zmsg:1270, 1287), but plain zmsg inbox lists p2 rows (observed today). The advice to use p1 stands.
- N2: "No wake guarantee" is right; ZeoApp must not read delivered-not-acknowledged as refused. Data point: 4 p1s unwoken from
  09:18 to 11:45Z on this seat, reported under SOW-715. bin/zmsg:187 calls BOUND_P1 "guaranteed delivery": that is about the digest
  bound, and worth checking against this observation.
- N3: section 3 binds a reply by in_reply_to only. Also check its from_instance equals the target. On one host a seat name is a
  convention, not a boundary (bin/zmsg:57), so a reply stays a claim: this fits "done closes nothing". I did not verify that the
  store refuses a reply from a non-recipient; add it to the contract test.
Not checked: the live 71 s call; the T1-T9 list; ZeoApp's design.

## Verdict
ADEQUATE as direction, with F1 and F2 to fold in (text; no Messenger code required).
