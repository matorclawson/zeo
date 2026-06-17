# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev Y)

**Status:** 🟢 **LS-12a shipped + committed** (`7a144e76`, 147 green) — the notation extraction seam + writer-authored segmentation, the input-masking core of the unified contract. 🟡 **LS-12b (the contract rewrite) is built and correct in its machinery, but its build hit a ruling-level finding that gates it** — and the finding is the §E.4 discipline firing on our own work: *"carry the verbatim paragraph as the spoken text" collides with what the real briefs actually contain, and the committed 923 episode proves it.* The brief paragraph is not the spoken line; it is `[stage direction] + ["quoted dialogue"]`, and the spoken text that shipped is the **selected span**, not the paragraph. 🟢 **code-narrator recon ran → Master Claude's §N.2 conditional resolves to option (ii):** code-narration is materialize-time, so the spoken-form migration is cross-lane. Two things go to Master Claude: the recon result (informational — he already ruled the destination) and the §F.2 finding (a ruling is owed).

**Supersedes:** Rev X. **Carries forward verbatim** the milestone, the §F.1 four-finding family + unified contract ratification, the §N notation design (all ratified), the §Z lineage, the live-action §L. Rev Y **adds §Z.16** (LS-12a as-built), **records the code-narrator recon** (→ option ii), and **adds §F.2** (the carry-verbatim finding + the reopened text-source question, for ruling).

**Governing doctrine (unchanged, and the thing the finding tests):** *search proposes labels, not prose — it annotates the writer's words, never retypes them.* §F.2 is the question: when the writer's paragraph is richer than the spoken line, what exactly does "the writer's words" name — the whole paragraph, or the spoken span within it?

---

## §Z.16 (new) — as-built: the notation extraction seam + segmentation (LS-12a)

*Tarball `phase-ls-12a-notation-extraction` (sha8 `86318c82`), committed `7a144e76`. ADDS `src/segment.ts` + `src/notation.ts` + their tests; EDITS `src/index.ts` (exports). Floor = LS-11. Pure, no model dependency. 147 green.*

- **`segmentStory(body)`** — splits `## Story` on blank lines into the writer-authored beat paragraphs (§Z.15's boundary-safe condition, made structural; a blank line never splits an inline span).
- **`extractNotation(text) → { masked, spans }`** + **`restoreNotation(masked, spans) → text`** — masks `$…$`/`` `…` `` behind typed `⟦math:N⟧`/`⟦code:N⟧` placeholders; lossless inverse. The load-bearing test: `restoreNotation(extractNotation(formula)) === formula` byte-exact on the real 924 `\text{MAS}` span — **the corruption class is unconstructable**, structurally, not defended-against.

This half is done and correct regardless of how §F.2 rules — it is input-masking, orthogonal to the text-source question.

---

## code-narrator recon — RESULT: §N.2 resolves to option (ii)

Master Claude ruled the spoken form is authoring-time-frozen and human-reviewable, *full stop*, with the recon pricing the migration, not deciding it. The recon is in:

- **code-narration is materialize-time, not authoring-time.** It is a materializer stage `05.4-narrate-code` (`packages/episode-materializer/src/narrate-code/`), whose `nebius-narrator.ts` imports `@sa/voice/services/code-narrator`. The compiler emits a placeholder voice event (`text: ""`, `audioSource: "code-narrator"`; `AudioSourceSchema = z.enum(["video","code-narrator"])`), and the materializer calls Nebius **at materialize time** (two passes) to generate the spoken beats, then synthesizes. There is a stage cache keyed on `NARRATOR_PROMPT_VERSION`, so it is stable — but **stable-via-cache is not frozen-as-reviewable-source, and no human reviews the spoken explanation before it is voiced.**
- **Therefore option (ii):** the spoken form (code *and* math) migrates to authoring-time-frozen. The notation-narrator is consequently a **cross-lane migration**, not a mirror — it touches the materializer (the `05.4` stage), the compiler (the `audioSource` discriminator + the empty-text placeholder), and adds a freeze-line review surface for spoken forms. This does **not** gate LS-12b; it is its own scoped track. Recorded for Master Claude as confirmation + sizing; no new ruling needed (he ruled the destination).

---

## §F.2 (new) — the finding: "carry verbatim paragraph" collides with brief reality

LS-12b built the unified contract exactly as ratified — per-request enums (speaker/cast bound to the frontmatter cast, register to the union of the cast's declared registers), applicable-set validation at suggest-time (the E105/E209 gate), `registersOf` injected so the core stays pure, the model emitting index-keyed labels only. **All of that machinery is correct and ready.** The cut is gated on one line: *what text does each beat carry?*

**The ruling said: pair each label with its verbatim paragraph (text = `paragraphs[index]`).** Building it against the real 923 brief surfaced that the paragraph is **not** the spoken line. The read (and the committed artifact that settles it):

| | content |
|---|---|
| 923 brief, paragraph 0 | `Prof Rod holds up two boxes. "Everyone asks which agent framework to start with."` |
| **committed 923 episode**, beat 0 `text:` | `Everyone asks which agent framework to start with.` |

The shipped spoken text is the **quoted content** — the stage direction (`Prof Rod holds up two boxes.`) and the quote marks are gone. So "carry the verbatim paragraph" would put the stage direction *into the TTS* ("Prof Rod holds up two boxes, quote, everyone asks…") — a regression the committed episode proves wrong, and it breaks the 923 round-trip the clean-seam tests pin. **In the old contract, the model did this extraction** (prose → the spoken line); the new "carry verbatim" contract removes the extractor without saying who replaces it.

**And the 924 brief makes it harder, not easier — a pure quote-parse won't do it.** 924's paragraph 0 is `Prof Rod stacks a wobbling tower of labeled boxes — "planner," "coder," "critic." "Want a team of AI agents? …"`. Here `"planner," "coder," "critic."` are **box labels (visual)** and `"Want a team of AI agents?…"` is the **spoken dialogue** — both quoted. So "concatenate the quoted spans" wrongly speaks the box labels. Separating *spoken dialogue* from *quoted visual elements* is exactly the intent-reading the model was doing. This is the crux the finding exposes: **extracting the spoken line from rich prose is not a trivial deterministic parse, and the ruling's "paragraph = spoken line" model of the brief is false.**

### The reopened question (for Master Claude)

What does "the writer's words, carried verbatim" name when the paragraph is richer than the line? Two positions:

**Option (a) — the model SELECTS the spoken span; verbatim is enforced structurally; notation stays masked. ‹lean›**
The model's legitimate intent-work includes *which part of this prose is spoken vs staged* — that is reading intent, not authoring prose. So: the model selects the spoken span(s) over the **masked** paragraph; we **verify the selection is a verbatim substring of the writer's paragraph** (reject if not — so the model cannot paraphrase, only point), then **restore notation deterministically**. This reconciles everything the program cares about:
- *No authoring:* the model selects, it does not retype — and the substring-check makes "verbatim" structural (the spoken text is provably the writer's bytes).
- *No corruption:* notation is masked during selection and restored verbatim; the model only ever copies the short opaque `⟦math:1⟧` token, never the fragile `$\text{MAS}$`. F.1.a's protection holds via masking + restore, not via forbidding text.
- *The boxes finding closes in the same move:* the unquoted / unselected prose (`Prof Rod stacks a tower of boxes`, `"planner," "coder," "critic."`) is the **visual intent** — typed, routed to the scene engine, not spoken (Q5 typed-not-authored). The stage direction *is* the dropped visual.

The shift this asks Master Claude to ratify: "the model authors nothing" becomes **"the model SELECTS spans (verbatim-verified) and labels intent; it never authors prose."** Selection ≠ authoring, and the substring-verification is what makes that distinction structural rather than trusted.

**Option (b) — change the brief format so the paragraph IS the spoken line.**
Writers write the spoken line as the paragraph and mark stage direction / visual intent in a separate channel (a syntax or a sibling field). Then "carry verbatim paragraph" is literally correct and the model never touches the text at all. Cleaner doctrinally (explicit > implicit), but it pushes the spoken/visual separation onto the writer, changes the authoring format, and requires rewriting the existing 923/924 briefs (and cuts against "writers write only plain markdown narration").

**The sub-questions either option must answer** (flagged, not pre-decided): the quote-delimiter set (straight/curly/single); a paragraph with no quoted dialogue (silent/visual-only beat, or whole-paragraph-spoken?); and how the unquoted visual intent is typed (which connects directly to Q5's deferred "describes-a-visual" vocabulary).

**Why this is escalated, not coded around:** it is the same class as the Piece A re-scope — a ruling-level assumption (there, that a call site existed; here, that the paragraph is the spoken line) that the read overturned. The machinery is built and waits on the ruling; the one line that assembles text is not written on a guess. LS-12b ships the moment (a) or (b) is ruled — under (a) it is a one-function change (select-and-verify-substring instead of whole-paragraph) plus the visual-intent typing; under (b) it is the carry-verbatim line as-ruled, plus a brief-format change and fixture rewrites.

---

## Roadmap (Rev Y) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | **LS-12a — notation seam + segmentation** | ✅ **shipped + committed `7a144e76`** (sha8 `86318c82`, 147 green). |
| LS | **LS-12b — unified contract** | 🟡 **built, gated on §F.2.** Machinery (per-request enums, applicable-set validation, `registersOf` seam, index-keyed labels) correct; text-source assembly awaits the (a)/(b) ruling. |
| LS·voice·MS | **notation-narrator (spoken face)** | Scoped: **option (ii) cross-lane migration** (materializer `05.4` + compiler `audioSource` + freeze-line review surface). Deterministic-first table + LLM fallback (§N.3). Does not gate LS-12b. |
| scene-engine | **visual-intent typing (the boxes; Q5)** | Now coupled to §F.2: the unquoted prose IS the visual intent. The "describes-a-visual" vocabulary firms up once (a)/(b) is ruled. |
| LS·op | **Trust accumulation / emphasis-flip / re-derive / LV·LA** | Carry forward. |

---

*Rev Y is the build meeting reality and stopping at the right line. LS-12a is shipped and unconditional — notation can no longer be corrupted because the model never sees the literal, proven byte-exact on the real formula. LS-12b's whole contract machinery is built and correct: the model picks from the sets that actually apply and the gate now checks what compile checks. But the one line that assembles the spoken text ran into the fact the ruling didn't have in view — the writer's paragraph is stage direction plus quoted dialogue, and the committed 923 episode proves the spoken text is the selected span, not the paragraph; 924 proves a quote-parse won't separate them, because the box labels are quoted too. So the real question surfaces: when the paragraph is richer than the line, does the model SELECT the spoken span (verbatim-verified, notation-masked — selection, not authoring) with the unquoted remainder becoming the visual intent the boxes finding has been asking for, or does the brief format change so the paragraph IS the line? The recon, separately, confirmed the spoken-form migration is cross-lane (code-narration is materialize-time, so option ii), which sizes the narrator track without changing its ruled destination. The cut is one ruling away from shipping; the line that would have been a guess is, correctly, not written.*
