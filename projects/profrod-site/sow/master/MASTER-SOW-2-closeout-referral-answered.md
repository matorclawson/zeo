---
sow: master
project: profrod-site
rev: b
n: 2
schema_rev: 16
created: 2026-07-29
updated: 2026-07-29
supersedes: a
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 796c358
last_head_work_repo: 796c358
issue_first: true
ledger:
  - claim: ruling-091-landed-upstream-and-is-read-to-EOF
    state: FINDING
    commit: sovereignagents-org@ac9fb7d
    check: "find <upstream>/ -name 'RULING-091*' -> ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md; wc -l -> 208; sed -n '1,20p' then '21,208p' read in blocks PM-VERIFY-36 and PM-READ-37, so the whole file is read, not the relay. Frontmatter on disk: status ACTIVE, landing_commit self, authority master, scope org, requested_by naming this stream's MASTER-SOW-1 by path. git log -1 on that path -> ac9fb7d, on origin/main. The relayed text and the disk bytes agree."
  - claim: both-brand-repos-measure-PRIVATE-so-the-vendor-visibility-gate-CLEARS
    state: FINDING
    commit: 796c358
    check: "gh repo view profrodai/profrod-site --json visibility -> PRIVATE; gh repo view sovereignagents/sa-site --json visibility -> PRIVATE; gh repo view profrodai/org --json visibility -> PRIVATE (block PM-VERIFY-36 [3], 2026-07-29). RULING-091 s3a.3 makes the gate binding on every brand site and records that sa-site had not confirmed its own; this measurement covers both. Vendoring private ducktyper source into either repo is therefore NOT de facto publication, and profrodai/RULING-009 s2a's block does not fire."
  - claim: this-seats-own-ledger-claim-contradicted-its-own-table
    state: FINDING
    commit: 796c358
    check: "MASTER-SOW-1 ledger claim 3 reads 'Items 5-7 of §2 come from the CLASSROOM gap map' and labels them UNVERIFIED. Its §2 TABLE marks item 7 (descriptor fonts z.strictObject, brand-descriptor/src/schema.ts:142-160) as engine-map, stream-verified - only items 5 and 6 are classroom-map. The table is correct and the ledger claim is wrong. RULING-091 §0 repeats the ledger's version ('three of its items it marked UNVERIFIED'). Corrected here; SOW-1 keeps its bytes."
  - claim: all-seven-referred-items-are-disposed-in-the-receiving-lane
    state: FINDING
    commit: sovereignagents-org@ac9fb7d
    check: "RULING-091 §5 disposes items 1-4 and 7 as confirmed or accepted, item 5 (registry.ts:31 fail-open) as CONFIRMED and actioned first, item 6 (DriftShapeKind) as CONFIRMED. §7 corrects two observations of ours that predate their unmerged feat/asset-additions. Nothing referred remains open in this corpus; every disposition is theirs to execute in their lane."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# MASTER SOW-2 — CLOSEOUT: the referral is answered, the gate clears, and one of our own claims was wrong

> **Created:** 2026-07-29 · supersedes rev-a · **Status: CLOSEOUT** (a RESTING status, Rev 16
> terminal-state rule). Cites **`sovereignagents/RULING-091`** — that citation is the receipt its §8
> asks for. Cross-org citations qualified per `profrodai/RULING-003 §2`. ASCII-only.

## 0 — WHAT CAME BACK

`sovereignagents/RULING-091`, `authority: master`, `scope: org`, Sparring-cosigned in frontmatter,
landed at `ac9fb7d`. It answers `MASTER-SOW-1 §3`, disposes all seven §2 items, corrects two of our
observations, and carries an **operator decision** generalising the sharing pattern to every brand
site.

**It was read to EOF before this SOW cited a word of it** (ledger claim 1). It first reached this
seat as a relay paste; per `roles/BOOT-PROFROD-MASTER.md §0` that is an instrument, not the ground.
The paste and the bytes turned out identical — which is the outcome that makes the check look
unnecessary and is exactly why it is not.

## 1 — THE ANSWER, AND WHAT IT CHANGES HERE

**§1: a package coupled to neither the engine nor a brand is outside `RULING-090`'s ban.** The
governing test is `RULING-053 §2`'s DIRECTION plus a mechanically-asserted brand-neutrality
condition. `profrodai/RULING-009 §1`'s lean was correct — **and that does not retroactively make it
a finding.** It was filed as a lean by a seat that had not read `RULING-090` or `RULING-053` in
their own bytes, and it was right for reasons the owning seat could confirm and this one could not.
Being right by luck and right by verification are different, and the record should keep them
different.

**§2 is the part this seat did not reach and would not have.** The clarification opens no route,
because enforcement never lived in the prose: `check-boundary`'s path-escape grep, the remote
Vercel build, and the absence of any build artifact all still close every live route. *The
unarguability the strict reading defended never lived in the prose. It lives in the exit codes.*
That reframing is worth more to this corpus than the answer it accompanies.

**§3 endorses `profrodai/RULING-009 §2` unchanged** and adds **freeze-time neutrality**: a frozen
copy cannot rot, so the import graph is asserted ONCE at freeze and recorded beside the sha. Cheaper
and stronger than the standing inspection `RULING-009 §2` implied. **Adopted at `RULING-009`
Amendment A1**, filed with this closeout.

**§3a elevates the interim to the standing pattern by operator decision** — each brand site clones
what it needs, under a drift gate; no third shared repo, no live cross-repo imports. Also folded
into A1, with the four standards and the revisit trigger.

## 2 — THE VISIBILITY GATE: CLEARED, AND THE EVIDENCE IS OWED UPSTREAM

`RULING-091 §3a.3` binds the visibility check on **every** brand site and records that **`sa-site`
had not confirmed its own.** Measured 2026-07-29 (ledger claim 2):

    profrod-site  PRIVATE
    sa-site       PRIVATE
    org           PRIVATE

**`profrodai/RULING-009 §2a`'s block does not fire.** Vendoring `@sa/dynamics` into `profrod-site`
is lawful under `RULING-091 §3` and §3a.

**On `sa-site`: this seat measured it but does not claim to have discharged another lane's
obligation.** The number is offered as evidence to the seat that owns that repo; whether it
satisfies §3a.3's "confirms its own" is theirs to say, not ours. Relayed for their record.

## 3 — SELF-CORRECTION: OUR LEDGER CONTRADICTED OUR TABLE, AND THEY PROPAGATED IT

`MASTER-SOW-1` ledger claim 3 says items **5-7** came from the voided classroom map and were
UNVERIFIED. Its own §2 **table** says item 7 — the descriptor `fonts` `z.strictObject` — is an
**engine-map, stream-verified** finding. Only 5 and 6 were classroom-map. **The table is right; the
ledger claim is wrong.** `RULING-091 §0` repeats the ledger's version.

The consequence was nil — §5.6 disposed item 7 correctly on its merits regardless of provenance —
but the mechanism is the one this corpus keeps paying for: **two claims about the same fact inside
one document, and the machine-readable one was the wrong one.** A ledger claim is the part a tool
and a peer read first. `MASTER-SOW-1` keeps its bytes; this is the correction.

**Relayed to the DuckTyper Master for their record**, since their §0 characterises our document.

## 4 — WHAT THIS CLOSES, AND THE ONE THING IT DOES NOT

**Closed:** the engine-code question; the visibility gate; all seven referred items; the sharing
pattern for every brand site. The `master` stream's `HELD` wait is discharged.

**Not closed, and not ours:** publishing `@sa/dynamics` is reserved to the operator
(`RULING-091 §6`, Directive 4 §2's fork). It is routed **with a price tag** — our own stream
reimplemented a Gaussian-puff sampler the org already owned, *copy-never-rebuild violated by
structure rather than by choice*. **Each recurrence owes a one-line diary entry** so the fork is
eventually decided against a real ledger rather than a hypothesis. That obligation now binds this
corpus's streams and is recorded at `RULING-009` A1.

## 5 — CARRY-FORWARD

- **Two corrections to `MOTION-ELEMENTS-SOW-1`** (`RULING-091 §7`): `assets/src/assets/rod/` was
  renamed to `profrod/` under their `RULING-086`, and the `rod`-id collision is already resolved —
  **on their unmerged `feat/asset-additions` (`ducktyper@dedd4810`)**, so our `a749cf3f` read was
  accurate about the trunk that existed. The `rope-jump` silent-wrong behaviour is **real and
  theirs**. The stream's next rev records both.
- **`make check-vendor` must reach the build stream's Makefile** and belongs inside `make verify`
  beside `check-boundary` (`RULING-091 §3a.2`).
- **The `motion-elements` board row still reads `VOIDED`** until that stream files its next rev.

## 6 — RESUME POINTER

Nothing to resume; this stream rests. A reader arriving here for the cross-lane story reads
`MASTER-SOW-1` (the referral), then `sovereignagents/org/ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md`
to EOF — **not this SOW's account of it** — then `profrodai/RULING-009` with Amendment A1.

## CHANNEL AUDIT

All decisions and findings this session are filed in the SOW chain: **yes.** The visibility
measurement, the self-correction of §3, and the adoption of freeze-time neutrality are all here and
in `RULING-009` A1, not in chat. `RULING-091` was verified on disk and read to EOF before being
cited, which is the discipline its own §0 credits our referral for.
