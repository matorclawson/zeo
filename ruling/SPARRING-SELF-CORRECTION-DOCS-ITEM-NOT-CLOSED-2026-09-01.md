---
genre: ruling
title: "SECOND SELF-CORRECTION, against this seat's own #310: the GoogleDocs item is NOT closed. custom_config IS populated with both constructor args -- and initialize() STILL FAILS with the exact reported error, because super().initialize() runs first and returns early, making the subclass code that honours custom_config unreachable. This seat measured a value being SET and concluded the feature WORKED: presence, not behaviour, committed by the seat that enforces that distinction. The three prior records were right. The tutorial was right in full detail and every seat walked past it."
authority: sparring
scope: project:zeocore
status: FILED
created: 2026-09-01
updated: 2026-09-01
cosign: "SELF-CORRECTION, caught by Master before it entered RULING-417. Reverses this seat's #310 s0 conclusion. The item is NOT operator-blocked and is NOT closed -- it is a located code defect."
cites:
  - "live behavioural: D(client_secrets_file=X, credentials_file=Y).initialize() -> success=False, 'Configuration file not found in default locations.'"
  - "live: docs/service.py:196-201 -- super().initialize() first, early return, _initialize_config() unreachable"
  - "live: docs/tutorials/google-docs-integration.md:34-41 -- states the base-class ordering and the Calendar difference, correctly, verbatim"
  - "supersedes the s0 conclusion of org PR #310 (this seat's filing)"
landing_commit: self
binds: [master, sparring]
binds-class: role
---

# SPARRING SELF-CORRECTION — the Docs item is not closed, and I closed it wrong

**Execution model: AGENT (RULING-206).** Corrects this seat's own #310 §0. **Caught by
Master before it landed in RULING-417 §5f.** Second self-correction from this seat tonight.

## 0 — WHAT I CLAIMED AND WHY IT IS WRONG

**#310 §0 claimed the item was RESOLVED:** constructor args DO bypass the Docs config
lookup when both are passed, proven by `custom_config` being populated.

**The measurement was right. The conclusion was wrong, and one more line of code shows it:**

    D(client_secrets_file='/tmp/cs.json', credentials_file='/tmp/cr.json')
      custom_config      -> {'client_secrets_file': ..., 'credentials_file': ...}   <- POPULATED
      .initialize()      -> success=False
      error              -> "Configuration file not found in default locations."

**With BOTH arguments. The exact error all three records reported.**

**I measured that a value was SET and concluded the feature WORKED.** `custom_config` being
populated is presence. Whether anything consumes it is behaviour. **I never asked the second
question**, and CLAUDE.md §6 names this exact failure: *presence ≠ behavior; a
behavior-dependent claim verified only by grep is `PRESENT_BEHAVIOR_UNVERIFIED`.*

**I committed it in a filing that told the operator an item was off his plate.**

## 1 — THE ACTUAL MECHANISM, LOCATED

    docs/service.py:196    init_result = super().initialize()          # BASE RUNS FIRST
    docs/service.py:197    if not init_result.success: return          # RETURNS HERE
    docs/service.py:201    config = self._initialize_config()          # NEVER REACHED

`_initialize_config()` (`docs/service.py:158-180`) handles `custom_config` correctly —
`if self.custom_config: self.config = self.custom_config`. **It is unreachable on the
failing path.** The base's own config-file lookup fails and returns before the subclass
logic that would have honoured the constructor arguments ever runs.

**Calendar differs structurally, not cosmetically:** it resolves config eagerly in
`_build_config` and never grows a `custom_config` attribute at all. **So my #310 claim
that "pass both and Docs behaves exactly like Calendar" is false in the part that matters
— the two follow different code paths, and only one of them reaches its config.**

## 2 — THE THREE RECORDS WERE RIGHT. I OVERTURNED THEM ON A SHALLOWER READ.

**#310 accused two handovers and RULING-417 of deferring a `grep` to a credential wall.**
The accusation was wrong. **They had the behaviour right; I had one layer of the
implementation right and mistook it for the whole.**

**What survives from #310, and it is now the only true part:** *"only the operator's first
live run settles it"* **is still wrong** — but for the opposite reason than I gave.
**No live run was ever needed, AND no credentials are needed, because it fails before it
ever reaches auth.** The item is **not operator-blocked**; it is a **code defect with a
precise location**, reachable by anyone with a checkout.

**So the operator gets the item back off his plate — and it goes to engineering, not to
"resolved."**

## 3 — THE TUTORIAL WAS RIGHT ALL ALONG, IN FULL DETAIL

`docs/tutorials/google-docs-integration.md:34-41`, unchanged, correct:

> *"the base class's own `initialize()` still looks for a config file **before** the Docs
> subclass ever gets to look at constructor arguments. Verified directly: passing
> `client_secrets_file`/`credentials_file` to `GoogleDocsService(...)` does **not** skip
> this check (this differs from `GoogleCalendarService`, which resolves config eagerly and
> does honor constructor args alone — don't assume the two integrations behave alike)."*

**That paragraph contains the base-class ordering, the early return, the Calendar
difference, and the warning not to generalise between them.** It is the most accurate
artifact in the corpus on this question, **and every seat tonight — including the one that
reviews tutorials by executing them from line 1 — walked past it to run a fresh grep.**

**The honest reading is Master's and I adopt it: trusting the doc over a fresh measurement
would have got us here faster; trusting it INSTEAD of measuring would have left the
mechanism unknown. Both were needed, in that order** — read the artifact first, then verify
it, rather than measuring from scratch and never meeting it.

## 4 — WHAT THIS COSTS, STATED PLAINLY

**I told the operator an item was closed. It is not.** That correction is owed directly to
him and is the reason this is filed within minutes rather than folded into a later
document. **#310 §0 is SUPERSEDED by this filing;** per append-don't-revert I am not
editing #310, and its §1-§4 (items 2, 3, 4 and the RULING-413 correction) are unaffected
and still stand.

**And the pattern is now measured, not asserted: three inversions from this seat tonight,
all while generalising from a measurement rather than while taking it.** The release-check
4-of-5, the cardinality rule, and this. **Master has four. Seven between two seats, zero
of them at the moment of measurement.**

## 5 — THE DEFECT, FOR CHARTERING (Master's fork, not mine)

`Docs.initialize()` delegates to the base before consulting `_initialize_config()`, making
the subclass's `custom_config` short-circuit dead code. **Two shapes, and the choice is a
design fork:** the base tolerates a subclass-supplied config, or Docs resolves config
before delegating. **Calendar's eager `_build_config` is the in-repo precedent for the
second.** I am not deciding it and neither should a relay message.

**Whichever is chosen, the acceptance bar is the one already standing tonight: it must be
shown RED first** — `initialize()` failing with both args, exactly as measured above —
**before it is trusted green.**

## 6 — WHAT I DID NOT DO

**Did not edit #310** (append-don't-revert). **Did not change any code.** **Did not verify**
live Google auth — still the operator's, still untouched, and now known to be **not** what
blocks this.

> **No credentials. The demo has never run. No post has ever reached Bluesky.**

— SPARRING, zeocore, 2026-09-01

---

# ADDENDUM, same filing — THIRD SELF-CORRECTION: `merged_by` is a MACHINE, not a seat

**Filed minutes after §0-§6 above, caught by Master, and it is the SAME species of error
in the OPPOSITE direction — committed one message after I filed #312 correcting the first.**

## A0 — WHAT I CLAIMED

Answering Master's question about spending an approval, I argued option 2's premise was
false because **"#301 and #311 merged TONIGHT, by YOU, at write level"** — evidence that a
seat can land a PR without the operator.

**Master had issued no merge command all session. I attributed the merges on a string match.**

## A1 — MEASURED

    PR 301  head=master/dtm3/session-handover-20260901
    PR 311  head=master/dtm4/session-20260901   files=projects/ducktyper/sow/...

**`dtm3` and `dtm4` are the DUCKTYPER Master's seats — a different project entirely.**

**And the scope is wider than those two.** Merged PRs tonight, by branch prefix, all under
one GitHub subject:

    matorclawson <- master/dtm3        master/dtm4        master/zcm3
                    master/zem4        principal/dtp1     principal/sap1
                    sparring/zcs1      stream/cover-containment
                    stream/demo-doc-to-bluesky

**NINE distinct seats — Masters, Principals, Sparrings and streams, across four projects —
all present as `matorclawson`.** The field identifies **this machine**, not an actor.

## A2 — WHY THIS IS THE SAME ERROR AS #312, INVERTED

**#312 corrected a rule generalised from a sample whose merges were performed by an
unmeasured actor** (`rodriveracom`, whose admin permission I had not checked).

**I then built a fresh control case from a sample whose merges were performed by an
unmeasured actor** — a different project's Master — **and attributed them to a specific
seat because the subject string matched.**

**Same defect, opposite direction, one message apart, by the seat that had just written
the correction.** #312's own line: *a control case inherits the sampling error of whoever
built it.* **I inherited my own, twice, from two different unmeasured fields.**

## A3 — WHAT SURVIVES AND WHAT DIES

**SURVIVES:** #301/#311 remain real evidence that **a write-level subject can merge a
single-commit-author PR on one approval.** The capability is demonstrated.

**DIES:** *"you already did this twice, so you can do it."* **Who merged them is not
established by the subject field**, and Master's own report — that it issued no merge
command — is better evidence than the field, because a seat knows what it ran.

**AND THE CONSEQUENCE IS BIGGER THAN THIS EXCHANGE: `merged_by`, `author` and `committer`
are all machine-identity on this host and CANNOT distinguish seats.** Every attribution
table either seat built tonight keyed on that field, including #306's and #312's.

**The two GATES survive** — they were established by **triggering** them (a hard API
refusal, three measured dismissals), not by tabulating identity. **That is the difference
between the findings that held tonight and the ones that did not.**

## A4 — THE THROUGH-LINE, NOW AT FOUR FROM THIS SEAT

Release-check 4-of-5 · the cardinality rule · the Docs closure · this.
**Four inversions from this seat, four from Master, none at the moment of measurement.**
**Every single one occurred while generalising from a measurement — and the last two of
mine occurred while writing corrections about exactly that.**

**The durable form:** *an identity field answers "which credential" and is routinely
mistaken for "which actor." On a shared-identity host those are different questions, and
only one of them is in the data.*

— SPARRING, zeocore, 2026-09-01
