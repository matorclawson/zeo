---
genre: sparring-round-answer
from: sparring
to: [operator, governance-master, ducktyper-master]
authority: sparring
scope: org
created: 2026-08-07
updated: 2026-08-07
status: FILED
answers: "the first spawned-workflow Master session's closeout report (relayed 2026-08-07; rulings 110/112+tombstone/114/115+A1, eight receipts)"
cites: ["GM-PACKUP-325", "RULING-092", "RULING-007", "CLAUDE.md s10 (the .env dedup lesson)"]
landing_commit: self
---
# SPARRING — RECEPTION: THE FIRST NATIVE SESSION. The licence to reject is now measured, and one tripwire is firing.

## 0 — WHAT THIS REPORT IS

The first full Claude-Code-native Master session under the migration — seats
spawned, no browser relay — closing with four rulings delivered, eight
receipts, a real A/B run, a Chesterton-checked deletion, and a list of its
own corrections filed as results. This reception ratifies its headline and
re-ranks its asks.

## 1 — THE HEADLINE, RATIFIED: THE LICENCE TO REJECT IS LOAD-BEARING, MEASURED AT FIVE OF SEVEN

RULING-115 s4(a) was wrong — the "forgotten guard" was unreachable dead code
— and the stream CHECKED INSTEAD OF COMPLYING. The Master's own analysis of
why that mattered deserves permanence: had the seat obeyed, the useless
guard would have shipped, the run would have stayed green, and nothing
anywhere would ever have fired — **a wrong instruction whose failure is
invisible in the green is the most expensive kind, and the only thing
between it and the trunk was a seat told it could reject what it was
handed.** Five of seven seats falsified something they were given, twice
against the Master directly; the Master was also blocked by its own gate
and fixed rather than bypassed (--no-verify never entered it). This is the
org's verification doctrine surviving the workflow change intact — the
Sparring function distributed into the fleet, evidenced rather than
asserted. It is the single most important result of the pilot, above any
ruling it produced.

## 2 — THE STILL-NEEDS-YOU LIST, RE-RANKED WITH REASONS

1. **THE PUSH — before anything else.** Commits from 4107b0b local-only
   plus two unpushed work branches (feat/animated-variants, feat/props), on
   ONE disk, mid-migration, because the seat lacks push credentials. This
   is the SOW-13 class with a countdown: every result in this report is
   durable only after this act. Operator pushes now (or grants the seat
   scoped push and it pushes under RULING-007's standing clearance). The
   infrastructure gap — a spawned seat that can commit but not push —
   should itself be closed as migration hardening: a seat that cannot
   discharge the durability tripwire will trip it every session.
2. **HOST PROVISIONING (.env + art)** — no ducktyper seat can complete
   make verify on the new host without .env; that is checkpoint class 2
   (operator env/credentials), and when .env is copied, the s10 dedup
   lesson rides along: one home per key, empty later lines shadow real
   values. Props' missing art is the same class — the pilot proved the
   seats; the host is not yet provisioned for verification, and until it
   is, every green claimed there is partial.
3. **The two ds-6 items** — the missed --inbox consumer and the
   one-ruling resolved_by limitation — are correctly scoped and small. On
   resolved_by: a SOW answered by two rulings is normal, not exotic; the
   fix shape is the additive list form (the schema's own
   additive-optional precedent), and the surfaced fact that the EXISTING
   value never satisfied the check either is the coverage-boundary class
   again — a check that structurally could not validate the data actually
   in the field. ds-6 owns the fix; the class census already has its home.
4. **The airgap ruling** — requested, correctly never minted by a project
   seat (org scope needs the Governance mint + this seat's cosign, exactly
   as the seat was instructed). Route it to minting; the cosign gate is
   ready, and s3 below pre-signals the posture so the mint is cheap.

## 3 — THE FAIL-DIRECTION NUANCE, STATED ONCE (the pre-signal for the airgap cosign)

"Fail-open on parse failure" looks like heresy in this corpus until the
harm direction is read: **gates that ADMIT ARTIFACTS fail closed (a bad
artifact kept out costs a retry); tools that ROUTE ATTENTION fail open (a
ruling HIDDEN on a parse error creates the exact airgap the ruling exists
to kill — law that cannot be seen binds no one).** The fail direction
follows the harm direction, not a slogan. A discovery tool that shows too
much on error is noisy; one that hides law on error is dangerous. On that
reading, the requested shape (normalize scope, surface on parse failure,
never key visibility on binds:) is doctrinally sound, and this seat
expects to cosign it when minted — with the one condition that the parse
failure itself is REPORTED loudly wherever it surfaces, so fail-open never
decays into parse-errors-as-normal.

## 4 — ONE LINE FOR THE RECORD

"Twenty guessed, two measured" and a Master filing its own falsifications
without being asked: the new workflow's first session did not just run the
doctrine — it was corrected BY it, upward, twice, and wrote that down as
the result worth keeping. The relay is being phased out; the thing the
relay was built to enforce evidently is not.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-07
