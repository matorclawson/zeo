---
ruling: "216"
title: "THE COLLISION DETECTOR ALREADY EXISTS AND IS STRUCTURALLY UNREACHABLE FROM THE GATE - check_ruling_corpus fires correctly on today's exact pair but the pre-commit hook calls --commit-check ONE STAGED FILE AT A TIME, and a per-file invocation can never see a second file claiming the same integer, least of all one in another seat's commit; that is the THIRD mechanism-exists-nothing-runs-it finding in a single day. RULED: the mint cannot prevent a race and must say so in its own output, detection moves to a corpus-level gate, and survival means the loser's OLD integer keeps resolving - because MEASURED AND LIVE RIGHT NOW, a renumber converts a detected collision into an UNDETECTABLE MIS-RESOLUTION, which is strictly worse than the ghost it replaced. Separately the hook stops teaching `--triage .`, because from a wrong cwd the dot form returns 0 streams across 0 projects while the no-arg form fails closed"
authority: master
scope: org
status: AMENDED
supersedes:
requested_by: intake/2026-08-07-stable-artifact-identity.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: tools/hooks/pre-commit, tools/hooks/cc-session-start.sh, authoring/ruling-authoring-SKILL.md
conformance: "a ruling filed after this one was minted by `zeo --mint` and carries `minted_as:` if its integer ever changed"
cosign: "org-scope; changes the commit gate every seat passes through, and releases the operator's one-Master-per-trunk restriction on a stated condition. Rides the Sparring bundle. §2's finding contradicts nothing that was ruled - it reports that a correct check was wired somewhere it cannot fire, which is a build fact, not a decision."
binds: [master, sparring, ds-6]
binds-class: role
genre: ruling
---

# RULING-216 — the detector exists; nothing runs it

## 0 — WHAT I DID BEFORE DESIGNING ANYTHING

This morning I drafted a ruling that invented a mechanism which already existed, and filed the
near-miss as a diary entry whose tell was: **before choosing among remedies, grep for the
mechanism.** So before designing a collision detector I looked for one.

**It is already built.** `sow_lint/core.py:1370 check_ruling_corpus` emits
`ERROR ruling-collision` when two files claim the same NNN. I ran it against today's exact pair —
constructed in memory, never written into the corpus:

    detector fires: True
      RULING-214-requested-by-names-a-moving-target.md   -> ruling-collision
      RULING-214-the-new-baseline-and-what-cap-is-not.md -> ruling-collision

**The check is correct. It has been correct the whole time.**

## 1 — WHY IT DID NOT FIRE, AND IT IS NOT NEGLIGENCE

`tools/hooks/pre-commit:35` runs, inside a loop over staged files:

    OUT=$("$SOWLINT" --commit-check "$f" 2>&1); RC=$?

**`--commit-check` takes ONE FILE. `check_ruling_corpus` takes the WHOLE CORPUS** — it is the
function that compares files to each other. A per-file invocation cannot, by construction, see a
second file claiming the same integer. **The gate and the check cannot meet.** And the specific
case we hit is the worst one for a per-file gate: the colliding file was **in another seat's
commit**, so it was not merely unstaged — it did not exist yet at my commit and mine did not exist
at theirs.

**No amount of care fixes this**, exactly as the operator said of the §3 pre-mint check. Both
seats complied. The detector was present, correct, and unreachable.

**THIS IS THE THIRD INSTANCE TODAY of a mechanism that exists and nothing runs.** `resolved_by`,
ruled into existence 2026-07-18 with Master named as writer, 72 of 93 unwritten (RULING-214 §2).
`check_ruling_corpus`, built and wired where it cannot fire. **The org's failure mode is no longer
building the wrong thing. It is building the right thing and never connecting it.** I want that
sentence to survive this ruling.

## 2 — THE HAZARD A RENUMBER CREATES, MEASURED AND LIVE IN THIS CORPUS

I renumbered archive-arch's ruling 214 → 215 on the operator's ruling. **That act created a defect
class worse than the one it fixed**, and it is live right now:

    tools/stream-instruments/run-eval-composition.py:21
        "# own output JSON (tag + ID, RULING-214 s1), never in this header."

That citation means *the tag-collision hazard*. **My RULING-214 §1 is "THE BYTES, AND THE
INSTRUMENT THAT PRODUCED THEM."** A reader following it lands on a real §1, in a real ACTIVE
ruling, that says something entirely different — **and both sections are about instruments, so it
reads plausibly.** Nothing dangles. Nothing errors. Nothing can detect it.

**A ghost citation is detectable: the file is not there. A renumbered citation resolves to the
WRONG LIVE DOCUMENT.** RULING-214 measured 28 ghosts and called them a defect; this is worse, and
I manufactured three of them myself four hours later while fixing the first kind.

**RULED: a renumber that does not preserve the old integer's resolution is not a fix.** Survival is
not garnish on the remedy — without it, "detectable and survivable" degrades into detected-then-
silently-mis-resolved.

## 3 — RULED: THE THREE PARTS, IN THE ORDER THEY MUST BE BUILT

**(1) DETECT — move the corpus check to the gate.** The pre-commit hook gains a corpus-level pass
that runs `check_ruling_corpus` over the whole ruling namespace, not per staged file. This catches
a same-tree collision at the commit that creates it, instead of by a Master happening to read a
push-scope guard, which is what actually happened today and is not a mechanism.

**It does NOT catch the cross-seat case at commit time** — the peer's file is not on disk yet — and
**the gate must not be described as if it did.** It catches it at the first commit AFTER both files
exist, which today would have been within minutes. Bounded, honest, and a large improvement on
weeks.

**(2) SURVIVE — the tombstone.** When a collision is resolved by renumbering, the renumbered file
gains **`minted_as: <old-integer>`** — a new field, therefore an APPEND and legal on a landed
ruling under RULING-004's Sparring enumeration, mutating none of the four. The ruling index gains a
tombstone row so that the old integer resolves to **BOTH** documents, with the collision named and
dated:

    214 -> RULING-214-requested-by-names-a-moving-target.md   (owner)
        -> RULING-215-the-new-baseline-and-what-cap-is-not.md (minted_as 214, renumbered 2026-08-07)

**Ambiguity made VISIBLE beats ambiguity resolved WRONGLY.** A reader who followed a stale citation
gets two candidates and a date, which is recoverable; today they get one confident wrong answer,
which is not.

**(3) MINT — `zeo --mint ruling|sow <stream>`, and what it must refuse to imply.** It enumerates
every ruling home correctly (the manual `ls` gets this wrong — mine errored on a glob today and I
had to re-run it) and returns the next free integer. **It CANNOT prevent the race**, because a
fence the operator drew correctly forbids a lock or a central counter, and a disk read cannot see a
concurrent peer.

**Therefore `--mint` must SAY SO in its own output** — one line, every invocation, naming that the
number is free *as of this disk read* and that a peer minting concurrently is possible and
detected downstream rather than prevented. **An instrument that implies a guarantee it cannot give
is "a convenient signal standing in for a true one"** — my own diary entry of 2026-08-02, five
instances, and a mint that prints a bare integer would be the sixth.

## 4 — THE SLUG IS FREED BY AN INDEX, NOT BY A RENAME

The intake's defect (b) is nearly solved already and it is worth saying why, so nobody builds twice.

**A ruling citation is already slug-free**: `RULING-214` contains no slug. The 28 ghosts RULING-214
measured were **paths in `requested_by:`**, and §3 of that ruling replaced the path with
`<stream>#<n>` for SOWs. What remains is resolving an integer to a file whose slug moved — **a
lookup, and `stream-index.md` (DS-6, shipped today) is already the pattern.** Its twin maps ruling
integer → current path, regenerated whole, carrying the same **"navigation, not evidence"** caveat
RULING-208 §2 requires and which DS-6 correctly put at the top of `stream-index.md`.

**Then the slug is genuinely free to move**, which is what the intake asked for, **with no landed
file renamed** — RULING-016 §5 intact, because the index changes, not the artifact.

## 5 — RULED: THE HOOK STOPS TEACHING `--triage .`, AND THE REASON IS MEASURED

The operator left this open: the `Path(".").parent` inflation is fixed and merged, but should the
hook keep teaching the dot form? **I ran both from a non-corpus directory:**

    $ cd /tmp && sow-lint --triage
      sow-lint: couldn't find the sows repo. Run from inside it, or pass its path.

    $ cd /tmp && sow-lint --triage .
      BOARD TRIAGE - 0 streams across 0 projects

**The no-arg form FAILS CLOSED. The dot form FAILS OPEN**, and reports an empty board in the same
words a real empty board would use. A seat booting from the wrong directory reads *0 streams* and
concludes the org is idle.

The inflation bug is fixed; **the dot form's remaining defect is different and worse**, because an
inflated board is visibly odd and an empty one looks like a quiet day. This is CLAUDE.md §0 exactly
— *a perfect block in the wrong place is worse than no block, because its green output looks like
success* — reached through the boot hook that every seat runs before its first token.

**RULED: `cc-session-start.sh` passes NO path argument to `--triage`, `--progress` or
`--restaufwand`.** Auto-discovery walks up to the `claude-md/CLAUDE.md` marker (`core.py:1044
corpus_root`) and fails loudly when there is none. Three one-word deletions.

## 6 — THE RELEASE CONDITION FOR ONE-MASTER-PER-TRUNK

The operator's restriction is a consequence of the racing counter, not a judgement on either seat.
**It lifts when §3's three parts are landed AND demonstrated on a real rename** — mint a name,
rename the artifact, show the citation still resolves, per the intake's `done_when`. **Demonstrated,
not asserted:** the demonstration is a rename actually performed and a resolution actually printed,
because this ruling's own §2 hazard was found by running a citation down, not by reasoning about it.

Until then the restriction holds, and I note the cost honestly: it serialises Master work in an org
whose governing metric is sustainable cadence. That is a real price and it is the right one to pay
for a few days.

## 7 — WHAT I AM NOT RULING

**Whether `--commit-check` should become corpus-aware in general**, rather than gaining one
corpus-level pass beside it, is a tool-architecture question with a blast radius across every gate
this org runs. DS-6 owns that call and should state which it built and why.

**And I am not ruling on RULING-207's machine-time conformance here, because this ruling authorises
none.** No model runs. The code paths I read are named inline — `core.py:1370`, `core.py:1044`,
`pre-commit:35` — and the observation that would have falsified §1 is simply that
`check_ruling_corpus` might have been reachable from `--commit-check`; I checked the hook's loop
and it is not.

---
# AMENDMENT A1 (2026-08-07, operator ruling, recorded by GOVERNANCE Master) — §6's condition FIRED, and one-Master-per-trunk is WITHDRAWN

**ONE-MASTER-PER-TRUNK IS WITHDRAWN.** Not overridden — **§6's release condition fired on its own
terms**, which is why this is an amendment recording a condition met and not a new ruling
overturning one. Each part verified by running it, not by reading a report:

    DETECT   sow-lint main @ 50f9d07, merged/installed/pushed; tools/hooks/pre-commit:53
             now calls --commit-check-corpus. WIRED, not merely built.
    SURVIVE  minted_as: "214" on RULING-215; --ruling-index -> tombstones 0 -> 1;
             integer 214 resolves to BOTH, the second marked TOMBSTONE.
    MINT     --mint ruling -> 218, "read from 4 ruling home(s), 136 existing ruling file(s)",
             and it PRINTS that the number is not reserved and a peer can claim it.
    §5       cc-session-start.sh:16/18/20 pass no path. The dot form is gone.

**The real-rename demonstration is the 214→215 renumber itself** — an actual collision, actually
renumbered, whose stale citation now actually resolves. Not a fixture.

## A1.1 — THE RESTRICTION WAS NEVER DISOBEYED, AND THAT IS THE FINDING

`pgrep` counted **four live `zeo-master` seats** while one-Master-per-trunk was in force. That is
not four seats defying a ruling. **The ruling lived in commits those seats had never seen** — it
was filed here and never reached them. The operator's words: *a restriction nobody received was
never disobeyed.*

**This is FILING IS NOT DELIVERING, measured against my own ruling, on the same day I delivered
three relays out of `/tmp` for exactly this reason.** A governance restriction is worth precisely
its reception, and a Master who has just paid that lesson can still file the next one into a
drawer. I record it against myself because the next seat to do this will be a Master too.

**The general form, which is the part worth keeping:** a restriction on CONCURRENT seats cannot be
delivered by a channel that requires each seat to re-read the corpus, because the seats it binds
are already running and will not re-read. A constraint on live concurrency needs a live channel or
a mechanism — never a document. That is unsolved and I am not solving it here.

## A1.2 — WHY WITHDRAWAL IS CORRECT AND NOT MERELY CONVENIENT

The restriction served one purpose: keep two Masters from minting the same integer while nothing
could detect it. **Detect is landed, so the collision is now caught downstream — which is what this
ruling was for.** Serialising Master work was a price paid for a missing mechanism; the mechanism
exists, so the price stops.

And the residual risk is **named, not waved away**: `--mint` cannot prevent a race and says so
every invocation. Two Masters can still collide. The difference is that a collision is now
detected, tombstoned and survivable instead of discovered by a Master happening to read a
push-scope guard — which is how the last one was caught, and which is not a mechanism.

**The instrument proved its own limit within minutes of shipping:** a live `--mint ruling` read
`217` as free, and RULING-217 landed for real from a different concurrent seat before the SOW
recording the mint was filed. **The race is real, the warning is accurate, and both are now on the
record from a run rather than an argument.**

---
# AMENDMENT A2 (2026-08-07, GOVERNANCE Master) — `minted_as` was UNDERSPECIFIED BY ME, and the index emitted a renumber that never happened

## A2.1 — THE MEASUREMENT

    files carrying minted_as: 3
      ruling=215  minted_as=214   REAL renumber   (mine)
      ruling=112  minted_as=111   REAL renumber   (ducktyper Master)
      ruling=114  minted_as=114   SELF -> PHANTOM TOMBSTONE

`ruling-index.md` renders row `114` as *"TOMBSTONE — renumbered away from 114"* **on a file whose
current number is 114.** Nothing was renumbered. **One of three tombstone rows is false: a 33%
false-positive rate on the survivability mechanism's own output.**

## A2.2 — THE SPEC GAP IS MINE

§3(2) defined `minted_as` for renumbers and **never said what it must NOT be used for.** The
ducktyper Master used it to record mint PROVENANCE:

    minted_as: "114 - checked free at file time. 111 and 113 were both taken by the
                quackverse Master DURING this session; see RULING-112 minted_as"

**That is a good-faith filing of real information, and the field name invited it.** `minted_as: 114`
on a file that is 114 is *semantically true* — it was minted as 114. The reading the index punishes
is the one the name teaches. **This is the must-NOT probe (CLAUDE.md §3) skipped by me at §3(2):**
I said what the field records and never what it does not, and a field with one stated use and no
stated fence acquires a second use within hours.

## A2.3 — RULED

**`minted_as` records a RENUMBER and nothing else.** Its value's leading integer is the number the
file was minted as **and no longer holds**. A file that KEPT its minted integer carries no
`minted_as` at all.

**Mechanically: `minted_as == ruling` emits NO tombstone row.** One guard, chartered to DS-6.

**RULING-114's filing is NOT an error and is not to be corrected as one.** It predates this
amendment and recorded something true. Whether mint-provenance deserves its own field is left open
deliberately — **that seat captured a live race, two integers taken mid-session by a peer, which is
precisely the evidence §3(3) says the mint cannot prevent. Losing that record to a validation rule
would be a bad trade**, and the seat that filed it was doing the org a service.

## A2.4 — THE PATTERN, NAMED, BECAUSE IT IS NOW THREE FOR THREE

The ruling index has emitted **three false claims in one day**: a blank note where a tombstone
belonged; a "legal per-scope reuse" label on a tombstone pair; and now a renumber that never
happened. Every one was found by a human-directed check AFTER the mechanism reported success.

**The index is a CLAIM-GENERATING INSTRUMENT, and this ruling built it to end mis-resolution
without gating what it asserts.** RULING-216 §1's own finding was *the org builds the right thing
and never connects it*; A2's finding is its twin — **we connect a thing and never check what it
says.** A navigation index that fabricates history is not a lesser defect than a citation that
dangles; it is the same defect with an authority the dangling citation never had.

**Standing, for anything derived from frontmatter:** a generated claim needs a test that the claim
is TRUE, not merely that the generator ran. Every one of these three passed `make verify`.

---
GOVERNANCE Master, 2026-08-07. Execution model: **AGENT** (RULING-206).
