---
sow: doctrine-recon
project: ducktyper
rev: h
n: 9
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 8
status: CLOSEOUT
lifecycle: SELF-CORRECTION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 71ba6863eca3d516a82a6189e8516d8b9a4290f3
last_head_work_repo: 71ba6863eca3d516a82a6189e8516d8b9a4290f3
issue_first: true
requested_by: "RULING-319 (the-tool-was-never-broken-the-binary-was-a-ghost) and
  zeo-release-SOW-6 (ZEO-RELEASE-SOW-6-sow-lint-orphan-disposition.md, ledger claim
  corpus-swept-for-live-forward-looking-references-to-the-dead-path, SS D item 4):
  that stream swept the corpus for forward-looking references to the dead
  zeroemployeeorg/sow-lint checkout, found DOCTRINE-RECON-SOW-02's RESUME POINTER
  naming a dead sow-lint path, correctly declined to edit it under circle-of-control
  (CLAUDE.md S7 / RULING-004 S5 - it is not that stream's chain), and routed it to
  Master, who routed it here."
done_when: "n/a - this filing IS the discharge; no further act owed (see disposition below)"
restaufwand: 0
ledger:
  - claim: "sow-02-dead-path-pointer-corrected-for-future-readers — SOW-02's RESUME
      POINTER named a since-abandoned checkout (/Users/riverar/repos/profrodai/sovereignagents/sow-lint,
      invoked as 'uv run sow-lint <dir>'); the modern, correct, path-independent
      invocation is verified and recorded here so a future reader who lands on
      SOW-02 (append-don't-revert means its own text is never edited in place) finds
      the correction in the chain rather than following a dead pointer"
    state: CLOSEOUT
    commit: self
    check: "which sow-lint -> /Users/rodbot/.local/bin/sow-lint (global uv tool,
      PATH-resolved, no local checkout); which zeo -> /Users/rodbot/.local/bin/zeo;
      sow-lint --version -> 0.4.1; run from /tmp (deliberately NOT this repo, to
      prove path-independence) against this stream's own tail file:
      cd /tmp && sow-lint /Users/rodbot/code/zeroemployeeorg/org/projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-08-no-build-disposition.md
      -> '1 passed · 0 failed · 0 cannot-grade', exit clean — confirms no cd, no
      local checkout, and no uv run prefix are needed"
    gate: "none — pointer-correction recon, no code touched"
  - claim: "chain-was-already-resolved-and-remains-CLOSEOUT — SOW-02's own HELD
      trigger (Directive 2/2a landing as bytes) was cured by SOW-03 the same day
      (2026-07-14); the chain closed at SOW-04, refreshed at SOW-05, and independently
      reconfirmed CLOSEOUT at SOW-08 (2026-08-17, this dispatch's predecessor
      session) with 'None owed by this stream' as its resume pointer. This filing
      does not reopen or resume anything — the dead-path pointer fix does not unblock
      new work because the thing it was a pointer FOR was already done via a
      different, since-superseded path years of chain-time ago"
    state: FINDING
    commit: self
    check: "grep -n 'status: FINDING' projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-03-adjudication-recorded.md
      -> hit (SOW-03 supersedes SOW-02, dated same day, records 'finding 0 CURED');
      grep -n 'Terminal state: CLOSED' projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-08-no-build-disposition.md
      -> hit at line 114; grep -n 'None owed by this stream' projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-08-no-build-disposition.md
      -> hit at line 122"
    gate: "none — chain-state recon, no code touched"
---

# DOCTRINE-RECON SOW-09 — the dead sow-lint pointer in SOW-02 is corrected for the record; chain stays CLOSEOUT

**Created:** 2026-08-20 · **Last-updated:** 2026-08-20 · **Status:** CLOSEOUT (a small correcting rev on an already-closed chain — see disposition)

## Why this rev exists

`zeo-release-SOW-6` swept the corpus tonight for forward-looking references to a dead,
now-deleted local checkout (`zeroemployeeorg/sow-lint`, orphaned per `RULING-319`, whose
remote `sovereignagents/sow-lint` is now archived on GitHub). It found one inside this
chain — `DOCTRINE-RECON-SOW-02-disposition-held.md`'s RESUME POINTER, which named
`/Users/riverar/repos/profrodai/sovereignagents/sow-lint` and the invocation
`uv run sow-lint <dir>` as the ritual a resuming Claude should run before filing.
That stream correctly declined to touch SOW-02 itself — it is not `zeo-release`'s
chain to edit (circle-of-control, CLAUDE.md §7; RULING-004 §5 append-don't-revert
also forbids editing a filed SOW in place regardless of chain ownership) — and routed
the finding to Master, who routed it here.

## What I verified before correcting anything

Per this charter, I did not simply restate the fix from memory of how `zeo`/`sow-lint`
used to work. I ran it:

```
which sow-lint   -> /Users/rodbot/.local/bin/sow-lint
which zeo        -> /Users/rodbot/.local/bin/zeo
sow-lint --version -> 0.4.1
cd /tmp && sow-lint /Users/rodbot/code/zeroemployeeorg/org/projects/ducktyper/sow/doctrine-recon/DOCTRINE-RECON-SOW-08-no-build-disposition.md
  -> 1 passed · 0 failed · 0 cannot-grade
```

Run from `/tmp` deliberately — not this repo, not any checkout — to prove the tool is
genuinely path-independent: no `cd` into a repo, no local checkout, no `uv run` prefix.
`zero-employee` is now installed globally from PyPI (`0.4.1`, per `RULING-319` §3/§A2)
with both `zeo` and `sow-lint` console-script entry points resolving from `PATH`
anywhere on this host.

**The corrected instruction, replacing SOW-02's dead pointer, for any future reader:**
run `sow-lint <path-to-your-sow>` from anywhere — no repo, no `cd`, no `uv run`, no
directory argument. That is the whole ritual now.

## Why SOW-02 itself is not edited

§5 (UNIQUE, INCREMENTAL NAMING) is explicit: a filed SOW is never rewritten in place.
SOW-02's text — dead path included — stays exactly as filed; it is the historical
record of what the tool's location was believed to be on 2026-07-14, on a different
machine (`riverar`), under a different install shape that predates the PyPI release
entirely. This rev is the append that carries the correction forward, per
append-don't-revert (§5 corollary): SOW-02 is not deleted or silently fixed, it is
superseded-in-substance by this pointer's correction while remaining on the chain
for anyone who needs to see what was believed at the time.

## Why this does NOT reopen or resume the chain

The charter for this pointer-fix explicitly allows for the possibility that fixing it
reveals the chain is now unblocked. I checked, and that is not the case here — for a
reason independent of the dead path: **SOW-02's actual HELD trigger was never "run
sow-lint" — that was a filing-discipline instruction (self-lint before filing the next
rev), not the substantive blocker.** The substantive blocker named in SOW-02's
disposition was "Directive 2/2a landing as bytes in the corpus." That trigger fired
and was cured the same day: `DOCTRINE-RECON-SOW-03-adjudication-recorded.md` (rev b,
also 2026-07-14) records "Directives 2/2a are LANDED and VERIFIED... Finding 0 is
CURED" and rules every X-row SOW-02 held open. The chain then closed formally at
SOW-04 (2026-07-15, `status: CLOSEOUT`, "No open triggers"), was refreshed still-closed
at SOW-05 (2026-07-23), and was independently re-derived as CLOSEOUT again at SOW-08
(2026-08-17, this dispatch's immediate predecessor session, which read the full chain
n:1 through n:7 and found "None owed by this stream").

So: the dead-path pointer was a stale filing-ritual instruction sitting in a SOW whose
substantive content was superseded within hours of being written, sitting in a chain
that has been resting at CLOSEOUT for over a month. Fixing the pointer does not unblock
new work because there was no live work behind it to unblock — SOW-02's HELD state
itself is a fossil, correctly never revisited because SOW-03 through SOW-08 already
walked past it. I am not executing SOW-07's two still-open threads (D-1: Louie's
chat-only design residue with no SOW home; D-4: RULING-002's unreflected 2026-07-15
amendments) here — those are unrelated to the pointer fix, were explicitly named by
SOW-08 as "not mine to resolve, not mine to build from, carried forward unchanged,"
and picking them up now would be exactly the invented scope this charter told me to
avoid.

## Disposition

**CLOSEOUT, unchanged from SOW-08.** The dead-path reference `zeo-release-SOW-6` found
is corrected for the record (above); the chain's resting state does not move. Any
future Louie/Narration Engine/staging-manifest charter still starts from `RULING-002`
+ this chain (per SOW-04) and from SOW-07's D-1/D-4 threads — unaffected by this rev.

## Resume pointer

None owed by this stream, same grounds as SOW-04/SOW-05/SOW-08. If a resuming Claude
ever needs to self-lint a filing in this chain, the ritual is: `sow-lint <path>` —
global PATH tool, no repo, no cd, no `uv run`. That single line replaces everything
SOW-02's RESUME POINTER said about locating the tool.

## Channel audit

All decisions and findings this session are filed in this SOW; no chat-only decision.
No new ruling-request opened — this is a correcting CLOSEOUT rev, not an escalation.
