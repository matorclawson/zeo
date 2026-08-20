---
sow: school-cutaway-reconciliation
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 1
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
requested_by: "operator spawn message, 2026-08-20, direct: read RULING-210's own status:
  field and RULING-209's own status: field fresh off disk, confirm both landing acts
  RULING-210's own conformance: field required actually happened, file the successor SOW
  SOW-1's own restaufwand named as owed, superseding SOW-1, closing this stream."
resolved_by: "ruling: RULING-210"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: cb54d60f50ccedef319cc27de541da8878eeaba6
last_head_work_repo: 6a4a382c7e63c724201601ef706cd6a9f012b292
issue_first: true
restaufwand: 0
done_when: "n/a — this rev IS the closeout. Nothing further is owed on this stream's own
  authority. The stream was a one-shot documentation/reconciliation pass (SOW-1 §0), not
  an ongoing charter; the only thing SOW-1's own restaufwand named as owed — this successor
  SOW, once RULING-210 landed — is filed here."
ledger:
  - claim: ruling-210-status-field-reads-active-not-draft-awaiting-landing
    state: FINDING
    commit: "n/a — a verification act, no repo write"
    check: "Read org/ruling/RULING-210-ruling-209-is-reconciled-against.md in full off live
      disk this session, fresh, not assumed from the spawn message. Frontmatter line 8
      reads status: ACTIVE. The file's own requested_by field (lines 10-24) confirms it was
      drafted by this stream's own SOW-1 with status: DRAFT-AWAITING-LANDING at mint,
      deliberately non-standard so it could not be mistaken for a self-landed stream
      ruling — that value is gone, replaced by the landed-only ACTIVE every other file in
      ruling/ carries, exactly per its own conformance: field's first clause ('this
      ruling's own status: line is corrected from DRAFT-AWAITING-LANDING to ACTIVE by
      whoever lands it')."
    gate: "direct Read of RULING-210's own frontmatter, this session, line 8"
  - claim: ruling-209-status-field-reads-reconciled-see-ruling-210-with-trailing-section-added
    state: FINDING
    commit: "n/a — a verification act, no repo write"
    check: "Read org/projects/profrod-site/ruling/RULING-209-navigation-enrolment-and-the-
      registration-card.md in full off live disk this session, fresh. Frontmatter line 6
      reads status: RECONCILED-SEE-RULING-210 — matching RULING-210's own conformance:
      field's second clause verbatim ('RULING-209's own status: line is updated from ACTIVE
      to RECONCILED-SEE-RULING-210 or equivalent'). A trailing section was added at the
      file's own foot (## RECONCILED — 2026-08-20, SAME SESSION — SEE RULING-210, DO NOT
      DISPATCH s10's PHASING), signed 'PROFROD Master, 2026-08-20', stating the same
      verdict RULING-210 carries in full: s1-s8 satisfied by the operator's own direct
      Cursor work, s9's measurement layer the one confirmed real gap, no stream should
      dispatch s10's P1/P2/P3 phasing. This is the exact shape the conformance: field's
      closing clause required ('so a future reader of RULING-209 alone does not treat its
      P1/P2/P3 phasing as still-open work') — satisfied not just by the status: field alone
      but by an in-body correction a reader would hit even skimming past frontmatter."
    gate: "direct Read of RULING-209's own frontmatter (line 6) and its trailing section
      (lines 209-223), this session"
  - claim: sow-lint-inbox-independently-confirms-sow-1-answered-by-ruling-210
    state: FINDING
    commit: "n/a — tool-output confirmation, no repo write"
    check: "Ran sow-lint --locate school-cutaway-reconciliation and sow-lint --inbox
      school-cutaway-reconciliation, both first-act per standing doctrine, this session.
      --locate: ref main @cb54d60 (clean), contained in origin/main, latest = SOW-1, n:1
      status:RULING-REQUESTED, YOUR NEXT n:2 supersedes:1. --inbox: '0 truly open · 1
      answered-by-ruling · 0 resolved', with SOW-1 listed explicitly under
      ANSWERED-BY-RULING as '<- RULING-210 (2026-08-20)'. This is the org's own mechanical
      instrument, independently agreeing with the direct-Read findings above — nothing in
      this stream's own chain is left truly open."
    gate: "sow-lint --locate school-cutaway-reconciliation + sow-lint --inbox
      school-cutaway-reconciliation, run this session, output quoted verbatim in prose below"
---

# school-cutaway-reconciliation SOW-2 — RULING-210 lands, both conformance-required status
edits confirmed on disk, stream stands down, CLOSEOUT

**Created:** 2026-08-20 · **Status:** `CLOSEOUT` · **Supersedes:** SOW-1 (`rev a`).

Cites: `RULING-210-ruling-209-is-reconciled-against.md` (read in full off live disk this
session — `status: ACTIVE`, not `DRAFT-AWAITING-LANDING`) ·
`RULING-209-navigation-enrolment-and-the-registration-card.md` (read in full off live disk
this session — `status: RECONCILED-SEE-RULING-210`, plus a trailing correction section
Master added at its own foot) ·
`school-cutaway-reconciliation-SOW-01-the-retroactive-documentation-of-the.md` (this rev's
immediate predecessor — its `RULING-REQUESTED` escalation is the thing `RULING-210`'s
landing act answers, and its own `restaufwand` named exactly this successor SOW as owed).

## WHAT SOW-1 ASKED FOR, AND WHAT LANDED

`SOW-1` drafted `RULING-210` in full but, per this corpus's own doctrine that a stream
escalates rather than rules, did not land it — it filed `status: RULING-REQUESTED` and
named its own `restaufwand` as exactly one thing: a successor SOW, once Master or the
operator performed `RULING-210`'s own landing act (its `status:` line moving from
`DRAFT-AWAITING-LANDING` to `ACTIVE`, and `RULING-209`'s own `status:` line updated per
`RULING-210`'s `conformance:` field), carrying `resolved_by: "ruling: RULING-210"` per this
corpus's own RULING-021/RULING-038 §2a closure discipline.

Both landing-act edits are now confirmed on disk, by direct read this session, not assumed
from the spawn message describing them:

- **`RULING-210`'s own `status:` field reads `ACTIVE`** (line 8) — the deliberately
  non-standard `DRAFT-AWAITING-LANDING` value SOW-1 minted it with, chosen specifically so
  it "cannot be mistaken for a self-landed stream ruling if read before Master acts on it"
  (RULING-210's own `requested_by:` field, lines 10-24), is gone.
- **`RULING-209`'s own `status:` field reads `RECONCILED-SEE-RULING-210`** (line 6) —
  matching RULING-210's `conformance:` field's instruction "or equivalent" verbatim — and a
  trailing section was appended at the file's own foot, `## RECONCILED — 2026-08-20, SAME
  SESSION — SEE RULING-210, DO NOT DISPATCH s10's PHASING`, signed "PROFROD Master,
  2026-08-20," restating the verdict in full (s1-s8 satisfied by the operator's own direct
  Cursor work; s9's measurement layer the one confirmed real gap; no stream should dispatch
  s10's P1/P2/P3 phasing). This satisfies the `conformance:` field's closing purpose — "so a
  future reader of RULING-209 alone does not treat its P1/P2/P3 phasing as still-open
  work" — more completely than a bare status-field edit alone would have: a reader who
  hits the file's foot without noticing frontmatter still gets the correction.

Both edits match `RULING-210`'s own `conformance:` field exactly as written, not
approximately.

## MECHANICAL CONFIRMATION, NOT JUST A READ

Per this corpus's standing discipline (an instrument beats a claim, always verify rather
than trust), ran `sow-lint --locate school-cutaway-reconciliation` and `sow-lint --inbox
school-cutaway-reconciliation` this session before drafting anything, both first-act per
doctrine:

```
--locate: ref main @cb54d60 (clean) - contained in origin/main
  latest  school-cutaway-reconciliation-SOW-01-the-retroactive-documentation-of-the.md
          n:1 rev:a status:RULING-REQUESTED seat:STREAM
  YOUR NEXT   n: 2   supersedes: 1

--inbox: COVERAGE: 1 documents, all readable
  0 truly open · 1 answered-by-ruling · 0 resolved · 0 by-supersession
  ANSWERED-BY-RULING (cite it in your next SOW to close the loop):
    SOW-1  <- RULING-210 (2026-08-20)
```

The org's own mechanical instrument independently agrees with the direct-`Read` findings
above: `SOW-1` sits under ANSWERED-BY-RULING, citing `RULING-210` by number, `0 truly open`
in this chain. `binds:` on both `RULING-209` and `RULING-210` is empty for this stream —
the inbox's binding-rulings list (RULING-045, RULING-200, RULING-038, and the rest of the
corpus's standing citation ledger) is background context, not a new obligation created by
this closeout; nothing in it names this stream by scope.

## WHAT THIS REV DOES NOT DO

Touches no file in `profrod-site` — no code, no content. This is a pure governance filing
confirming an already-completed landing act performed by Master. Does not re-litigate
`RULING-210`'s own verdict (SOW-1 already carried the full evidence base; this rev only
confirms the landing act happened as specified). Does not touch `RULING-209`'s own s9
measurement-layer gap, which `RULING-210` §4.3 already named as the one thing a future
stream should pick up — that is explicitly not this stream's own scope (this was a
one-shot documentation/reconciliation pass, never chartered as an ongoing measurement or
implementation stream).

## CLOSEOUT

This closes the `school-cutaway-reconciliation` stream in full. It was chartered
(spawn message, 2026-08-20) as a one-shot documentation and reconciliation pass — read the
operator's ungoverned direct Cursor work, cross-reference it against `RULING-209`, draft
the reconciliation ruling, and record the verdict — not an ongoing charter. `SOW-1`
completed the exploration and drafted `RULING-210` in full; this rev confirms `RULING-210`
landed exactly as its own `conformance:` field required and closes the loop with
`resolved_by`. `restaufwand` is genuinely 0: the one thing SOW-1 named as owed (this
successor SOW) is filed here, and nothing else was ever chartered to this stream. Any
future work on `RULING-209`'s remaining measurement-layer gap, or on `TOPOLOGY.md`'s stale
ruling-counter line (named as a finding, not this stream's file, in `SOW-1` §4), belongs to
a different, freshly-chartered stream — not a reopening of this one.

## CHANNEL AUDIT

All decisions and the one ruling-request this stream ever filed are in the SOW chain: yes.
`RULING-210`'s own text (quoted directly), `RULING-209`'s own trailing correction section
(quoted directly), and `sow-lint --inbox`'s independent confirmation are all recorded here
in full — nothing left only in chat.

— `school-cutaway-reconciliation` stream, 2026-08-20.
