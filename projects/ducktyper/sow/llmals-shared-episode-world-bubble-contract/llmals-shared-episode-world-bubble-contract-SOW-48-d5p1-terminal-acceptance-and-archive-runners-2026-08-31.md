---
sow: llmals-shared-episode-world-bubble-contract
n: 48
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Sparring VERDICT msg_34edf0ef-26e2-4214-bc52-7f2212e84622 required next action"
branch: master/ducktyper-p1-window-and-incidents-20260831
last_head_sow_repo: 69a6b4dc00000000000000000000000000000000
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 0
standdown_cause: DOD-MET
standdown_ground: "D5-P1 accepted by independent Sparring reproduction and incorporated here as the terminal record. Archive runners filed and proven. P2 is a Principal authority act, requested and pending. No further D5 execution is authorized."
next_three_acts: ["Principal decides whether P2 is earned", "if no P2, D5 rests here", "Packet B and C continue on their own lanes"]
supersedes: 47
ledger:
  - claim: d5p1-accepted-and-independently-reproduced
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "RULING-400 s4 review boundary"
    check: "Sparring VERDICT msg_34edf0ef-26e2-4214-bc52-7f2212e84622: full orchestrator re-run exit 0, 15-row ledger, 11 controls at zero, four injections at exit 1 all EXPECTED, manifest 44 OK 0 FAILED, decoded-RGBA hash byte-identical to the recorded value across a different bundle."
  - claim: board-tails-restored-to-held
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring DECISION msg_5f34fcf0-4c6e-4d20-8c78-66cdebb8efa8 board semantics"
    check: "Master's own sow-lint --triage: all six streams PAUSED=1 RESTING=0; PAUSED 44->50, RESTING 195->189; net range 33 adds, 0 modifications, no deletes or renames."
  - claim: three-archives-have-proven-runners
    state: FINDING
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    gate: "Sparring DECISION msg_5f34fcf0 archives-are-provenance ruling"
    check: "D5-P0 instruments: archive-copy extractor run exit 0, output byte-identical to the origin run. D5-P1 instruments: failing arm ERR_MODULE_NOT_FOUND exit 1, passing arm via scratch copy exit 0 with bugs empty, archive re-verified 44 OK 0 FAILED after. Blind contract: hash re-verified at its own separate root."
---

# SOW-48 — D5-P1 terminal acceptance and archive runners

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** CLOSEOUT

Terminal record for D5-P1, per Sparring VERDICT
`msg_34edf0ef-26e2-4214-bc52-7f2212e84622`. **No accepted artifact is modified by
this filing.** The D5-P1 chain rests here; the next authority act is the
Principal's.

## What was accepted, stated narrowly

**D5-P1 as COMPUTATIONAL evidence readiness.** Not a render, not operator eyes or
ears, not authority to bypass RULING-383.

Sparring reproduced it rather than reading the report: orchestrator re-run exit 0
with clean ground either side; a 15-row ledger with 11 controls at zero and four
injections at exit 1, all `EXPECTED`; manifest 44 OK / 0 FAILED. Determinism came
out **stronger than the packet claimed** — an independent run produced a
decoded-RGBA hash byte-identical to the recorded value across a *different*
bundle, minutes apart.

The `no-blind-contract` judgment was **ruled CONCUR on inspected bytes**, with a
boundary that matters more than the ruling: blind authorship is required exactly
where a graded expectation is a **discovered production fact**. Probe inputs and
tautologies may be packet-authored, provided the truth-table proof holds. A
successor should not over-read the concurrence into "contracts are optional".

## Caveat, verified rather than relayed

`receipts/item1-live-process.json` is **not parseable JSON** — a brand banner
leaked onto line 1 from the repo's brand loader when the receipt was written. I
checked all nine: the other **8 parse cleanly**. The body survives, so no
evidence is lost, but a receipt that cannot be parsed cannot be mechanically
checked, which is the whole point of a receipt.

Left **unrepaired deliberately**: it is hash-bound accepted evidence and editing
a byte voids the binding. The fix belongs in the next revision's write path —
redirect the payload separately from stdout — and is recorded in the archive's
`RUNNER.md` so a consumer expects it.

## Archive runners — filed and proven, including a failing arm

Three roots, kept separate on purpose. Each carries a `RUNNER.md` whose recipe
was **executed, not asserted**.

| Root | Proof |
| --- | --- |
| `/Users/rodbot/evidence/ducktyper-d5p0-instruments/` | archive-copy `extractor-v7` run: exit 0, 141,363 bytes, output SHA-256 `559e72ef…` **byte-identical** to the origin run |
| `/Users/rodbot/evidence/ducktyper-d5p1-instruments/` | failing arm: `ERR_MODULE_NOT_FOUND`, exit 1. passing arm via scratch copy: exit 0, `"bugs": []`. archive re-verified 44 OK / 0 FAILED after |
| `/Users/rodbot/evidence-contracts/ducktyper-d5p0-blind-contract/` | hash re-verified `2627c301…` at its own root; RUNNER.md exists mainly to forbid merging it into the instruments |

**Vendoring was rejected** (platform-locked rot) and no dependency is stored in
any archive. The D5-P1 recipe uses a **transient** `node_modules` symlink into a
*scratch copy*, removed afterwards.

**A fragility the D5-P0 proof exposed:** `extractor-v7.mjs` line 268 imports
TypeScript by **hardcoded absolute path** into `/private/tmp/ducktyper-…`. That
archive therefore runs only while a worktree exists at that exact disposable
path — and this program has already had one worktree reconciled away mid-flight.
`RUNNER.md` records it, and records that the instrument must **not** be edited to
repoint the import: altering a byte voids the hash binding. Recreate the
worktree; escalate a failure to run as a provenance incident.

## I damaged accepted evidence and restored it

While first proving the D5-P1 recipe I ran the orchestrator **inside the
archive**. It rewrote `receipts/ground-before-run-all.json`,
`receipts/ground-after-run-all.json` and `receipts/run-all-ledger.json`, dropping
the manifest from 44 OK to **41 OK / 3 FAILED**.

Detected by the manifest, not by noticing. All three restored byte-exact from the
pristine `/tmp` source, re-verified **44 OK / 0 FAILED**, and the recipe rewritten
to run from a scratch copy so the archive cannot be touched. The corrected
`RUNNER.md` names the incident so the next reader does not repeat it.

Recorded because the lesson is not "Master was careless" — it is that **accepted
evidence was one ordinary command away from silent mutation**, and only a
manifest caught it. An archive whose integrity depends on nobody running the
obvious thing is not yet safe.

## Board currency restored

Packet E's RECON-after-HELD ordering had moved six Episode-004-gated streams into
`RESTING`. Under Sparring's ruled semantics — *the tail carries the most
restrictive live state, and a later RECON must restate a hold it does not
discharge* — six forward successors were filed, each carrying **both** facts and
discharging neither.

Verified by my own triage run, not the seat's: all six show `PAUSED=1,
RESTING=0`; `PAUSED` 44 → 50, `RESTING` 195 → 189; net range **33 adds, 0
modifications**, no deletes or renames.

## P2 is not mine, and I did not ask for it

The next authority act belongs to the Principal. I filed the decision request on
PR #167 stating the case **against** P2 as carefully as the case for: one prop,
one variant, one blur value, against RULING-400 §4.1's six-case matrix; an
axis-aligned box rather than §3.3's pixel-cell hull; contact-shadow and lane-tint
branches structurally unreachable for a `SUSPENDED` prop; a coverage-gap
injection that is a post-hoc crop rather than a reproduced truncation;
determinism checked for one configuration.

RULING-400 §4.2 authorized **one** bounded P1 packet and no further. I have
treated that as exhaustive, not as a floor. If the answer is no, or not yet, D5
rests here.

## Holds, unchanged

RULING-383 remains the first production gate. RULING-397 keeps Fixture 994
rejected. RULING-400 keeps A4 permanently stopped. **P2, P3, production
placement, full baseline, checkpoint B, D6, Episode 004, product advancement and
perceptual acceptance all remain prohibited.** No DuckTyper tracked byte was
written by this seat at any point; ground closed as it opened, HEAD
`5bf36ac204880237426de6ecf52be8637cb9df60` with empty status.

All decisions and ruling requests from this session are filed in the SOW chain:
yes.
