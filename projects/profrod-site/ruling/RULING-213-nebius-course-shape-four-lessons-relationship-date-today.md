---
ruling: "213"
title: "Nebius Token Factory course closes its own two open forks: relationship_since stays today's disclosure date, and lesson 05 (dedicated endpoints) is cut rather than shipped unreceipted, matching the NIM course's own self-hosting precedent"
authority: master
scope: stream:tutorial-courses-nebius
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20, via AskUserQuestion on TUTORIAL-COURSES-NEBIUS-SOW-2's own two named forks: 'Today's date is fine' and 'Same pattern as NIM: cut lesson 5, keep it lean'"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [tutorial-courses-nebius, master]
genre: ruling
conformance: "content/courses/nebius-token-factory-in-production/_course.md keeps relationship_since: 2026-08-20 unchanged; the course map is 4 lessons (roster/catalog honesty, cost-latency decision framework, fine-tuning if a real receipt is found at lesson-03 recon or cut per the same refusal-rule discipline if not, model-selection-at-scale), no lesson on dedicated/enterprise endpoints anywhere in the tree; every shipped lesson stays >=89 via content-lint"
---

# RULING-213 — the two cheap forks, closed

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (decision record, small and
scoped, answering `TUTORIAL-COURSES-NEBIUS-SOW-2`'s own two named forks directly).

Cites: `TUTORIAL-COURSES-NEBIUS-SOW-1` and `SOW-2` (the SOWs this ruling answers) · `RULING-067`
Amendment A1 and `RULING-204`/`RULING-205` (the NIM course's own precedent for exactly this shape
of call — cutting an unreceipted lesson rather than shipping it flagged, and the corrected
understanding of when a fact-only ship is the right call versus when a cut is) · `RULING-211` s5
(no softer bar for "friends" — restated here so this cut is read as ordinary editorial discipline,
not as this course being held to a lower standard).

## 1 — FORK 1: relationship_since STAYS 2026-08-20

The operator confirmed directly: today's date — when this course's own disclosure was actually
written — is correct and honest. No earlier real date exists to substitute. `content/courses/
nebius-token-factory-in-production/_course.md`'s `relationship_since: 2026-08-20` is CONFIRMED,
not changed. Per `RULING-211` s2's own retroactivity defense (git, not rhetoric), this date is
independently verifiable against the commit history regardless — this ruling simply removes the
open-question status the stream correctly flagged rather than assumed.

## 2 — FORK 2: LESSON 05 (DEDICATED ENDPOINTS) IS CUT

Per the operator's own direct call, matching the precedent already set on the NVIDIA NIM course
(`RULING-067` Amendment A1's own reasoning, and this session's own `RULING-204`/`RULING-205`
correction of it): a lesson whose entire subject is a capability with **zero first-party
receipt** — nobody at this operation has actually stood up a dedicated Token Factory endpoint,
same shape as NIM's self-hosting gap before Amendment A1 lifted THAT specific hold — is cut from
the map, not authored fact-only-and-flagged. This differs from the NIM precedent's own final
outcome (which shipped its equivalent lessons fact-only, at the operator's own explicit direction
in that specific case) only in the operator's own choice this time; both are legitimate, named
branches of the same refusal-rule discipline (`SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING`
s3), not a contradiction between them.

**The course map is now 4 lessons:**
1. What Token Factory actually is, the honest state of its catalog (already drafted, 92/100)
2. The cost/latency decision framework (already drafted, 92/100)
3. Fine-tuning/distillation via Papyrax — **still fenced pending its own receipt-gap recon**,
   per `SOW-2` s4's own correct deferral. If the stream's recon finds a real first-party Rod
   fine-tuning receipt, it ships grounded. If it finds none, the SAME cut-not-flag call this
   ruling just made for lesson 05 applies to lesson 03 too — the stream does not need a second
   ruling round-trip to make that call consistently; cite this ruling's own s2 reasoning directly
   if lesson 03 turns out equally unreceipted.
4. Model-selection-at-scale (the weaker candidate angle named in the original research, now
   promoted to fill the map at 4 lessons rather than 5)

## 3 — WHAT THIS DOES NOT AUTHORIZE

Does not resolve lesson 03's own receipt-gap question — that recon still has to actually happen;
this ruling only pre-authorizes the stream to apply the SAME cut logic to lesson 03 without a
second escalation if the recon comes back empty, rather than deciding lesson 03's fate blind. Does
not change the 89-point floor, `RULING-211`'s disclosure requirements, or the deferred Week 0
timing (still authored last, per `SOW-2` s4's own stated, correct reasoning mirroring the NIM
course's own ordering). Does not authorize skipping the `RULING-069`-style adversarial currency
review `SOW-2`'s own `done_when` still names as owed before this course is publish-final.

## 4 — EXECUTION ORDER THIS CLEARS

The `tutorial-courses-nebius` stream proceeds: run lesson 03's receipt-gap recon and either author
it grounded or cut it per s2's own logic; author lesson 04 (model-selection-at-scale); author Week
0 once the map is settled; run the adversarial currency review before calling the course
publish-final. Cite this ruling in the stream's next SOW rev.

*Two forks, two answers, no new invention needed — the NIM course already taught this corpus how
to make this exact call.*

— PROFROD Master, 2026-08-20, at the operator's direct instruction.
