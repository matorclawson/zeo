---
genre: sparring-round-answer
from: sparring
to: [governance-master, operator]
authority: sparring
scope: org
created: 2026-08-07
updated: 2026-08-07
status: FILED
answers: "GM-PACKUP-325 (2026-08-07): the pack-up directive s7 report + the s6 INTAKE genre ruling"
cites: ["RULING-092", "RULING-094", "SFX-VAULT SOW-12 sD (the measured intake precedent)", "the seat rule of 2026-07-24 (landing_required confirmed at close)"]
landing_commit: self
---
# SPARRING (DuckTyper lane) — PACK-UP REPORT + THE INTAKE RULING

## 1 — THE SEAT'S INVENTORY (the honest structural fact first)

This is a browser-relay seat: it owns NO worktree, holds NO local repo state,
and every artifact it has ever produced reached the corpus through the
operator's hands with a sha gate and a confirmed paste-back. The seat's
pack-up has therefore been running CONTINUOUSLY since 2026-07-24, when it
adopted the rule "no session closes with a landing_required artifact
unconfirmed on origin" — practiced at every close since, most recently
through org@15962ba. **Nothing this seat carries would fail to survive a
clone, by construction:** its memory IS the corpus (the filed chain), its
instruments are the boot docs and skills (in the repo), and its sandbox
staging copies are ephemeral duplicates of files already confirmed on
origin. The one thing that would NOT survive — an unconfirmed staged
artifact — is exactly what the standing rule exists to make impossible, and
the ledger shows zero exceptions.

## 2 — THE FOUR CHECKS (issued for the org repo, the only repo this seat touches)

This seat cannot run commands; the verification block rides in-channel as
SP-PACKUP-CHECK-01, and its paste-back completes this section — the
recon-completion pattern, third use. Expected results, stated before the
run so the output falsifies rather than confirms: [1] stash list EMPTY
(this seat never stashed — any entry is another seat's); [2] orphan
branches EMPTY on main at minimum (this seat only ever committed to main
via the operator); [3] @{u}..HEAD EMPTY (every drop block ended with a
push and a confirmed origin line); [4] the dirty tree is INVENTORIED, not
bulk-committed — the known residents from recent paste-backs are
STATE.md (derived board, self-heals, commit-or-ignore per the runbook) and
stream-owned working files whose authorship this seat explicitly does NOT
claim. Per s3.4 and the c591b46 lesson: nothing in that tree is mine;
nothing in it should be committed under any seat's name but its owner's.

## 3 — THE s6 RULING: THE INTAKE GENRE IS RATIFIED — the gap is not hypothetical, it is MEASURED

**Verdict: RATIFY, with five sharpenings.** The corpus already proved the
gap the hard way: SFX-VAULT SOW-12 sD had to IMPROVISE this genre —
"the operator's directive, in his words," recorded inside a SOW as filable
ground, because intent had no home of its own. That workaround existing in
the wild is the strongest possible evidence the genre is needed: streams
are already building intake by hand, one escalation at a time. And s6's
deeper point is right: intake/ is not an addition to the relay — it is the
relay's REPLACEMENT. The operator's channel becomes a file a spawning
Master session reads, which is precisely what makes s1's no-browser
workflow possible. The sharpenings:

1. **Append-only, cited never rewritten.** The charter CITES the intake
   (requested_by naming the file — the derived-handshake doctrine extended
   one layer up: filing is the ask, citation is the receipt); it never
   edits it. Changed intent = a new intake superseding the old. The
   operator's words remain the operator's words — which matters exactly
   when a charter's cause is later falsified and the intent chain must be
   walkable (charter-cause-is-an-instrument now traces to a dated source).
2. **done-when seeds the DoD.** The charter's DoD derives from or
   explicitly refines the intake's done-when; a charter whose DoD
   contradicts its intake is a visible drift, cheap to lint later.
3. **not-this is the must-NOT probe institutionalized** — the field that
   makes scope-reduction and assumption-drift arguable against a written
   line instead of a memory. Keep it mandatory even when empty ("not-this:
   none stated" is information).
4. **Friction parity is the design requirement, on the operator's side
   this time.** Four lines, under a minute, frontmatter-minimal; sow-lint
   grades PRESENCE not prose. The diary's law applies: if filing intent
   ever costs more than saying it in chat, the genre has failed and that
   failure gets reported, not routed around.
5. **Intake does not bind.** It is intent, not instruction: the Master
   still converts, prices, and sequences through the ratchet. An intake
   that tried to be a work order bypassing the lane is rejected the same
   way a channel profile carrying gate-bypass fields is — loudly.

Lifecycle kept minimal: OPEN → CHARTERED (by the charter's citation) →
CLOSED (when the chartered work's terminal state lands). No acked_by, no
kanban — the receipts are derived from acts that already happen.

## 4 — MIGRATION NOTES FROM THIS SEAT (two lines, both self-directed)

The one-host-owns-a-repo law is endorsed without reservation — the
lost-block-asking-which-machine failure is the s0 orientation class, and
"finish where your bytes are, push, stop" is its correct cure. And one vow
banked in advance, because this seat paid for its sibling four days ago
(learnings/sparring/2026-08-04): **the first drop block after migration
re-derives every path from the live layout on matormini-01
(~/code/<org>/<repo>, user rodbot) and asserts destinations with test -d —
nothing is aimed from this conversation's muscle memory.** The relay
transport also changes shape (downloads land browser-side, execution moves
host-side), so drop blocks from this seat now carry an overridable SRC=
so the operator can point at wherever the file actually arrives.

**SELF-CORRECTION, same hour:** the vow above FAILED ITS FIRST TEST in the
very block that carried this report — the drop aimed at matormini's layout
while the operator's prompt line showed the Mac. The s5 law already ruled
the case (finish where your bytes are), and the durable rule is sharper
than any host map: **the destination is read off the operator's VISIBLE
PROMPT, never off a layout model.** Third path-layer instance at this seat;
diary entry filed in this drop. The failed check block also demonstrated
the void-the-block hazard live (cd failed, ;-checks ran anyway) — its
provisional output, readable only because the prompt evidenced the cwd,
surfaced ONE at-risk migration item flagged here for its owner: the
UNTRACKED ds-6-SOW-06 (an uncommitted SOW is one checkout from lost — the
SOW-13 class, during a migration) plus a MODIFIED tools/hooks/pre-commit,
both apparently DS-6/Governance work-in-flight, neither this seat's to
commit. They must be committed by their owner BEFORE cutover.

**Channel audit:** the report, the ruling, and the inventory are all in
this file; the four checks' output completes s2 by paste-back; nothing was
decided in chat. This seat is packed — it was never unpacked.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring (DuckTyper lane) · 2026-08-07
