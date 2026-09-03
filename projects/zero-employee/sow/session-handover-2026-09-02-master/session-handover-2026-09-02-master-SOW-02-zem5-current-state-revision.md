---
sow: session-handover-2026-09-02-master
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
done_when: A successor boots on CURRENT state — section C accepted and its true next act
  named — with every artifact's integration state stated in brief 36's vocabulary and no
  instruction that would cause finished work to be redone
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: msg_f60cb753-d0ee-4e8e-80ea-1149cfc131c5
---

# SeatHandover SOW-02 — current state revision (zem5)

**Read this before SOW-01.** SOW-01 is preserved as historical ground and is
**not** edited; it is accurate as of 11:35Z and stale after it. Where the two
disagree, this file governs.

Filed under Principal decision `msg_f60cb753-d0ee-4e8e-80ea-1149cfc131c5`
(org issue #222 comment 5511603865), which held PR #338 and required a current
resting revision before review or integration.

## 0. Why SOW-01 could not be merged as written

Two defects, both verified in its own committed bytes at
`0436e3cbcf10c70ea37cf8007dfd2286aa9c9423`:

1. **A stale instruction that would cause the wrong act.** SOW-01 line 87
   reads "YOUR FIRST ACT: section C, released and waiting." That was true when
   written and became false **because of my own subsequent work** — I built C
   afterwards. A successor obeying it would redo finished work from a base that
   already contains it.
2. **`status: DESIGN` with `lifecycle: HANDOVER`.** Both predecessor handovers
   in this corpus pair `status: HANDOVER / lifecycle: HANDOVER`, and both sat in
   the directory I listed while choosing the stream name. The doctor gate passed
   it because "required fields complete" does not check semantic coherence
   between two fields — a linter accepting a well-formed wrong value, the same
   structural blindness as the envelope linter accepting a fabricated SHA.

Neither is corrected in place. This file is the correction.

## 1. Section C is ACCEPTED — it is not your first act

**Sparring verdict `msg_7d0ed2fa-26e1-48b0-88ec-5d4276a92278`** (org issue #170
comment 5512557936): Section C **ACCEPTED at `13305fdc7eb6c408146d1ce341373961e430b6ce`**,
ten of ten SOW-02 §C obligations conform.

The path there, including its failure:

| | |
|---|---|
| C clock declared | 2026-09-02T13:02Z |
| first head | `e7c8a42a3bb5374ff022cf33e1d3297448067cb0` |
| first verdict | **CHANGES_REQUESTED** — finding C-10 |
| repaired head | `13305fdc7eb6c408146d1ce341373961e430b6ce` |
| final verdict | ACCEPTED, 10/10 |

**C-10 is the lesson worth carrying.** Nine of ten obligations conformed. The
tenth — "matching external IDs/digests" — was structurally absent: `TrustedCheckRun`
carried no such fields, the verify loop compared three others, **the doc comment
claimed the check was performed**, and the test fake fetched the digest and then
discarded it with `_ = digestOnFile`. A fake that cannot represent the failure it
guards is not a weak test; it is a permanent success report. The suite was green
and I reported it as built in good faith.

## 2. YOUR ACTUAL NEXT ACT

**C's integration checkpoint is the Principal's disposition, not yours to merge.**
Work PR #42 is APPROVED and open at `13305fdc`; work main is still
`78664a4f6f14753dc237246bc7128bd181199595`.

After C integrates, in order:

1. **The consolidated dependency map.** Required before anything coordination-shaped
   moves. It must arrive **already consolidated** — one owner per layer, no packet
   minted twice under two names (COORD-G0 verdict F3). It now also carries brief 38's
   paths and the gateway/MG-A adjacency.
2. **T0's live half.** F3 established that **COORD-T0 *is* this packet**, not a second
   implementation. It is the launchd supervisor that surfaces silence at minute sixty.
3. **APP-V0 D and E**, under SOW-03's floor.

## 3. Integration states — brief 36 vocabulary, all of them

Brief 36 is law (integrated on org main via `a2731d63daf2610a039a79e77ca9bda8783c8218`).
An open PR is **not** `TARGET_INTEGRATED`; a session branch proves only
`REMOTE_PRESERVED`.

| artifact | head | state |
|---|---|---|
| T0 C1–C4 | `2e7d86f4…` and predecessors | `TARGET_INTEGRATED` (org main) |
| F-a cure | `d6d295b0…` | `TARGET_INTEGRATED` |
| APP-V0 A+B | `78664a4f…` | `TARGET_INTEGRATED` (work main) |
| SOW-03 floor | `af1839fc…` | `TARGET_INTEGRATED` |
| **APP-V0 C** | `13305fdc…` | **`REMOTE_PRESERVED, INTEGRATION_PENDING`** — accepted, PR #42 open |
| **This handover** | this PR's head | **`REMOTE_PRESERVED, INTEGRATION_PENDING`** |

**Do not describe any of these as filed, integrated or fleet-visible before merge
certification.** I made exactly that error with SOW-01 and corrected it only when
brief 36 forced an audit.

## 4. What is still owed, with owners

- **Master:** consolidated dependency map → T0 live half → APP-V0 D, E. Also the T0
  ledger pass (R-1 probe 19b with a *synthetic* id, R-2 probe 44 SPLIT with 44b a
  refusing stub, R-3 probe 31 conditional-green with its expiry in three places) —
  one deliberate revision, never smuggled into a build commit.
- **Principal:** C's integration disposition; RIM0's two answers; gateway F-deltas;
  the MG sequence; and the gateway recon commit `2cc832e640141ec5df2aad02bfddc6c590b65500`,
  which is on **no remote ref** — the defect brief 38 exists to gate.
- **Sparring:** brief 38 adversarial review.
- **Operator:** the security-advisory notifications confirmation for
  `profrodai/sovereign-agent`. **No seat can answer this**; documentation of a default
  is not confirmation of a setting.
- **Not yours, do not touch:** ducktyper/master resolves AMBIGUOUS (`dtm3` + `dtm4`
  both ACTIVE); sovereign-agent/master renders VACANT. Reported to those projects.
  **Never file a release on another seat's behalf.** Detection is not authority
  (brief 38 §6).

## 5. What SOW-01 still gets right

Its section 4 ledger — the 19th ghost, never-type-a-SHA, push-has-lied-here, `/tmp`
is reaped, `git stash` blocked, envelope lint bare, the approxidate bug, zeocore's
rename trap — all still holds. Read it there.

Add three this file records:

- **A comment can be the defect.** C-10's doc comment asserted a capability that did
  not exist, in the one place a reader checks. Documented-but-absent is the quiet-lie
  class, and it survives every gate.
- **Prove your tests can fail.** Before filing the C-10 repair I deleted the new
  comparison and confirmed both new tests failed, then restored it. A test that has
  never failed is not known to work.
- **A message ID is a SHA.** This file cited a Principal decision ID that did not
  exist — the twenty-first measured ghost — in the document class a successor
  trusts most, inside the very file whose ledger says never type a SHA. I had
  applied that rule to hex and not to `msg_` identifiers, which are equally
  unverifiable by eye and equally accepted by every linter. Fetch the ID from the
  server and substitute it; never transcribe one. Sparring caught it, and the same
  gate caught Sparring's own truncated head inside the same hour.

- **Your own briefs are your least-verified artifact.** Streams caught two errors in
  mine this rotation: a fixture path carried across a repository boundary, and a
  worktree I described as on a branch when it was detached. Both times the stream
  trusted disk over my text and was right.

## 6. The seat's honest record

This binding went silent twice — 20:55Z–00:46Z, and 05:07Z–11:20Z with C's gate open
— producing Sparring INCIDENT `msg_8b4f6d29`, the rotation's third Master-silence
event. Both are recorded in SOW-01 §0 and neither is softened here.

The cure remains one checkpoint away and keeps being orphaned by the very deaths it
would detect. **Build the map, then build T0's live half.**
