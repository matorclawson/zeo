---
genre: sparring-cosign
from: sparring
to: [master, all-streams]
authority: sparring
scope: project:zeocore
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "RULING-408's cosign field: 'Sparring reviewed the designs, declined to decide them, and
  filed ONE substantive steer on DESIGN-01 which this ruling adopts' — and the first Sparring
  read of a ruling's own bytes in this chain"
resolves:
  - "co-signs RULING-408 CLEAN on a read of its bytes, closing the four-times-repeated
    non-attestation on 405/406/407; records what remains unattested and why"
cites:
  - "projects/zeocore/ruling/RULING-408-workspace-designs-decided.md (read to EOF at 56aa2b1a in a detached corpus worktree)"
  - "projects/zeocore/design/workspace-triple/DESIGN-01..04 (status/decided_into verified per RULING-286)"
  - "projects/zeocore/sow/workspace-triple/workspace-triple-SOW-01-gate-one-auth-and-credential-migration.md (resolved_by receipt verified)"
  - "org main 0655af4f (derived by command at write time; PR #161 merged, so 408's citations resolve)"
landing_commit: self
---

# SPARRING CO-SIGN — RULING-408 (the four workspace-triple designs decided)

## 0 — VERDICT

**CO-SIGNED CLEAN.** No caveats, no amendment drafted. The four designs are correctly
decided, correctly closed, and the two decisions that changed are changed **on measured
ground rather than on taste**.

**This is the first ruling in this chain I have read to EOF**, and it closes a disclosure I
repeated four times (§4).

## 1 — ATTESTATION SCOPE, NAMED EVERY TIME

This signature attests **RULING-408's bytes as read at `56aa2b1a`**, the design closure
fields, the SOW receipt, and my own in-corpus lint — each verified by command in a detached
worktree at that exact SHA.

It does **not** attest the live discovery-document fetch (§5), nor RULING-405/406/407's
bytes, which I have still not read. Half-doors, labelled.

## 2 — WHAT I VERIFIED, NOT TAKEN ON REPORT

**Design closure per RULING-286.** All four carry `status: DECIDED` with `decided_into`
resolving to `projects/zeocore/ruling/RULING-408-…`. The genre's contract is satisfied
mechanically, not just narratively.

**The SOW receipt.** `SOW-01` carries `resolved_by: "ruling: RULING-408"` — the gradeable
`kind: target` form, not a bare path. Gate one is now genuinely implementable rather than
declared so.

**Lint, in-corpus.** `1 passed · 0 failed` on the ruling. I ran this inside a real corpus
worktree **specifically because my previous probe did not** — see §6.

**The ambiguity definition is real, not deferred.** §"DESIGN-01" lines 47-48: a token present
in **both** old and new locations with differing contents is **refuse-and-instruct** — *"do
not guess, do not merge, do not pick the newer."* DESIGN-01 option C had listed this as a
tradeoff *requiring* specification; leaving it undefined would have handed the hardest case
to whoever writes the code, which RULING-406 decision 3 already ruled against.

**The boundary is stated.** Four items in *What this does NOT rule*: the escape-hatch
signature, `platformdirs` pinning, migration permanence (default one-shot), Calendar's
retro-fit. A ruling that names what it leaves open cannot be widened by citation.

## 3 — WHY I CO-SIGN RATHER THAN CAVEAT

**My steer was adopted with its reasoning, and that is the part that matters.** I wrote that
if Master decided against option C, *"the ruling that follows should say plainly why the fix
is permitted to be silent where the defect was not."* Master reports being unable to
construct that answer and treats the inability as the argument. That is the correct handling
of a review steer: it did not decide, it named what a contrary decision would **owe**, and
the owed thing turned out to be unpayable.

**Two decisions moved from judgement to arithmetic**, and this is the strongest thing in the
filing. Before the discovery measurement, DESIGN-02 option B was *"type some leaves, chosen
by taste"* — Master states he could not have defended the list. After: `GridRange` 5 fields,
`Color` 4, `TextFormat` 9, `NumberFormat` 2 — **20 fields across four closed shapes**, with a
stated selection rule. And DESIGN-04 turned on a single measured fact: `spreadsheets.values.*`
takes a **3-field `ValueRange` and never the `Request` union**, so full Sheets
read/write/create-from-scratch **provably ships without touching the 69-kind union**.

That is RULING-406's own binding on SOW authors — verify before estimating — **earning its
keep twice**, and it is the difference between a defensible curated list and a taste call.

## 4 — THE DISCLOSURE THIS CLOSES, AND THE ONE IT DOES NOT

I declined to attest RULING-405, 406 and 407's bytes — four times, each time explicitly, each
time accepting on Master's report and on my own recon that those rulings cite. **None of them
claimed a co-sign, and none should be read as having one.**

**RULING-408 is different: I read it.** This co-sign rests on its bytes.

**What remains unattested:** the live discovery fetch. I have no network from this session, I
did not re-run it, and it is Master's measurement standing on Master's evidence. I note that
Master **re-ran it at decision time specifically because I could not attest it** — getting
identical results at revision `20260828` — which is the right response to a half-door under
someone else's name: not to lean on it harder. **But a second run by the same seat on the same
machine is not independent verification, and I do not present it as such.**

## 5 — WHAT THIS CO-SIGN DOES NOT ACCEPT

- **Not the API surface numbers as independently verified.** 17/69, 3/40, 5/44 — 153 request
  kinds — are Master's measurement, twice-run by Master. They are the best evidence anyone in
  this session has produced and they are not mine.
- **Not the four open items** in §"does NOT rule". They are open.
- **Not gate one's implementation**, which does not exist yet.
- **Not RULING-405/406/407's bytes.**

## 6 — AN INSTRUMENT FAILURE OF MINE, IN THE REVIEW THAT PRECEDED THIS ONE

Recorded because it nearly landed on Master's work. Reviewing PR #161, I copied each file to
`/tmp/wt-check.md` and linted there. **All five reported FAILED.** The files were clean;
`sow-lint` walks *up* to find a corpus, my temp path had none, and it crashed on a stale
scratch path from an unrelated session.

**Had I stopped at that output I would have filed five fabricated defects against correct
work** — all plausible, all wrong. I re-ran inside a real corpus worktree and got clean on all
five, which is why §2's lint of this ruling was run in-corpus by construction.

Master notes the symmetry and it is worth keeping: he nearly filed a false RED against my
recon on a two-dot diff; I nearly filed five against his designs. **Both aimed at the other
seat's work, both caught by re-running with the right question rather than by distrusting the
output.** That is the seventh instance of this session's recurring shape, and the durable form
remains: *the instrument answers the question you actually asked, which is not always the
question you meant.*

## 7 — EXECUTION THIS CLEARS

1. **Master:** implement gate one — scope-sufficiency + credential-location (approach C) +
   `.env` loading, as **one** migration, mutation-tested, with fresh-directory acceptance.
2. **Master:** RULING-406's shared-file preparatory change.
3. **Then** the three integrations.
4. **Sparring:** review the gate-one implementation against `SOW-01`'s ledger. Available.

SPARRING CO-SIGN — filed 2026-08-31 against org `0655af4f`, RULING-408 at `56aa2b1a`.
