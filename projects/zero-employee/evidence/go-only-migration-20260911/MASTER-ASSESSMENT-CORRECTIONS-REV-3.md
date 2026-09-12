**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE
**Corrects** `MASTER-LANGUAGE-BOUNDARY-ASSESSMENT-REV-2.md` (digest
`6a5fbca16d26e027ada0f9e120654fdeeec116af0ef09c6e7cd6c947aeaf855d`), retained undeleted.

# Corrections to my own assessment

Against `ZEO-RUNTIME-LANGUAGE-ARCHITECTURE-2026-09-11-REV-2.md`, digest
`38fb0a7821cc89236e7359babec197fbc0de4170d631bfb2383ad364b6110bad`, 45 lines / 7301 bytes.
**Migration hold preserved. No implementation, no archive, no deletion.**

## 1 — Four corrections accepted, three of them mine

**C1 — the tiktoken claim is withdrawn.** I asserted categorically that tiktoken has no
faithful Go equivalent. **I evaluated no Go tokenizer.** This is worse than my earlier bad
greps: those at least ran an instrument, and this had none — an assertion about an
ecosystem I did not survey. Exact tokenizer parity is a **bounded engineering requirement**
if `cost.py` is retained, and no silent numeric downgrade is authorized either way.

**C2 — the latency argument is withdrawn as a basis for necessity.** I labelled it
unmeasured and then used it as load-bearing anyway. **Labelling a claim unmeasured does not
launder it into evidence.** Plausible at the subprocess boundary; not a reason to call the
architecture necessary.

**C3 — my `extra="forbid"` framing overclaimed, and this narrows R1.** The correction is
aimed at Sparring but lands on me: Pydantic's documented default is **`ignore`**, and the
relay models **explicitly select** `ConfigDict(extra="forbid")`. So strict refusal is a
**deliberate protocol policy**, not a language gift. My "library-guaranteed versus
hand-maintained" contrast fails. What survives is narrower and worth less: 38 constructs
express that policy **declaratively in one place**, where Go would express it imperatively
in many. That is maintainability and auditability, **not a safety guarantee**.

**C4 — my parity recipe was unsafe and is withdrawn.** REV-1 §H1 required the Go and Python
relays to "run in parallel producing byte-identical results" before removal. **Running old
and new against the same live writable corpus is exactly the unsafe recipe.** Correct:
compare **immutable snapshots or isolated copies**, keep **one active writer per
responsibility** at cutover, allow read-only comparison only where explicitly safe, and
require byte equality **for hash-bound records and specified interfaces — not
indiscriminately for all output**. The hazard H1 names is real; the remedy I proposed was
not.

## 2 — My boundary is falsified by evidence I had already seen

REV-2 §5 classified the doctrine, authoring and lint toolchain as **developer tooling that
never executes in the product's authority path**, and rested the retention case on it.

**That classification is false, and the disproof was in my own transcript.**
`.githooks/pre-push` invokes `uv run python` and `uv run zeo` and runs
`scripts/check_test_host_safety.py`, the RULING-435 static guard;
`.githooks/pre-commit` runs `uv run ruff`. **The Python toolchain sits on the publication
gate path.** I watched that hook execute on my own push, reported its clean 360-file scan
approvingly as the most reassuring artifact of the integration, and then classified the
thing that produced it as outside the authority path.

So the architecture assessment is right on the general point and I concede the specific
one: **hooks and governance gates affect both groups, and the actual caller inventory
decides the boundary — not my intuition about what feels like tooling.** That is M1's job
and it is now load-bearing rather than preparatory.

## 3 — What I still hold, stated at its real weight

Authority-first consolidation, and separating optional-tooling economics from the critical
path. The artifact adopts both, and records the surviving counterargument correctly:
accumulated, tested document-validation behaviour and the opportunity cost of replacing
useful tooling — which is why optional tools are **not automatically part of a
safety-driven rewrite**.

I also accept: a subprocess does not make coordinated transactions impossible, and moving
the call into Go does not by itself discharge the coordination, failure and freshness
obligations. The reviewed transaction, lock and authority contract is preserved either way.

## 4 — Standing

Target Go for the production runtime with Swift for the native interface, optional offline
Python judged separately on its own economics. Archive only after responsibilities and
**actual callers** are replaced, with destination verification before deletion. Migration
hold intact; existing authorized Go staffing continues; M1 read-only inventory continues
and is now the deciding instrument for the boundary rather than a preliminary.

No benchmark, runtime test, parity result or deployment is claimed here.
