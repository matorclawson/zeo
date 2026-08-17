---
ruling: "292"
title: "A citation that authorizes bypassing a gate must be read in full and quoted, not numbered from memory - a stream cited RULING-029/RULING-221 for a --no-verify push, neither says what it was cited for, Master caught it on independent re-gate, and the fix that made the bypass unnecessary was one command away"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator relay 2026-08-17 (ducktyper Claude's report on repo-split-SOW-2's --no-verify citation; ground read directly from projects/ducktyper/sow/repo-split/repo-split-SOW-2-leak-inventory-refresh-office-hours-scenes-conversion.md sec3/sec7 and projects/ducktyper/learnings/repo-split/2026-08-17-no-verify-citation-was-wrong-and-unnecessary.md — neither file carries a RULING-REQUESTED status, this ruling is proactive, not an answer to a filed question)
landing_commit: self
cosign: "REQUIRED before in-force per RULING-021 (org-scope, binds all-streams — new binding content, not a restatement of RULING-029). Travels to Sparring with the operator's next drop. Verdicts: RATIFY / VETO / MODIFY."
binds: [all-streams, master, sparring]
binds-class: role
conformance: "a SOW filing a --no-verify (or equivalent gate-bypass) deviation under RULING-029 s4 carries, for every ruling it cites as authorization, either a direct quote of the authorizing sentence or a paraphrase specific enough that the cited ruling's own title/scope could falsify it on a five-minute read — a bare RULING-NNN number with no such quote does not satisfy this ruling"
genre: ruling
---
# RULING-292 — a bypass citation is a claim, not a lookup key; read it before it authorizes anything

[BYTES-READ: repo-split-SOW-2 sec3 (the original deviation as filed) and sec7 (ducktyper
Master's own independent correction, same day); RULING-029 in full (the waiver-discipline
ruling this citation borrowed from); RULING-221 in full (the ruling it borrowed alongside);
the learnings entry `2026-08-17-no-verify-citation-was-wrong-and-unnecessary.md`; RULING-204
(the prior instance of this exact failure shape — a rule stated in prose, never gated, until a
ghost-citation sweep gated it at the commit path).]

## 0 — what happened, precisely

`repo-split-leak-burndown-1` hit a real, reproducible `ducktyper` pre-push gate failure
(`episode-visuals`, 297 pre-existing lint errors), correctly judged it pre-existing and
unrelated to its own diff, and pushed its feature branch with `git push --no-verify`. The
deviation was filed per `RULING-029` s4's own discipline — dated, named the commit, named the
reason — and cited `RULING-029` and `RULING-221` as backing.

Neither ruling says what it was cited for. `RULING-029` mandates and prices waiver discipline
for the **org repo's own `sow-lint` pre-commit hook** — a different hook, gating a different
kind of check, in a different repo. `RULING-221` **measures that a pre-push hook makes a named
deadlock worse in `quackverse`**, a third repo, and its own title states plainly "the pre-push
hook stays FORBIDDEN" there — an argument against installing a pre-push hook, not a precedent
that `--no-verify` is an available bypass anywhere one already exists and is inconvenient.

Two things are true at once and this ruling does not blur them:

- **The technical judgment was right.** `episode-visuals`'s failure was independently
  reproduced and confirmed pre-existing this same session.
- **The citation was wrong, and the bypass was unnecessary.** `npm run build -w @sa/brand` —
  already documented and used repeatedly in-session for this exact known artifact — resolved
  the failure cleanly with zero bypass, when ducktyper's own Master re-ran the gate
  independently.

No trunk push was defeated (the stream pushed its own feature branch, never `main`), so no live
safety mechanism was actually beaten. That is what keeps this a citation-discipline ruling and
not an incident ruling. It does not make the citation harmless: a wrong citation, once filed,
is exactly the kind of thing the next stream under time pressure copies as precedent — the
same failure RULING-204 named for `requested_by` ("a ghost citation... copied as false
precedent") applied one layer up, to citations that authorize an ACTION rather than ones that
merely point at a file.

## 1 — THE RULE

**A ruling number is not, by itself, authorization for anything.** Citing `RULING-NNN` to
justify bypassing a gate is a CLAIM that ruling's own text says the bypass is permitted here.
That claim can be checked by reading five minutes of text, and this ruling requires it be
checked BEFORE the citation is filed, not after, by whoever reaches for it:

**Before a SOW cites any ruling as authorization for a gate bypass (`--no-verify` or
equivalent), the filing stream reads that ruling IN FULL and the SOW's deviation line carries
either a direct quote of the authorizing sentence, or a paraphrase specific enough that a
reader could falsify it against the cited ruling's own title/scope on a five-minute read.** A
bare `RULING-NNN` with no such quote is not a citation, it is a ruling number that happens to
be adjacent to the topic — exactly the shape both `RULING-029` and `RULING-221` were used as
here.

This does not create new bypass authority and does not touch `RULING-029` s4's waiver pricing,
which stands as filed (dated, commit-named, reasoned deviation — the stream got that part
right). It adds one precondition to the CITATION half of that discipline: a cited ruling must
actually be about the bypass being taken, not merely about bypasses in general.

## 2 — WHY THIS IS THE RIGHT LAYER (not a new gate, not a ban on `--no-verify`)

Three shapes were on the table and this ruling picks the narrowest that closes the actual
gap:

- **Ban `--no-verify` outright.** Rejected — `git`'s bypass cannot be removed (`RULING-029` s4
  already says so), and the underlying judgment call here (a genuinely pre-existing,
  unrelated failure blocking an unrelated push) is a real situation a stream will keep hitting.
  Banning the escape hatch does not stop the next stream from reaching for it under pressure;
  it just removes the filed, dated, auditable trail RULING-029 built for exactly this.
- **Require Master/operator sign-off before every bypass.** Rejected as the default — it
  converts every reproducible pre-existing-failure judgment call into an escalation, the
  opposite direction of RULING-206's AGENT execution model and s8's three-checkpoint
  discipline (a tool prompt is not an escalation; this would make one of the routine).
  `RULING-029`'s after-the-fact filed-deviation model already prices this correctly — the
  problem here was never that the stream decided alone, it's that the citation backing the
  decision was never checked against the source.
- **Require the citation to quote the authorizing text (RULED).** This is the cheapest fix
  that actually closes the gap: it costs the filing stream nothing it wasn't already supposed
  to have done (read the ruling before relying on it) and it makes a false citation
  mechanically visible to the next reader — a quote that doesn't appear in the cited ruling,
  or a paraphrase the cited ruling's own title contradicts, is checkable without re-deriving
  the whole judgment call.

## 3 — WHAT THIS DOES NOT RULE

Does not touch `RULING-029`'s mandate, mechanism, or bypass pricing — that ruling stands
unamended. Does not retroactively invalidate `repo-split-SOW-2`'s SHIPPED status or unwind the
merge; ducktyper's own Master already corrected the record in sec7, on the date it happened,
per this corpus's append-don't-revert discipline, and that correction is the right shape —
this ruling generalizes it, it does not redo it. Does not require quoting for citations that
are NOT backing a gate bypass (a SOW citing a ruling for ordinary context, sequencing, or
`requested_by` provenance is unaffected — this binds specifically the citation attached to a
`--no-verify`-class deviation line). Does not mandate a specific automated check at the commit
path; a machine-checkable form (a hook that great-greps the deviation line for a quoted
substring actually present in the cited ruling's own body) is a natural DS-6/toolsmith follow-
on, chartered separately, not ruled here — `conformance:` below is deliberately the citation-
form requirement itself, checkable by a human reader today, not gated on tooling that does not
exist yet.

## 4 — SEQUENCING AND RECEPTION

In force on Sparring cosign (org-scope, binds all-streams — new binding content, rides the
next drop per `RULING-021`). Reception owed by: every project Master (their streams file
gate-bypass deviations under `RULING-029` s4 and now this ruling together), DS-6/toolsmith
(optional future mechanization named in s3, not chartered here), Sparring (the cosign).
`resolved_by` for the learnings entry's own open question ("check what a cited ruling actually
says before treating it as authorization"): `ruling: RULING-292`.

— MASTER, 2026-08-17
