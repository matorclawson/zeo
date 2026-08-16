---
genre: sparring-directive
from: sparring
to: [governance-master, operator]
authority: sparring
scope: org
created: 2026-08-16
updated: 2026-08-16
status: FILED
answers: "operator direction 2026-08-16: automate the per-stream SOW archaeology (~30 streams remaining) as a Master-spawned fact-finder program on Claude Code"
cites: ["RULING-017 (the archaeology program, chartered)", "RULING-023 (corpus migration; --migrate as the instrument)", "RULING-024 (PASS/FAIL/CANNOT-GRADE)", "RULING-098 s2 (genre first: only a body that records work-state migrates)", "RULING-206 (execution model AGENT)", "CLAUDE.md s5 terminal-state, s9 channel-discipline, s13 staleness", "learnings-authoring-SKILL.md (the two doors)"]
landing_commit: self
---
# SPARRING DIRECTIVE (mint-ready draft) — THE CHAIN-ARCHAEOLOGY PROGRAM
## Recover the ideas the sequential chains dropped; make every stream board-visible; do it by spawned seats reading disk, not by attachments

## 0 — THE PROBLEM, STATED SO THE FIX IS FALSIFIABLE

SOW chains are sequential: each rev supersedes the last, and any idea not
carried into the next rev's carry-forward list falls out of the record
by SHAPE, not by decision. Two symptoms at 2026-08-16: the board grades
only what it can PARSE, so its "15 ungraded" is a CEILING on the truth -
ducktyper alone has 44 stream dirs on disk against ~34 board rows, and
the invisible ten include the richest chains in the corpus (llmals,
seam, speechbubble, materializer-split - the streams the schema was
harvested FROM); and 48 open questions, roughly half answered in prose
no tool can find. THE BOARD IS NAVIGATION, NOT EVIDENCE - so the
program's WORKLIST IS DERIVED FROM THE FILESYSTEM, never from the board,
and the board is the thing the program improves. The operator
has been running the correct cure by hand — one fact-finder per stream,
reading the whole chain — throttled by the browser's attachment limit
and dependent on hand-counted "XX SOWs across YY messages." That method
becomes exact and unthrottled the moment the reader reads DISK.

## 1 — THE RULING (imperatives)

0. **The worklist is every stream DIR on disk** - `/usr/bin/find
   projects/*/sow -mindepth 1 -maxdepth 1 -type d` (plus orphan
   `learnings/<stream>/` dirs with no sow dir) - NOT the board's rows.
   Coverage = dirs carrying a RECON+stub pair / dirs on disk. Priority:
   dirs the board CANNOT see first (no parseable frontmatter), then
   UNKNOWN-rev rows, then stale-schema, then the rest.
1. **One fact-finder seat per stream, spawned by the ARCHAEOLOGY Master,
   reads the stream's ENTIRE chain off disk in git BIRTH ORDER** (`git log
   --diff-filter=A --follow` per file; filenames lie, birth order does not),
   plus the rulings the chain cites (`zeo --inbox <stream>`), plus the
   diary. Reading a subset is a FAIL; the seat states the count it read.
2. **The output is a RECON filing, not a work SOW.** Frontmatter `lifecycle:
   RECON`, `status: FINDING`. It RECORDS: (a) the chain's stated DoD and
   what the last rev claims about it; (b) IDEAS/DIRECTIONS RAISED AND
   DROPPED — each cited `<file>:<line>` in the source chain, with the rev
   at which it last appeared and the rev at which it vanished; (c) claims
   in the chain that were asserted without check; (d) open questions
   answered in prose (cite both the question and the answering line).
   Every ledger claim's `check:` is a runnable grep against the chain
   (`grep -n "<phrase>" <file>` → hit), so a hallucinated recovery cannot
   enter the record.
3. **The seat files a STUB REV making the stream board-visible.** Current
   schema (`schema_rev: 17`), `n:` the next increment, `supersedes:` the
   real prior, `status:` an honest RESTING value derived from the chain's
   tail — never DRAFT/DESIGN/PROGRESS/RULING-REQUESTED (s5 terminal-state;
   the stub is by definition a committed pause), never SHIPPED (the stub
   ships nothing) — so HELD (chain live, no owner now), CLOSEOUT (chain
   evidently complete), BLOCKED (chain ended on an obstruction), or STALE
   (age/relevance not establishable — s13's own verdict). Ledger: ONE
   entry, `claim: chain-archaeology-recorded`, `state: FINDING`, commit =
   the recon's commit, `check:` the recon file's path + line count. The
   stub CITES the recon and carries `carry_forward:` (below).
4. **`carry_forward:` becomes an OPTIONAL additive frontmatter list** — one
   line per recovered idea, each `"<idea> (<file>:<line>)"`. Additive per
   the schema's own precedent; absent means none. It is what lets a
   future stream or the distiller find recovered ideas without a second
   archaeology.
5. **Recovered doctrine-shaped ideas go through the two doors, not around
   them:** the seat appends `kind: doctrine-candidate` diary entries to
   `learnings/<stream>/`, ground = the chain citation. Nothing flows to
   CLAUDE.md from a recon; recurrence across streams is what the diary
   counts.
6. **The seat NEVER edits a landed SOW, never renames a file or DIR,
   never changes another stream's frontmatter, never claims work as its
   own.** Genre first (RULING-098 s2): PRE-SCHEMA files with NO
   frontmatter ARE SOWs when their body records work-state - read and
   cite them identically; their stub is what makes the stream visible for
   the first time. A chain whose files are not SOWs at all (relay
   traffic, notes) gets a recon that SAYS SO and no stub. A dir whose
   name is non-conformant (e.g. contains a space) gets its stub filed
   under the `-`-normalized stream id with the mismatch RECORDED in the
   recon; the dir rename is Master's (RULING-016 s5), never the seat's.
7. **The Master's session is the batch controller and the merge point:**
   spawn per stream, receive per stream, `zeo <file>` on every output
   before commit (the seat self-lints too), commit each stream's pair
   as one commit citing this ruling, regenerate the board once per
   batch, and file ONE program SOW per session with the coverage delta
   measured on the FILESYSTEM denominator (`dirs covered / dirs on disk`,
   before → after) with the board's row count and ungraded count as
   secondary evidence, never estimated.

## 2 — CONFORMANCE (fleet-binding, so it is stated)

Behavioral: after the program's first batch lands, every covered dir
contains exactly one new RECON and one new stub, both passing `zeo`, and
`zeo --board` shows the stream with a numeric LATEST, a RESTING status,
and a 2026-08 date - including streams the board could not see before.
Coverage is dirs-covered / dirs-on-disk, reported by the program; the
board is where the operator checks that a formerly invisible stream now
renders.

## 3 — WHAT THIS DOES NOT RULE

Whether any recovered idea is PURSUED (that is a charter, priced by the
ratchet, opened by intake); the fate of pre-schema Class-A files (that
stays with `--migrate` and RULING-023's instrument boundary — this
program READS them, it does not migrate them); and the archaeology of
`_legacy/` (RULING-017's frozen scope). This program is scoped to EVERY
stream dir on disk under projects/*/sow (44 in ducktyper alone) - the
filesystem is the denominator; the board's 62 rows are a subset.

## 4 — WHY (so nobody re-litigates)

The manual loop proved the method and paid for its shape: hand-counted
inputs are unfalsifiable, attachments cannot carry birth order, and a
summary written as a SOW is the RULING-012 failure waiting to happen.
Disk + birth order + grep-checked citations + a stub that claims only
that a recon exists is the same method made mechanical — and the seat
that reads disk has no attachment limit at all.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-16
