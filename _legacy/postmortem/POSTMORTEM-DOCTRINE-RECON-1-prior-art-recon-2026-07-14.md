# POSTMORTEM — DOCTRINE-RECON session 1 (prior-art recon: Louie / Narration Engine / worldprops)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** DONE (session closed HELD; SOW-01 8efa56b, SOW-02 d207c21)
**Stream:** doctrine-recon · **Session shape:** 13 blocks (1 boot, 5 recon, 2 file, 2 lint, 1 commit, 2 verify), read-only against the corpus, two SOWs filed, zero code touched.

What this session was: a read-only provenance recon — classify what the SOW corpus DECIDED/PROPOSED/got-STUCK-on for three concepts a new directive (Directive 2) re-specifies, so adjudication happens against prior art instead of silently overwriting it. It closed HELD on one trigger (Directive 2/2a landing as bytes). These are the lessons a future Claude should not have to re-pay for.

## What worked (keep doing these)

1. **THE headline pattern — verify the adjudication target has bytes before comparing anything against it.** The single most valuable block of the session was a grep that found the directive being adjudicated exists NOWHERE in the repo. Every divergence analysis would otherwise have rested on a charter's paraphrase — the instrument-vs-ground error at the doctrine layer. Generalization: when chartered to "compare X against the corpus," your FIRST corpus query is for X itself. If X has no durable home, that is finding 0 and it blocks the comparison; say so before doing the comparison anyway.

2. **The negative finding is a finding — but only after an alias sweep.** "narration engine": zero corpus hits. "manifest" in the 24-file worldprops chain: zero hits. Both reshaped the adjudication (one concept is green-field; the other maps to a DIFFERENT track, AG, than the directive implies). But an exact-phrase grep false-negatives against variant naming — so absence was only claimed after sweeping every alias the directive supplied (five-beat, structure library, hero's journey, script writer...) plus adjacent vocabulary (writers' room, round budget, dissent). The one loose alias that DID hit ("the spine") was chased to its context and proven a false positive (a density-lint walker) rather than counted. Claim absence only after the sweep; report which probes ran so the absence is falsifiable.

3. **Cheap topology before deep reads.** `grep -c` per file across the master chain (Louie mentions: 9→13→14→14→1) exposed the Rev-39 density cliff in one block — turning "read 12 master docs" into "read Rev 38 + one Rev-39 line + confirm the carry-forward pointer." Same move on worldprops: the header map (`grep -n "^#"` across 24 files) picked ~8 load-bearing sections out of 4,800 lines; targeted `sed -n` ranges did the rest. Never mega-paste a chain; map it, then read the sections the map convicts.

4. **Chat history as lead-generator, disk as ground — strictly.** conversation_search primed the map (where Louie was designed, that worldprops revs a–u exist) before the first repo block ran. NOTHING from chat was cited in the FINDING except where the corpus's silence was itself the finding (H4: the richest Louie design lives only in chat). The discipline held under temptation: the chat threads contained better Louie material than the corpus — which is exactly why citing them would have laundered undecided chat into apparent canon.

5. **Anchored blocks paid for themselves twice, visibly.** The wrong sow-lint path: `cd` failed, the `&&` chain died, zero misdirected output. One block later the operator's terminal turned out to be sitting in a DIFFERENT repo on a dirty branch — harmless for the same reason. Every consequential block opening with `cd <target> &&` is not ceremony.

6. **Verify-after-push, reading the stats not the green.** The final commit printed success — and its stats ("2 insertions, 2 deletions" on a supposedly NEW 59-line file; origin advancing from an unexpected SHA) falsified my model. Chasing that instead of closing revealed a double-run plus two foreign streams landing mid-session. The lesson: commit stats are a model-check, not decoration. "1 file changed, 2 insertions" on a file you believe you just created is a red flag wearing green.

## What slipped (the paid lessons)

7. **Filed-before-lint.** SOW-01 committed and pushed BEFORE the filing gate ran, because the linter's location was unknown at filing time and durability (§SOW-COMMIT, the SOW-13 loss class) won the tie. Defensible tie-break, wrong to have faced the tie at all: **the gate's location belongs in ORIENTATION, not at the filing moment.** A future stream's boot-adjacent probes should include "where is sow-lint and does it run" the moment the stream knows it will file. (It lives at `/Users/riverar/repos/profrodai/sovereignagents/sow-lint`, `uv run sow-lint <dir>` — but PROBE it, see #8.)

8. **Stale-path hardcode from a foreign SOW's frontmatter.** I took sow-lint's path from DOCS-SORT-SOW-17's `work_worktree:` field and it was stale on disk (repo had moved under `sovereignagents/`). §SHARED-MAIN generalized: **a foreign SOW's paths are claims about ITS write-time, not the present — content-address PATHS the way you content-address SHAs** (probe with `find`/`ls`, or ask). A frontmatter field is an instrument; the filesystem is the ground.

9. **Non-idempotent heredoc rewrite (the double-run).** DR-FILE-12 executed twice (relay reality — assume double-runs HAPPEN). The heredoc happily re-wrote an already-committed SOW; content was identical except the `last_head_*` tripwire fields (HEAD had moved between runs, two foreign streams having landed), producing a junk 2-line churn commit. No damage — but only by luck of the diff being confined to the tripwire fields. **A SOW-writing block should refuse-or-idempot: check the file's existence/content before `cat >`, or accept that `last_head` injection makes byte-idempotence impossible and guard on that.** For tooling owners: this is the installer-hardening pattern (apply-and-commit gated in one script path) applied to SOW filing.

10. **Position-memory on a shared trunk, again.** My "last-known tip" was two commits stale within minutes — arch-sep and editorial-design landed between my own blocks. §SHARED-MAIN is not a once-per-session read; it is per-block: the trunk you pushed to thirty seconds ago has already moved. Find your commits by path (`git log -- <your/path>`), never by "the one after mine."

## Drift surfaced for the doctrine owners (not this stream's to fix)

11. **The linter is ahead of the doctrine docs.** sow-lint v0.3 WARNs reference a `project:` field, a B1/B2 migration, and a 2026-07-12 freeze that exist in neither canonical CLAUDE.md Rev 12 nor the authoring skill (self-declared Rev 11). Correct behavior when a tool demands a field the doctrine doesn't define: **don't guess a value — file the WARN as a flag and route the backfill to the schema owner.** (Third instance of the §13 staleness disease, first time visible from the tool side.)

12. **Corpus-hygiene the session tripped over** (flagged in SOW-01 §H, routed by Master): the adjudication target with no bytes (H1); a canonical doc whose base document isn't in the repo (H2, Engine-Doctrine v0.2); four ACTIVE-labeled Master Document variants with no SUPERSEDED-BY headers (H3); canon-grade design living only in chat (H4). A recon stream will keep finding these; keep flagging, keep not-fixing.

## The one-line version for a future recon Claude

Grep for the comparison target before comparing; sweep aliases before claiming absence; map with counts and headers before reading; cite disk, never chat; probe paths and gates during orientation; anchor everything; and when the commit stats disagree with your model of what you just did, the stats are the ground.
