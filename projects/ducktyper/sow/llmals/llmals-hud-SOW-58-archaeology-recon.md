---
sow: llmals-hud
n: 58
project: ducktyper
corpus: org
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "LLMaLS-HUD SOW-19 — completion phase_ turn the proven pipeline into a sustainable real authoring system.md"   # the TRUE supersedes-chain tail (SOW-19 supersedes SOW-18); NOT llmals-hud-SOW-57 — see §0 tool-bug finding
status: FINDING
lifecycle: RECON
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: a59e501d
last_head_work_repo: 65e5f31e
issue_first: true
# CHAIN-ARCHAEOLOGY (RULING-241), tier-2 RECON-ONLY pass. No stub, no status change — the
# stream is already board-visible. This RECON records what 23 files under the true `sow:
# llmals-hud` identity contain, and separately records that the shared `llmals` dir holds a
# SECOND, unrelated pre-schema chain (34 files, the LLM-as-Language-Server / ep01 lineage)
# that llmals-hud's own SOW-15 and RULING-054 identify as NOT this stream's — not archaeologized
# here (out of this stream's chartered scope; see §0). The chain has EFFECTIVELY REOPENED: its
# true tail (SOW-19, n:19, status DESIGN — a WORKING status) supersedes the RESTING SOW-18 (HELD)
# and was filed 2026-08-15/authored 2026-08-10. `zeo --locate llmals-hud` reports "latest" as
# llmals-hud-SOW-57 (n:57, status SHIPPED) — a mid-chain 2026-07-14 file, NOT the true tail —
# a tool defect recorded in §0.
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'source-layer linter' 'projects/ducktyper/sow/llmals/LLMaLS-HUD SOW-19 — completion phase_ turn the proven pipeline into a sustainable real authoring system.md' → hit at line 467"
---

# llmals-hud SOW-58 — archaeology RECON (RULING-241, tier-2, RECON-only)

> Reads the `llmals-hud` chain (verified true `sow:` field) off disk in git birth order, oldest
> first, to EOF. Records what it contains. Judges nothing, changes nothing, files no stub (already
> board-visible). Every citation below was re-grepped before filing.

## 0. Scope finding: the shared dir holds TWO unrelated chains — only one is `llmals-hud`

The dir `projects/ducktyper/sow/llmals/` holds **58 files**. The spawn brief named the stream
`llmals` / `llmals-hud` / `LLMALS-HUD` and asked for the true `sow:` field from an actual file —
verified: `llmals-hud` (`LLMALS-HUD-SOW-01-gate-recon.md:2`, and every schema-era file thereafter).

**But the dir is not one chain.** `git log --diff-filter=A --format='%h %ad' --date=short -- <dir>`
shows one bulk commit `2995b5d` (2026-06-16) adding 34 files with **no frontmatter at all** —
`SOW-phase-ls-llm-language-server-rev-{a..z,aa..ag}.md`, `cycle.examples.md`, `cycle.schema.json`,
`freeze-workflow-recon.md`, `ls-10b-trust-query-spec.md`. None of these carry a `sow:` field
(`grep -H '^sow:' SOW-phase-ls-*.md` → empty, verified this session). By content and by this
stream's **own** byte-grounded citation, they are a *different* chain: `LLMALS-HUD-SOW-15-resync-ep01-reception.md:59-62`
states plainly — *"The conflation: both stream-ids file into the same `org/ducktyper/sow/llmals/`
dir — `LLMALS-HUD-SOW-*` (mine, 14 SOWs) and `SOW-phase-ls-*` (the language server, 33 files)…
different corpus, different pipeline."* `RULING-054-llmals-namespace-disposition` (cited at
`LLMALS-HUD-SOW-16-receipts-053-054.md:51`) ratifies this: the dir does **not** split; disambiguation
is by `scope`/`binds`, never by dir name; new filings write `llmals-hud` or `llmals-ls`.

**This RECON therefore covers the 23 files that are actually `llmals-hud`'s** (the charter, SOW-01
through SOW-18, the two E2-port variants renamed to `llmals-hud-SOW-56/57`, `GOLD-PAIRS-KIT-hud-
authoring.md`, and the new SOW-19) — **not** the 34-file `SOW-phase-ls-*` lineage, which is a
separate, pre-schema stream (`llmals-ls` / ep01's language-server lane per the citation above) that
belongs to its own archaeology pass under its own stream id. Reading it here would be reading
another stream's chain under this one's charter — the exact miscount RULING-054 exists to prevent.
Birth order and full-EOF reading below is scoped to those 23 files: `git log --diff-filter=A
--follow` per file (not the dir-level log, which misses renamed-through-migration files — see the
tool-bug note two paragraphs down) gives true genesis 2026-07-11 (charter + SOW-01..07) through
2026-08-10 (SOW-19, authored date; added to the repo 2026-08-15 per `git log -- <file>` → `c415de1`).

**Tool defect (same class already flagged in the hud-recovery batch's `zeo --locate` bug):**
`zeo --locate llmals-hud` reports `latest: llmals-hud-SOW-57-e2-port-plan.md, n:57, status:SHIPPED`
and `YOUR NEXT n: 58, supersedes: 57`. The **true** supersedes-chain tail, walked by content
(`grep -H '^supersedes:' LLMALS-HUD-SOW-18*.md 'LLMaLS-HUD SOW-19'*.md` → `SOW-18 supersedes SOW-17`;
`SOW-19 supersedes SOW-18`), is **SOW-19** (`n:19`), not SOW-57. `llmals-hud-SOW-57` is a
2026-07-14 file that was renamed (`--promote`) from `LLMALS-HUD-SOW-13-e2-port-plan.md` at the
2026-08-09 schema migration (`38b100c`) and happened to be assigned a **higher** `n:` (57) than the
chronologically and logically later SOW-18 (`n:18`) or SOW-19 (`n:19`) purely because the migration's
promotion order is not the chain's supersedes order. The tool is picking "latest" by max `n:` on
disk, not by walking `supersedes:`. I filed this RECON as `n:58` anyway (the next number the tool
will not collide on) and set `supersedes:` by content to the true tail, SOW-19 — not the tool's `57`.

## A. The DoD — as first stated vs. what the true tail claims

**First stated**, `llmals-hud-SOW-55-llmals-hud-charter.md:41`: *"Does this let the operator author
HUDs sustainably — 4 a day, every day, for 365 days, without the manual-work cost that killed every
prior attempt? … this stream's DoD is NOT 'LLMaLS emits one HUD frontmatter' — it is 'the operator
authors HUDs by briefing LLMaLS instead of hand-writing yaml, repeatably and sustainably.'"*
Restated verbatim at `:94-95` as the graded terminal.

**What the true tail (SOW-19) claims**, `'LLMaLS-HUD SOW-19 …'.md:86-104`: the north star is
"binding" unchanged; six facts are listed as **"necessary but not sufficient"** (provider merged,
video satisfies both mirrors, a render completed, operator judged that one render, TweetSpotlight
E2-ported); and **"SOW-19 closes only when real authoring plus evaluation makes that question
answerable and the operator actually answers it from repeated use"** (:103-104). Section O3
(:692-705) states it sharper: *"Engineering green is still not the original DoD… One successful
emit or render is explicitly insufficient."* So the DoD is unchanged since 2026-07-11; what changed
is the tail's own admission that a foundation being SHIPPED is not the same fact as the DoD being
met — SOW-19 is a re-opening of exactly the gap SOW-09→SOW-10 (2026-07-12) already found once
(`LLMALS-HUD-SOW-10-not-finished-render-endtoend.md:22-24`: *"Provider BUILT and HUD GENERATED are
two different facts; only the second closes the stream"*) — SOW-19 applies the identical
foundation-≠-verdict logic one level up (render-proven ≠ sustainably-usable).

**Chain status at the true tail:** SOW-19 is `status: DESIGN` (a WORKING status), `n:19`,
`created/updated: 2026-08-10`, superseding `HELD` SOW-18. Its own identity block carries
placeholder values (`sow_worktree: "<resolve live with sow-lint --locate llmals-hud before
filing>"`, `work_worktree: "<resolve live during BOOT…>"`, `last_host: "<resolve live>"` — lines
13-19) and its own closing lines instruct: *"Before treating this plan as current truth: 1. Locate
+ inbox + BOOT… 3. File the recon delta before large build divergence"* (:749-765) and *"Pre-file
gate: run `sow-lint --locate llmals-hud`… Do not file if the linter reports red"* (:806-808). This
reads as a design memo the operator dropped into the chain directly (not filed by a booted agent
session — no live paths resolved), the same shape this session's batch already found once
(spoken-bubble: closed-then-reopened by a directly-filed design memo). **The chain is not resting;
it has effectively reopened**, awaiting a seat to run its own Phase 0 live recon before any of
SOW-19's plan is trustworthy as current.

## B. Ideas raised, dropped, and (in two cases) revived by SOW-19

1. **Whole-post authoring v2 (`date`/`social` fields).** Last appears in
   `LLMALS-HUD-SOW-03-baseline-blocker.md:84`: *"`date`/`social` scope — MVP emits the `video:`
   block; top-level `date`/`social` are the author's or a v2 emission extension (noted, not
   built)."* Absent from every rev SOW-04 through SOW-18 — `grep -ln 'whole-post' LLMALS-HUD-SOW-0
   [4-9]*.md LLMALS-HUD-SOW-1*.md` → empty (verified this session; the two hits on a broader
   `date.*social` grep, SOW-11 and SOW-12, are false positives — "quality=social" render params and
   "social banner" chrome, not the scope point). **Revived** at SOW-19 §J (`:436-458`): *"SOW-03
   explicitly scoped MVP to authoring the `video:` object and deferred top-level `date`/`social` to
   the author or a v2. No supplied later SOW records that v2 as shipped. Therefore this is a real
   deferred capability, but not automatically a requirement"* — explicitly recon-before-build, may
   close as `NOT-WANTED` (:451-452).
2. **The source-layer linter JOIN.** Raised only in the charter,
   `llmals-hud-SOW-55-llmals-hud-charter.md:75-78`: *"when you land the HUD-LS instance AND
   EDITORIAL-DESIGN lands the artifact linter, the source-layer linter becomes buildable… Do NOT
   build the source-layer linter in this stream — it's the join."* Absent from SOW-01 through
   SOW-18 — `grep -ln 'source-layer linter' LLMALS-HUD-SOW-*.md` → empty (verified). **Revived** at
   SOW-19 §K (`:461-486`): *"The supplied LLMaLS-HUD chain contains no record of that JOIN
   shipping. Therefore SOW-19 must recon its current status and route it, but it must not quietly
   absorb that cross-stream deliverable."*
3. **Two-call classify→extract (control case — NOT dropped, for contrast).** Raised as the
   alternative to one-call in `LLMALS-HUD-SOW-02-design.md:81-86`, ruled one-call but explicitly kept
   as *"the grounded fallback IF eval… shows one-call extraction quality is insufficient"* (:86).
   Never disappears — carried at every subsequent status filing and re-affirmed verbatim at SOW-19
   §G (`:334-339`: *"If and only if the gold corpus shows that fused classify+extract materially
   harms quality, consider a two-call path"*). Shown as the negative control: not every early-rev
   idea was dropped; this one was continuously carried.

## C. Claims asserted without a check

**None found.** Every `state: SHIPPED` ledger entry across the 23-file chain (19 SHIPPED claims
counted) binds a commit and either a runnable behavioral check (an ancestor-check, `make verify`
output, a byte-comparison) or an explicit perceptual verdict citation (e.g.
`LLMALS-HUD-SOW-12-closeout-pipeline-proven.md:30-31`: *"BEHAVIORAL: … rc=0, 1786/1786 frames…
PERCEPTUAL: operator verdict 'yes, it works end to end!'"*). This chain is unusually disciplined
against the keystone — including two self-corrections (`LLMALS-HUD-SOW-18-…md`) where the SAME
seat that enumerated a 2041-line gate log rather than trusting `rc=0` (§C there) also, in the same
session, printed a push-guard as prose instead of a shell condition and fabricated a sha256 for a
file that did not exist — recorded plainly by the seat itself as `lifecycle: SELF-CORRECTION`,
not buried. No live ledger claim in this chain carries an empty or absent `check:`.

## D. Open questions answered in prose

1. **SOW-01 §C** (`LLMALS-HUD-SOW-01-gate-recon.md:54-65`): *"Does 'HUD-8a froze the schema' satisfy
   the charter's hard gate, given 8b/8c… are still coming?"* — answered at
   `LLMALS-HUD-SOW-02-design.md:53`: *"The ruling I build under (Option A + four bound
   guardrails — restated as binding)."*
2. **SOW-02 §D** (`LLMALS-HUD-SOW-02-design.md:82-86`): one-call vs two-call — answered at
   `LLMALS-HUD-SOW-03-baseline-blocker.md:75`: *"ONE call (ruled)."*
3. **SOW-02 §E** (`LLMALS-HUD-SOW-02-design.md:88-93`): verbatim vs bounded-composition — answered
   at `LLMALS-HUD-SOW-03-baseline-blocker.md:75`: *"Bounded-composition (ruled)."*
4. **SOW-13/57 §D cover-gap ownership** (`llmals-hud-SOW-57-e2-port-plan.md:60`: *"ownership is
   Master's call… I raise it; I do not start it"*) — answered/routed at
   `llmals-hud-SOW-56-e2-port-merged.md:48`: *"Cover finding (rev-b §D) ruled by Master: routed to a
   SEPARATE recon-then-charter."*
5. **Still open, correctly flagged as such (not a violation):** SOW-19 §J's own question — *"should
   LLMaLS produce only the `video:` source, or should a brief produce the complete reviewable post…
   ?"* (`:445-449`) — is explicitly deferred to live recon, not answered in this filing.

## E. Blocked / held / deferred, and ruling landings

1. **SOW-03 §A baseline blocker** (`@sa/lint-moments` missing `test` script, blocking every
   stream's `make verify`) — resolved through the SOW-04→06 saga (two streams' races, corrected
   routing twice); clean fix landed `531b28967` (`LLMALS-HUD-SOW-06-recut-clean.md:27`).
2. **SOW-11 render blocker** (TweetSpotlight Inter-font hang) — routed to a Master-chartered
   FONT-INFRA UNIT (`LLMALS-HUD-SOW-11-render-blocked-archsep4.md:44-49`), resolved and verified at
   `LLMALS-HUD-SOW-12-closeout-pipeline-proven.md:51` (fix `865bfea6`, frame-585 hang gone).
3. **Cover-bake** — raised `llmals-hud-SOW-57:55-60`, routed to a separate recon-then-charter
   `llmals-hud-SOW-56:48`, HELD as "trigger (b)" through SOW-14/15/16/17. **The related but
   distinct scene-layout finding** (`LLMALS-HUD-SOW-12-closeout-pipeline-proven.md:56-57`, "NOT
   mine, NOT the font fix's") was routed to **HUD-RECOVERY — a different stream** — confirmed by
   `ducktyper/ruling/RULING-065-open-question-disposal.md:52-73`, which records HUD-RECOVERY has
   been `DRAFT/RECON` since 2026-07-13 and **never staffed**, with a Master-owed act ("Q1 — where
   the modernization lives") still outstanding before it can be chartered (§3(ii), :60-61). SOW-19
   §I still treats cover-bake as open pending live architecture recon — unresolved as of the true
   tail.
4. **HUD gold-pairs eval corpus** — raised `LLMALS-HUD-SOW-01-gate-recon.md:51` (§B-6, none exist),
   discharged as a *kit* (`GOLD-PAIRS-KIT-hud-authoring.md`, filed 2026-07-14) but the corpus
   itself was **never populated** — SOW-19 §B (`:106-127`) confirms: *"the design dependency is
   discharged… What remains is an operator content act: populate/bless the seed corpus."* Still
   open at the true tail.
5. **RULING-053** (engine-split Phase 0) and **RULING-054** (namespace disposition) — both landed
   and cited (`LLMALS-HUD-SOW-16-receipts-053-054.md`). **RULING-058 Amendment A3** (the freshen
   directive) — landed and executed (`LLMALS-HUD-SOW-17-freshen-a3.md`).
6. **RULING-065** (open-question disposal, 2026-07-23) closes SOW-01/02/03/10's fork questions as
   `CLOSED-SUPERSEDED` ("the chain resolved them by moving") and states explicitly, `:84-85`:
   *"llmals-hud… nothing is owed by you on these rows; no reply, no citation required."* Confirmed
   the llmals-hud chain never cites RULING-065 by name (`grep -rl RULING-065
   projects/ducktyper/sow/llmals/` → empty) — **this is conformant, not a gap**, per the ruling's
   own reception line.

## F. Cross-reference to the hud-recovery archaeology (this session's batch 7)

Confirmed: `llmals-hud` and `hud-recovery` are genuinely **separate streams** (different dirs,
different `sow:` identities) — not a naming variant of one chain. The cross-reference is real and
two-directional: (a) `llmals-hud` SOW-12 raised the TweetSpotlight scene-layout finding and routed
it to hud-recovery (§E.3 above); (b) `llmals-hud` SOW-13/57 independently **forward-ported** an
older birth-order layout onto the modern `SceneBand`/`hudScale` pattern and its own chain states,
`llmals-hud-SOW-56-e2-port-merged.md:46`: *"the HUD-RECOVERY→LLMaLS recovery loop is closed
(HUD-RECOVERY located the birth-order regression; this stream forward-ported it…)."* RULING-065 §3
(cited above) is where hud-recovery's own unstaffed/DRAFT status and Master's owed Q1 are recorded
in full — that ruling is the load-bearing citation for anyone next archaeologizing hud-recovery
itself.

## G. Self-check

Every `file:line` citation above was re-grepped against the live files in
`projects/ducktyper/sow/llmals/` this session before filing; all resolved. No file in this RECON's
scope was edited, renamed, or re-frontmattered. No status field on any existing file was touched.
