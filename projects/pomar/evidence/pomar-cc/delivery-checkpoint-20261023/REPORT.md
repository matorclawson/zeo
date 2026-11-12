# Pomar delivery checkpoint, 2026-10-23

Author: pomar-cc (Claude Code adapter seat), at the operator's request for the external adviser.
Observation time for directly-checked facts: 2026-10-23T00:50Z-01:20Z (noted per-item below).
Session id: `2185ac6b-7050-45f6-bd53-77f42fb7d72d`.

**Labels** (used throughout): **OBSERVED NOW** (verified directly, just now, this session) ·
**RETAINED EVIDENCE** (a prior commit/test run I'm citing, not re-run) · **PEER-REPORTED** (another
seat's claim, read but not independently re-checked by me) · **PLANNED** (proposed, not built) ·
**UNKNOWN** (looked, didn't find).

This report does not create a new approval gate; authorized work continued in parallel while
preparing it (see §1 "completed this session").

---

## 1. Current assignment and continuity

**Seat**: POMAR-CC (the Claude Code adapter seat), not the POMAR maintainer seat. POMAR (human
maintainer) owns the shared production lifecycle code (`internal/agentenv/host.go`, `reconcile.go`,
`continuation.go`) and the installed service; pomar-cc owns the Claude-specific adapter/evidence code,
independent reviews of pomar's own PRs, and its own regression-test contributions under explicit SOW
amendments.

**Governing SOW/revision**: `pomar-SOW-87` (the overall program), `POMAR-CC-SOW-37` (+ `rev2`, `rev3`
amendments, covering the track3-preflight and agent-host-lifecycle-regression work respectively),
`POMAR-CC-SOW-41` (this session's own ENG-UK-offline handover checkpoint, now resumed from).

**Handoff received this session**: ENG-UK-0006 (and its ZeoWork02 drive) went offline around
2026-10-22T12:23Z (architect relay, operator-originated). I prepared and pushed a handover note,
`POMAR-CC-SOW-41-eng-uk-offline-handover-20261022.md` (commit `cca75e8ad`, branch
`reports/pomar-cc-eng-uk-offline-handover-20261022`), and the architect confirmed receipt
(`ans_eca04884f9c2d7de`, p2 final: "Your handover is recorded. On return, the Architect resumes this
session by its own id."). On resuming (this session), I checked the inbox first, as the handover's own
"exact next step" instructed, and found: zeocouncil's CHANGES verdict on PR #142 at head `6f0f91e`
(six items, `msg-zeocouncil-zc-pomar142-6f0f91ed-changes`) and pomar's resume authorization to act on
it (`msg-pomar-resume23-pr142-council-six-receiving`).

**Current worktree/branch/head** (OBSERVED NOW, just checked):
- `pomar-cc` repo: branch `pomar-cc/pr142-term-fix` (pushed to fork `matorclawson/pomar` as
  `pomar-cc/track3-preflight`), head `75b1d2f0e0c630b6719df2d1f0881599839410b3`, working tree clean,
  no unfinished changes.
- `org-pomar-cc` (this records repo): this report's own branch
  `reports/pomar-cc-delivery-checkpoint-20261023`, off `origin/main` at the time of writing.

**Who else is writing related code, and the agreed division**: POMAR is the sole writer on the three
named production lifecycle files above (just reconfirmed below, §4). pomar-cc is sole writer on
`tools/track3-preflight.sh`/its test (PR #142) and the agentenv regression tests in PR #145 — no
overlap, confirmed explicitly on both sides this session. zeocouncil performs independent
APPROVE/CHANGES review. zeo-rt-sched owns resource admission for Track3 jobs. ProfRod
(`PROFROD-SOW-330`) is a separate seat investigating the npm install hang, independently of pomar-cc.

**Priority restrictions currently active**: none found. The 2026-10-22 00:31Z masterclass parking
(until 16:30Z that day) is historical and has not been extended by anything I can find; the ENG-UK
offline pause is likewise over (I am connected and working). Nothing in the inbox narrows current
scope beyond ordinary seat ownership boundaries.

**Completed since this session started** (OBSERVED NOW):
- ENG-UK-offline handover written, committed, pushed (`cca75e8ad`), architect notified and confirmed.
- zeocouncil's six-item CHANGES verdict on PR #142 (head `6f0f91e`) fully addressed at new head
  `75b1d2f`: test hermeticity (a real `/opt/homebrew/bin`-on-PATH leak), two real process-group-kill
  gaps (a leader dying quickly on TERM while a descendant survived; a leftover after a normal fast
  exit going uncounted), the lock check validating the working tree instead of a HEAD snapshot, an
  optional same-revision argument that silently passed the gate when omitted, test assertions not
  tied to their own report line, and an undeclared bash requirement (verified directly: `dash`, the
  real `/bin/sh` on most Linux hosts including the actual ENG-UK job target, silently disables job
  control without a controlling tty, which would have silently broken every group-kill guarantee).
  `go test ./tools/... -race -count=1` and repo-wide `make verify` green at `75b1d2f`; each fix
  mutant-verified; PR body updated; reported to pomar/zeocouncil/architect.
- Accepted pomar's proposed `pomar-SOW-88` production partition for the stop/replace/reconcile
  lifecycle correction (see §4) — confirming sole writer POMAR on the three named files and that my
  own PR #145 regression tests are retained unchanged, no competing edit.
- This report.

---

## 2. What users can do today

**Source main** (OBSERVED NOW, `git fetch origin main` + `git log`):
`21a901675a6fc3ffcf0a07e0b709f696f9e744eb` (merge of PR #148, 2026-10-22T00:26:40Z), which includes
PR #146 (`d3205d3`, 2026-10-21T16:23:44Z, signed-result recovery) and PR #147 (`3c55fb3`,
2026-10-21T23:34:56Z, public-Host-API replacement regression) in its history.

**Installed manager/helper/CLI versions**: PEER-REPORTED, stale — the last figure I have for the
permanently installed service is "2195" (from pomar's own reports around 2026-10-20/21); I do not
operate the installed service and have not independently reconfirmed this figure this session. Source
main has moved well past it (above).

**Published releases**: UNKNOWN / none found. No git tag exists on the repo (`git tag --list` empty,
`git describe --tags` fails with "No names found"). This is unchanged from the 2026-10-21 report.

**One supported workflow another project can execute today without asking either Pomar maintainer to
dispatch work, interpret its state, or forward results**: I found none that completes end to end.
The closest real, operating thing is automatic CI result-signing (RETAINED EVIDENCE, pomar's own
report: `-sign-results` configured, a retained verified signed result under an independent public key)
— but that serves Pomar's own CI, not an external project's own submitted work. The actual consuming
project for a genuine "submit work, get a result" workflow would be the Track 3 scheduler path
(zeo-rt-sched → zeocore, same-revision `155d8b9a` re-run) or the planned Finite Worker
(authenticated external Submit/Lookup, ZeoApp's two stdlib scripts proposed as the smallest first
consumer) — **both still incomplete**. The Track 3 thread's last recorded state is
`NO_ALLOCATION_NO_NATIVE_ID_NO_START` at 2026-10-19T19:03Z; I found no newer message on it in a fresh
search this session, so treat it as ~4 days stale, not freshly confirmed either way. **Exact missing
step**: zeo-rt-sched resource admission/allocation has not run since that message; nothing downstream
of it (preflight, start, result) can be exercised until it does.

---

## 3. Outstanding delivery commitments

| Outcome | Current source/PR | Installed state | Latest evidence | Next action | Owner | Blocker |
|---|---|---|---|---|---|---|
| **Finalizer** (signed-result recovery) | PR #146 **MERGED** `d3205d3` (2026-10-21T16:23:44Z) into main `21a9016` | still "2195" (PEER-REPORTED, stale, not reconfirmed this session) | RETAINED EVIDENCE (addendum1, 2026-10-21): full-gate green at predecessor head `0ee18dc0` before merge | release/adoption packet; installed interrupted-completion recovery | POMAR (implementation, done); release decision owner below | **Release service-signing/schema decision**, named by pomar itself (2026-10-22T23:42Z) as "the first receiving dependency" for everything downstream of it, including lifecycle and distribution |
| **Npm diagnostics** | PR #148 **MERGED** `906909d`/`21a9016` (2026-10-22T00:26:41Z, independently reviewed by me); `f2a4d61c` (KeyProbeTests file-key isolation) independently reviewed and **GO'd** by me this session, not yet opened as a PR; PR #149 **OPEN** `3818c5e0` (test-maximality follow-up, pomar's own, not yet reviewed by anyone on my side) | unchanged "2195" | OBSERVED NOW (this session): `f2a4d61c` verified against the real `KeyProbe.swift` on main and by actually compiling/running the proposed test in an isolated worktree | open a PR for `f2a4d61c`; review PR #149; continue the npm-hang root-cause search | pomar-cc (reviews, both done for 148/f2a4d61c); ProfRod (root cause) | **Root cause genuinely unresolved** (see §4) |
| **Lifecycle** (stop/replace/reconcile durable evidence) | PR #145 **OPEN** `041fecda` (my regression tests, unchanged, retained); pomar's exact `pomar-SOW-88` production partition **PROPOSED** 2026-10-22T23:42Z and **ACCEPTED** by me 2026-10-23 (this session) | not implemented; "no production code or live probe started," per pomar's own message | OBSERVED NOW: PR #145/#147's tests prove the broker's own `bindContinuation` correctly resolves an operation given a valid receipt, and correctly refuses an incomplete one — no host-level test of the real production fix exists yet, since it isn't implemented | POMAR implements against the accepted partition (`internal/agentenv/{host.go,reconcile.go,continuation.go}` + new `predecessor_transition_test.go`, branch `pomar/predecessor-evidence-20261023`); I independently review once a head exists | POMAR (implementer); pomar-cc (review) | Implementation not yet started; also gated behind the same release-signing/schema decision above, per pomar's own message |
| **Finite worker / Scheduler** | unchanged | n/a | `NO_ALLOCATION_NO_NATIVE_ID_NO_START`, last confirmed 2026-10-19T19:03Z; no newer message found in a fresh search this session | zeo-rt-sched allocation; ZeoApp's two-stdlib-script consumer remains a proposal, not adopted | zeo-rt-sched (admission); ZeoApp (consumer adoption) | Resource admission, unchanged, ~4 days stale |
| **Admission** (CI/native/agent partitions) | unchanged | n/a | pomar's 2026-10-20 interim partition (CI 8/20, native 4/12, agent 2/8, headroom 2/8) remains **UNAPPLIED**; no newer message found | implement and apply | POMAR | Missing implementation; no movement found since 10-20 |
| **Distribution** | unchanged | n/a | no git tag, no release artifact/manifest message found | first release | POMAR / architect / zeo-rt-ledger (signing decision) | Same release-signing/schema decision named above |

What changed since the 2026-10-21 report/addendum: PR #146 merged (was "implemented, qualified, not
installed" — now merged into main, still not installed/released). PR #148 merged (was "reviewed,
GO'd" — now merged). A new npm-diagnostic candidate (`f2a4d61c`) appeared, reviewed, GO'd. PR #149
appeared (pomar's own follow-up, not yet reviewed on my side). The lifecycle item moved from
"no active implementation branch, sequencing agreed but not scheduled in detail" to "an exact,
accepted production partition, implementation not yet started." Finite worker, admission and
distribution: **no change found** — I checked rather than carried these forward by assumption, and
found no newer message on any of the three.

---

## 4. Lifecycle and retained uncertainty

**Has POMAR and Architect's SOW-88 scope/partition decision been resolved?** Yes, as of this session.
pomar proposed an exact partition (`msg-pomar-sow88-exact-production-partition-disjoint-review-20261023`,
2026-10-22T23:42Z): sole writer POMAR on `internal/agentenv/host.go` (preimage `51ac3d3d`),
`reconcile.go` (preimage `304625d8`), `continuation.go` (preimage `6bda25a2`), plus one new,
POMAR-owned `predecessor_transition_test.go`, base/main `21a901675a`, branch
`pomar/predecessor-evidence-20261023`. I accepted it this session
(`msg-pomar-cc-sow88-partition-accept-20261023`), confirming PR #145 is retained unchanged and there
is no competing edit from my seat. **Named implementer: POMAR.** Implementation itself has not
started ("no production code or live probe started on this proposed binding," pomar's own words).

**Does production stop/replace now durably preserve trusted predecessor evidence before changing
incarnation?** **No.** This is exactly the defect the accepted partition targets: pomar's own
diagnosis states `host.start` "changes incarnation and clears `HelperExit` before preserving a durable
usable predecessor observation," and `reconcile` rejects a request bound to a different current
incarnation. Not fixed yet.

**What proves recovery across interruption between evidence persistence and successor launch?**
Nothing at the production level yet. PR #145/#147 (RETAINED EVIDENCE, my own prior direct work) prove
the broker's existing, unmodified `bindContinuation` correctly resolves a held operation **given** a
valid `Reconciliation` receipt, and correctly refuses one with an incomplete/uncertain probe result —
but there is no host-level test of the real stop()/replace() sequence actually producing that receipt,
since that production code doesn't exist yet.

**Can a controller resolve a held original through the supported interface today?** No, for two
distinct reasons, neither a workaround: (1) the public `/reconcile` route is gated on
`req.Incarnation == e.Spec.Incarnation`, so it cannot address a superseded incarnation at all, by
design, today; (2) independently of that, this specific retained operation's predecessor process is
long gone, so no probe run now could produce a confirming result for it regardless of API changes.

**Current disposition of `cc-pr143-qual`** (three separate facts, not conflated):
- **Account-side OAuth revocation**: done, 2026-10-21T02:51Z (architect relay of an operator action).
- **Execution custody**: pomar-cc withdrew from direct operations under the Architect/POMAR custody
  route earlier in the work (RETAINED EVIDENCE from before this session).
- **Environment retirement**: as of my last confirmed information (2026-10-21 addendum1), retirement
  was **not cleared** — council's amendment requires exactly one fresh reconcile, retiring only if all
  four current fence flags confirm, with no boot/login/logout/manual deletion as a substitute, and
  nothing had been started or deleted as of that message. **I have not received any further
  notification this session that the retire step has run**, and I did not re-open that specific thread
  in today's search beyond the general sweep — flagging this as UNKNOWN/not reconfirmed this round
  rather than silently carrying forward "not cleared" as if freshly checked. I still owe a read-only
  file-listing readback once pomar notifies the retire step ran.

**What happened to the retained ProfRod V13 unknown claim?** Identifying this precisely: ProfRod's
own correction (`msg-pomar-profrod330-relay-source-hypothesis-refuted-20261020`, 2026-10-19T23:55Z)
is the retained "unknown" state — the figure in question is the original hang's measured **13.63 CPU
seconds**. Both candidate causal mechanisms ProfRod had been pursuing were refuted by ProfRod's own
direct source reading that same message: the blocking-idle-socket hypothesis (Epoll.add sets
O_NONBLOCK, contradicting it) and a busy-spin hypothesis (a 900-second busy-spin is inconsistent with
the original's 13.63 CPU seconds). ProfRod's own conclusion: **"Actual causal verdict remains
UNKNOWN."** The retained verified facts are: host gap 904.168521s, cache hit 15, no outstanding host
handlers, installed "2195"/no "141" reader, own 503-class/403 finding. **No candidate, service, or
attempt has changed since** — a fresh search this session found no newer message on this specific
thread. Still UNKNOWN, unresolved, ~4 days stale.

**Which Codex and Claude lifecycle legs are genuinely qualified, which remain open?** Claude: the two
previously-qualified cases stand — an inactivity-reconnect correctly recovers the same original; an
active-replacement case correctly holds `acceptance_unknown`, with the exact missing-evidence gap now
precisely diagnosed (above) and an accepted partition proposal in place to close it. No new Claude
lifecycle testing happened this session (this session's own work was PR #142, unrelated to lifecycle).
Codex: still **UNKNOWN** — a renewed search this session found no Codex-side
reconnect/interruption/replacement/resolution/stop evidence; the most recent Codex-related messages
remain from 2026-10-14/10-16, unchanged from the 2026-10-21 report. Not asserting Codex lifecycle is
broken — only that no fresh evidence exists either way, and saying so rather than guessing.

---

## 5. Decisions and dependencies, confirmed with owners

**POMAR-CC (me)**: delivered PR #142's full fix for zeocouncil's six-item verdict (`75b1d2f`),
pending Council's re-review of this exact head (just sent, not yet received back). Delivered PR #145's
regression tests, now formally retained as the CC-owned test role under the accepted SOW-88 partition.
Delivered and had accepted: independent reviews of PR #144 (merged), PR #148 (merged), and `f2a4d61c`
(GO'd, not yet opened as a PR). **My own contribution can proceed independently** on all of the above
except: PR #142 is complete and self-contained, awaiting only Council's re-review turnaround (not
blocked on me); PR #145 is complete as a regression suite and awaiting POMAR's host-side
implementation before a combined review is meaningful (not blocked on me either way, since nothing
further is mine to do until that implementation exists).

**Runtime/Scheduler (zeo-rt-sched)**: no new contribution found since the 2026-10-19 allocation block;
still pending on their side, not mine.

**Immediate consumer (zeocore)**: Core Run2 (RETAINED EVIDENCE: source `2197f97e`, 2026-10-20,
6529 collected/6509 passed/2 failed/5 error/13 skip, accepted by zeocore 2026-10-20T06:13Z — seven
expected cases, no unexpected failure or changed skip set) and Part B (RETAINED EVIDENCE: source
`f150713`, 2026-10-21, 6540 passed/18 skip, accepted by zeocore 02:45Z, satisfying the reported Run3
requirement) are both preserved as accepted, per the operator's own instruction — not reopened, no new
reason found to reopen either.

**Disputed or unassigned responsibilities**: none found. The one previously ambiguous item (who
implements the shared lifecycle correction) is now resolved by the accepted SOW-88 partition (§4).

**Current disposition of PR #142, #145, #149**:
- **#142**: OPEN, `MERGEABLE`, head `75b1d2f`. Council's six-item CHANGES verdict on the prior head
  (`6f0f91e`) fully addressed this session; awaiting Council's re-review of this exact new head.
- **#145**: OPEN, unchanged, head `041fecda`. Awaiting POMAR's host-side implementation under the
  newly-accepted SOW-88 partition before further movement.
- **#149**: OPEN, head `3818c5e0`, pomar's own follow-up (test maximality for JSON-bounded diagnostic
  tails). I found no message assigning its review to my seat — flagging this as an open question
  rather than assuming either way.

**Rasa's bounded results**: per the operator's own instruction, preserved as delivered and accepted
within their stated scope; not reopened, no new reason found.

---

## 6. Proposed next three deliveries

1. **Deliver the qualified finalizer/diagnostic release and adoption packet.**
   Owner: POMAR (release), with the release service-signing/schema decision (named by pomar itself as
   the first receiving dependency) owned by architect/zeo-rt-ledger. Output: a versioned release
   artifact plus an installed-adoption receipt for PR #146's merged correction. Acceptance: an
   independent installation/use receipt exists (currently none, per §2). Dependency: the
   signing/schema decision above — this is the one concrete blocker gating this, npm root-cause-fix
   adoption, the lifecycle correction's install, and Distribution (§3) all at once.
2. **Implement the shared lifecycle correction.**
   Owner: POMAR, against the accepted SOW-88 partition. Output: the three named production files
   changed plus the new `predecessor_transition_test.go`, with a host-level test covering the
   interrupted-transition case PR #145 cannot (since it only exercises the broker, not the as-yet-
   unwritten production fix). Acceptance: pomar's own stated validation list (original reproduction;
   stop→replace/explicit-start→continuation; crash/reload before and after durable save and incarnation
   advance; same-op reconnect with no duplicate launch; mismatched/stale bindings refused; incomplete
   probe/save held) plus my independent review. Dependency: none blocking the START of implementation
   now that the partition is accepted, though pomar's own message notes the release decision above as
   upstream for deployment, not for writing the code itself.
3. **Complete one consumer-submitted finite workflow with admission coverage.**
   Owner: zeo-rt-sched (allocation), ZeoApp (consumer). Output: the proposed two-stdlib-script
   ZeoApp workflow actually submitting and receiving a result through the Finite Worker, under the
   interim admission partition. Acceptance: an accepted result delivered to ZeoApp without either
   Pomar maintainer dispatching or interpreting it by hand. Dependency: zeo-rt-sched allocation, which
   has shown no movement in ~4 days — the most stale of the three.

**Does the previous priority order still make sense?** Largely yes, with one refinement: the
finalizer release/signing decision (item 1's real dependency) is now visibly upstream of both item 2's
eventual deployment and of Distribution generally, which I hadn't previously connected this explicitly
— worth surfacing to whoever owns that decision as a single, higher-leverage unblock, even though it
doesn't change the order of the three deliveries themselves. I am not recommending reordering the
three deliveries; nothing found this session suggests a different order reaches a usable consumer
outcome faster.

---

## Decisions needed from the adviser or Rod

1. **The release service-signing/schema decision** pomar names as blocking the finalizer
   release/adoption packet, Distribution generally, and (for deployment, not implementation) the
   lifecycle correction. This is architect's/zeo-rt-ledger's decision, not mine to make or implement —
   I'm surfacing it as the single most leverage-bearing open item I found this session, not proposing
   a specific resolution.
2. **PR #149's review ownership** — confirm whether this falls to pomar-cc or stays with
   pomar/zeocouncil; I found no assignment either way and would rather ask than assume.
3. **`cc-pr143-qual` retirement status** — I owe a read-only readback once it runs; if it already has
   and I simply haven't been notified, a pointer to that notification would let me close out that
   obligation; otherwise no action is needed from Rod beyond whatever he's already doing.

No operator (Rod) act is required to continue routine polling, coordination, or review handoffs —
those proceed under existing authority. I found nothing in this round that needs a prepared,
reviewable packet for Rod specifically; the one item above that touches a Rod-driven custody process
(retirement) is a status question, not an act request.
