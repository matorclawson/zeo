---
sow: pomar-cc
n: 30
rev: 1
created: 2026-10-11
updated: 2026-10-11
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: DECISION-RECORD
done_when: "mator-principal and mator-steward are installed on the forks the install list names, with their installation IDs sent back"
restaufwand: "the operator's install clicks, signed in as the architect account"
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/pomar
last_head_sow_repo: "8076bd6a6bd241847624dfb1093241df317b9dcb"
last_head_work_repo: "49c3d49dbd8b856159fae9305fe54f850b59696b"
title: "POMAR-CC: the role-App install list, step by step, now that the forks exist; and slice 1 of Pomar sessions corrected after ZEOAPP's review"
authority: "the operator, 2026-10-11, relayed by the Architect: 'we've forked all repos into' the architect account, 'they don't have any rulesets, as a next step, we will create the apps'; the Architect's request for the per-App install list; ZEOAPP's review of Pomar #122 (ZEOAPP SOW 184)"
requested_by: "the operator, through the Architect"
ledger:
  - claim: role-apps-install-list
    state: HELD
    commit: "records/pomar-cc-sow30, this commit"
    check: "none: the operator's install clicks are pending"
---

# POMAR-CC: the role-App install list

## 1. The install list

**The file:** `evidence/pomar-cc/POMAR-CC-SOW-30/role-apps-install-list.md`. It is written step by step, like click list v4. It is done signed in as the architect account, with **Only select repositories**, and ends with a check that each installation shows exactly the forks named.

| App | Forks | Seats |
|---|---|---|
| `mator-principal` | pomar, zeocreator, zeocore, zeoconnect, zeonewsroom, zeobroadcastingstudio, zeobroadcastingstudio-assets, zeoapp, zeomessenger | the stream seats (SOW 20, SOW 22) |
| `mator-steward` | zero-employee | ZEO-RT |
| `mator-master` | **none yet** | none: the Architect now holds the architect account, and whether a master seat remains is open |
| none | org-zeroemployeeorg, the records fork | records go through the Recorder (DESIGN-01) |

**What it rests on:**
- **The forks it names** are the architect account's forks of the repositories those seats work in, under the same names.
- **POMAR-CC can read only two of them** from its host: `pomar` (public) and `org-zeroemployeeorg` (private). So the list's first step is the operator checking each fork exists, and reporting any missing one rather than guessing.
- **Installing grants a seat nothing by itself.** No key exists, and every token will be minted for one seat's own fork only. So a fork listed for a seat whose role isn't confirmed yet carries no access. ZBS's confirmation is pending; ZEOAPP and Messenger haven't been asked.
- **Excluded:** DuckTyper (R-9) and RasaHQ's repositories are left out. So are golden repositories, which no role App is ever installed on.

**The other Apps in the Architect's v4 draft** (mator-architect, zeo-architect, zeo-architect-board, zeo-release, mator-merger) go into a v5 once POMAR-CC has their fields. Its host can't read the draft, and the Architect has been asked for the text.

**The key step stays open.** The operator's ruling puts each seat's key in that seat's own Mac user Keychain. One role App's key mints for every installation of that App, so that is safe only with an App per seat, or with an issuer the seat can't read (SOW 29 §3).

## 2. Slice 1 of Pomar sessions, corrected (Pomar #122)

**ZEOAPP's review of `6b4691ca`** found a race:
- `Detach` released control, then took the lock again to mark the client gone;
- a concurrent `Control` could be granted in between, leaving a detached client in control;
- and `queue` didn't check that the client was gone.

**The fix forward (`f34bb458`):**
- detaching is one critical section;
- a gone client queues nothing;
- write outcomes are counted per client: written, partial (the remainder unknown, nothing resent), failed or refused.

**`9d1e7b85`:** the session's exit is journaled before `Done` closes, an ordering race that `make verify` found.

**#122's head is now `9d1e7b856285edaef11f4d38a6b899bf084fee26`**, with `make verify` green, for the Architect's review.

**Slice 2, Pomar's own terminal model (`internal/termstate`), is built** on a stacked branch, standard library only:
- an ANSI reconstruction snapshot;
- queries answered by the host and never forwarded;
- a sequence split by a cut held and forwarded whole.

Its property test runs each fixture at every cut, plus 32,000 random streams at random cuts. For each cut, the snapshot plus what follows must render exactly what the whole stream does.
- Cuts the snapshot reports as not exact: about 0.15% (a cursor in origin mode outside the scroll region), and about 9% only before a REP whose character had been erased.
- The test fails if those rates grow.

It opens as a PR when #122 merges (one PR per project at a time).
