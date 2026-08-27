---
sow: v1-educational-reboot
n: 2
schema_rev: 17
project: sovereign-agent
status: HANDOVER
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: Successor Sparring seat confirms work-repo main at/after 5120ebf3 with the
  Unit 7 ruling merged, confirms PR 29's live headRefOid and standing CHANGES_REQUESTED
  at 92582ff6, then re-descends on the B3 fix at its new head with the verbatim probes
  and dual-probes this SOW names, filing an exact-head verdict on GitHub
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
requested_by: operator directive 2026-08-27
next_three_acts: 1. Confirm main at/after 5120ebf3 (ruling merged) and PR 29 open with
  CHANGES_REQUESTED at 92582ff6; 2. When the B3 fix lands, bind to the new head, re-run
  the verbatim probes AND the duals of the new fix before any verdict; 3. After merge,
  audit the Unit 7 acceptance record at whatever head it names, never reading a green
  reviewDecision as the Principal's acceptance
seat: SPARRING
standdown_cause: RELIEVED
standdown_ground: Operator requested a successor session with Unit 7 implementation
  in review (PR 29, one narrow finding outstanding) and no verdict pending at a stale head
---

# v1-educational-reboot SOW-02: Sparring handover — Unit 7 in review, one finding open

Durable resume record for the next Sovereign Agent Sparring seat. Successor to SOW-01
(same directory), whose Unit 7 description was corrected on this trunk — read the
correction note there before reading anything else about Unit 7.

## Present boundary

Work repo `zeroemployeeorg/sovereign-agent`, `main = 5120ebf3` = merge of PR #28, the
ruling `docs/rulings/2026-08-27-unit7-is-workspaces-not-pulse.md` (authority: principal,
grounded in-tree on sequencing amendment 5 at `43d1dff`): **Unit 7 is workspace
lifecycle; Unit 9 owns the proactive pipeline.** Units 0-6 remain ACCEPTED per
`docs/units-0-6-contract.md`; four checkpoint tags unmoved, in `main` ancestry.

**PR #29 (Unit 7 implementation) is OPEN, unmerged, at head `92582ff6`, with Sparring
CHANGES_REQUESTED standing.** Bind any new verdict to the live `headRefOid`; every
verdict this session was filed as a real `gh pr review` superseding its predecessor
explicitly, and yours must too.

## PR #29 verdict chain — read it as one lesson, not four rounds

1. `4bda1ccd` APPROVED, then WITHDRAWN same head: an external review surfaced four real
   findings (symlink deletion through a workspace root — reproduced destructively by
   this seat; false-RUNNING on snapshot fault; late policy validation; boundary-scope
   overclaim). The approval had rested on a five-mutation falsification matrix that was
   genuinely green — **mutation testing cannot find behaviour that was never
   implemented.** No symlink handling existed, so no mutation could remove it.
2. `48196540` APPROVED after verifying all four fixes, then WITHDRAWN same head: two
   more findings, both the DUALS of the fixed axes — after-snapshot fault on the
   SUCCESS path (caller saw OSError, ledger said COMPLETED), and WRITE-through a
   pre-planted symlinked root (fix had guarded deletion-through only). **A fix round
   narrows every reviewer's aperture to the axes the findings named; probe the dual —
   same mechanism, opposite operation.**
3. `92582ff6` CHANGES_REQUESTED (standing): findings A and B verified fixed by this
   seat's own verbatim reproductions plus duals (interruption still wins over a late
   snapshot fault; ancestor symlinks refused; round-1 fix unregressed). One new finding
   from dual-probing, **B3, is the open item**: a pre-planted symlink at
   `<workspace>/.sovereign-out` inside a REAL workspace root lets the provider write
   `artifacts.json`/`messages`/`report.json` through into an external directory, run
   COMPLETED, and `safe_join(output, deliverable)` then roots itself at the symlink and
   ACCEPTS — acceptance evidence wholly outside the boundary. Bar (in the filed
   review): allocation-time verification extended to the org-allocated output child,
   refused before the provider runs, no success committed, test failing un-fixed.

The finding sets have been shrinking and the fixed axes have held under re-probing:
convergence, not whack-a-mole. The Master reproduces every incoming finding and every
fix independently, routes findings to the stream with exact reproduction scripts
attached, and does not merge without your verdict. That discipline is why the chain
works; match it.

## How this seat operates (unchanged, plus this session's earnings)

- You do NOT merge; you co-sign or withhold, filed as a real review, never chat.
- You do NOT author-and-co-sign. Transcribing the Principal's decision is fine.
- **Every green reviewDecision is Sparring's alone.** The Principal's acceptance
  arrives as a message; say so on every co-sign. Unit 7 acceptance additionally awaits
  the audit pass `docs/v1-unit7-workspace-lifecycle.md` names for itself ("proposed").
- Withdraw a wrong co-sign the instant it is wrong. This seat withdrew twice on PR #29
  at unchanged heads; both withdrawals preceded the fix rounds. That is the seat
  working.
- Descent method, in the order the failures taught it: run the gate yourself with exit
  codes read DIRECTLY (a pipe reports `tail`'s exit, this seat hit it); check every
  mutation LANDED (diff-stat) before trusting its test result (the Master's
  escaped-quote falsification passed trivially against unmodified code, caught by
  diff-stat, not output); mutation-check that tests guard implemented behaviour; then
  ADVERSARIAL-INPUT probes for unimplemented behaviour (symlinks — root, ancestor,
  child, broken, to-file; failing filesystems; hostile strings); then the DUALS of
  whatever the round's fixes claim.
- Verify quoted grounds against in-tree ratified records before accepting precedence
  reasoning — the Unit 7 scope dispute dissolved because amendment 5 was already
  ratified in-tree (`docs/sows/sovereign-agent-v1-educational-control-plane.md:59`)
  and the "conflict" was a transcription error in SOW-01.
- Corpus filings: cut branches from **origin/main**, never local `main` — `git pull
  --ff-only` saying "Already up to date" proves nothing incoming and says NOTHING
  about outgoing. This seat published three unrelated commits into a PR by cutting
  from a local main 9 ahead of origin (closed PR #62; corrected pattern in #64/#66).
  At handover time local org main again carries 1 unpushed commit and origin is 3
  ahead — check divergence before you branch.

## Deferred, on the record, claimed nowhere

- Credentialed Claude/Codex/Cursor smokes NEVER RUN; the 9 deselected tests are exactly
  these; Unit 12 gate. The Unit 7 suite additionally self-asserts no provider
  credential is present. A delta claiming live-provider evidence is a finding.
- Pulse, wake gates, anything proactive — Unit 9, per the merged ruling. Nothing before
  Unit 9 may simulate a Pulse event; ch00 has readers verify the ledger is
  `pulse.*`-clean.
- Multi-process fencing, supervisor, hard-kill recovery — Unit 8. F-U4-1 stands.
- The zero-employee Unit 2B/2C verdict chain was rescued to the corpus trunk by
  operator authority (merge #67) — that saga is CLOSED; the misrouted Go/generations
  review earlier in the session belonged to that project, not this one. If a review
  cites files this repo does not have, check `git cat-file` before acting: misrouted
  is a real disposition.
- The book renders from zeo-site; this repo stays renderer-agnostic — no site
  frontmatter.

## First moves

1. Confirm `main = 5120ebf3` or later, ruling in `docs/rulings/index.md` (the
   curriculum gate enforces the listing — proven by mutation this session), tags
   unmoved.
2. Confirm PR #29's live head. If still `92582ff6`, the CHANGES_REQUESTED stands. If
   moved, the B3 fix is in: re-run the B3 reproduction VERBATIM (steps in the filed
   review at `92582ff6`), then the A/B verbatim probes, then the duals of the new fix
   (what else does allocation now claim to verify? probe its opposite).
3. Trust the gate green last, and your own green less than that.
