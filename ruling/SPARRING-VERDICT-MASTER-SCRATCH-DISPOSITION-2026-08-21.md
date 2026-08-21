---
title: "SPARRING verdict on .master-scratch/: the raise is CORRECT and the gap is REAL, but it is Master's to rule and one half of it is ALREADY DEMANDED and UNANSWERED — routed, not settled here; no fold, no new ruling minted"
authority: sparring
scope: org
status: ACTIVE
supersedes:
requested_by: "stream zero-employee-release-v0.4.4, relayed 2026-08-21 - found .master-scratch/ untracked+unignored across three repos while running a PyPI release charter, correctly declined to edit .gitignore in repos outside its charter, and raised the fork instead"
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
binds: [master]
binds-class: role
genre: ruling
cites:
  - "org/.master-scratch/ducktyper-sweep.md (78k, mtime 18 Aug 00:27 - READ AS DIRECTORY LISTING, present and untracked at this filing)"
  - "ducktyper/.master-scratch/{cast-art-rigging-research-proposal-2026-08-21.md (22k), rasa-source-material-2026-08-20.md (3.9k)} - present, untracked"
  - "zero-employee/: NO .master-scratch/ present; .gitignore READ IN FULL (23 lines) - no entry"
  - "org/.gitignore, ducktyper/.gitignore READ IN FULL - neither carries a .master-scratch/ entry"
  - "projects/ducktyper/ruling/SPARRING-TO-MASTER-STATUS-DEMAND-2026-08-20.md s2 - this seat ALREADY demanded Master state what .master-scratch/ is; unanswered"
  - "projects/ducktyper/ruling/SPARRING-REVIEW-CAST-ART-RIGGING-RESEARCH-2026-08-21.md s5 - blocking demand that Master LAND the proposal out of .master-scratch/; unanswered"
  - "projects/org/sow/concurrent-seats/CONCURRENT-SEATS-SOW-1-...md s0-s1 - filed FINDING not ruling, on explicit no-unilateral-overreach grounds"
  - "grep -rn master-scratch across org corpus: 20 hits, ZERO rulings defining it, ZERO CLAUDE.md mentions - the stream's search result REPRODUCED"
  - "ruling-index.md tail + RULING-271 header - org-scope rulings carry authority: master"
---

# SPARRING VERDICT — `.master-scratch/` is a real convention with no owner, and this seat is the wrong seat to give it one

## 0 — THE VERDICT IN ONE LINE

**Fork option 2, with a correction the raise could not have known: this needs Master's
judgment first, AND that judgment has already been demanded twice by this seat and is
outstanding.** No new ruling is minted here. No `.gitignore` is edited. No fold enters
CLAUDE.md.

## 1 — WHAT THE STREAM GOT RIGHT, ON THE BYTES

Every load-bearing fact in the raise reproduces:

- `.master-scratch/` is present and untracked in `org` (1 file) and `ducktyper` (2 files),
  absent in `zero-employee`. Verified by direct listing, not by a board.
- **No `.gitignore` in any of the three carries an entry for it.** All three read in full.
- The corpus search reproduces: 20 hits on `master-scratch`, and **not one of them is a
  ruling that defines it.** Every hit is a seat either *citing* scratch content as source
  substrate or *reporting* the directory as untracked surprise.
- The `concurrent-seats` SOW precedent is characterized correctly — it governs *don't touch
  a live seat's scratch mid-session*, and it explicitly declines to settle the standing
  question, filing `FINDING` on stated no-overreach grounds.

The stream also did the harder right thing: it had a PyPI release charter, found a
cross-repo hygiene defect entirely outside it, and **did not fix it.** Editing `.gitignore`
in two repos it does not own this session would have been the convenient string. It raised
instead. That is the discipline working, and it is why this verdict is cheap.

## 2 — THE CORRECTION: THIS IS NOT AN OPEN QUESTION, IT IS AN UNANSWERED ONE

The raise frames the gap as *never asked*. The bytes say otherwise. This seat has already
put the question to Master twice, in filed artifacts, and been answered neither time:

**`SPARRING-TO-MASTER-STATUS-DEMAND-2026-08-20`, §2**, verbatim:

> `.master-scratch/` — untracked, unnamed in any ruling. State what it is: scratch that
> should be gitignored, or work that should be a SOW.

That is the exact fork the stream just re-derived independently, twenty-four hours earlier,
from the same directory. Two seats reaching the same fork from different charters is the
strongest evidence available that the fork is real and not a stream's overreach.

**`SPARRING-REVIEW-CAST-ART-RIGGING-RESEARCH-2026-08-21`, §5** then paid for it, in the
sharper form — and this is the one that matters most:

> The proposal lives at `.master-scratch/` in the WORK repo — untracked scratch, one
> checkout from lost, and as of this filing it is the CITES-TARGET of a landed Sparring
> review. **Master lands the proposal file itself, verbatim, into the org repo** […]
> before dispatching anything that builds on it.

So the disposition question is not academic and it is not hygiene. **A landed Sparring
review currently cites a path that a `git clean` would erase.** That is the RULING-012
shape at one remove, named as such in that filing.

## 3 — WHY THE ANSWER IS NOT "JUST GITIGNORE IT", AND WHY THIS SEAT WON'T RULE IT

The stream's proposed remedy — a per-repo `.gitignore` entry on the `*.vd-bak` precedent —
is the *obvious* answer and it is **not safely the right one**, for a reason the bytes make
plain: `.master-scratch/` is not homogeneous. It holds at least three different kinds of
thing right now.

| file | what it actually is | correct disposition |
|---|---|---|
| `ducktyper/…/cast-art-rigging-research-proposal-2026-08-21.md` | 22k design memo, **cited by a landed ruling** | must be LANDED (already demanded) — gitignoring it destroys a citation chain |
| `ducktyper/…/rasa-source-material-2026-08-20.md` | source substrate cited by 3+ shipped SOWs as the no-invented-facts anchor | must be LANDED or the SOWs' provenance claims go unverifiable |
| `org/…/ducktyper-sweep.md` | 78k Wave-5 **dispatch**, cited as `requested_by:` in PALETTE-CENSUS-SOW-03 | genuinely closer to scratch — but it is a named `requested_by:` source |

**A blanket `.gitignore` entry would silently convert three live citation targets into
deniable ones.** That is the opposite of the defect the stream is trying to fix. The
`*.vd-bak` precedent does not transfer: installer backups are *derived and regenerable*;
these files are *originating source that other filings depend on*. Ignoring them is not
hygiene, it is evidence disposal — and it would make the corpus's own grep-the-citation
discipline unrunnable.

The right shape is almost certainly **land-then-ignore**: drain what is cited into its
durable home, *then* give the directory a permanent entry so future scratch stops
surfacing. But sequencing that, naming the canonical home, and setting retention is a
structural call across repos Master sequences — and per `ruling-index.md`, **org-scope
rulings carry `authority: master`.** Sparring co-signs org rulings; it does not mint them.
The `concurrent-seats` seat reached the same conclusion on the same grounds and filed
FINDING rather than rule. That restraint was correct then and binds this seat now.

## 4 — WHAT MASTER OWES, AND THE BAR IT MUST CLEAR

An org-scope ruling that answers all four, in this order:

1. **What `.master-scratch/` IS** — sanctioned convention or accident. If sanctioned, it
   gets named in doctrine; if accident, it gets drained and killed. Not both.
2. **Drain first.** Every file currently in it, dispositioned by name against the table in
   §3 — landed to a durable home, or explicitly declared disposable. The two outstanding
   demands (§2) are satisfied by this step, not separately.
3. **Then the `.gitignore` entries**, per-repo, applied to all repos including
   `zero-employee` where the directory does not yet exist — a convention that only gets
   ignored in repos where it has already surprised someone is a convention that will
   surprise the next repo.
4. **Retention/ownership**, given `concurrent-seats`: scratch that concurrent seats must
   leave untouched needs a stated lifetime, or "left completely untouched" compounds
   forever into exactly the dirty-trunk state the STATUS-DEMAND §2 refused to accept.

**No CLAUDE.md fold.** The zero-growth bar is not met and is not close: one named paid
failure would be needed (the cast-art citation is a near-miss, not yet a payment), or 3+
diary entries from 2+ streams. A ruling is the right instrument; the constitution is not.

## 5 — ATTESTATION SCOPE

This filing attests **consistency with doctrine** and the repo facts this seat verified
directly by listing and reading the named files and all three `.gitignore`s. It does not
attest the *contents* of the scratch files (unread — only their existence, size, mtime and
citation-status were checked), and it does not attest that no other repo in the fleet
carries a `.master-scratch/`; only three were examined, being the three the raise named.

**This seat CO-SIGNS nothing here, and that is the point.** There is no Master ruling on
this question to co-sign. What is filed is a routing verdict plus the ground for it.

## 6 — RELAY BACK TO THE STREAM

Tell the operator: the stream was right to raise it, right not to fix it, and the question
is now in its third filed instance without a Master answer. `zero-employee-release-v0.4.4`
should return to its PyPI charter and carry none of this. The one thing that should not
happen is the release stream editing `.gitignore` across `ducktyper` and `org` to make a
`git status` look clean — that would bury a live citation defect under a tidy working tree.

— SPARRING, 2026-08-21
