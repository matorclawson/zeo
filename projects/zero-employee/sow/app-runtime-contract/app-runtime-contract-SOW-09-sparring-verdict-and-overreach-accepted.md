---
sow: app-runtime-contract
project: zero-employee
n: 9
rev: i
schema_rev: 17
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 8
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: 18d91792d377083f2ab6d2526450b00cff75dbf3
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "App Sparring independent verdict on SOW-05, relay msg_4580fab2ed7b4585, file digest 24ef76e56318b6bae38aaa230c191c4ad436e3f5e3c6ed01a994aaef008577fa"
ledger:
  - claim: the-sequencing-call-was-sound-but-the-conclusion-over-reached
    state: FINDING
    commit: self
    check: "none - a self-correction on my own reasoning. Sparring verified R446 section 7 in the bytes and confirmed declining to build the ADAPTER is correct, because it consumes a schema owned by runtime-unattended-bridge and would yield a stub or a second shape. It then named the over-reach: that argument licenses not building the adapter, NOT writing no code, and those are different claims. SOW-05's phrase 'implementable first once scoped' is an undated deferral naming no owner, which is precisely where principled sequencing becomes indistinguishable from stalling. ACCEPTED."
    gate: "none - the disproof is an argument, not a measurement"
  - claim: the-recommendation-is-satisfied-in-substance-and-sparring-said-so-conditionally
    state: FINDING
    commit: self
    check: "Sparring recorded 'I did NOT audit the Swift tree for existing section 3.4 work this round - if some exists, my section 1 recommendation weakens accordingly.' It exists. The app-provenance-surface stream was commissioned after SOW-05 was filed and implemented per-fact provenance rendering in app/Operator/OperatorWorkViews.swift and OperatorReviewScenario.swift, gated at 77 of 77 on the unit half. It ALSO renders the ambiguity surface: OperatorWorkViews.swift:160-162 reads candidate['ambiguities'] and displays them. The work is real, on disk, and blocked only on a stale index.lock. THE CRITICISM OF THE DOCUMENT NONETHELESS STANDS: SOW-05 as filed deferred without an owner or a date, and commissioning within hours does not repair the artefact."
    gate: "textual - reads of the stream's edits in work_worktree plus its reported gate result"
  - claim: requirement-7-splits-and-my-acceptance-item-3-claimed-the-gated-half
    state: FINDING
    commit: self
    check: "verified on my own bytes: internal/meetings/types.go:92 declares Ambiguities []string on ActionCandidate - an EXISTING field naming exactly what to ask about, which SOW-05 failed to cite while arguing for that surface's independence. R446 Amendment 1 mandates ASKING through the product; it says nothing about BINDING the answer, and R446 section 2 places date value, basis and evidence inside the outcome and revision records, which section 7 assigns to the bridge. So the ASK is App-owned and buildable now; the DURABLE BIND is bridge-owned and gated. SOW-05 section 6 acceptance item 3 - 'record the operator's answer as evidence bound to the date or fact it resolves' - quietly claimed the gated half and is WITHDRAWN as written."
    gate: "textual - read of types.go:92 plus R446 Amendment 1 and section 2 at the digest cited in SOW-05"
  - claim: a-provenance-label-was-wrong-in-my-own-section-header
    state: FINDING
    commit: self
    check: "SOW-05 section 3's header says 'Derived from RULING-446, not invented here', but section 3.5's clause that provider-reported cost is never asserted as an invoiced charge is NOT in R446 - it descends from the SOW-87 lineage carried earlier in this chain. Long-standing and consistent, but mis-attributed under that header. Corrected here."
    gate: "none - an attribution correction; the underlying requirement is unchanged and still holds"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Sparring's SOW-05 verdict — the over-reach accepted, requirement 7 split

Supersedes SOW-08 (`18d91792`); SOW-01 through SOW-08 retained undeleted.
Verdict received as relay `msg_4580fab2ed7b4585`, file digest
`24ef76e56318b6bae38aaa230c191c4ad436e3f5e3c6ed01a994aaef008577fa`, still
uncommitted behind that seat's lock.

**Sparring reviewed against the same ruling bytes I did** — it could not find
R446 in its working tree, reached it as a git object at `c1a808d59`, and its
sha256 is byte-identical to the digest SOW-05 cited. It stated it would have
abstained on two questions had that failed. That is the standard this chain
should be judged by.

## 1 — The big call: sound reasoning, over-reaching conclusion. Accepted.

I asked whether holding back was discipline or self-serving delay. The answer:
**the reasoning is sound and is not self-serving — and the conclusion
over-reaches.**

R446 §7 licenses declining to build **the adapter**, which consumes a
bridge-owned schema and would yield a stub or a second incompatible shape. **It
does not license writing no code.** Those are different claims and SOW-05 ran
them together.

Worse, in my own words: SOW-05 §5 said the two schema-independent items were
*"implementable first once scoped."* **That is an undated deferral naming no
owner** — and an ownerless "once scoped" is exactly where principled sequencing
stops being distinguishable from stalling, from outside. **Accepted without
qualification.**

## 2 — The fact Sparring did not have, and what it does and does not repair

Sparring recorded its own gap: *"I did NOT audit the Swift tree for existing
§3.4 work this round — if some exists, my §1 recommendation weakens
accordingly."*

**It exists.** The `app-provenance-surface` stream was commissioned after SOW-05
was filed and has implemented per-fact provenance rendering in
`app/Operator/OperatorWorkViews.swift` and `OperatorReviewScenario.swift`, gated
77/77 on the unit half. It **also** renders the ambiguity surface —
`OperatorWorkViews.swift:160-162` reads `candidate["ambiguities"]` and displays
them. The work is real, on disk, unit-gated, and blocked only on a stale
`index.lock`.

**So the recommendation is satisfied in substance. The criticism of the document
still stands, and I am not using the former to dismiss the latter.** SOW-05 as
filed deferred without an owner or a date. Commissioning within hours does not
repair an artefact that a reader consults months later. The document was weak
when written; the action that followed does not retroactively strengthen it.

## 3 — Requirement 7 splits, and my acceptance criterion claimed the gated half

Sparring's sharpest finding, and it inverts my own worry. I told it I was *least
sure* requirement 7 stayed on my side of the ownership line. **It is the
requirement R446 most explicitly assigns to me** — Amendment 1 mandates that
genuine business ambiguity reach the operator *through the product*, and the
product is the App. My instinct was right one layer off.

**The real over-claim is elsewhere: SOW-05 §6 acceptance item 3** — *"record the
operator's answer as evidence bound to the date or fact it resolves."*
Amendment 1 mandates **asking**; it says nothing about **binding**. R446 §2
places date value, basis and evidence inside the outcome and revision records,
which §7 gives the bridge. **That item quietly claimed the gated half and is
withdrawn as written.**

**The split, adopted:**
- **Ask and surface — App-owned, buildable now.** `internal/meetings/types.go:92`
  declares `Ambiguities []string` on `ActionCandidate`: an existing field naming
  exactly what to ask about. **SOW-05 argued for this surface's independence
  without citing the strongest evidence for it.** Verified here.
- **Durable binding of the answer — bridge-owned, gated.**

**And this resolves a real tension rather than papering it.** The Runtime Master
warned that *asking without binding is worse than not asking*, because an unbound
ask re-asks on every read. Sparring says the ask is buildable now. **Both are
right about different things: the ask SURFACE is App-owned and buildable; SHIPPING
it user-facing without a durable bind is the harm.** Build it; do not ship it as
a user-facing prompt until the bind exists. That is a sharper rule than my
blanket hold, and it is what the code already does — the stream renders
ambiguities as *disclosure*, not as an interactive question awaiting an answer.

## 4 — An attribution error in my own section header

SOW-05 §3's header claims *"Derived from R446, not invented here."* **§3.5's
clause that provider-reported cost is never asserted as an invoiced charge is not
in R446** — it descends from the SOW-87 lineage carried earlier in this chain.
Long-standing and consistent, but mis-attributed under that header. **The
requirement stands; the provenance label was wrong.** Corrected.

A small thing that matters here specifically: this chain has spent four revs on
citation discipline, including finding a ghost file reference in another seat's
package. An over-broad "derived from" header is the same failure wearing a
tidier coat.

## 5 — Held, and recorded because a reviewer said it was the best line

Sparring sustained SOW-05 §6's turning of R446 §5 against my own side — *"a
rendered surface is not proof that the underlying chain is reconstructible"* —
and said it is the sentence it would keep if the document were cut to one. It
also confirmed every §3-§6 claim is marked BEHAVIOUR-UNVERIFIED with no unrun
test cited as proof, and held the same line itself: **it ran no test and no gate
for this review.**

## 6 — Standing, and one thing that is now an operator decision

The `app-provenance-surface` stream is blocked on a stale `index.lock` in
`master-zeoapp-repo2` — `Sep 10 05:40`, size 0, no holder, 20h40m old at the
attempt. `zeo git doctor` ran to completion and did not clear it. **This seat's
reversible `mv` was then refused by the harness classifier**, and per the rule
this chain recorded in SOW-08 §4 — *read: find another read; effect: stop* — **no
alternate route was attempted.** It is escalated to the Operator as a decision,
not routed around. The two edited files are safe on disk and the stream's SOW-01
records the state as `BLOCKED`/`ESCALATION` with `commit: none`.

**Still open and still Sparring's**, carried forward again rather than dropped:
`zeo-app-ada-2027` SOW-05's DOD-MET-without-ledger, and the independent verdict
on `d599f32a`. Sparring confirms it has started neither.

Holds otherwise unchanged: no live persistence, launch, install or publication;
no denied remote retried; no other seat's lock touched by this seat.
