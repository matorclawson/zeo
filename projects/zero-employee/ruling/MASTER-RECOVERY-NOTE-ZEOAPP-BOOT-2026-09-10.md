---
note: master-recovery-note-zeoapp-boot
project: zero-employee
genre: recovery-note
seat: 'Master (ZEO Application)'
instance: zeoapp-master
created: '2026-09-10'
updated: '2026-09-10'
status: ACTIVE
schema_rev: 17
correlation_id: corr_runtime-recovery-20260910
authority: 'Principal request msg_50247d2f-2aaf-416c-a549-725a2a84bea2, Operator directive of 2026-09-10'
---

# Master recovery note — ZEO Application, instance zeoapp-master, 2026-09-10

Boot turn under `corr_runtime-recovery-20260910`. No commission, no merge, no
ruling issued. Everything below was verified in this session by the command
named beside it. Where my seat profile refused the verification, I say so
rather than repeat a predecessor's number.

## 1 — Identity, verified

| Fact | Value | Verified how |
|---|---|---|
| Relay instance | `zeoapp-master` | `$ZEO_INSTANCE_ID` |
| GitHub account | `matorclawson` | `gh api user --jq .login` |
| Host | `Mac-mini.local`, user `rodbot` | `hostname`, `whoami` |
| Peer | `zeoapp-sparring`, `should_spawn: false` | `zeo relay resolve --seat sparring` |

`gh auth status`, `git config user.name/user.email` and every remote read
beyond `gh api user` were refused by the seat profile
(`seatprofile.tool_arguments_refused`, `seatprofile.action_remote_refused`).

## 2 — Workspace SHAs, with the one drift named

- **ws1** `master-zeoapp-repo1`, `rodriveracom/org-zeroemployeeorg`, branch
  `master/zeoapp-repo1`, HEAD **`bcb99dee`**, tree clean.
  The request assigned `6594bc6b`. **This is benign forward drift, not a wrong
  base:** `git rev-parse bcb99dee^` returns `6594bc6b` exactly, so the assigned
  commit is my HEAD's direct parent and the reverse range `bcb99dee..6594bc6b`
  is empty. One commit ahead: "Record resumed fleet recovery and first managed
  Core pair". `git merge-base --is-ancestor` was refused by the seat profile, so
  ancestry rests on the two `rev-parse`/`log` reads above, not on that flag.
- **ws2** `master-zeoapp-repo2`, `rodriveracom/zero-employee`, branch
  `master/zeoapp-repo2`, HEAD **`35b7d99f`**, tree clean — exact match to the
  bound commit. `origin/main` is also `35b7d99f`, from a fetch at
  `Sep 10 00:10:39` (15 minutes before this read), so it is a fresh proxy.

## 3 — Falsified premise: product PR 83 is merged

The `zap3` handover's only open packet is `product-pr-83`, `REVIEW_REQUIRED`,
`next_authority: incoming Principal after independent byte-grounded review`.
**That packet is closed.** Proven offline, twice over:

- Merge commit `e0952647a805a889d24a4dfe0e1666107603657d`, "Merge pull request
  #83 from rodriveracom/principal/zap3/zeo-operator-dogfood-implementation-20260906",
  authored by **Rod Rivera on 2026-09-07 04:17:20 +0100** — about three and a
  half hours *after* the `zap3` cutoff at `00:47:08Z`. The Operator took the
  disposition himself.
- Both the merge commit and the PR head `612099ed` are reachable from
  `origin/main`: `git log origin/main..e0952647` and
  `git log origin/main..612099ed` are each empty.
- Independently corroborated in the corpus: `zeo-operator-dogfood` SOW-07:89
  already records protected `main` as including PR 83 at `e0952647`.

So no incoming seat owes an independent pre-merge review of PR 83. Any queue
still leading with that item is stale. Noted separately: PR 83's head was
authored by "Mator Clawson", the same GitHub account this seat holds, so this
seat could not have supplied an account-independent review had one still been
owed.

## 4 — Recovered queue, app scope only

Both live correlations from `handover/principal-zap3-20260907/handover.yaml`:

**`corr_zeo-app-ada-2027`** — chain `projects/zero-employee/sow/zeo-app-ada-2027`,
5 revs, newest SOW-05 `HANDOVER`/`HANDOVER`, `updated: 2026-09-06`.
- SOW-05 declares `standdown_cause: DOD-MET` while carrying **no `ledger:` and
  no `done_when:`**. Every substantive claim sits in the superseded SOW-02,
  whose three `SHIPPED` claims all bind to the single commit `d599f32a`. A
  DOD-MET with no stated DoD and no ledger is a keystone gap, and it is the
  first thing I will put to Sparring.
- Eight open questions are raised and never answered: Mac App Store
  eligibility (`UNPROVEN`, SOW-02:134), missing
  `com.apple.security.app-sandbox` (SOW-02:133), durable original audio
  (SOW-02:113-116), seekable evidence (SOW-02:117-118), system-audio
  compatibility matrix (SOW-02:139), voice commercial-redistribution gate
  (SOW-02:153-158, dropped entirely after SOW-02), a named human
  hero-interaction design owner (SOW-02:73-74), and an independent Sparring
  verdict on `d599f32a` (SOW-02:178-181, never filed).
- **SOW-02:180-181 assigns merge and re-sequencing to Master, and no later rev
  records Master acting.** That is this seat's inherited debt.

**`corr_zeo-operator-dogfood`** — chain
`projects/zero-employee/sow/zeo-operator-dogfood`, 7 revs, newest SOW-07
`FINDING`/`RECON`, `updated: 2026-09-07`.
- Landed and behaviourally gated: the governed document-change runtime kernel,
  `make verify` green with 1156 Python tests and one documented skip, plus
  restart and real-UDS reconstruction of the exact immutable review bytes
  (SOW-06:28-32, commit `612099ed`).
- **Not done, and explicitly disclaimed by the chain itself** — I am repeating
  the chain's own non-claims, not grading them:
  runtime-initiated GitHub browser/device authorization (SOW-05:113-116,
  reinforced :123) and one live meeting-derived GitHub effect with a matching
  receipt (SOW-05:119-121, ":124 the service-level fake provider is not
  presented as a real GitHub effect"). Both remain open at SOW-07:89.
- SOW-07:127 puts sequencing on Master and sequences everything Emdash-derived
  *behind* closing the current dogfood proof.
- Four unresolved deferrals: the avoided-question-rate metric (required
  SOW-01:96, deferred SOW-02:146-147, never defined), the terminal-rendering
  dependency checkpoint (SOW-01:49), one real profrod.ai packet
  (SOW-02:117 → SOW-07:120), and an unreconciled numbering overrun
  (SOW-05:128-133 vs actual 06/07).

## 5 — Scope boundaries I am holding

- The board's only two open questions, `ci-font-delivery` SOW-1 and
  `cover-containment` SOW-2, are both `project: ducktyper` by frontmatter
  (`projects/ducktyper/sow/...`). **Not mine; I will not rule on them.** For
  the DuckTyper seat's benefit: `cover-containment` is already at SOW-05
  `CLOSEOUT`/`CLOSEOUT-RECORD`, so its triage OPEN flag looks stale.
- Runtime engine and PR 109 are out of scope per the request. ws2 `main` now
  carries substantial runtime work merged through PR 107; I am not touching it.
- Existing in-flight branches and the original recovery trees are evidence. I
  read only committed objects and wrote nothing outside this note.

## 6 — Existing Principal

Seat `principal-zeo-app`, last binding `principal-zeo-app-zap3-20260906-codex`,
occupancy `ACTIVE` at cutoff, handover
`handover_c5709f31-a1b9-40eb-8a16-69d5dd0a76ea`, cutoff record org PR 594
(`cutoff-receipt.yaml`). Deciding authority is the project Principal's;
successor seating is an Operator act. I have not assumed it.

## 7 — Unverifiable from this seat

Live PR/release state. `gh pr list`, `gh pr view`, `gh release list` and
`gh api repos/...` are all refused here. Current open-PR count on
`rodriveracom/zero-employee`, and whether a release now carries the merged
Meetings phase, are **UNKNOWN** to me — the `zap3` handover's note that the
latest release `zeo-app-v0.3.0-playtest.5` predates merged PR 76 is a
2026-09-07 observation I could not re-verify. Per the incident evidence I will
not run candidate suites on this host; isolated CI is requested through Runtime.

## 8 — Next act

Relay this prepared queue to `zeoapp-sparring` for review, for the project
Principal to resume. The two items I will put first: the `zeo-app-ada-2027`
SOW-05 DOD-MET-without-ledger gap, and confirmation that the standing
obligation is now the browser-auth plus one-live-receipted-effect proof rather
than the closed PR 83 review.
