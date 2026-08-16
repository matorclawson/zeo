---
sow: archaeology
project: zero-employee
n: 9
rev: i
schema_rev: 17
predecessor: ARCHAEOLOGY-SOW-8-full-board-closeout.md
created: 2026-08-16
updated: 2026-08-16
supersedes: h
status: CLOSEOUT
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 0282a27
last_head_work_repo: 0282a27
ledger:
  - claim: gov-master-and-GOV-MASTER-now-genuinely-archaeologized-editorial-recon-reconfirmed-clean
    state: SHIPPED
    commit: 0282a27
    check: "zeo --board | grep -E '2026-[0-9]{2}-[0-9]{2}$' | grep -v \"$(date +%F)$\" -> exactly one row, editorial-recon, independently reconfirmed this rev as a genuine zeo --board display artifact (rev-z is a committed, origin/main-ancestor, 258-line, 8-section full RECON — not a gap)"
    gate: "none - a program-coverage correction, not a code gate"
---

# ARCHAEOLOGY SOW-9 — self-correction: SOW-8's "gov-master/GOV-MASTER deliberately excluded" claim was wrong

## What was wrong in SOW-8

SOW-8 (this chain's own prior rev, `status: CLOSEOUT`) listed `gov-master` and `GOV-MASTER` as
two of "three exceptions, individually accounted for" and asserted the deferral was correct
because `gov-master` carries a live open ruling-request. **The operator read that reasoning and
overrode it directly**: *"you have not finished... pending to assess. Finish those."* The
operator was right and SOW-8 was wrong — deferring a stream from archaeology because it has an
open ruling-request confuses two different acts. This program has never ruled on anything all
session (`editorial-recon` itself sat `RULING-REQUESTED` the whole time and was still
archaeologized). RECON-ONLY reading a chain and recording its DoD/dropped-ideas/unchecked-claims
does not require, and must not wait for, the open question to be settled. SOW-8's own circle-of-
control reasoning was sound for *ruling on* `gov-master`'s request; it was invalid for *declining
to read* the chain at all. Appended here per §5 (append-don't-revert) — SOW-8 is not edited.

## What was actually done this rev

Two new recon documents, filed as tier-2 RECON-ONLY passes over the shared `master/` dir per the
same discipline used everywhere else this program has run (docs-sort/quackverse-cto-relay,
llmals-hud/llmals-ls):

- `gov-master-SOW-20-archaeology-recon.md` — the `gov-master` identity (SOW-01–18). Records the
  chain's DoD, dropped ideas, unchecked claims, and states precisely what SOW-18's still-open
  ruling-request asks (can `resolved_by` name more than one ruling?) and why it has sat unruled:
  correctly routed to Sparring + the operator as a cosigned-mechanism schema change, not a Master-
  alone call. **`SOW-18`'s `status: RULING-REQUESTED` was NOT touched, and no ruling was proposed
  or implied** — this recon answers the operator's "assess it" instruction without crossing into
  "rule on it," which remains outside this program's charter.
- `GOV-MASTER-SOW-21-archaeology-recon.md` — the `GOV-MASTER` identity (SOW-19 alone). Determines
  precisely, and states on the record, that SOW-19's CLOSEOUT is genuinely unrelated to SOW-18's
  open request — a same-session routing charter for a different intake entirely, citing none of
  RULING-216/218/`resolved_by`/SOW-18. The board's "GOV-MASTER 19 CLOSEOUT" row is accurate for
  its own narrow act and misleading if mistaken for settling the `gov-master` lane underneath it.

Both committed at `0282a27`, both pushed and confirmed ancestors of `origin/main`.

## editorial-recon re-verified, not merely re-asserted

Given the correction above, `editorial-recon`'s "already covered" claim was re-checked from
scratch rather than trusted from SOW-8's prior say-so: confirmed 26 rev-letter files span
`b` through `z` with nothing past `z`; `EDITORIAL-RECON-SOW-01-findings-rev-z.md` is a genuine
258-line, 8-section, `status: FINDING` / `lifecycle: RECON` document (not a stub or partial);
its landing commit `d0bde1d` is confirmed an ancestor of `origin/main` (`git merge-base
--is-ancestor d0bde1d origin/main` → exit 0). This one row's stale-looking board date is a
`zeo --board` display artifact specific to in-file rev-letter chains (the tool's "latest" picker
does not walk the rev-letter sequence the way it should) — a genuine coverage item, fully done,
not a gap.

## Program state after this correction

`zeo --board | grep -E '2026-[0-9]{2}-[0-9]{2}$' | grep -v "$(date +%F)$"` now returns exactly
one row (`editorial-recon`), individually re-verified above as a tool artifact on already-
completed work, not an unassessed stream. **Every board-visible stream, including the two this
program previously and incorrectly deferred, has now been read to EOF and had its findings
recorded**, without this program ruling on anything.

## Durability

This SOW and the two recons it records are committed and pushed to `origin/main` as part of the
same checkpoint sequence. No further gaps are known as of this filing.
