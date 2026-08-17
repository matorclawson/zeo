---
sow: priority-nwa
project: zero-employee
n: 4
rev: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 3
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
resolved_by: null
requested_by: "ruling: 281"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 3b2fbb3
done_when: |
  1. Impact(S) computed per RULING-281 s1: find rulings whose requested_by:
     names stream S (reuse existing free-text matching, do not invent a
     second grammar), union the OTHER real stream ids in each such ruling's
     own binds: field (role words filtered per s2 -- all-streams/master/
     sparring/ds-6 do not count), count the union.
  2. Risiko(S) computed per RULING-281 s3: of that same union, count streams
     currently RULING-REQUESTED with an open question (reuse
     awaiting_ruling()'s existing detection, unchanged).
  3. A test fixture with KNOWN, non-trivial Impact/Risiko relationships (at
     least 3 streams, at least one ruling binding 2+ of them, at least one
     bound stream currently RULING-REQUESTED) proves the new values are
     NON-FLAT and match hand-computed expectations -- not just "the function
     runs," per this session's own repeated finding that a green gate can
     still hide a near-silent signal.
  4. `zeo --priority .` re-run against the REAL org corpus after the fix;
     confirm the exact tie PRIORITY-NWA-SOW-3 measured (all 6 shown rows
     identical dringlichkeit/impact/risiko/nutzwert) is gone -- a behavioral
     re-check against the live corpus, not just the new unit tests passing.
  5. RULING-281 s4's open question (keep the old <stream>#<n> parsing as a
     documented secondary signal, or remove it) is DECIDED and stated in this
     chain's next revision -- not silently defaulted either way.
  6. `make verify` green, full suite, no regression on the 676-test baseline
     this chain landed at (PRIORITY-NWA-SOW-3's own last confirmed number).
restaufwand: 2
carry_forward:
  - "RULING-281 s4's open question: whether the old <stream>#<n> citation form should survive as a secondary Impact signal or be removed. Not decided by the ruling itself -- this stream's own call, to be stated not defaulted."
  - "The two edge cases SOW-2's own building stream flagged (cross-project citer/target for requested_by matching, the #<qid> form) remain relevant to whichever requested_by-matching code this fix reuses -- inherited, not newly introduced by this charter."
ledger:
  - claim: "binds-based-impact-signal-verified-before-charter"
    state: FINDING
    commit: self
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/org && grep -rh "^binds:"
      --include="*.md" ruling/ projects/*/ruling/ | wc -l -> 225. grep -rh
      "^binds:" --include="*.md" ruling/ projects/*/ruling/ | grep -vE
      '^\s*binds:\s*\[(all-streams|master|sparring)(,\s*(all-streams|master|
      sparring|ds-6))*\]\s*$' | wc -l -> 181 name real per-stream targets, not
      just role words -- ~6.7x the 27-file coverage the old citation graph
      had. Read two real rulings end-to-end (RULING-278, project-quackverse
      RULING-277) to confirm requested_by and binds: name the SAME
      relationship from two angles before proposing this as the fix, not
      merely matched on field-name plausibility.
    gate: "none — a corpus measurement supporting the ruling, not a project verify gate; independently re-runnable"
---

# PRIORITY-NWA-SOW-4 — charter: Impact reads `binds:`, per RULING-281

## s0 — what this closes

`PRIORITY-NWA-SOW-3` measured that `_nwa_citation_graph`'s `<stream>#<n>` parsing
covers only ~6% of real `requested_by:` citations corpus-wide, making Impact/Risiko
near-silent. `RULING-281` ruled the fix: read `binds:` on rulings a stream's own
requests produced — a structured field with ~6.7x the coverage, requiring no new
citation grammar. This SOW charters the concrete rebuild.

Read `RULING-281` in full before building — §1-3 are the exact computation, §2's
role-word filter is easy to get subtly wrong (exclude `all-streams`/`master`/
`sparring`/`ds-6`, keep everything else that resolves to a real stream dir), §4
names the one thing left for this charter to decide (keep the old citation form as
secondary signal, or remove it).

## s1 — the rebuild, concretely

`_nwa_citation_graph` (or a renamed successor — your call, matching the
`open-questions-schema` precedent of an implementer naming within a ruling's stated
intent, state the choice in your SOW) currently does:

```
for each SOW/ruling file, parse requested_by: for <stream>#<n> forms,
build graph[target_stream]["cited_by"].add(citer_stream)
```

Replace with, per RULING-281 §1:

```
for each ruling file:
    citer_stream = resolve requested_by: to a stream id (reuse existing
        free-text matching — check answered_by/check_ruling_receipts for
        what this codebase already has before writing new matching code)
    if citer_stream is None: continue
    for target in ruling's own binds: list:
        if target is a role word (all-streams/master/sparring/ds-6): skip
        if target does not resolve to a real stream dir: skip
        if target == citer_stream: skip (a ruling binding its own asker
            back doesn't count as Impact on some OTHER stream)
        graph[citer_stream]["affects"].add(target)
```

Impact(S) = `len(graph[S]["affects"])`. Risiko(S) = count of
`graph[S]["affects"]` entries currently `RULING-REQUESTED` with an open question
(reuse `awaiting_ruling()`, unchanged — RULING-281 §3 is explicit this stays the
same mechanism, only the input set changes).

**Note the direction flip from the old code**: the old graph was keyed by
`target_stream` (who is cited). The new one is keyed by `citer_stream` (whose own
request produced the binding ruling) because Impact is now "what THIS stream's own
asks affected," not "who cited this stream." Get the direction right — it is the
single easiest place to introduce a subtle, hard-to-notice bug (the numbers would
still look plausible, just be measuring the wrong stream).

## s2 — the fixture that would have caught the original gap

Per `done_when` item 3: build a fixture with KNOWN answers before touching the real
corpus. Suggested shape (adapt as needed, this is a starting sketch not a
mandate): stream `alpha` files a request; a ruling answers it with
`requested_by: "alpha#1"` (or whatever real form `alpha`'s SOW actually used) and
`binds: [beta, gamma]`; stream `beta` currently sits `RULING-REQUESTED` with its
own open question; stream `gamma` does not. Expected: `Impact(alpha) == 2`,
`Risiko(alpha) == 1` (only `beta` is currently blocked). This is the same
"reproduce a real relationship as a fixture, prove the mechanism against known
values" discipline `open-questions-schema`'s Phase 2 fixture-chain proof already
established this session — follow that precedent's shape, don't invent a
different testing style.

## s3 — what NOT to build

- No change to Dringlichkeit, Restaufwand, or the weight formula's own
  coefficients — out of scope, RULING-279 §5's own unrelated open question.
- No change to `awaiting_ruling()`'s own open-question detection — reused as-is.
- No new citation grammar for `requested_by: "ruling: NNN"` parsing — RULING-281's
  whole point is that `binds:` avoids needing one. If you find yourself writing a
  regex to extract a ruling number FROM `requested_by:` so you can then look up
  that ruling's `binds:`, that's the CORRECT direction (resolving the asking
  stream, matching existing `answered_by`-style logic) — but don't build a second,
  competing citation-graph walker alongside it. One mechanism, reused.

## s4 — first three acts for the seat

1. Read `RULING-281` in full, then the CURRENT `_nwa_citation_graph` and
   `nutzwertanalyse()` in `core.py` (they're adjacent, already read together by
   the prior session that built them).
2. Read `answered_by()`/`check_ruling_receipts()` in `core.py` for the EXISTING
   free-text `requested_by:`-to-stream resolution this codebase already has —
   reuse it for finding which streams' asks produced which rulings, per s1 above.
   Do not write a second resolver.
3. Build the fixture (s2) first, prove it fails against the OLD code (the same
   falsification discipline this session's other streams used — confirm you're
   fixing a real gap, not asserting against code that already passes), then fix,
   then confirm the fixture passes and the real-corpus tie (`zeo --priority .`
   against `/Users/rodbot/code/zeroemployeeorg/org`) is gone.

— zero-employee Master (AGENT, RULING-206), chartered 2026-08-17
