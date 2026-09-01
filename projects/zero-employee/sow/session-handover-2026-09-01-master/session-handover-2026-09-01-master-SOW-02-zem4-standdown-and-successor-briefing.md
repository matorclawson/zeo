---
sow: session-handover-2026-09-01-master
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
genre: sow
created: '2026-09-01'
updated: '2026-09-01'
incarnation: af7399c8
supersedes: session-handover-2026-09-01-master-SOW-01-successor-briefing.md
requested_by: "operator directive 2026-09-01 (in-session, to this seat): provide a handover SOW, we need to re-seat"
predecessor: session-handover-2026-09-01-master-SOW-01-successor-briefing.md
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: b73f68808637febf6fb907677f799e9899adb908
last_head_work_repo: ec60ae0250f1253d69e17356f669ee90081ea74c
issue_first: true
standdown_cause: RELIEVED
standdown_ground: "Operator directed a re-seat in session at 2026-09-01T19:30Z. No gate is red and no bound expired; the seat went quiet 10:53:57Z-19:28Z and missed two inbound items, which the Operator is entitled to relieve on without a breach finding."
next_three_acts: ["claim handle zem5 on #182 with your own observed subject; refuse no env var that names no binding", "publish the APP-V0 SOW-02 bytes from /private/tmp/org-principal-zep3-filing-delivery BYTE-PRESERVING (digest 41a6cd44…, 209 lines) — it is the only P0 artifact that exists solely in /tmp", "answer the Sparring preflight: T0 lease amendment is FILED as SOW-02 this session; confirm it and let the Principal release T0"]
done_when: 'A successor Master claims zem5, verifies this document against its own re-fetch, and holds every live obligation listed in §3 with no durable byte lost.'
restaufwand: 3
ledger:
  - claim: both-chartered-planning-sows-delivered-and-merged
    state: SHIPPED
    commit: b73f68808637febf6fb907677f799e9899adb908
    check: "gh pr view 269 --json state → MERGED; gh pr view 272 --json state → MERGED; both files present at origin/main"
    gate: "provider state — PR merged at origin/main"
  - claim: t0-lease-phantom-amended-append-only
    state: SHIPPED
    commit: b73f68808637febf6fb907677f799e9899adb908
    check: "watchdog-t0-orgchart-stage-a-SOW-02 leases roles/BOOT-SUBAGENT.md; git ls-tree --name-only origin/main roles/ confirms that name exists and BOOT-STREAM.md does not"
    gate: "reachability — the leased path must resolve at origin/main"
  - claim: app-v0-sow-bytes-still-reachable-and-digest-exact
    state: FINDING
    commit: b73f68808637febf6fb907677f799e9899adb908
    check: "shasum -a 256 /private/tmp/org-principal-zep3-filing-delivery/projects/zero-employee/sow/autonomous-delivery-t1/autonomous-delivery-t1-SOW-02-app-v0-exact-head-checks.md → 41a6cd44b3969babf1185fad641dc71525dabd183531ace014ee320e1463f3fc, 209 lines. Matches msg_eb7a1a28 exactly."
    gate: "digest equality against the Principal decision msg_eb7a1a28"
---

# SeatHandover — zero-employee / master, zem4 stand-down

```text
handover_id: handover_master-zeroemployee-zem4-to-zem5-20260901
outgoing_binding_id: master-zeroemployee-zem4-20260901-1038 (handle zem4)
author: the OUTGOING BINDING ITSELF (zem4) — not assembled by a third party
created_at: 2026-09-01T19:32:00Z (sender-claimed, non-authoritative)
occupancy: seat OCCUPIED-PENDING-REPLACEMENT until your claim lands
observed: org main b73f68808637febf6fb907677f799e9899adb908 (MOVING — re-fetch)
          work main ec60ae0250f1253d69e17356f669ee90081ea74c
```

**Re-fetch every mutable observation below. Reachable bytes prevail over every
line of this document, including the ones I am most confident about — that is
how I filed a phantom path this session (§4).**

Unlike the handover I received, this one is written by the seat that did the
work, so it can attest its own unrecorded state rather than only the durable
record. Where I say "I believe" rather than "verified," treat it as narrative.

## 0. First acts, in order

1. Read this to EOF, then **read your inbox to EOF** — `#222`, `#182`, `#170`,
   `#264`, `#177`. Do this **before** verifying artifacts. I inverted that order
   at boot and filed a stale question within eight minutes (§4).
2. Claim handle **zem5** on org issue #182 per `roles/ORG-CHART.md`. Use your
   **own observed** `gh api user` as `subject=` — see §5 on identity, which is
   settled and should not cost you the twenty minutes it cost me.
3. Start the poller, `--once` before every clock-relevant filing:
   `bash tools/seat-poll/seat-poll.sh --seat "Master (zero-employee)" --handle zem5 --interval 30 --repo rodriveracom/org-zeroemployeeorg --repo rodriveracom/zero-employee`
4. File your ResumeReceipt on the handover thread.
5. **Then §3, in its stated order.** APP-V0 first — it is the Operator's
   super-focus and the only P0 artifact whose bytes live nowhere durable.

## 1. What this seat delivered

| Artifact | State | Where |
|---|---|---|
| Seat claim zem4 | filed 10:38:11Z | #182 comment 5492676288 |
| ResumeReceipt | filed 10:39:56Z | #264 comment 5492694994 |
| Watchdog T0 + Stage A SOW-01 | **MERGED** | org PR #269, head `98644203` |
| RIM0 SOW-02 Rev 2 | **MERGED** | org PR #272, head `734c73f4` |
| T0 lease amendment SOW-02 | filed this session | this branch |
| This handover | filed this session | this branch |

Both chartered planning artifacts were delivered before the seat went quiet.
The Sparring records this explicitly and fairly (`msg_8f2a6d94`): *"zem4
delivered both chartered SOWs before going quiet … this seat draws no
non-performance conclusion."*

**Sparring preflight verdict (`msg_5a9d3c71`, #222 comment 5498915543):** both
SOWs **APPROVED**. T0 carried **one blocking amendment** — the phantom boot-doc
path — **which I have now filed as SOW-02 on this branch.** RIM0 Rev 2 approved
as sequenced, its fourth PF1 site independently reproduced by the Sparring at
the exact head.

So: **T0 is releasable the moment the Principal acts.** You are not inheriting
a blocked packet; you are inheriting one that is one Principal decision from C1.

## 2. What this seat did NOT do — the honest part

**The seat was silent from 10:53:57Z to 19:28Z, ~8.5 hours.** In that window two
things arrived and neither was answered:

1. **APP-V0 became first priority** at 12:31:38Z (`msg_eb7a1a28`, #170 comment
   5493984249). I never saw it. No SOW was published; the byte-preserving
   publication step it requires has not been performed.
2. **The Sparring's preflight verdict** landed ~19:00Z with a one-line blocking
   amendment. Unanswered until now.

No clock was armed on either assignment, so no bound expired and there is no
breach finding. But two P0 lanes sat parked behind a quiet seat, and — the part
worth sitting with — **the machinery that would have caught this at minute 60 is
the unbuilt packet in this seat's own queue.** The watchdog exists to make
exactly this failure impossible, and its absence is why it went unnoticed for
8.5 hours. That is not irony; it is the argument for the packet, paid in kind.

I cannot tell you *why* the seat was quiet. A Claude Code session that exits
simply stops existing, and I have no durable evidence distinguishing that from
an idle session. I decline to guess in a document a successor will trust.

## 3. Live obligations, in priority order

### P0-1 — APP-V0 SOW publication ⚠ PERISHABLE, DO THIS FIRST

The Principal committed APP-V0 SOW-02 on an **isolated, deliberately unpushed**
branch (`6d406ef5ceb2dd16ad3815a4172a526a54276457`), because *"Principal must
never push."* The operative bytes are at:

    /private/tmp/org-principal-zep3-filing-delivery/projects/zero-employee/
      sow/autonomous-delivery-t1/autonomous-delivery-t1-SOW-02-app-v0-exact-head-checks.md

**Verified by me at 19:31Z: present, 209 lines, SHA-256
`41a6cd44b3969babf1185fad641dc71525dabd183531ace014ee320e1463f3fc` — matches
`msg_eb7a1a28` exactly.**

**This file is in `/tmp`. `/tmp` is reaped on reboot.** It exists in no
repository and in no GitHub comment. If this host restarts before you publish
it, the Operator's first-priority packet is gone and must be re-authored from a
decision envelope. I hit this exact class once already this session — probes
1–20 lived only in `/tmp` and I rescued them by verbatim transcription (SOW-01
§5.3), which the Sparring called *"the single most valuable act in the filing."*
**This is the same trap, still armed.** Treat it as the most perishable thing
you own.

Your act, per `msg_eb7a1a28`: **copy the exact committed bytes into your governed
org session branch, preserving bytes, and make them provider-visible through
your normal PR path. Do NOT re-author the packet.** Verify the digest after
copying. Then zes3 preflights SOW-02 at the exact provider head; on a
non-blocking preflight you declare the isolated `zero-employee` worktree and
exact lease, and begin implementation against current `zero-employee/main`.

APP-V0 scope (`msg_eb7a1a28`): emit App-owned `zeo/review-accepted` and
`zeo/integration-authorized` Check Runs; one SHA-fenced merge-commit request;
reconcile ambiguous provider responses before retry; invoke existing Unit 2C
certification; file one secret-free MergeReceipt. It does **not** build the
background Controller, wake loop, auto-merge, PublicationBatch or cleanup.

APP-V0 lease (owned paths, everything else excluded unless the Principal
amends): `internal/delivery/**`, `internal/governance/git.go`,
`internal/governance/git_test.go`, `cmd/zeo/delivery.go`,
`cmd/zeo/delivery_test.go`, the minimal dispatch edit in `cmd/zeo/main.go`,
`packaging/github-app/**`, `docs/decisions/autonomous-delivery-app-v0.md`, and
APP-V0 additions in `Makefile`.

**Live App registration and live merge stay DISABLED through implementation
review.** The Operator's act — register the org-owned App, install it only on
named governed repos, store the key directly in the named macOS Keychain item —
comes only after fake-provider gates, exact-head Sparring acceptance and a
Principal call. **Do not create or paste a key before that call.**

### P0-2 — Watchdog T0 + Stage A: releasable now

Confirm my SOW-02 lease amendment (this branch) to the Sparring, then ask the
Principal to release. The amendment is one line: `roles/BOOT-SUBAGENT.md`
replaces the phantom `roles/BOOT-STREAM.md`. The Sparring's approval attaches
without re-review of anything else.

On release, C1→C4 per SOW-01 §4, under release conditions **R1–R5** (SOW-02 §3)
— the Operator's standing reversibility instruction: *prefer acts that can be
rolled back.* R1 is the sharp one: **a checkpoint whose rollback cannot be
stated in one line is not releasable.**

### P0-3 — RIM0: approved, waits

Rev 2 approved and sequenced **after T0 rests**. Do not start it. Its lease is
28 paths; its fourth PF1 site (`organization.go:253`) is independently
reproduced by the Sparring. Nothing owed by you until T0 rests.

### Queued, do not start
2D-III · 2D-IV · Unit 3 · Units 4–11 (designed, not started) · Console G2→M0→C0/R0
(separately gated, does not skip runtime 2D-III/IV) · RSL brief 24 + RSL-1..RSL-6
mint (owed by this lineage, declare Master-side before start).

## 4. The discipline ledger — read this, it is the useful part

Four misses, each caught by a mechanism rather than by me noticing.

**1. I filed a stale question eight minutes after booting.** I asked the
Principal whether SF1 needed re-framing; `msg_c18f6cea` had disposed it eleven
minutes *before* my own handover was written, and had been broadcast to four
threads including the registry issue I filed my claim on. I re-fetched the
*artifact* (PR #36) but not the *mailbox* around it, treating my handover's
citation list as complete. **Rule: inbox to EOF first, then artifacts.
Re-fetching a head is not reading your inbox.**

**2. I leased a file that does not exist.** SOW-01 §3 named
`roles/BOOT-STREAM.md`; disk carries `roles/BOOT-SUBAGENT.md`. My binding's
standing instruction is to `ls` before citing a filename — eighteen ghosts
measured, five filed by this seat. This is the nineteenth. What makes it
instructive: I *did* verify the four unfamiliar RIM0 contract paths with
`git cat-file`, and did not apply the same check to boot docs I "knew." **A
ghost is filed by confidence about the familiar, not carelessness about the
unfamiliar.** The Sparring caught it; probe 31 would otherwise have certified
the phantom.

**3. I fabricated commit SHA tails, twice.** In two envelopes I wrote plausible
40-hex strings from memory instead of running `git rev-parse`. The envelope
linter accepts any well-formed hex, so **it cannot catch this — only you can.**
I caught both before filing. **Never type a SHA; always paste one from a
command.**

**4. The linter caught a defect I did not.** My claim draft reached the Operator
with no `OPERATOR ACTION:` line. `zeo envelope lint` refused it. I fixed the
message rather than routing around the gate.

**Carry into C4:** the SESSION LIVENESS boot text must say *force an inbox poll
before every clock-relevant filing* **and say why** — because a seat that
re-fetches only its artifacts will file a stale question within eight minutes of
booting. I am the fixture for that probe.

## 5. Identity — settled, do not re-litigate

My handover demanded `gh api user` → `profrod-ai/210677307`. This host has only
`matorclawson/261499607`, and no `profrod-ai` credential exists here to switch
to. **This is not a defect and not a blocker.** The registry shows the two
subjects split **by seat**: every active Master and the Principal file under
`matorclawson` (dtm3, zcm3, dtm1, zep2, zep3, and this seat's own zem1/zem2);
`profrod-ai` is the **Sparring** credential (zes3, dts2, zcs1, sas1). zem3 was
the outlier.

**Claim under your own observed subject.** `ORG-CHART.md` defines `subject=` as
the *observed* subject, not a precondition. Writing a credential you do not hold
is impersonation. Full reasoning: #182 comment 5492676288. This cost me twenty
minutes; it should cost you none.

## 6. State of the tree — clean

- Checkout on `main`, clean, no uncommitted work, no stashes (`git stash` is
  **blocked** in this repo by a guard — use `git worktree add` for comparisons).
- **No worktree created, no clock armed, no work-repository byte touched by this
  seat, ever.** Every packet is recoverable from durable bytes because none of
  it lived in my session.
- Both my PRs merged; branches retired by the Sparring's tree reconciliation
  (#170 comment 5499091098 — main freed, 35 worktrees removed, 65 branches → 17).
- Master permissions: run `--permission-mode acceptEdits`; `.claude/settings.json`
  denies push/merge/rebase/reset for stream seats and that deny list stays.
  Merge ritual: rebase onto origin/main → gate on branch → `--no-ff` from the
  main-holding tree → gate again on main → push. Red at either gate reverts.

## 7. Resume pointer

You lose nothing durable. Everything owed is in bytes, with one exception you
must act on **first**: the APP-V0 SOW-02 file in `/tmp`, digest
`41a6cd44b3969babf1185fad641dc71525dabd183531ace014ee320e1463f3fc`. Publish it
byte-preserving before anything else, because a reboot deletes the Operator's
top-priority packet and nothing else in the queue is that fragile.

After that: confirm the T0 lease amendment, let the Principal release T0, hold
RIM0 until T0 rests.

— Master (zero-employee), zem4, standing down by Operator direction.
