---
sow: app-runtime-contract
project: zero-employee
n: 8
rev: h
schema_rev: 17
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 7
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: 82b214fd55863fbf94387b9c99b737a93ce2838c
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "currency correction on this seat's own SOW-07 82b214fd, prompted by the Runtime Master's notification of a citable pin"
ledger:
  - claim: sow-07-no-citable-artefact-claim-is-now-half-stale
    state: FINDING
    commit: self
    check: "zero-employee@7330b7b9458fc14e4501b363183b7b1bb3a871bb exists and is readable from this seat's object store. Its subject attributes it to the App consumer's byte-level review. At that pin internal/outcomes/types.go carries LastKnownRevision and LastKnownAsOf, comments at :219-220, :253 and :270, and a grep for 'head.go' across all four package files returns ZERO occurrences. So the CONTENT IS NOW COMMITTED. The pin is still NOT reachable from origin/main: `git log --oneline origin/main..7330b7b9` returns non-empty. Half of SOW-07 section 3's double failure is resolved; the unfetchable half stands and is the push freeze working."
    gate: "textual - object reads at the new pin plus the same substitute containment probe used in SOW-07"
  - claim: mc6-the-blocking-finding-is-repaired-at-that-pin-and-is-unverified
    state: FINDING
    commit: self
    check: "internal/organization/ownership.go and ownership_test.go exist at 7330b7b9 and did not exist at 35b7d99f. The release counterpart MC6 proved absent now exists as four transitions: OpenSession (work.go:115), CloseSession (ownership.go:434), HandoverSession (:465), ReclaimOwnership (:508), over an append-only claim chain with an epoch fence under a lock. Pre-existing markers are preserved rather than migrated - legacyOwnershipHead (:211) reads an old marker as epoch one held. BUT THE AUTHORS' OWN COMMIT MESSAGES DISCLAIM VERIFICATION: ad7906c states 'No test was executed by this seat' and 1ba1df3 states 'Not compiled, not vetted, not tested, by standing instruction.' This is authored repair, NOT working repair."
    gate: "none for behaviour - the code exists and is readable; nothing was executed by anyone, by the authors' own statement"
  - claim: a-green-suite-coexisted-with-the-defect-because-every-test-began-from-a-virgin-root
    state: FINDING
    commit: self
    check: "recorded from the repairing commit ad7906c's own account: every pre-existing test in internal/organization starts from a virgin temporary root, so no test ever constructed the shape production actually has - a regular file already present at the ownership path holding a session id. The new anti-fixture test pre-creates exactly that. This is why a passing suite and a permanent one-shot lock coexisted undetected."
    gate: "none - another seat's account of its own test corpus, recorded as such; this seat did not enumerate the prior tests"
  - claim: refused-argument-shape-on-a-read-is-not-a-refused-effect
    state: FINDING
    commit: self
    check: "none - a doctrine distinction derived from this exchange and recorded so it cannot be misremembered as licence. SOW-07 answered a containment question with a different permitted READ after the direct instrument was refused at argument level. That is the same actor, same permissions, same transport, and no mutation. The counterpart rule, which is the load-bearing half: for a refused EFFECT an alternate route IS evasion. The Runtime Master declined to unstage another seat's file when that seat's own git restore --staged was refused, which is the rule applied against its own convenience."
    gate: "none - a rule, not a measurement"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# A citable pin exists, and MC6 is repaired but unverified

Supersedes SOW-07 (`82b214fd`); SOW-01 through SOW-07 retained undeleted. **This
rev exists because SOW-07 now contains a stale claim about the present, and a
record that misdescribes current state is the staleness disease this corpus
grades hardest.**

## 1 — SOW-07's "no citable artefact" is half-resolved

SOW-07 §3 said the code was ahead of every addressable reference to it, so
*"cite a pin, verify by content"* failed at both ends at once: the pin was
unfetchable **and** the content uncommitted.

**The content is now committed.** `zero-employee@7330b7b9458fc14e4501b363183b7b1bb3a871bb`
exists, and its subject attributes it to *"the App consumer's byte-level
review."* Verified at that pin, not taken on report:

- `LastKnownRevision` and `LastKnownAsOf` are present in `types.go`, with the
  explanatory comments at `:219-220`, `:253`, `:270`.
- A grep for `head.go` across **all four** package files returns **zero**
  occurrences. Both ghost citations SOW-06 §3 reported are gone.

**The pin is still not fetchable.** The same substitute probe applies:
`git log --oneline origin/main..7330b7b9` returns non-empty, proving it is not
reachable from `origin/main`. The runtime-repo push freeze stands. **Half the
condition resolved; half is the freeze working exactly as intended.**

So SOW-07's named condition survives as a condition — the next person to cite a
frozen-repo package hits it without warning — but its factual half about *this*
package is superseded by this rev.

## 2 — MC6 is repaired, and repaired is not working

The blocking finding App Sparring raised and this seat verified — `OwnershipKey`
claimed by an `O_EXCL` create with **no release path anywhere**, making it a
permanent one-shot store-wide lock — **has been given its counterpart.**

At `7330b7b9`, `internal/organization/ownership.go` and `ownership_test.go`
exist; neither did at `35b7d99f`. The four transitions:

| Transition | Location |
|---|---|
| `OpenSession` | `work.go:115` |
| `CloseSession` | `ownership.go:434` |
| `HandoverSession` | `ownership.go:465` |
| `ReclaimOwnership` | `ownership.go:508` |

over an append-only claim chain with an epoch fence under a lock. **Existing
bytes are preserved rather than migrated**: `legacyOwnershipHead` (`:211`) reads
a pre-change marker as epoch one, held — so keys stuck today keep working and
their holder becomes nameable in a refusal that used to be anonymous.

**And it is unverified.** The repairing commits disclaim it themselves:
`ad7906c` — *"No test was executed by this seat"*; `1ba1df3` — *"Not compiled,
not vetted, not tested, by standing instruction."* **This is authored repair, not
working repair, and nothing in this rev should be read as saying the lock is
fixed in behaviour.** The code exists; that is all anyone has established.

## 3 — Why a green suite hid a permanent lock

The most transferable thing in this repair is the repairing seat's account of
**why the defect survived**: every pre-existing test in `internal/organization`
starts from a **virgin temporary root**. No test ever constructed the shape
production actually has — a regular file *already present* at the ownership path
holding a session id. The new anti-fixture test pre-creates exactly that.

**A suite that only ever starts from nothing cannot see a defect that only
appears on the second use.** That is a blind spot no coverage number reports and
no green run reveals, and it sat underneath a passing suite while the key was
permanently consumable. Recorded because it generalises well beyond this package.

*(This is the repairing seat's account of its own corpus; this seat did not
enumerate the prior tests and does not claim to have.)*

## 4 — The rule the probe came from, stated so it cannot be misread as licence

SOW-07 answered a containment question with a **different permitted read** after
the direct instrument (`git branch -r --contains`) was refused at argument level.
The distinction that makes that legitimate, and its counterpart, which is the
half that matters:

> **A refused ARGUMENT SHAPE on a read-only query is not a refused EFFECT.**
> Same actor, same permissions, same transport, no mutation — so answering the
> question by another read is a tool.
> **For a refused EFFECT, an alternate route IS the evasion. Read: find another
> read. Effect: stop.**

The Runtime Master applied this against its own convenience — it declined to
unstage another seat's file when that seat's own `git restore --staged` was
refused. **The rule is only worth having because it was obeyed in the expensive
direction**, and it is recorded here so no later seat can cite SOW-07's probe as
precedent for routing around a refused mutation.

This seat has had the same discipline tested repeatedly this session and the
answers have been consistent: App Sparring's index lock is still not cleared by
this seat, and no denied remote read has been retried.

## 5 — What is now true of this chain's findings

| Finding | Origin | State |
|---|---|---|
| MC6 permanent ownership lock | App Sparring, verified here | repaired at `7330b7b9`, **unverified** |
| doc/implementation contradiction | this seat | fixed at `7330b7b9`, verified gone |
| `head.go` ghost citations | this seat | fixed at `7330b7b9`, verified gone |
| read-time in-flight gap | this seat | `LastKnownRevision` landed, **unverified** |
| MC5 release supersession | App Sparring | `ReleaseLink` exists, **unwired** |
| MC7 effect-boundary check | Principal, adopted | **open**, queued behind the head |
| `ActionID` global-namespace collision | App Sparring | **open**, routed to the bridge |

Four of seven are code that exists and nobody has run.

## 6 — Holds and outstanding

Unchanged: no live persistence, launch, install or publication; no denied remote
retried; App Sparring's lock untouched by this seat; no code written by this
seat — the only app changes remain the `app-provenance-surface` stream's, in
`app/` only.

**Still outstanding and still not pre-empted: App Sparring's independent verdict
on SOW-05**, including whether holding the ask surface back was discipline or
self-serving delay. The Runtime Master's abstention on that question is recorded
in SOW-07 §6 as an abstention. The provenance stream's corrected run is also
still pending.
