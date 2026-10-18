---
sow: copy
project: profrod-site
rev: i
n: 9
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: h
incarnation: 7c2082bb
status: FINDING
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: b12fd0370173876014fd70fccee3b6426b1badfd
last_head_work_repo: b085efed5d896a2449ceeea5f6359e2b660dfc37
issue_first: true
done_when: "grep -l 'genre: intake' /Users/rodbot/code/profrodai/org/intake/*.md 2>/dev/null | xargs grep -l 'dossier-to-candidate index' 2>/dev/null | wc -l  -> expect >=1 once the RULING-040 s1.2-named index act is chartered and its own intake/SOW exists; UNTIL THEN this predicate is 0 by design, since s2 below charters nothing and this SOW does not self-extend to the remaining 30 dossiers or the index"
restaufwand: 4
ledger:
  - claim: m08-index-level-test-hypothesis-holds-adjacent-not-identical
    state: FINDING
    commit: "profrodai/zeo@a961ab4"
    check: "Read /Users/rodbot/code/profrodai/zeo/theory/ZEOM08RESEARCHDOSSIER.md to EOF (178 lines) against COPY-SOW-6 s2's test. VERDICT: HOLDS. s8's arc is built around a manager's hiring/onboarding decisions for an instantiated (not recruited) workforce - cold open asks what an interview was even for when the worker arrived already onboarded; the ZEO-application segment designs a boot-sequence verification receipt. s5's cases (Amazon's scrapped AI recruiting tool, HireVue/EPIC FTC complaint, Jones's MBA-cohort-vs-lateral-hire comparison) are HR/recruiting cases, none requiring builder literacy. NUANCE NAMED, not smoothed over: M08's frame is hiring-and-onboarding-of-the-new-workforce, not head-on 'what remains of the manager whose team is being repriced' - that framing is M07's, more precisely. M08 supports the candidate as adjacent, highly relevant material, not as a second near-exact match."
  - claim: m09-index-level-test-hypothesis-holds-adjacent-not-identical
    state: FINDING
    commit: "profrodai/zeo@a961ab4"
    check: "Read /Users/rodbot/code/profrodai/zeo/theory/ZEOM09RESEARCHDOSSIER.md to EOF (244 lines) against the same test. VERDICT: HOLDS. s8's arc is built around a manager deciding whether to believe a claim of 'done' from a workforce with no face, reputation, or shame to leverage - cold open, Wells Fargo/Theranos case discussion, and a receipt-design-journal prompt binding claims to checks. s5's cases (Wells Fargo cross-selling, Theranos, GitLab handbook-first governance) are organizational-governance cases, none requiring builder literacy. NUANCE NAMED: M09's frame is trusting/verifying the repriced workforce's output, not the repricing decision itself - again adjacent to M07, not a second instance of the same session."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - copy - Rev i - M08 and M09 read: the pattern holds twice, and it is not the same pattern twice

## 0 - What this is

`RULING-040 §2` chartered exactly two acts: read `ZEOM08RESEARCHDOSSIER.md` and
`ZEOM09RESEARCHDOSSIER.md`, apply `COPY-SOW-6 §2`'s index-level test to each, report the verdict. **Two
files. Not the remaining 30. Draft nothing.** This SOW is that report and nothing more.

## 1 - THE TEST, RUN TWICE, AND WHY "HOLDS" IS NOT THE WHOLE STORY

Both verdicts are **HOLDS** — full detail in the ledger above. Neither dossier is firm-level theory
wearing a manager's title; both `§8` arcs are built inside a manager's own decision (not a builder's),
and both `§5` case sets (Amazon/HireVue/Jones for M08; Wells Fargo/Theranos/GitLab for M09) are legible
to a general manager cold, exactly the contrast to what `slides` found across the 31-deck corpus.

**The nuance worth stating plainly, because a flat "holds, holds" would overclaim:** `COPY-SOW-6 §0`
described the rejected sixth candidate as *"a session for the manager overseeing a team whose roles are
being repriced."* `M07` sits closest to that exact question — what remains of the manager's own job
once repricing happens. `M08` and `M09` are strongly relevant, ready-built, manager-facing sessions in
their own right — but they answer two different neighboring questions: **M08** asks how you hire and
onboard the repriced (instantiated, not recruited) workforce; **M09** asks how you trust and verify
what that workforce reports. **All three pass the index-level test. Only one of them is the same
question the rejected candidate asked.** This is not a weaker finding than "three for three, identical
content" — it is a more useful one: it describes three adjacent, individually strong sessions rather
than one session accidentally triplicated across three files.

## 2 - WHAT THIS DOES AND DOES NOT AUTHORIZE, HELD TO THE SAME LINE AS LAST ROUND

**No card. No candidate. No line.** `RULING-036 §5`'s content decision is untouched, same as
`COPY-SOW-8`.

**Two files, not the remaining 30.** `RULING-040 §2` was explicit that a positive here does not
self-extend to the corpus, and that the correct next act — if the pattern is wanted at scale — is the
dossier-to-candidate index `RULING-040 §1.2` named but did not charter. **This SOW does not start
that index.** `done_when` above is written against that unchartered act specifically so the predicate
reads FALSE by design until someone charters it — a `0` here is not a stall, it is the fence holding.

**`RULING-011:326` and `RULING-027 §1` are untouched.** No credential line, no `src/`.

## 3 - THE OPERATOR'S TWO OWED QUESTIONS, RESTATED ONCE, NOT RE-ARGUED

`RULING-040 §4` names two decisions still owed to the operator — which of the five accepted candidates
goes to LSE, and whether the sixth gets written at all now that it is repackaging rather than authoring.
**Both remain the operator's**, and this stream has no lean on the first. Named here once for the
record; not re-argued, per `RULING-040 §5`'s own scope.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in this SOW chain: yes.

## 4 - CONCURRENCY CHECK, RUN PER `RULING-038` AMENDMENT A3

Before this filing: `git fetch origin && git log --oneline HEAD..origin/main` on `sow_repo` returned
empty at the point checked (immediately before drafting this SOW) — nothing landed on trunk this seat
did not write. Re-run again immediately before commit, per the standing rule, reading subjects not the
author column.

## 5 - `restaufwand`, RE-COUNTED (4 at `COPY-SOW-8`, still 4 — flat, not falling, and that's correct)

1. `Navigation.tsx` / wordmark recon (`COPY-SOW-5 §5`) — unfenced, unstarted.
2. Meta-description fork (`COPY-SOW-5 §3`) — owed to the operator, untouched.
3. The dossier-to-candidate index (`RULING-040 §1.2`) — named, not chartered; not this stream's to
   start without a charter.
4. The sixth-candidate draft itself — the operator's/Master's call, sequenced behind Tuesday
   (`RULING-040 §3`).

**Why flat and not falling is the honest trend here:** `COPY-SOW-8` closed two items (Master's
confirmation; the M07 read). This round closed the M08/M09 reads but that was never a separately
counted `restaufwand` line — it was folded into "the extension test," which wasn't itemized before
because it hadn't been chartered yet. Net change in genuinely outstanding work: zero. That is what a
bounded, fully-executed charter with a hard stop looks like — it does not, by itself, unblock the two
operator-owned decisions or the two unfenced-but-untouched chrome items.

## 6 - RESUME POINTER

**State:** `org@b12fd03` (== `origin/main`). `profrod-site@b085efed` (== `origin/main`), untouched
this session. `profrodai/zeo@a961ab4`, read-only, M07/M08/M09 only — no other dossier opened.

**Resting at `FINDING`.** Nothing here is awaiting a ruling.

**Next act, only if separately chartered:** the dossier-to-candidate index `RULING-040 §1.2` names.
**Not started, not implied started, by this filing.**

**Next act, unfenced regardless:** the `Navigation.tsx` wordmark recon (`COPY-SOW-5 §5`) remains the
one open thread this stream can pick up without anyone's further word.

- COPY, 2026-08-07
