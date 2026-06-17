# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev Z)

**Status:** 🟢 **LS-12b SHIPPED** — the unified suggester **selection contract** (§F.2(a) ruling), built green and byte-verified. The model now SELECTS the spoken span (verbatim-substring-verified against the **masked** paragraph, notation restored after), labels intent from the **applicable** sets (speaker/cast ∈ the brief's frontmatter cast, register ∈ the speaker's declared registers), and the **unselected remainder becomes `visualIntent`** — the boxes finding closes in the same mechanism. 153 tests green (eslint + tsc + vitest), and the frozen 923 episode reproduces **byte-for-byte** through the new path (the §E.7 reproduction is in the gate, not asserted). Tarball `phase-ls-12b-selection-contract` (sha8 `c1585743`), 9 EDIT cuts, floor LS-12a, two-phase installer apply-tested both paths. The doctrine now reads: **"the model selects verbatim-verified spans and labels intent; it never authors prose."**

**Supersedes:** Rev Y. **Carries forward** the milestone, §F.1/§N (ratified), the §Z lineage, §L. Rev Z **records §F.2(a) as-built** and scopes the two follow-ons the selection unlocks (visual-intent persistence/typing/staging; the notation-narrator option-(ii) migration).

---

## §F.2(a) — as-built: the selection contract

*Tarball `phase-ls-12b-selection-contract` (sha8 `c1585743`). 9 EDIT cuts; no new files. Floor LS-12a. 153 green.*

**The flow, ordering load-bearing (mask → select-over-masked → verify-substring-against-masked → restore-into-selection):**

1. **Parse the frontmatter cast** (`parseBriefCast`) — canonical ids, fail-loud if absent. This is the closed set the model's speaker/cast pick from.
2. **Segment** (`segmentStory`, LS-12a) → the writer's beat paragraphs.
3. **Mask notation** (`extractNotation`, LS-12a) → each paragraph becomes `masked` + `spans`. The model only ever sees `⟦math:N⟧`/`⟦code:N⟧`, never `$\text{MAS}$`.
4. **Per-request schema** (`labelsSchema`) — enums bound to THIS brief: speaker/cast = the frontmatter cast; register = the union of the cast's declared registers; beat/emphasis = the frozen enums; plus `spokenText: string` (the selected span) and `index`.
5. **The model returns** index-keyed labels: `{ index, speaker, cast, register, beat, emphasis?, spokenText }`. It points, it doesn't author.
6. **Validate + assemble** (`makeModelValidator` → `validateBeatLabels` + `selectSpoken`):
   - *Applicable-set half* (`validateBeatLabels`): speaker/cast ∈ frontmatter cast, speaker ∈ cast, register ∈ `registersOf(speaker)`, beat ∈ BEATS — the E105/E209 gate, fired at suggest-time.
   - *Selection half* (`selectSpoken`): `spokenText` must be `""` **or** a verbatim substring of the **masked** paragraph — else **rejected** (`/verbatim span/`). The model cannot paraphrase, only point — structural, not trusted. `text = restoreNotation(spokenText, spans)` (notation restored INTO the verified span). `visualIntent = restoreNotation(maskedPara minus spokenText, spans).trim()` when it has word content — the unselected remainder.
   - *Coverage* (`coverParagraphs`): every paragraph labelled exactly once.
7. **`registersOf` is injected** (`SuggestOptions`), so the core is pure. The CLI provides the real one (`registersOfFromRepo(root)`, `src/generate/cli.ts`): reads the speaker's frozen `content/definitions/characters/<id>/voice.yaml`, returns its declared `registers:` filtered to the frozen vocabulary. **Register validation is config-relative** (§F.1) — a moving authored target read at suggest-time.

**Every condition Master Claude set, honored:**

| Condition | As-built |
|---|---|
| Ordering load-bearing (verify against MASKED) | `selectSpoken` checks `maskedPara.includes(spoken)`; restore happens after, on the verified span. The model never sees the literal. |
| Quote-delimiter set: none needed | Confirmed — selection is intent-based, not parse-based. No quote parsing anywhere; the 924 box-labels-are-quoted-too brittleness is absent by construction. |
| Silent/visual-only beat valid | `spokenText: ""` → `text: ""`, whole paragraph → `visualIntent`. Tested. |
| Whole-paragraph-spoken just works | substring-check passes trivially, `visualIntent` empty. Tested. |
| Unselected remainder = visual intent | `visualIntent` is the restored remainder; the boxes captured (`"stacks a tower of labeled boxes"`). Tested. |
| Selection is reviewable model output frozen at the freeze line | The selected span IS the `text` the freeze line ratifies — reviewing the sidecar text reviews the spoken selection, so mis-selection of the spoken span is caught at freeze. (The visual remainder's explicit review surface is the LS-12c follow-on; see below — and it doesn't yet feed any output, so nothing un-reviewed is voiced or staged.) |

**The clean-seam property held:** `LabelledBeat` grew an optional `visualIntent`, but `emitMoments` and `emitLabels` both project only the spoken fields (`canonicalLabel`) — so the field rides on the in-memory label while the **frozen 923 episode and sidecar are byte-identical**. Proven in-gate: `suggestLabels` (selection contract) → labels whose `stripVisual` equals `CANNED_923`, and `CANNED_923` reproduces the committed episode byte-for-byte. All the contract's ripple sites migrated (suggest / brief-to-episode / generate-from-brief / the 920 canary in emit.test) and stayed green.

---

## The two follow-ons the selection unlocks

**LS-12c — visual-intent persistence + typing + staging (cross-lane).** The selection *produces* the visual partition this cut; *consuming* it is the next. This is genuinely more than a field: (1) add `visualIntent` to `canonicalLabel` so the sidecar carries it — **this changes the frozen sidecar bytes**, the human review surface, and must be coordinated; (2) the closed **describes-a-visual vocabulary** (Q5) that types the raw remainder; (3) the scene-engine lane that stages it (the boxes actually drawn). Until then the remainder is captured but feeds no output, so nothing un-reviewed ships. This is the cut that makes the boxes render.

**Notation-narrator — option (ii), cross-lane (unchanged from Rev Y).** code-narration is materialize-time; the spoken-form migration moves code *and* math to authoring-time-frozen (materializer `05.4` + compiler `audioSource` discriminator + a freeze-line review surface). Independent of LS-12b. Deterministic-first LaTeX→speech table + LLM fallback (§N.3), the fallback frozen + reviewable.

---

## Roadmap (Rev Z) — delta only

| Track | Cut | Status |
|---|---|---|
| LS | **LS-12a — notation seam + segmentation** | ✅ shipped + committed `7a144e76`. |
| LS | **LS-12b — selection contract (§F.2(a))** | ✅ **shipped** (sha8 `c1585743`, 153 green, frozen 923 byte-verified). |
| LS·scene-engine | **LS-12c — visual-intent persistence + typing + staging** | Scoped. Sidecar review surface (changes frozen bytes) + describes-a-visual vocab + scene-engine staging. The cut that renders the boxes. |
| LS·voice·MS | **notation-narrator (spoken face)** | Scoped: option (ii) cross-lane. Independent of LS-12b. |
| LS·op | trust accumulation / emphasis-flip / re-derive / §Y.15 / LV·LA | Carry forward. |

---

*Rev Z is the cut that survived contact with what writers actually write. The model no longer authors the spoken line and no longer carries the whole paragraph — it selects the span the writer spoke, and the selection is verified to be the writer's own bytes, so paraphrase and corruption are both structurally impossible rather than trusted-not-to-happen. The doctrine refined cleanly: not "the model authors nothing" (which the briefs' real structure made unfalsifiable) but "the model selects verbatim-verified spans and labels intent." And the tell the ruling predicted held — the same selection that fixed the spoken text produced the visual partition for free: what the model didn't select is, by construction, what the scene shows. The boxes finding didn't need a second mechanism; it fell out of reading spoken-vs-shown. The frozen 923 still reproduces byte-for-byte because the spoken projection never changed — the new field rides invisibly until the scene engine is ready to stage it. The gate is green, the installer apply-tests both ways, and the one line that was a guess is now the one line that's proven.*
