# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev K)

**Status:** 🟢 As-built unchanged from Rev J (LS-00→LS-08 shipped; LS-09a/b shipped+committed+green; LS-09c scoped). **Rev K is a doctrine correction + an LS-10 rescope.** It fixes a contradiction carried since Rev I — the "human-frozen gold set" — which smuggled the linear-pipeline assumption into the eval story; replaces it with the **authoring ledger** (the project's episodic memory), grounded in 2026 agentic-memory state-of-the-art but held hard to the project's file-first / freeze-line / rule-of-three discipline; and re-scopes LS-10 from "build a gold-set eval harness" to "build the authoring ledger + the queries over it." No code ships in Rev K; it is design + doctrine.

**Supersedes:** Rev J. **Carries forward verbatim** Rev J's review (§X — affirmed below), the as-built ledger, and §N–§W with one correction: every "human-frozen gold set" / "human-authored rubric" reference is **retracted** and replaced by §Y. Rev K **adds §Y** (the authoring ledger), **amends §U** (the correctness gate's calibration), and **amends §V** (LS-10 rescope, gold-set language struck).

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* Rev K sharpens one consequence: **the eval is the exhaust of the gate review, not a separate authoring burden** — the human writes narratives and judges cuts; the trust signal accumulates from their reactions.

---

## 0.5 — The correction, stated plainly

Rev I §U and Rev J's LS-10 row both said the §Q judge / the emphasis-seam flip would be **"calibrated against a human-frozen gold set / rubric."** That is wrong, and it is wrong in a specific, diagnosable way: it is the **linear-pipeline assumption wearing the Pixar costume.** The Pixar discipline is *gate review* — the director reacts to the generated cut ("the fall reads floaty, slow it down") and that reaction is the signal. The director does **not** pre-author, frame by frame, the correct cut. A hand-labeled gold set is exactly the answer-key authoring Pixar *doesn't* do.

So the trust signal that LS-10 owes — *"is the model's emphasis extraction good enough to move pixels?"* (the Decision-D / seam-flip gate, §S) — is **accumulated, not authored.** It comes from the running record of *"the model emitted X; the human accepted it / corrected it to Y"* over real episodes. Nobody labels 100 scripts. The episodes ship, the human reacts at the freeze gate, and **the corrections themselves are the eval data.** The gold set was never a deliverable a human crafts; it is a byproduct the loop deposits. Naming that byproduct is §Y.

---

## X. (carried from Rev J — AFFIRMED) implementer's review

Rev J's review stands and is affirmed by Master Claude: the as-built advances (LS-09a/b), the **lane corrections** (the leak tests are compiler-lane, correct), the **rule-of-three pushback** on a premature inert-WARN framework, and especially the **explicit-path-commit doctrine.** One item from that doctrine is escalated here from cosmetic to *confirm-before-proceeding*:

> **The `characterBand.test.ts` deletion swept into the LS-09b commit is a different risk class than a mislabel.** A mislabeled-but-complete commit is cosmetic. A **silently deleted test** buried under a "register guard" label is not — it removes coverage without anyone deciding to. **Confirm the deletion was intentional** (part of the scene-engine track) before it recedes into history. If it wasn't, restore it in its own commit. This is the explicit-path-commit rule earning its keep on the first turn it was written down.

---

## Y. The authoring ledger — the project's episodic memory (the missing primitive)

### Y.0 — Naming (collision hygiene)

In SOTA terms this is **episodic memory**: a structured log of per-cycle events. But "episode" in this project already means *the rendered story* (920, 923). To avoid the fixture-id-crowding class of bug the program keeps hitting, the primitive is named the **authoring ledger** — it records the *authoring* (generation→freeze) cycles, not the stories. "Episodic memory" is the SOTA category; "authoring ledger" is the project's name for it.

### Y.1 — What it is

One record per **generation cycle** — the unit the loop actually turns:

```
brief  →  suggester generates a Moment  →  engine/compiler accepts or REJECTS (diagnostics)
       →  human ACCEPTS as-is, or CORRECTS at the freeze gate  →  FREEZE (commit)
```

The ledger record captures the whole cycle as a **structured failure-and-correction log**:

```jsonc
{
  "cycleId":   "923-2026-06-14T…",
  "ts":        "2026-06-14T…Z",
  "briefPath": "briefs/923-…md",  "briefHash": "sha256:…",   // input provenance
  "suggesterVersion": "…",                                    // generator provenance
  "episodeId": "923",
  "generated": { /* the raw labels/Moment the suggester emitted */ },
  "rejected":  [ { "stage": "compile", "code": "E234", "field": "cast", "message": "…" } ],
  "outcome":   "corrected",                 // or "accepted"
  "corrections": [ { "field": "emphasis", "from": "high", "to": null, "note": "…" } ]
}
```

It is **append-only** (a re-generation is a *new* record, never a mutation — the Zep "don't delete, invalidate" principle in its simplest form), **committed as source** (diffable, reviewable), and it lives **outside the episode's compiled region** (see Y.4). The corrections are the diff between what the model proposed and what the human froze; the rejections are the engine's diagnostics that fired. That is the entire substrate the loop has been implicitly depending on.

### Y.2 — Grounding in 2026 SOTA, and the disciplined choice

The agentic-memory field in 2026 offers a large menu — hierarchical tiers (MemGPT/Letta), vector layers (Mem0), temporal knowledge graphs (Zep/Graphiti), Zettelkasten linking (A-MEM), reflection + sleep-time consolidation. The disciplined reading of that menu, against this project's constraints, is that **almost all of it is deferred**, and the SOTA's *own* first principle says so:

- **The field's Rule 1 — "start with files; reach for vectors only when scale demands it" — is the load-bearing one here, and it points at what the project already does.** The industry converged on **file-based, committed, inspectable memory** (Claude Code's `CLAUDE.md`, Anthropic's client-side memory tool, OpenClaw/NanoClaw's markdown hierarchy). That convergence is not incidental: files are diffable, git-versioned, human-editable, and *deterministic*. The authoring ledger is therefore a **committed, append-only, structured file** (JSONL or per-cycle records), not a database and not a vector store — and this is the *state-of-the-art* choice for this shape and scale, not a compromise.
- **The ledger's read pattern is structured/aggregate, not associative.** The queries (Y.3) are "last N cycles without a correction on field F," "cluster rejections by (stage, field)" — exact and aggregate, answerable by `grep`/`jq`/a small script. They are **not** similarity search. Vectors earn their cost only when the query becomes *"find prior cycles* like *this one"* at a scale where scanning is infeasible — a forcing function the project does not have (it has ~a dozen episodes; even at daily-post cadence, hundreds/year scan trivially). Reaching for Mem0/LanceDB now would be the naive-RAG-as-default mistake the research itself warns against.
- **The ledger is episodic memory that consolidates into procedural memory — but the consolidation is a query, not a stored artifact.** "How to label emphasis correctly" is not a fact someone writes; it is an *aggregate over the corrections* (Y.3 trust query), computed on demand. Reflexion's insight (self-critique-as-memory) applies, with a sharper twist: here the "critique" is the **trusted human's correction at the freeze gate**, not the model's self-assessment — higher-signal and already sanitized (Y.6).

Mapped to the SOTA taxonomy, the authoring ledger is: **episodic** storage (per-cycle), **file-based** backend (Rule 1), **append-only** write semantics (provenance-preserving, no destructive update — Rule 2), **structured/aggregate** retrieval (not associative), with **consolidation/reflection deferred** to on-demand queries. Working memory stays the context window; semantic-fact memory is N/A (this is not a user-fact store); vector/graph/temporal-KG are **deferred with named forcing functions** (Y.7).

### Y.3 — The four queries (everything downstream is a read off the ledger)

The reframe's payoff: the trust gate, the loop, editorial, and the next lock are all **queries over the same ledger**, not four separate systems.

1. **Trust (the §S freeze-line-placement gate — the general mechanism, not just emphasis).** *"Has field F been accepted-without-correction across the last N consecutive cycles spanning ≥ M distinct characters?"* → a filter over `corrections[].field == F`. When true, F has **earned its move below the freeze line.** The emphasis-seam flip is the **first instance** of this query; `position` (§S "cut two") and any future field-lowering use the *same* query against the *same* ledger. This generalizes §S from a per-field judgment call into one mechanism.
2. **Loop loss signal (§Q — cross-episode learning).** *"Retrieve prior corrections relevant to the current generation"* → fed into the next suggester pass ("last time you labeled a beat like this, the human corrected emphasis→null"). This is what makes the loop *loopy across episodes* rather than amnesiac. It **enables** the §Q loop but does not require building it now — it is gated on the real-LLM suggester (LS-11) and the loop go-ahead (LV-1).
3. **Editorial / coalescence (§R).** The **narrated diff-against-brief** the human reviews at the gate is *generated from* `generated` + `rejected[]` + the engine's decisions. The ledger is the source the editorial report reads.
4. **Lock-split detector (§O.3 — rule-of-three for departments).** *"Where do reject edges cluster?"* → `group rejected[] by (stage, field)` over a recent window. If props keep failing Blocking, that `(stage, field)` dominates the histogram and **that stage has earned its own lock.** The ledger is literally how the failure distribution tells you where to cut the next department — the §O.3 "let the failure distribution pick the next cut" rule, made queryable.

### Y.4 — The determinism boundary (the load-bearing caution)

**The authoring ledger lives entirely on the *search* side of the freeze line. `compile()` never reads it.** The frozen Moment must remain byte-reproducible from *itself alone*; the ledger that helped *find* it is **provenance, not lowering input.** Concretely: the ledger is a committed file in its own location (e.g. `content/authoring-ledger/*.jsonl`), **never** in the episode's compiled frontmatter/Moments block, and no compiler stage opens it. This is the §Q.4 *"pin the result, not the path"* rule with the path now named: the path is the authoring ledger. If memory ever leaks into compile — "this episode renders differently because the model remembered something" — determinism is dead. Keep it strictly upstream. (This is the same boundary as the live-action sidecar: committed source the *suggester* reads, never the *compiler*.)

### Y.5 — The human-set threshold (the acceptance floor, not a corpus)

The accumulated-trust signal is **circular at the start**: the loop can't measure "is F good" from corrections until corrections exist, and early on the human corrects everything, so the signal is noise. The resolution is **not** a hand-crafted gold set; it is a **single human-set threshold** — the N and M of the Y.3 trust query (e.g. *"emphasis accepted-without-correction on the last 8 consecutive cycles across ≥ 3 characters"*). The human sets the bar **once** (cheap); the corpus is **never authored** (the ledger fills itself). This is the small, real residue of the "trust gate" idea after the gold-set framing is stripped out, and it is exactly the Pixar move: **the director sets the bar for "good enough to lock"; they do not pre-draw the frames.** The move is **reversible** (§S): if corrections on F resume after F moved below the line, the trust query goes false and F moves back up — the ledger keeps recording, so the gate self-heals.

### Y.6 — Security posture (why the SOTA poisoning literature mostly doesn't bite here)

The 2026 memory-security literature (MINJA, AgentPoison, Unit-42's persistence PoC) is about **untrusted content getting written to memory and later retrieved as trusted fact**, with persistence turning a transient injection into a backdoor. Most of that threat model **does not transfer** to the authoring ledger, because the freeze line *is* the sanitizer:

- Every ledger write is a **committed, git-reviewed artifact** ratified by the human at the gate — the write path is human-trusted by construction, not scraped/untrusted.
- The ledger **drives no external action** and feeds nothing below the freeze line (Y.4) — there is no exfiltration leg of the lethal trifecta.
- The one residual risk is **loop-feedback poisoning**: a *bad human correction* (or a brief written adversarially) could mislead the next generation via query #2. That is bounded by the same committed-review gate (a bad correction is visible in the diff) and is a *quality* risk, not a *security* breach. Worth a note when LV-1 wires the loop; not a build burden now. Per-tenant isolation, TTL/decay, deletion APIs (Rule 7/9) are **N/A** at this scale (single committed repo, append-only audit log, git is the deletion/audit mechanism).

### Y.7 — What is deferred, and the forcing function for each (rule-of-three, explicitly)

Naming the SOTA machinery is not licensing it. Each piece is deferred until a *measured* forcing function pulls it in:

| Deferred (SOTA) | What it would add | Forcing function that earns it |
|---|---|---|
| **Vector retrieval** (Mem0 / LanceDB) over the ledger | Associative "find cycles *like* this" for loop query #2 | The ledger grows past trivial-scan **and** query #2 needs semantic (not structured) match — i.e. real-LLM loop (LV-1) at volume |
| **Temporal / graph memory** (Zep/Graphiti) | Entity-relational, bi-temporal "what was true when" queries | An entity-relational query the structured log can't answer (none today; the append-only log already gives time-ordering) |
| **Reflection-LLM / sleep-time consolidation** (Letta) | Auto-compress the ledger into denser meta-memories | The raw ledger is too large to query directly — a scale problem the project is years from |
| **Stored procedural memory** | Materialized "how to label X" artifacts | Recomputing the aggregate (Y.3) per query becomes a measured cost |

The default for all of the above is **no** until the forcing function fires — the §O.3 / §W discipline applied to the memory subsystem itself.

---

## U. (amended) — the correctness gate's calibration

§U's correctness gate (for technical/educational content) stands, with one correction inherited from §0.5: where Rev I said *"calibrated against a human-frozen rubric,"* read instead *"calibrated against the authoring ledger's accumulated accept/correct record, with a human-set acceptance threshold (Y.5)."* The subject-matter human still **ratifies at the gate** (§R) before technical content ships; what they do **not** do is pre-author an answer key. For checkable correctness (symbolic math, worked examples) the deterministic checker stands as the cheapest gate; for the judgment layer, the ledger is the calibration substrate, not a crafted corpus.

---

## V. (amended) — LS-10 rescoped; gold-set language struck

### V.2 — licensed-now (unchanged except the strike)
The "human gold set" is **struck** from every prior row. What LS-10 builds is the authoring ledger and its queries (below), not an eval corpus.

### V.4 — roadmap (LS-10 rescoped)

| Track | Cut | Contents | State / Blocked on |
|---|---|---|---|
| LS | **LS-09a / 09b** | emphasis suppress; register adversary | ✅ shipped + committed + green |
| LS | **LS-09c** | hold-pad determinism (hand-authored 922 fixture + compiler assertion) | ◻ scoped; compiler-lane; doesn't block LS-10 |
| LS | **LS-10a** | **Authoring ledger: schema + write path.** Per-cycle record (`generated / rejected / accepted / corrected`), append-only, committed, **outside the compiled region** (Y.4). LS-lane: the schema + record-writer in `@sa/narrative-author` (sandbox-gateable); operator-lane: wiring the write into the freeze workflow. | ◻ **next** — replaces the old "gold-set harness" |
| LS | **LS-10b** | **Trust query + human-set threshold (Y.3-#1, Y.5).** The general §S freeze-line-move gate; its **first use is the emphasis-seam flip**. | LS-10a |
| LS | **LS-11** | Polished C2 CLI + editor Tab-accept (the real-LLM suggester). | LS-10 |
| LV | **LV-1** | Hard-reject loop — wires ledger query #2 (loop feedback) + diagnostics into the next suggester pass. | LS-11; explicit go-ahead |
| LV | **LV-2** | Judge + stills loop + editorial coalescence (ledger query #3). | LV-1; ledger has signal |
| compiler | **C-leak-1**, **C-lock-detector** | leak tests (§O.2-2); lock-split histogram (ledger query #4, §O.3). | compiler-lane; ledger populated |
| LS·LA | **LA-0/1/2** | unchanged (render video-human on v8 first; sidecar = first Asset Resolver). | per Rev H |
| hygiene | **§K.1** | cc-directory-correction. | other-episode frontmatter recon |

**The reframe in one line:** LS-10 is no longer "a human labels scripts." It is "the authoring ledger records what the gate decided, and trust / loop-feedback / editorial / lock-splits are all queries over it." The human writes narratives and judges gates; the eval is the exhaust.

---

*Rev K removes a contradiction that had been sitting in the vision since Rev I: the "human-frozen gold set" was the linear-pipeline assumption in a Pixar costume, and it would have made LS-10 a corpus-authoring burden the whole loopy architecture was built to avoid. The fix names the primitive the architecture was implicitly leaning on — the authoring ledger, episodic memory in the 2026 sense — and grounds its design in that field's own first rule: file-based, committed, inspectable, with vectors and graphs and reflection-LLMs deferred behind named forcing functions, because the queries the project actually needs are structured and small, not associative and vast. Trust, the loop's loss signal, the editorial diff, and the next department's lock are four reads off one committed, append-only, search-side-only ledger. The human sets one acceptance bar and judges cuts at the gate; nobody hand-draws the answer key. That is the Pixar way made real for an agentic loop — and it is the single reframe that turns the whole vision from a drawn map into a thing the next cut can actually build toward.*
