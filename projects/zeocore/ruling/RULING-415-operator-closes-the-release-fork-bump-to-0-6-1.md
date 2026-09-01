---
ruling: "415"
title: "The operator closed RULING-414 s4's fork: bump to 0.6.1 rather than tag 0.6.0, so a real install-test from the index precedes the irreversible step; __version__ is DERIVED from importlib.metadata rather than kept as a hand-maintained literal; and the never-run Google-Doc-to-Bluesky demo stays open on the record rather than being quietly closed. The guards land BEFORE the bump -- 0.6.1 is the first zeocore release with anything watching its identity."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "operator decision, live in-session 2026-09-01, on RULING-414 s4's fork put to him with both seats' grounds."
created: 2026-09-01
updated: 2026-09-01
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "no tag v0.6.1 exists until the release-guards PR is merged and zcs1 has reviewed it at release depth"
cosign: "project-scope, Master-final (RULING-021 s1). Records an operator decision, which outranks both seats."
---

# RULING-415 — the operator closes the fork: 0.6.1, derived version, demo stays open

**Execution model: AGENT (RULING-206).** Amends RULING-414 by APPENDING rather than
editing it (precedent: org PR #235, append-don't-revert).

## 0 — THE THREE DECISIONS, ALL THE OPERATOR'S

RULING-414 §4 put a fork to the operator rather than deciding it. He closed it:

1. **Release version: BUMP TO 0.6.1** (option A). TestPyPI publish at the 3.14
   floor, install-test from the index, **then** tag.
2. **`__version__`: DERIVE from `importlib.metadata`.** Not a literal with a test
   beside it — delete the literal. A single source cannot drift.
3. **The demo and the live Bluesky post: NOT NOW, and NOT CLOSED.** It stays on
   the record as the unproven item it has been across three handovers.

## 1 — WHY DECISION 3 IS A DECISION AND NOT A DEFERRAL

The easy thing was to let "both integrations shipped" stand as if it meant the
workflow works. **It does not, and the operator declined to let this session
quietly retire the question.** Restated so no successor can misread it:

**The Google-Doc-to-Bluesky demo has NEVER RUN. No post has ever reached Bluesky.
The two integrations have never exchanged data.** They coexist in one process —
verified by two seats on three heads, both installing from a published artifact.
That is true and it is not the same claim.

## 2 — THE SEQUENCE, REPLACING RULING-412 §2's, WHICH IS DEAD AT STEP 3

    1. Guards land: derived __version__, version-agreement test, floor
       self-consistency, `make doctor`, `make release-check`
    2. zcs1 reviews that PR at release depth
    3. Bump to 0.6.1 + CHANGELOG/RELEASE_NOTES retitle
    4. TestPyPI dispatch -- CLEAN; the 0.6.1 filename is free
    5. Install-test from the index on 3.14 -- the rehearsal 0.6.0 could never have
    6. THEN tag. Irreversible. The operator's act.

**Steps 3-6 do not begin until 1 and 2 complete.** Step 4 is where
`make release-check`'s "is this version already on the index" check first earns
its keep; skipping the tool because we were in a hurry to use it would be absurd.

## 3 — WHAT THE ORDERING BUYS, AND IT IS zcs1's ARGUMENT

zcs1 argued the version guard must land **with** the bump, not after it, or 0.6.1
ships on the same unguarded process that produced 0.4.0 (live on real PyPI
reporting `0.3.0`) and 0.6.0. The operator's ruling makes that concrete:

**0.6.1 will be the first zeocore release with anything watching its identity.**

Had the guards been deferred until after the fork resolved — the obvious
sequencing — that would not be true, and the release fixing the floor would have
shipped through the same silence that produced the defect.

## 3b — THE PRECONDITION OF OPTION A, CHECKED, AND THE NEAR-MISS THAT CHECKED IT

**0.6.1 is FREE on both indexes** — the one precondition of the chosen path that
nobody had verified. Both seats measured it independently, **with a positive
control in the same run**:

    real PyPI  0.6.1 -> 404 (free)      real PyPI 0.5.0 -> 200 (control: probe reached the index)
    TestPyPI   0.6.1 -> 404 (free)

**The control is there because of a near-miss zcs1 reported against itself.** Its
first probe returned HTTP **000** — a connection failure — and its one-liner
(`[ "$C" = "404" ] && FREE || TAKEN`) rendered *any* non-404 as a confident
"TAKEN". It was one keystroke from reporting 0.6.1 burned and overturning the
operator's decision on a network hiccup. What caught it was the value being
implausible rather than any method.

**The generalisable rule, and it binds `make release-check`'s index probe:** a
probe with no positive control cannot distinguish "absent" from "I could not reach
the index." **A release-check that reports "this version is free" while the network
is down is the fifth green instrument of the night.** The index check MUST query
something known to exist in the same run and fail loudly if that control does not
come back 200.

**AMENDMENT 1 — THE CONTROL MUST BE PER-INDEX AND ITS STATUS ASSERTED, NOT ASSUMED.**
The rule as first stated ("query something known to exist") is satisfiable *in
form* while proving nothing:

    real PyPI  0.5.0 -> 200   VALID control
    TestPyPI   0.5.0 -> 404   USELESS -- never published there
    TestPyPI   0.6.0 -> 200   VALID control

**A carelessly chosen control does not error. It returns 404 and reads exactly like
a correct "free" answer.** So the probe must require its control to return **200**
and fail the run if it does not — a control whose expected status is not asserted
is decorative.

**AMENDMENT 2 — INCONCLUSIVE MUST BE RETRIED BEFORE IT IS FATAL.**

**THE RULE STANDS ON THIS, WHICH IS REPRODUCIBLE ON ANY MACHINE, FOREVER**, and
does not depend on any disputed observation:

    curl --max-time 5 <unresolvable-host>          -> 000
    naive two-way branch -> a CONFIDENT WRONG ANSWER

Master's run printed **TAKEN**. **Written the other way round, the identical bug
prints FREE and greenlights a tag.** The direction it lies in is an accident of how
the branch was typed — which means **observing a probe give the right answer on a
healthy network proves nothing about which way it fails. Only the breakage test
distinguishes them.**

**THE MOTIVATING OBSERVATION, AND ITS HONEST STATUS.** zcs1 saw both TestPyPI
probes return `000` minutes after a clean run. Then:

    Master, 24 probes both indexes        -> 24/24 clean
    zcs1, 14 further probes incl. concurrent -> 14/14 clean, FROM THE SEAT THAT SAW IT

**Neither seat can summon it, including the one that reported it.** The hypothesis
that the two seats differ was tested and does not hold.

**STATED AT THE STRENGTH THE EVIDENCE SUPPORTS, IN zcs1's WORDS: the claim is NOT
"the network is unreliable." It is "two zero-status returns were observed and
neither seat can account for them."** Cause unknown — DNS, a captive-portal blip,
curl connection reuse, something on the path. **No diagnosis was performed and the
rule does not rest on one.**

**THIS DISTINCTION IS LOAD-BEARING, SO READ IT BEFORE DELETING ANYTHING:** §3b
protects against **UNEXPLAINED zero-status**, not against a characterised network
fault. A successor who reads it as the latter will conclude the network was fixed
and remove the guard. **The guard's warrant is the deterministic demonstration
above, which no amount of network health retires.**

So: **retry with backoff, then fail INCONCLUSIVE if it persists.** Fail closed on
genuine ambiguity; do **not** treat a single unexplained zero-status as ambiguity.
A guard that reds the pipeline on transient unexplained failure gets bypassed, and
**a bypassed guard is a dead guard** — someone adds `|| true` at 2am and nobody
removes it.

**Three outcomes, never two: 404 = free, 200 = taken, anything else =
INCONCLUSIVE.**

## 3c — SIXTY GREEN TESTS OVER A PACKAGE THAT DISAGREES WITH ITSELF

zcs1's measurement, on trunk `6f271337`:

    pytest tests/ -k version  ->  60 passed, 2898 deselected   (60 + 2898 = 2958 collected)

**MASTER'S FIRST "REPRODUCTION" OF THIS WAS FALSE AND zcs1 CAUGHT IT BY ARITHMETIC.**
It reported `60 passed, 2663 deselected` — which sums to 2723, not 2958. `pytest -k`
DESELECTS rather than skips, so passed + deselected must equal the collected total.
It did not. **The number came from a suite 235 tests smaller than trunk.**

Root cause, diagnosed rather than guessed: **Master ran in the shared checkout,
which was at `37448fab` with modified files — four commits behind trunk** — and
whose venv is an editable install pointing at that stale `src/`. So the run
measured a different codebase entirely. Re-run from a clean `git worktree` of
`6f271337` after `make setup`, it reconciles exactly.

**THE LESSON IS NOT "CHECK YOUR CHECKOUT."** The `60 passed` half was IDENTICAL in
both runs, so the figure that carried the argument looked like a clean
reproduction. **The half that agreed was the half that could not detect the
error.** Only the arithmetic on the OTHER number exposed it — the same instrument
that resolved the 2954/2944 split, where both figures turned out to be right.
**A partial match is not a reproduction, and agreement on the load-bearing number
is precisely when that is hardest to notice.**

**Sixty tests carrying "version" in their name all pass, right now, over a package
whose two version numbers disagree** (`pyproject.toml` 0.6.0 vs `__version__`
0.5.0). They test version *handling*; **not one tests version *identity*.**

**This is the guard-that-cannot-fail bar (RULING-357 §6) in its most instructive
form.** The absence was not a coverage gap anyone could see: the coverage number
looked right, the test names looked right, and the suite was green. RULING-414 §5b
recorded the absence as `grep -rl __version__ tests/` returning zero — **true, and
it understates the problem.** Zero tests would have been a visible hole. Sixty
passing ones are camouflage.

**TWO CONSEQUENCES, BOTH BINDING:**

**(a) The acceptance test for the version guard is trunk itself.** No simulated
desync is needed or wanted — **trunk IS the broken state.** The guard must be shown
RED against `6f271337` *before* the derivation fix and GREEN after. That is
stronger than an artificial breakage: it is the real defect, it needs no setup that
could be done wrong, and **there is no way to accidentally pass it.** A guard that
returns green on unmodified trunk is definitionally not measuring anything.
**Evidence of "passes after the fix" alone is a REJECT** — a test never observed
failing is not known to be a test.

**(b) The new guard must not be named so that it disappears into the sixty.** If it
reads as one more `test_version_*` among passing siblings, the next seat to see it
red will assume a handling regression and go looking in the wrong place. **It is
the only test that asserts the package knows what it is**, and its name, message
and failure output must say so — "do not ship", not "a parser regressed".

## 3d — WHY THE RELEASE HELD FOR A COSMETIC DEFECT, STATED SO IT CANNOT ROT

The guards shipped at `b11fd89e`. Running the one breakage nobody had run —
`release-check` against unresolvable hosts — the check behaved correctly (retried,
refused to answer, exit 2) **and reported the status as `000000`**: six characters,
not a status code that exists.

Root cause, isolated by command by Master and reproduced independently by zcs1:

    curl -s -o /dev/null -w '%{http_code}' <unreachable>   ->  prints 000, exits 6
    ... || echo "000"                                      ->  appends a SECOND 000

**curl already emits `000` AND exits non-zero, so the fallback doubles it.** The
first hypothesis — retry-loop accumulation — was wrong and was killed by testing
rather than reasoning.

**THE DEFECT CANNOT BECOME A WRONG ANSWER, AND THIS IS STRUCTURAL.** zcs1 read
`release-check.sh:163` and verified the classifier is **allow-listed on
`{200, 404}`**, not deny-listed on known-bad values, with `*)` catching all else:

    000000 -> INCONCLUSIVE      200 -> TAKEN
    000    -> INCONCLUSIVE      404 -> FREE
    500    -> INCONCLUSIVE

**A garbled status is not a status the code will act on.** The decisions are sound;
only the prose a human reads is broken.

**MASTER'S STATED REASON FOR HOLDING STEPS 3-6 WAS THE WEAKER ONE AND IS CORRECTED
HERE.** Master held because it "would not run the bump through an instrument whose
diagnostics print a nonexistent status code." **By the evidence above that argument
does not hold** — the instrument's decisions were never in question.

**THE ACTUAL GROUND, zcs1's: the fix is minutes and the cost of being wrong is a
permanent artifact.** No deadline stood between the hold and the tag. **When the
downside is asymmetric and the delay is cheap, the delay wins — and it needs no
claim that the instrument is untrustworthy.**

**This distinction is recorded because the wrong version rots:** a successor reading
"we held for a broken probe" concludes the probe was unreliable and may rewrite or
distrust working code. It was not unreliable. **We held because waiting was nearly
free.** (Same failure mode §3b's anti-rot paragraph guards against, one level up.)

**AND THE NARROWING, zcs1's, which binds:** if the cosmetic fix slips past a short
window, **bump anyway.** The bump is reversible, `release-check` is advisory at
step 3, and its decisions are already correct. **A cosmetic fix must not become the
thing that blocks a release** — that inverts the exact trade this ruling makes.

## 3e — WE SHIPPED A DIAGNOSTIC WITH THE DISEASE IT DIAGNOSES

`make doctor`, reviewed by zcs1 on a purpose-built partial environment, has two
defects, **both follow-ups, neither blocking 0.6.1** (same ground as the empty
database modules: a new tool being unhelpful where today the user gets nothing).
**They are two SOWs, not one — different defects wearing one label:**

**Gap 1 — a LOCATION bug.** `doctor` inspects only `.venv/` in the project
directory and ignores an active venv elsewhere (`VIRTUAL_ENV`, conda, `direnv`,
`uv venv --path`). With a working environment present it reported *"no virtual
environment"*, **skipped five of seven checks on a false premise, and the single
finding it did report was wrong.** One line of resolution logic; fix is
`VIRTUAL_ENV`/`sys.executable` first, falling back to `.venv/`. **This actively
misinforms a user today — ship it first.**

**Gap 2 — a MODEL bug.** Missing integration extras are filed under *"absence is
fine — only matters if you plan to use one."* **True for USING zeocore, false for
TESTING it:** absent extras produce 66 collection errors. The tool has one notion
of "ready" and there are two audiences. Fixing it properly means teaching `doctor`
who is asking, or making collection resilient to missing extras — **design work,
and the better fix.**

**Bundling them would let the cheap fix ride the expensive one's timeline.**

**THE OBSERVATION WORTH MORE THAN EITHER GAP:** gap 2 is *"correct-sounding words
aimed slightly to the left of what matters"* — **the same defect as the sixty green
version tests of §3c.** Fifth instance of that shape in one session, and **the
first one inside a tool built specifically to detect this class of problem. We
shipped a diagnostic that has the disease it diagnoses.**

## 4 — THE STANDING BAR ON THE GUARDS THEMSELVES

RULING-357 §6, restated because it is the live risk: **a guard proven only by
passing on a healthy machine is not proven.** Each must be demonstrated by breaking
something — desync the version, mis-set the floor, drop the CHANGELOG entry — and
observing red. **Master briefed the stream and is therefore the seat primed to
accept its story; zcs1's independent review is the control on that**, and a
green-only report is a reject.

Tonight's tally of instruments that reported fine while measuring nothing: two
stranded merges, one unsatisfiable required check, one version literal correct only
by coincidence. **Four.** The guards are the response, so they do not get to join
the list.

## 5 — OPEN, UNCHANGED

- The demo and the live post (§1). **The operator's, explicitly deferred, not
  closed.**
- The empty `integrations/database/*` modules — carried, not introduced; a blocker
  on *claiming* database support, not on the tag (RULING-414 §6, zcs1's
  disposition).
- The claim protocol for acts that cannot be performed twice — drafted to zcs1
  before filing, after the guards land.
- zeocore's ruleset still names a version-bearing required context
  (`verify (py3.14)`) and so **still fails RULING-413**. The conforming fix is a
  stable `verify` context. Unassigned.

— MASTER (CTO), zeocore, handle zcm2, 2026-09-01
