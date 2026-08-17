# TOOL RUNBOOK — sow-lint, by WORKFLOW not by flag

> **Teaches CLAUDE.md Rev 17 · sow-lint 0.23.0 · synced 2026-08-02.** FIXED-NAME INDEX (§5
> exception). If canonical is past Rev 17 or `sow-lint --help` names a verb absent below, treat
> this as STALE and re-sync. Organised by the QUESTION YOU HAVE, because a flag list tells you
> what exists and a runbook tells you what to do.

**The tool is a uv tool on PATH. No repo, no cd, no flags to find it.** It walks UP from any path
to `claude-md/CLAUDE.md`. Relative paths work; so do absolute.

**THE ONE RULE ACROSS EVERY MUTATING VERB: the tool writes, it NEVER commits.** You read the diff
and decide. A tool that commits its own mutation removes the only human check this relay has.

---

## "Am I about to file something? Is it conformant?" — EVERY ROLE, BEFORE EVERY FILING

```
sow-lint <path-to-your-sow>
```
Binding (§5 SELF-LINT-BEFORE-YOU-FILE). Exit 1 = do not file. The pre-commit hook enforces it
anyway, so skipping only means finding out later. It grades the governance docs' currency FIRST,
so a stale skill tells you before you read a word.

## "Where do I file, and what is my next n?" - EVERY STREAM, FIRST ACT

```
sow-lint --locate <your-stream>
```
Prints, DERIVED FROM DISK: your project, your chain dir (absolute), the chain TAIL with
its n/rev/status/seat, **your next `n` and what it supersedes**, your declared `sow:`
field, and your diary path. **A SPAWN MESSAGE THAT DISAGREES WITH THIS IS WRONG.**
PAID: a spawn named two different chain dirs and two different tails for one seat; the
stream refused to derive an `n:` from it, correctly. the org repo holds the whole GitHub org
and each project is a repo, so paths MOVE - nothing about your location is hand-carried.
Two dirs with your stream name is reported AMBIGUOUS and never resolved: a human rules
that, a tool does not pick.

## "Am I waiting on anything? Did anyone rule for me? What binds me that I never asked about?" — STREAMS

```
sow-lint --inbox <your-stream>
```
Prints YOUR open questions and the rulings that ANSWERED them. Run it at spawn, before you
assume a fence is still up. **An open question fences ONE DIRECTION; it does not halt you** —
go work elsewhere, but not in the fenced direction. When your answer lands, your next SOW cites
`RULING-NNN` and that citation IS the receipt.

**Also prints a BINDING RULINGS section (added after a real gap MEASURED at ducktyper-ai/org,
2026-08-17):** every ACTIVE/AMENDED ruling whose `binds:` names this stream directly OR via the
`all-streams` roster — **whether or not this stream ever asked a question.** Everything above
that section answers "what did I ask and did it get answered"; this section answers "what binds
me that I never asked about" — a PROACTIVE fleet-binding ruling (Master rules something,
nobody asked) has no `requested_by` naming a given stream at all, and was previously invisible
to that stream's inbox by construction, no matter how binding it actually was. Same receipt
doctrine as everywhere else in this corpus: NOT-YET-CITED flips to ACKNOWLEDGED the moment this
stream cites the ruling back in a later SOW — no new ack field, citation is still the receipt.

## "Who needs me today?" — MASTER

```
sow-lint --triage [path]
```
Six buckets: NEEDS MASTER (a ruling is owed, with each open question and its date) · NEEDS A
SUCCESSOR (ruled, maybe unread) · PAUSED · BLOCKED · **DARK** (the migration burn-down meter,
RULING-060 §2.2) · RESTING. Read DARK as ROWS, not files: it counts unknown-rev streams +
pre-schema dirs + flat files. For the file denominator see RULING-098 §1 — **135, split**.

## "Is the board stale?" — ANY ROLE

```
sow-lint --board [path]
```
Regenerates `STATE.md` WHOLE from every SOW's frontmatter, so a hand-edit self-heals. **It writes
a tracked file, so your tree goes dirty** — commit it, or the next guarded script refuses.
**THE BOARD IS NAVIGATION, NOT EVIDENCE.** No SOW or ruling may cite a board row as proof.

## "This stream's filenames are non-conformant" — MASTER

```
sow-lint --promote <stream-dir>                      # DRY RUN. writes NOTHING.
sow-lint --promote <stream-dir> --apply --limit 3    # mutate three, then read the diff
sow-lint --promote <stream-dir> --apply              # the rest
```
The dry run prints, per file: the assigned `n` (git BIRTH order, not the clock), the target name,
the `predecessor` chain, which files KEEP their names, which are EXCLUDED as non-SOW genres, and
the **CITATION IMPACT** — how many references would go stale.
**Read the citation impact before applying.** Those references often live in landed rulings'
`requested_by`, which is IMMUTABLE (RULING-004). `--promote` therefore does NOT rewrite them:
`legacy_name:` is the bridge (RULING-093 §4), keeping the old name grep-resolvable.
It renames with `git mv` so `--follow` keeps each file's birth. Collisions are REPORTED and
NEVER resolved. **A file whose name already grades is left alone** — cosmetic conformance does
not justify touching a landed record.

## "Files are missing `project:`" — MASTER

```
sow-lint --backfill-project <corpus-root>            # plan only
sow-lint --backfill-project <corpus-root> --apply    # one derived line per file
```
`project:` is DERIVED FROM THE PATH — no model, no rename, no citation touched. Files whose path
yields no project are reported UNRESOLVED and **never guessed**. Class-A files (no frontmatter
at all) are skipped: that is `--migrate`'s job.

## "Is an inherited corpus still current?" — MASTER / SPARRING

```
sow-lint --resync-check <upstream-root> [target-root]
```
Per doctrine file: **CURRENT · STALE** (with both hashes) **· SKIP · MISSING-UPSTREAM**.
`SKIP` is the load-bearing verdict: a file with no `UPSTREAM-SHA:` marker is LOCALLY AUTHORED and
is never re-derived — a destroyed BOOT-SPARRING paid for that rule. When STALE:
```
bash <upstream>/tools/doctrine/resync-inherited-corpus.sh
```
Idempotent; on a current corpus it is a no-op.

## "A pre-schema file has no frontmatter" — THE MIGRATION

```
sow-lint --migrate <file>          # generate schema-16 frontmatter (the model synthesises)
sow-lint --migrate-check <file>    # grade it as the gate
```
`--model <tag>` names the CLAIMANT (default `gemma4:latest`). The claimant is never an
ORACLE (RULING-023): it PROPOSES frontmatter and `--migrate-check` is the only exit.
The BODY is never regenerated. **`--migrate` needs a claimant because it SYNTHESISES `status`
and `lifecycle` from prose. `--promote` synthesises nothing** — that boundary is why the rename
half needs no model at all. Genre first: only a file whose OWN BODY records work-state migrates
(RULING-098 §2), and each call names the body sentence that proved it.

---

## "Is ONE doc current?" / plumbing

```
sow-lint --skill <path>        # grade ONE skill or boot doc for currency
sow-lint --claude-md <path>    # override canonical discovery (rarely needed)
```
`--skill` is the narrow form of the governance-docs-first check every run does: use it
when you have just edited one doc and want its verdict without linting the corpus.
`--claude-md` exists for a corpus whose canonical file is not where discovery expects.
If you find yourself needing it routinely, that is a LAYOUT defect to report, not a
flag to memorise.

## "How does an open question CLOSE?" - MASTER AND STREAMS

Three ways, and the board honours all three:
1. the asking stream files a later rev CITING the ruling (citation is the receipt);
2. the stream reaches CLOSEOUT;
3. the SOW carries **`resolved_by: <kind>: <target>`** - a FIELD, not a flag.

`resolved_by` is GATE-VERIFIED: an unverifiable target FAILS as `resolved_by-ghost`,
precisely so a closed row cannot become a false ANSWERED. `--help` will never list it
because it is frontmatter - a Master once concluded from its absence there that the
mechanism did not exist, while 23 files in the corpus already carried the field.
**A FLAG LIST IS NOT A CAPABILITY LIST.** This runbook is the capability inventory;
`authoring/sow-authoring-SKILL.md` is the field inventory.

## "How far from done is this stream?" - EVERY ROLE

```
sow-lint --restaufwand [stream]
```
RESTAUFWAND, not percent-complete: each rev declares WHAT IS LEFT and the TREND is the
signal. FALLING is progressing. FLAT means busy is not progressing. RISING is discovery
outpacing delivery - a fact wanting a reason, never a fault. UNDECLARED means DISTANCE
IS UNMEASURABLE, reported as such and never as a silent zero. It also flags any WORKING
status carrying no `done_when` (RULING-202 s4).

## "What is the fleet SPENDING?" - MASTER

```
sow-lint --kosten [stream]
```
Three categories, and only TWO are minimised. **TAX** - CLAUDE.md + boot doc + skills,
paid by every session of every stream; minimise hard. **WASTE** - rework and retraction;
minimise. **INVESTMENT** - recon, checks, reading the source before claiming something
about it; **DO NOT MINIMISE**. Every waste event measured on 2026-08-02 traced to
SKIPPED investment. **NO TOKEN TARGET IS EVER SET ON A STREAM** - a stream optimising
its own token count stops reading things. **A SELF-CORRECTION IS NEVER WASTE.** The
figures are ESTIMATES (~3.6 ch/tok); session tokens - context, tool output, operator
pastes - are the LARGER cost and are not in the corpus.

## THE TWO THINGS THAT BITE

**Verify the ARTIFACT, not the source.** `uv` caches the wheel BY VERSION, so a rebuild without a
version bump reinstalls the stale one. After `make install-tool`, verify by RUNNING the verb —
not by grepping `--help`. A `--help` that lists a flag is presence; the run is behaviour (§6).

**A count is not a set.** Two measurements agreeing on a number can differ in every underlying
fact. The restructure pre-flight PASSED on counts while the project axis had silently collapsed
to zero. When comparing states, diff the SET.

TOOL-RUNBOOK-v1 · GOVERNANCE Master, 2026-08-02
