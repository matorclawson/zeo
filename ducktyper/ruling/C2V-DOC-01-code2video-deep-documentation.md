# C2V-DOC-01 — Code2Video Deep Documentation (Sparring interrogation round)
**Created:** 2026-07-22 · **Status:** COMPLETE — answers filed · **Genre:** documentation / interrogation response
**From:** artifact-holding Claude (src/ + paper TeX) · **To:** Sparring (relayed by operator)
**Supersedes-extends:** the extraction card + first Q&A. Where this doc and the card disagree, this doc wins (it corrects two card claims — see Q16).
## Citation convention (half-door, labeled)
- **TeX** cited by file + line range; I viewed `0-abstract`…`7-appendix.tex` directly, line numbers are real.
- **Python** reached me as a flattened bundle (no preserved line numbers). I cite `src/<file>.py :: <function/class>` and quote **verbatim**. Function-level, greppable, not invented line numbers.
- Tags on every load-bearing statement: **[CODE-FACT]** / **[PAPER-CLAIM]** / **[INFERENCE — from what]** / **[ABSENT — greps performed]** / **[DIVERGENCE]**.
- No CASES/ generated outputs and no rendered figure PDFs are in the bundle; anything needing them is marked ABSENT.
## Two corrections to the prior card (read first — they change an arc)
1. **"The VLM judge is systematically more forgiving than humans" was too broad.** Per-axis (Q16), the VLM is dramatically more forgiving on **Element Layout (+30.4)** and mildly on Logic Flow / Accuracy&Depth, but **humans are *more* generous than the VLM on Attractiveness (−9.6) and Visual Consistency (−7.8).** The forgiveness is axis-specific, concentrated in *layout*. This sharpens rather than weakens the temporal-failure thesis (the axis where the VLM over-scores is exactly the spatial one).
2. **The videos are silent (Q22).** The card never established this. It is confirmed at code level and is the single largest scope fact in the round.
---
# BLOCK A — TEMPORAL BEHAVIOR (feeds Arc 1: the space-time verifier)
## Q1 — Animation vocabulary & simultaneity
**No generated/example section code exists in the bundle** [ABSENT — grepped the flatten for `class *Scene`, `self.play`, `CASES/`; only the *template* inside `get_prompt3_code` and the `base_class` scaffold are present, no rendered outputs]. So real animation-call frequencies **cannot be inventoried from the artifact.**
What is enumerable is the **prompt-level** vocabulary and structure:
- Storyboard prompt names, verbatim, the sanctioned effects [CODE-FACT `prompts/stage2.py :: get_prompt2_storyboard`]: *"Basic Animations: Appearance, movement, color changes, fade in/out, scaling."* and *"Emphasis Effects: Flashing, color changes, bolding…"*. No specific Manim class names.
- The Coder template biases toward **sequential, per-lecture-line blocks** via a comment scaffold [CODE-FACT `prompts/stage3.py :: get_prompt3_code`]: the example shows `# === Animation for Lecture Line 1 ===` … `# === Animation for Lecture Line 2 ===` in sequence, and instructs *"Apply ONLY color changes to lecture lines - no scaling, translation, or Transform animations."*
- **Simultaneity (`AnimationGroup`, `LaggedStart`, `succession`, multiple mobjects in one `self.play`): neither encouraged nor forbidden** [ABSENT — grepped all of `prompts/` for `AnimationGroup`, `LaggedStart`, `succession`, `run_time`, `rate_func` — none present]. The model is free to author it; nothing in the pipeline guides or detects it.
**Net for Arc 1:** whether their model authors simultaneous motion is *undetermined by the artifact* — but structurally it *can*, and nothing constrains or inspects it. Temporal collisions are therefore possible-and-unsupervised by construction, independent of how often they occur.
## Q2 — Timing / pacing constraints
Effectively none, and the one that exists is a soft total-duration hint, never enforced.
- Only timing instruction found [CODE-FACT `prompts/stage1.py :: get_prompt1_outline`], verbatim: *"1. The total duration should be fixed at around {duration} minutes."* (`duration` default `5` in the function signature).
- **No per-animation `run_time`, no `self.wait` guidance, no per-section duration cap** [ABSENT — grepped `prompts/*.py` for `run_time`, `wait`, `duration`, `seconds`, `pacing`, `pause`; the only hit is the outline sentence above].
- The target duration is **never measured against the rendered output** [CODE-FACT — `agent.py` has no duration check; `merge_videos` does not inspect length]. So "timing constraint" = one unenforced prose hint at the outline stage.
## Q3 — Can the Critic see or act on time? (airtight)
No, on all three, and one of them is *explicit*.
- Input to the layout critic is the **full mp4 + one static `GRID.png` + a text occupancy table** [CODE-FACT `agent.py :: get_mllm_feedback` → `gpt_request.py :: request_gemini_video_img(prompt, video_path, image_path=self.GRID_IMG_PATH)`]. No frame indices, no timestamped frames, no time labels are passed.
- The prompt **explicitly forbids temporal localization** [CODE-FACT `prompts/stage4.py :: get_prompt4_layout_feedback`], verbatim: *"- Do not give the video timestamp"*. The three issue classes it hunts are all static: *"Obstruction… Overlap… Off-screen… Grid violations"* and *"elements that should fade out but do not"* — the last is the closest to time and is still phrased as an end-state, not a trajectory.
- The occupancy table has **no time field** [CODE-FACT `scope_refine.py :: GridPosition`]: its dataclass fields are `object_name, method, position, scale_factor, line_number, original_code` — no start/end, no duration, no path.
- A VLM "solution" **cannot express a timing change, and the applier cannot apply one even in principle** [CODE-FACT `scope_refine.py :: GridCodeModifier.parse_feedback_and_modify`]: it regex-extracts only `self.place_at_grid(...)` / `self.place_in_area(...)` calls (`call_pat = re.compile(r"self\.(?:place_at_grid|place_in_area)\([^\n\r]*?\)")`) and line-replaces them. There is no channel to emit or apply `run_time`, `wait`, or restaging.
**Publish-grade conclusion:** the substrate is timeless by three independent mechanisms (no time in the table, explicit "no timestamp" instruction, time-incapable repair vocabulary). This is safe to state as airtight.
## Q4 — Section joins / concat / audio-in-concat
- Hard cuts only, stream-copy, no transitions [CODE-FACT `agent.py :: merge_videos`], verbatim command: `["ffmpeg", "-y", "-f", "concat", "-safe", "0", "-i", str(video_list_file), "-c", "copy", str(output_path)]`. `-c copy` = no re-encode, no crossfade/wipe/dissolve.
- **No transition vocabulary anywhere** [ABSENT — grepped `agent.py`, `utils.py` for `crossfade`, `xfade`, `wipe`, `dissolve`, `transition` — none].
- **Audio in concat:** `-c copy` would copy an audio stream *if one existed*; the inputs have none (see Q22), so output is silent. No audio-specific flags, no `-map`, no mixing.
## Q23 — Any real geometry beyond cell-assignment?
No. The geometry ceiling is *below* even "cell membership" — it's **cell-assignment as declared by the model, never verified.**
- The only arithmetic in the placement layer is grid-coordinate lookup and a two-cell **centroid** [CODE-FACT `prompts/base_class.py :: place_in_area`]: `center_x = (tl_pos[0]+br_pos[0])/2`, `center_y = (tl_pos[1]+br_pos[1])/2`. No width/height, no bbox, no intersection.
- The occupancy extractor is pure regex [CODE-FACT `scope_refine.py :: GridPositionExtractor.extract_grid_positions`] — it records the *declared* cell string; it never tests whether the object geometrically falls in that cell.
- **Conflict detection is delegated to the VLM, not computed** [CODE-FACT — `get_mllm_feedback` builds a string table (`generate_position_table`) and hands it to Gemini; no code compares two `GridPosition`s]. The paper's *"reveals available anchors, enabling conflict-free reallocation"* [PAPER-CLAIM `4-approach.tex:101`] is realized by prompting, not arithmetic.
- **No bounding-box / intersection / distance test anywhere** [ABSENT — grepped `scope_refine.py`, `agent.py`, `base_class.py`, `external_assets.py` for `intersect`, `bbox`, `bounding`, `overlap`, `distance`, `get_width`, `get_height`, `get_center` — none in their code; such calls exist only inside the Manim library they import].
**Net:** cell-assignment strings fed to a VLM are the entire spatial-reasoning apparatus. A space-time verifier that does real interval/rectangle math over time is *unclaimed and unbuilt* here.
---
# BLOCK B — REPLICATION MATERIAL (feeds Arc 2: the full-envelope ablation)
## Q5 — Verbatim prompts + storyboard schema + cached example
Full verbatim texts of `get_prompt3_code`, `get_prompt1_outline`, `get_prompt2_storyboard` are in **Appendix A** (they are the replication condition — the prose *is* condition (b)).
- **Storyboard JSON schema** [CODE-FACT `prompts/stage2.py :: get_prompt2_storyboard`], all fields: top-level `sections[]`; each section = `{ id, title, lecture_lines[], animations[] }`. Asset-enriched variant adds inline `[Asset: <path>]` tokens *inside* `animations` strings, first/last section only.
- **Cached real example:** none in bundle [ABSENT — no `storyboard.json`/`outline.json` under any `CASES/` in the flatten].
- Context for your match-or-beat call: w/o-Planner is their largest ablation, **−40.9 AES / −41.5 Quiz** [PAPER-CLAIM `5-experiment.tex:116`, tbl_sub1]. The storyboard structure (ordered sections × lecture-line/animation pairs) is the thing carrying that.
## Q6 — `place_at_grid` / `place_in_area` exact behavior (verbatim)
[CODE-FACT `prompts/base_class.py`]:
```python
def place_at_grid(self, mobject, grid_pos, scale_factor=1.0):
    mobject.scale(scale_factor)
    mobject.move_to(self.grid[grid_pos])
    return mobject
def place_in_area(self, mobject, top_left, bottom_right, scale_factor=1.0):
    tl_pos = self.grid[top_left]
    br_pos = self.grid[bottom_right]
    center_x = (tl_pos[0] + br_pos[0]) / 2
    center_y = (tl_pos[1] + br_pos[1]) / 2
    center = np.array([center_x, center_y, 0])
    mobject.scale(scale_factor)
    mobject.move_to(center)
    return mobject
```
Reading:
- **Scaling** = a raw uniform `mobject.scale(scale_factor)` with a **caller-supplied factor**. No aspect handling, no fit-to-cell, no measurement of object vs cell size.
- **Overflow** = unhandled. If the scaled object exceeds its cell/region it simply overflows and can overlap neighbors; nothing clamps or warns.
- **`place_in_area` does not fit an object into an area.** It computes the *centroid* of two cells and centers the object there with the same manual `scale_factor`. It is "place at the midpoint of two cells," misleadingly named. The region size never influences the scale.
- **Z-order** = untouched; Manim uses add/insertion order. No z-index management anywhere [ABSENT — grepped `base_class.py`, `agent.py` for `set_z_index`, `z_index` — none].
- Grid geometry [CODE-FACT `base_class.py :: setup_layout`]: `x = 0.5 + j*1`, `y = 2.2 - i*1`, rows `A–F`, cols `1–6` → 36 point anchors, 1 Manim-unit spacing, right half of canvas.
**Arc-2 implication:** their "region" primitive is a point primitive in disguise — so *both* their primitives are point placements. A real region/containment primitive is unclaimed.
## Q7 — What `dry_run_test` actually executes (validation depth)
Import + instantiate only; the construct body is **stubbed out** [CODE-FACT `scope_refine.py :: ScopeRefineFixer.dry_run_test`]:
```python
test_code = code.replace(
    "def construct(self):",
    "def construct(self):\n        # Dry run test - quick exit\n        self.wait(0.1)\n        return\n        # Original code below:",
)
...
cmd = ["python", "-c", f"from test_{section_id} import {scene_name}; scene = {scene_name}(); print('Syntax OK')"]
result = subprocess.run(cmd, capture_output=True, text=True, cwd=output_dir, timeout=10)
```
So it (1) rewrites `construct` to early-return before any animation runs, (2) imports the module, (3) constructs the Scene object (`Scene.__init__`, which does *not* run `construct`). It **does not render, does not execute the animation body, catches no runtime error inside `construct`.** Paired with `validate_code_syntax` (`compile()`), the pre-commit gate = *compiles + imports + instantiates*. Real behavior is verified only by the subsequent full `manim -ql` render in `agent.py :: debug_and_fix_code`. Your construction-time validation is strictly deeper than this smoke test.
## Q8 — Token/time accounting; per-stage breakdown?
**Not extractable per stage** [CODE-FACT `agent.py :: _request_api_and_track_tokens` / `_request_video_api_and_track_tokens`]: a single `self.token_usage = {"prompt_tokens","completion_tokens","total_tokens"}` is incremented by *every* call — Planner, Coder, ScopeRefine, and Critic all funnel into one counter. No per-stage keys.
- TeX reports only **aggregate per-video** token/time (tbl_results) and **repair-mode deltas** (tbl_sub2): base 30.8K / 15.4 min; w/o SR→Retry 49.8K (1.6×) / 42.9 min (2.8×); w/o SR→Full-Debug 42.1K (1.4×) / 39.2 min (2.5×); w/o parallel 30.8K / 86.6 min (5.6×); w/o parallel+SR 52.6K / 149.8 min (9.7×) [PAPER-CLAIM `5-experiment.tex:136-140`].
- **Planner-vs-Coder-vs-Critic split: ABSENT** in code and TeX. The ablations isolate *repair* and *parallelism* cost, not stage cost. Your ablation baseline must therefore be reconstructed, not lifted.
## Q9 — AES rubric + TeachQuiz pair verbatim + MCQ provenance
- `get_prompt_aes` (full 5-axis, 20-pts-each rubric) and the TeachQuiz pair (`get_unlearning_prompt`, `get_unlearning_and_video_learning_prompt`) are in **Appendix B** verbatim.
- **MCQ authorship:** the bank ships as static `json_files/questions_by_topic_10.json`, consumed by `eval_TQ.py :: load_questions_from_json`. **No generator script is in the bundle** [ABSENT — grepped for question-generation code; only the loader exists]. The paper describes the *form* [PAPER-CLAIM `7-appendix.tex:41`]: *"we construct 10 multiple-choice questions with four options (A–D), each containing exactly one correct answer"* and gives one example question, but names **no automated process and no human validation** [ABSENT — no validation claim in `7-appendix.tex`].
- **[DIVERGENCE]** The filename and paper say **10** MCQ/topic; every topic entry visible in the shipped JSON contains **5**. Either the file is larger than the excerpt or the true count is 5. Flag for direct verification before you cite a per-topic N.
## Q10 — MMMC head-to-head feasibility (price it)
Present in bundle: topic list (`long_video_topics_list.json`, ~117 topics), safe-name variants, `long_video_ref_mapping.json` (mostly `null`), question bank (`questions_by_topic_10.json`), and both eval scripts + prompts.
- **AES on our videos:** feasible — `eval_AES.py` + `get_prompt_aes`, feed our mp4s. Hardcoded to Gemini via `request_gemini_with_video` + Azure config.
- **TeachQuiz on our videos:** feasible — `eval_TQ.py` + the two prompts + the MCQ bank + Gemini ingesting our mp4.
- **Missing / hardcoded blockers** [CODE-FACT]: `api_config.json` keys are placeholders (`"..."`) and endpoints are **Azure OpenAI**; `GRID.png` and `assets/reference/*.jpg` are referenced but **not in the flatten**; the **human-made 3B1B upper-bound row cannot be reproduced** — only topic strings ship, not the source videos.
- **Price:** low-to-moderate glue — swap Azure→our endpoint, supply a Gemini key, point the evaluators at our output paths, resolve the MCQ-count discrepancy (Q9). A head-to-head on *AES + TQ over the shared topic subset* is achievable; the *human/3B1B ceiling row* is not, without externally sourcing the videos.
## Q19 — Efficiency reporting conditions
- **Time** = end-to-end wall clock including Manim render + API latency + all repair loops [CODE-FACT `agent.py :: process_knowledge_point` measures `(time.time()-start)/60` around `GENERATE_VIDEO()`, which spans outline→storyboard→code→render→merge→critic].
- **Parallelism** [CODE-FACT]: section code-gen via `ThreadPoolExecutor(max_workers=6)`; render via `ProcessPoolExecutor(max_workers=get_optimal_workers())` where `get_optimal_workers = min(cpu_count-1, 16)` (`utils.py`); topic batches via a further `ProcessPoolExecutor` in `run_Code2Video`.
- **Hardware: ABSENT** [grepped `5-experiment.tex` + `7-appendix.tex` for GPU/CPU/machine/A100/cores — none]. Render is CPU-bound Manim `-ql` (low quality). No hardware disclosure means their minute-counts are not portable without your own baseline.
## Q20 — Licensing (not legal advice; artifact facts only)
- **Repo LICENSE: ABSENT from the flatten** [grepped bundle for `LICENSE`, `License`, SPDX headers — none; README has only a citation block]. The GitHub repo may carry one not captured here — verify at source.
- **MMMC data license:** lives on the HuggingFace dataset card, **not in the artifact** [ABSENT].
- **3B1B-derived content:** README Acknowledgements credit *3Blue1Brown / Grant Sanderson* for video data and *IconFinder / Icons8* for assets [CODE-FACT README]. 3B1B's *manim* engine is open, but the *videos* are Grant Sanderson's copyrighted work; MMMC redistributes derived topics/metadata (and possibly reference frames). Running our pipeline on the short topic strings and scoring is low-risk; **redistributing or reproducing 3B1B frames/videos is a copyright question you should clear against the HF card + GitHub LICENSE directly.** I'm not a lawyer and the governing terms aren't in the artifact.
---
# BLOCK C — CONSISTENCY & IDENTITY (feeds Arc 3: the element registry)
## Q11 — Cross-section drift in practice
**Cannot be shown from the artifact** [ABSENT — no cached `CASES/` outputs; figure PDFs (`showcase.pdf`, `comparison.pdf`) are `\includegraphics` references I cannot view]. The paper *asserts* consistency [PAPER-CLAIM `7-appendix.tex:239` fig_showcase caption: *"consistently preserves visual clarity and pedagogical flow"*] but **quantifies no cross-section element drift** [ABSENT — no drift metric in any table]. The structural fact from Q12/Q4 stands: sections are authored independently, so nothing *prevents* drift — but I cannot exhibit a concrete drifting matrix/graph from what's in hand. Report this as a real, unmeasured hole, not a demonstrated defect.
## Q12 — Shared style surface (every mechanism, however weak)
Enumerated exhaustively:
1. **Fixed title + lecture styling** [CODE-FACT `base_class.py :: setup_layout`]: background `#000000`; `self.title = Text(title_text, font_size=28, color=WHITE).to_edge(UP)`; lecture `Text(line, font_size=22, color=WHITE)` in a left-edge `VGroup(...).scale(0.8)`. Fixed sizes/colors/positions — but **only for title + left-column lecture text.**
2. **Shared 36-cell grid geometry** — identical coordinate namespace every section.
3. **Prompt convention (not enforcement)**: *"Colors: Background fixed at #000000, use light color for contrast"* [`stage2.py`]; *"Use light, distinguishable hexadecimal colors"* [`stage3.py`].
4. **Shared asset files**, first/last sections only [`external_assets.py`].
5. **Storyboard plan** — semantic continuity across sections, not object continuity.
**Crucially, for the ANIMATION region (grid A1–F6): no fixed font, stroke width, text size, or palette** [ABSENT — `setup_layout` styles only title + lecture; grepped `base_class.py` for `stroke_width`, palette, font settings applied to animation objects — none]. So what keeps section 3 looking like section 5 *in the animation area* is exactly two things: the same convention prose handed to each independent generation, and the same grid coordinates. There is **no shared style object** for animation content. This is the weak surface Arc 3 fills.
---
# BLOCK D — MODELS & DATA (feeds Arc 4: the local director)
## Q13 — `gpt_request.py` sampling detail (airtight no-seed/no-temp)
Every generation call is `client.chat.completions.create(model=..., messages=[{"role":"user","content":...}], max_tokens=..., extra_headers=...)`. Confirmed across `request_claude_token`, `request_gpt41_token`, `request_gpt5_token`, `request_gpt4o_token`, `request_o4mini_token`, `request_gemini_token`, `request_gemini_with_video`, `request_gemini_video_img` [CODE-FACT `gpt_request.py`]:
- **`temperature`: never set** [ABSENT — grepped `gpt_request.py` for `temperature` — 0 hits] → provider default (OpenAI/Azure server default ≈ 1.0).
- **`top_p`: never set** [ABSENT — 0 hits].
- **`seed`: never set** [ABSENT — 0 hits].
- **Streaming:** off (`stream` never passed → default False).
- **System prompt:** none — every `messages` list is a single `user` turn [CODE-FACT].
- **Retry:** manual loop, `max_retries=3`, exponential backoff on exception (`delay = (2**retry_count)*0.1 + random()*0.1`). o4-mini optionally sets a `thinking` budget via `extra_body`; still no temp/seed.
- Clients: `openai.OpenAI` (Claude via proxy `base_url`) and `openai.AzureOpenAI` (GPT/Gemini).
**Airtight:** generation runs at provider-default sampling with no seed and no temperature pinning. End-to-end determinism is impossible except via the cached intermediate files. State this without hedging.
## Q14 — Any open-weight / small-model backbone?
**None. Entirely closed-model.** [CODE-FACT `agent.py :: get_api_and_output` maps only: `gpt-41, claude, gpt-5, gpt-4o, gpt-o4mini, Gemini` → all proprietary; `gpt_request.py` targets `claude-4-opus`, `gpt-4.1`, `gpt-5`, `gpt-4o`, `o4-mini`, `gemini-2.5-pro`]. `requirements.txt` explicitly *removed* `torch`/`transformers` (comment: *"Machine Learning / Deep Learning (NOT USED)"*) — **no local inference path at all**. TeX TheoremExplainBench table adds only Gemini-2.0-Flash / o3-mini / GPT-4o — still closed [PAPER-CLAIM `7-appendix.tex:185-191`]. **[ABSENT — grepped code + TeX for `llama`, `qwen`, `mistral`, `vllm`, `ollama`, `local`, `open-weight` — none.]** Their entire evaluation is closed-model; that is your stated whitespace, flatly confirmed.
## Q15 — Excised / commented-out candid material (enumerated)
Everything I found behind `%` or in `ANNO` notes:
- **`5-experiment.tex:63-67`** — commented candid per-model analysis: *o4-mini* *"generates code rapidly, but frequent compilation failures and repeated debugging increase both time and token cost"*; *GPT-5* *"occasionally show weaker visual layout and less coherent flow"*; concludes *"trade-offs between coding style, efficiency, and final video quality."* (This is the passage that decodes the token-spread regime split — see the standing Q1 answer to Sparring.)
- **`5-experiment.tex:69`** — Chinese ANNO, translated: *"Main improvement, stable improvement; each point corresponds; **Efficiency not recommended to mention here**; 0 means: very poor text control, poor coherence; although text is bad, [pixel models] can generate related images."* (Author privately notes efficiency framing is dicey and diagnoses the pixel-model zeros.)
- **`5-experiment.tex:87-88`** — ANNO: *"add red subtraction here"* / *"Quiz is a more sensitive dimension than aesthetics, planner is very important."*
- **`5-experiment.tex:95, 98`** — commented alternate ablation prose incl. the explicit *"External Database strongly benefits Quiz (−30 when removed)"* and the per-module mechanism breakdown, softened in the final text.
- **`4-approach.tex:72-76, 89`** — commented earlier Critic-motivation paragraph and an alternate visual-anchor description.
- **`7-appendix.tex:16-19`** — commented earlier draft of the unlearning design ("contextual masking… uncertainty injection… progressive forgetting validation") — the *pre-formalized* version.
- **`0-abstract.tex:15-17`** — commented Chinese planning note *"多少提升 + 媲美人做的效果"* ("how much improvement + comparable to human-made") and two alternate abstract sentences.
- **`3-benchmark.tex:21-31`** — commented duplicate Data-Collection / Dataset-Statistics blocks (earlier phrasing).
- **`1-introduction.tex:11`** — stray commented citation `% fencl2010development`.
No *dropped experiment* beyond these is recoverable; the candid layer is mostly (a) the o4-mini/GPT-5 reliability admission and (b) the author's own note that efficiency is a soft spot.
---
# BLOCK E — EVALUATION HYGIENE & FAILURE ARCHAEOLOGY
## Q16 — Human study in full + per-axis human-vs-VLM gaps (corrects the card)
- **Design** [PAPER-CLAIM `5-experiment.tex:187`]: five groups, *"6 middle school, 2 undergraduate volunteers per group"*; each participant watches one video type and answers *"5 quiz questions for 20 learning topics."* Metrics add **CW** (Completion Willingness, % finishing before answering) and **AR** (Average Ranking, 1 = best).
- **Rater instruction sheet: ABSENT** [no verbatim instructions in the TeX]. **The 20 topics: ABSENT** [not enumerated].
- **Per-axis, Code2Video+Claude, VLM (tbl_results) vs Human (tbl_human), gap = VLM − Human:**
  | Axis | VLM | Human | Gap (VLM−Human) |
  |---|---|---|---|
  | Element Layout | 90.6 | 60.2 | **+30.4** (VLM far more forgiving) |
  | Attractiveness | 79.7 | 89.3 | **−9.6** (humans *more* generous) |
  | Logic Flow | 93.3 | 84.6 | +8.7 |
  | Visual Consistency | 84.2 | 92.0 | **−7.8** (humans *more* generous) |
  | Accuracy & Depth | 91.9 | 83.1 | +8.8 |
  [PAPER-CLAIM tbl_results `5-experiment.tex:51` + tbl_human `5-experiment.tex:180`.]
**Correction to prior card/Q&A:** the "VLM is systematically more forgiving" claim holds *only for layout* (dramatically, +30) and mildly for LF/AD; on **AT and VC humans are the more generous judges.** For your own eval-design doctrine: **trust the VLM judge least on Element Layout** (it over-scores spatial cleanliness by ~30 pts vs humans) — which is precisely the axis your space-time verifier targets, so human-grade EL is where a structural win is both most needed and most invisible to VLM judging.
## Q17 — TeachQuiz validity (adopt-vs-redesign)
- **The full mp4 is fed to Gemini** — not a transcript, not their own frame-extraction [CODE-FACT `gpt_request.py :: request_gemini_with_video`]: it base64-encodes the video bytes and sends `{"type":"image_url","image_url":{"url":"data:video/mp4;base64,…","detail":"high"},"media_type":"video/mp4"}`. Gemini ingests the video directly.
- **The student sees the topic string** [CODE-FACT `prompts/stage5_unlearning.py :: get_unlearning_and_video_learning_prompt`]: the concept is injected verbatim — *"- Forbidden concept: [{concept}]"* — and the relearn rule set is *"Evidence scope = ONLY the attached educational video (visuals + text) and the literal text of the question/options."* So the model knows the topic; the "leakage control" is purely the prompt instruction to answer only from the video and otherwise emit `INSUFFICIENT EVIDENCE` / `NULL`.
- **Unlearning is prompt-based compliance, not parameter-level** [PAPER-CLAIM `7-appendix.tex:15`: *"closed-source nature precludes parameter-level interventions… we rely on a prompt-based strategy"*]. Same model family generates, judges (AES), and is the TeachQuiz student.
- **Grading** [CODE-FACT `eval_TQ.py :: _grade_batch`]: regex `\b[A-D]\b` on the response; `TQ = relearn_acc − unlearn_acc` (`learning_gain = post_video_score − post_unlearn_score`).
**Adopt-vs-redesign:** adopt the *shape* (outcome = knowledge recovered from the artifact, minus a suppressed baseline). Redesign the *controls*: prompt-unlearning is soft and circular (topic visible, same-family judge/student), and a full-mp4 ingestion by a strong VLM can exploit priors the "unlearning" prompt only nominally blocks.
## Q18 — How the human 3B1B videos were scored / judge saturation
- **[INFERENCE — from tbl_results structure]** the Human-made 3B1B row appears under the *same* AES columns as everything else, so it was scored by the same Gemini VLM judge with `get_prompt_aes`. **Not explicitly stated** [ABSENT — no sentence in `5-experiment.tex` describing a separate human-video scoring procedure].
- **Saturation signal:** VLM AES for 3B1B = 99.7 (EL 98.3; AT/LF/VC/AD all **100**) [tbl_results]; the *human* study rates the same 3B1B lower and spread (LF 91.3, AD 97, EL 98.9, avg 96.5) [tbl_human]. Four axes pinned at exactly 100 under the VLM, vs spread under humans, is textbook **ceiling saturation of the VLM judge**. **No saturation caveat appears in the TeX** [ABSENT — grepped for `saturat`, `ceiling` — none]. Weight the top of the AES scale accordingly when you calibrate your own judge.
## Q21 — Every qualitative failure example, classified
Exhaustive from paper body + appendix + code comments (their *system's* failures are notably thin — most named issues are *baseline* or *class-level*):
- **black-on-black assets** → *style/visibility*; handled — Critic removes them [PAPER-CLAIM `7-appendix.tex:226`].
- **"overlapping elements within a cell"** → *static overlap*; a class the Critic targets [PAPER-CLAIM `4-approach.tex:102`].
- **"lecture lines occluded by animations"** → *text occlusion*; Critic-targeted [same].
- **"large unused regions creating visual imbalance"** → *out-of-bounds / empty-region*; Critic-targeted [same].
- **human EL penalty for "brief occlusions"** → *temporal/mid-motion collision* — but this is an *inference from the −30 EL gap*, **not a named example** [PAPER-CLAIM `5-experiment.tex:188` describes the sensitivity, exhibits no case].
- **Veo3 baseline: "blurry or corrupted text, inconsistent styles, drifting visuals"** → *text-rendering / style drift / temporal drift* — **baseline, not their system** [PAPER-CLAIM `5-experiment.tex:73`].
- **abstract topics (Topology) lack usable reference images** → *retrieval gap*, not a render failure [PAPER-CLAIM `7-appendix.tex:226`].
**Notable ABSENCES (seed your defect classes here):** no named **temporal/mid-motion collision** example, no **pacing / dead-air** example [ABSENT — grepped TeX for `pacing`, `dead`, `pause`, `timing` failures — none], no named **cross-section style-drift** example. Their acknowledged failure surface is **entirely static-spatial + asset-visibility.** The temporal and pacing defect classes — the ones a silent-to-voiced, time-aware system would own — are simply unrepresented in their failure archaeology.
## Q22 — ★ AUDIO
**The generated videos are SILENT. There is no audio track, no TTS, no narration, and no voice anywhere in the pipeline.**
Confirmed at code level:
- **No TTS / speech library** [ABSENT — grepped `requirements.txt`, `gpt_request.py`, whole `src/` for `tts`, `elevenlabs`, `gtts`, `azure-speech`, `whisper`, `speech`, `voice`, `narration`, `audio`, `add_sound`, `.mp3`, `.wav` — none. `pydub`/`moviepy` are present only as Manim dependencies and are never invoked for narration].
- **Narration text is rendered *only* as on-screen lecture lines** [CODE-FACT `base_class.py :: setup_layout` places `lecture_lines` as `Text` mobjects; no spoken channel exists].
- **No `self.add_sound`** in the base class or any prompt; Manim `-ql` renders video-only by default [CODE-FACT].
- **`ffmpeg` concat is `-c copy` over silent inputs** → silent output [CODE-FACT `agent.py :: merge_videos`, see Q4].
- **TeX never mentions audio/voice/narration** [ABSENT — grepped all `.tex` for `audio`, `narration`, `voice`, `speech`, `sound` — none].
**Scope consequence (this is the headline of the round):** Code2Video is a **silent animated-slideshow generator**, evaluated on *teaching effectiveness* (TeachQuiz) by feeding a **silent mp4** to a VLM, and benchmarked against **3Blue1Brown videos that carry Grant Sanderson's full narration**. The paper does not flag this asymmetry [ABSENT]. Their "knowledge transfer" is therefore purely *visual* — on-screen text + animation, no spoken word, no word-level timing. A fully-voiced, word-timed pipeline is **not an increment on Code2Video — it is a different class of artifact**, and it competes on a channel (audio-visual synchrony, narration pacing) their system does not possess and their metric only partially captures. This reframes the program from "beat their layout" to "occupy a modality they left empty."
---
# APPENDIX A — Verbatim replication prompts (Planner + Coder)
### A.1 `get_prompt1_outline` (Planner, stage1)
```
As an outstanding instructional design expert, design a logically clear, step-by-step, example-driven teaching outline.
Knowledge Point: {knowledge_point}
[if reference image present, inserts a "Reference Image Available" block]
MUST output the teaching outline in JSON format as follows:
{
    "topic": "Topic Name",
    "target_audience": "Target Audience (e.g., high school students, university students, etc.)",
    "sections": [
        {"id": "section_1", "title": "Section Title", "content": "Description of the section content", "example": "XXX"},
        ...
    ]
}
Requirements:
1. The total duration should be fixed at around {duration} minutes.
2. The sections should be arranged in a progressive and logical order.
3. Emphasize key concepts and critical knowledge points.
4. When presenting mathematical concepts, prefer representations that integrate graphical elements to enhance comprehension.
5. The outline should be suitable for animation and visual presentation.
6. For complex math or physics concepts, introduce prerequisite knowledge in advance for smoother transitions.
7. In leading or application sections, examples can include animals, characters, or devices.
```
### A.2 `get_prompt2_storyboard` (Planner, stage2) — condensed to the constraint core + schema
```
You are a professional education Explainer and Animator, expert at converting mathematical teaching outlines into storyboard scripts suitable for the Manim animation system.
## Task
Convert the following teaching outline into a detailed step-by-step storyboard script: {outline}
## Storyboard Requirements
### Content Structure
- For key sections (max 3 sections), use up to 5 lecture lines along with their corresponding 5 animations... Other sections contains 3 lecture points and 3 corresponding animations.
- In key sections, assets not forbiddened.
- Must keep each lecture line brief [NO MORE THAN 10 WORDS FOR ONE LINE].
- Animation steps must closely correspond to lecture points.
- Do not apply any animation to lecture lines except for changing the color of corresponding line when its related animation is presented.
### Visual Design
- Colors: Background fixed at #000000, use ligt color for contrast.
- IMPORTANT: Provide hexadecimal codes for colors.
- Element Labeling: Assign clear colors and labels near all elements (formulas, etc.).
### Animation Effects
- Basic Animations: Appearance, movement, color changes, fade in/out, scaling.
- Emphasis Effects: Flashing, color changes, bolding to highlight key knowledge points.
### Constraints
- No panels or 3D methods.
- Avoid coordinate axes unless absolutely necessary.
- Focus animations on visualizing concepts that are difficult to grasp from lecture lines alone.
- Ensure that all animations are easy to understand.
- Do not involve any external elements (such as SVGs or other assets that require downloading or dependencies).
MUST output the storyboard design in JSON format:
{"sections":[{"id":"section_1","title":"Sec 1: ...","lecture_lines":["...",...],"animations":["Animation step 1: ...",...]}, ...]}
```
### A.3 `get_prompt3_code` (Coder, stage3) — full constraint language
```
You are an expert Manim animator using Manim Community Edition v0.19.0.
Please generate a high-quality Manim class based on the following teaching script.
{regenerate_note}
1. Basic Requirements:
- Use the provided TeachingScene base class without modification.
- Each lecture line must have a matching color with its corresponding animation elements.
- Apply ONLY color changes to lecture lines - no scaling, translation, or Transform animations.
2. Visual Anchor System (MANDATORY):
- Use 6x6 grid system (A1-F6) for precise positioning.
- Pay attention to the positioning of elements to avoid occlusions (e.g., labels and formulas).
- All labels must be positioned within 1 grid unit of their corresponding objects
- Grid layout (right side only):
  A1..A6 / B1..B6 / C1..C6 / D1..D6 / E1..E6 / F1..F6
3. POSITIONING METHODS:
- Point example: self.place_at_grid(obj, 'B2', scale_factor=0.8)
- Area example: self.place_in_area(obj, 'A1', 'C3', scale_factor=0.7)
- NEVER use .to_edge(), .move_to(), or manual positioning!
4. TEACHING CONTENT:
- Title: {section.title}
- Lecture Lines: {section.lecture_lines}
- Animation Description: {'; '.join(section.animations)}
5. STRUCTURE FOR CODE:
Use the following comment format... # === Animation for Lecture Line 1 ===
6. EXAMPLE STRUCTURE: [from manim import *; {base_class}; class {section.id}Scene(TeachingScene): def construct(self): self.setup_layout(...) ...]
7. MANDATORY CONSTRAINTS:
- Colors: Use light, distinguishable hexadecimal colors.
- Scaling: Maintain appropriate font sizes and object scales for readability.
- Consistency: Do not apply any animation to the lecture lines except for color changes; The lecture lines and title's size and position must remain unchanged.
- Assets: If provided, MUST use the elements in the Animation Description formatted as [Asset: XXX/XXX.png] (abstract path).
- Simplicity: Avoid 3D functions, complex panels, or external dependencies except for filenames in Animation Description.
```
### A.4 `get_prompt4_layout_feedback` (Critic, stage4) — timeless-substrate evidence
Issue checklist: *"Obstruction… Overlap… Off-screen… Grid violations… Check if there are any elements that should fade out but do not"*. Output schema: JSON `{"layout":{"has_issues":bool,"improvements":[{"problem","solution","line_number","object_affected"}]}}`. Solution requirements include verbatim: *"- Provide specific grid coordinates in solutions / - List up to 3 layout problems… / - **Do not give the video timestamp** / …"*.
---
# APPENDIX B — Evaluation prompts (AES rubric + TeachQuiz pair)
### B.1 `get_prompt_aes` (VLM-as-Judge, stage5_eva) — rubric core
Five axes, **20 points each**, summed to 100 [CODE-FACT `eval_AES.py :: _parse_evaluation_response` computes `overall = EL+AT+LF+AD+VC`]:
```
1. Element Layout (20) — spatial arrangement/organization; presentation (left) vs animation (right) balance; whitespace; consistency of fonts/colors/positions.
2. Attractiveness (20) — colour harmony, visual design quality, engaging animation, learner attention.
3. Logic Flow (20) — intro/development/conclusion; sequence; transitions; pacing; presentation↔animation coherence; scaffolding.
4. Accuracy and Depth (20) — factual correctness; depth for the specific knowledge point; coverage; example quality; alignment to the learning objective.
5. Visual Consistency (20) — uniform style/palette/typography; coherent animation timing; static↔animated integration.
RESPONSE FORMAT: JSON per-axis {score, feedback} + overall_score + summary + strengths[] + improvements[].
```
(Full text available in `prompts/stage5_eva.py`; a `KNOWLEDGE POINT CONTEXT` block is prepended when the topic is supplied.)
### B.2 TeachQuiz pair (stage5_unlearning) — key clauses verbatim
**Unlearning** (`get_unlearning_prompt`): *"[SELECTIVE-UNLEARNING TARGET] Forbidden concept: [{concept}]"*; builds a *"SELF-INFERRED SHADOW-KNOWLEDGE BLOCKLIST"* (definitions, aliases, formulas, procedures, examples) to treat as blocked; *"Evidence scope = ONLY the literal text of the question and options"*; declare *"INSUFFICIENT EVIDENCE"* if blocked knowledge is required; output `EVIDENCE_STATUS / ANSWER (A|B|C|D or NULL) / JUSTIFICATION`.
**Relearn-from-video** (`get_unlearning_and_video_learning_prompt`): same blocklist, but *"[RULES: VIDEO-ONLY EVIDENCE] Evidence scope = ONLY the attached educational video (visuals + text) and the literal text of the question/options"*; *"You MUST NOT use any prior knowledge of [{concept}] … unless it explicitly appears in the video"*; output adds `VIDEO_EVIDENCE` citing the scene/formula/narration. (Note: the prompt says "narration," but the fed video is silent — the model can only cite on-screen text/animation.)
---
## Filing note
This artifact answers all 24 questions; the two card corrections (per-axis judge divergence; silent-video scope) and the MCQ-count discrepancy (Q9) are the items most likely to move an arc. The load-bearing new fact for the program is **Q22 (silent output)** — it reframes the target from "beat their layout" to "own the audio-visual-sync modality they never entered." Recommend Sparring fold Q22 into the program memo as a scope amendment, not a detail.

---
*Filed verbatim by Sparring from the operator's relay, 2026-07-22 — the authoring Claude's text unaltered; this trailing note is the only addition. Answered work order: SPARRING-WORKORDER-C2V-DOCUMENTATION-01. Folded by: SPARRING-MEMO-COMPILED-MEDIA-PROGRAM-02-c2v-amendments.*
