---
sow: motion-residual
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/.worktrees/temporal-ir-experiment
branch: temporal-ir-experiment/probe
last_host: rodbot
issue_first: true
requested_by: "RULING-285(b); intake/2026-08-14-ducktyper-temporal-ir-experiment.md; Charter-motion-residual-temporal-ir-spec.md §10 'The validating experiment'"
landing_commit: not-yet-merged
genre: sow
done_when: "N/A — this rev's status is FINDING/RESTING: the validating experiment (charter §10)
  has been RUN to completion against both a real and a weaker/local model, its result is the
  ledger claim below, and no further action is chartered by RULING-285 for this stream regardless
  of the pass/fail split it found. See ledger entry `temporal-ir-experiment-1` for the runnable
  check."
restaufwand: 0
ledger:
  - claim: temporal-ir-experiment-1
    state: FINDING
    commit: ducktyper@32907aba
    check: "cd /Users/rodbot/code/zeroemployeeorg/.worktrees/temporal-ir-experiment/experimental/temporal-ir-probe && npx vitest run src/calendar.test.ts  → 16/16 tests green (adversarial cases per charter §9 + 2000-trial property test); npx tsx harness/run.ts  → re-runs the live 4-leg experiment against claude-cli and ollama:qwen3:latest, writes a fresh timestamped JSON to results/ alongside the two already-committed real runs (results/run-2026-08-17T17-08-30-632Z.json is the complete 4-leg run this SOW's claim is grounded in)"
    gate: "none — this is a throwaway probe outside packages/*, not wired into the root `make verify`/`npm run build` graph by design (RULING-285b: standalone, not a workspace member); the check above is the probe's own full self-contained gate (test suite + live re-run), run directly rather than through the monorepo's gate"
---

# motion-residual SOW-1 (filed under stream `temporal-ir-experiment`) — the validating experiment, run

> **Stream-id note:** this SOW is filed by stream `temporal-ir-experiment` (per RULING-285's
> `binds: [motion-residual, temporal-ir-experiment]`), but lands in the shared `sow/motion-residual/`
> directory per this stream's spawn instructions, since both streams trace to the same charter and
> the operator asked for them to be filed together. `sow-lint`'s `_stream_of` reads the stream as a
> **path fact** (the directory under `sow/`), so this file lints as belonging to stream
> `MOTION-RESIDUAL` for numbering/collision purposes even though its actual author is the
> `temporal-ir-experiment` seat. Naming this explicitly so a future reader — human or linter — isn't
> confused about which seat authored which content. The sibling `motion-residual` build stream (a
> separate seat, building `@sa/motion` per RULING-285(a)) owns `packages/motion/` exclusively; this
> stream touched nothing under `packages/*` at all.

## 0 — authorization

- **RULING-285(b)**: "temporal-ir-experiment's next SOW builds ONLY the reservation types +
  conflict validator as a standalone, throwaway-if-failed probe, runs the two-elements-crossing
  scenario against a real model, and files its result as a learning — it does not land a
  schema-version bump on ducktyper main regardless of outcome, and does not touch feat/54-arxiv."
- **Charter** `Charter-motion-residual-temporal-ir-spec.md` §10 "The validating experiment" — the
  literal spec for this SOW, quoted and followed step-by-step below.
- **RULING-285 §2** delegates the exact model choice to this stream, recorded in §2 below.

This SOW does **not** ask for a ruling and does not report a scope deviation from any prior rev —
this is the stream's first and only rev. `abweichung:` is not applicable.

## 1 — what was built (the minimal slice, nothing more)

All code lives at `experimental/temporal-ir-probe/` in the `ducktyper` repo, on branch
`temporal-ir-experiment/probe`, **outside** `packages/*` — not a workspace member, not wired into
the root build, does not touch `@sa/episode-ir`'s real schema, does not touch `packages/motion/`.

- `src/calendar.ts` — `Reservation`, `Plane`, `CellId`, `Frame`, `at()`, `move()`, `conflicts()`,
  `validateScene()`, and `SceneBuilder` (charter §4.3/§4.5/§4.6's shapes, kept minimal: `move()`
  here computes ONE straight-line Bresenham-swept reservation per call — no subdivision, no
  easing/overshoot envelope. Charter §4.4/§6.2 machinery is explicitly out of scope per
  RULING-285(b) — "no motion, no corridor, no renderer" is the charter's own §10 framing for this
  probe).
- `src/staticPositionControl.ts` — the control schema (charter §10 step 4): a builder with no
  cross-element check at all, so a colliding scene can always be `finish()`-ed.
- `src/workedExamples.ts` — 5 worked examples: charter §4.7's naive-crossing-rejected case
  verbatim, its restaged-by-timing and restaged-by-route cases (route case corrected from the
  charter's literal numbers — see the callout in §3 below, a real bug this SOW caught in its own
  worked example, not in the validator), plus touching-intervals and cross-plane-overlap (both
  named in charter §9's adversarial list).
- `src/calendar.test.ts` — 16 tests: the 5 worked examples, the charter §9 adversarial set stated
  directly (touching intervals PASS, single-frame overlap FAIL, same-element-twice PASS,
  cross-plane PASS, swept-footprint excursion into an occupied neighbour cell FAIL — built as a
  `move()` passing *through* an occupied cell without ending there, so an endpoints-only
  implementation would wrongly pass it and only a real swept-footprint check catches it),
  structural refusals (out-of-bounds, inverted interval), a 2000-trial property test (validator's
  verdict agrees with a brute-force pairwise `conflicts()` scan on randomly generated reservation
  sets, per charter §9's "Calendar — property-based"), and a symmetry check.
- `harness/` — `prompt.ts` (the reservation-only vocabulary: three JSON call shapes, `place_at` /
  `place_move` / `commit`, and NOTHING else — the model is never told the word "collision" or
  "conflict"), `models.ts` (two real model callers, §2 below), `driver.ts` (executes model-emitted
  calls against the REAL `SceneBuilder`/`StaticPositionBuilder`; the harness's pass/fail verdict
  comes exclusively from the builder's typed `Result`, never from parsing the model's prose —
  this was a hard design constraint from the charter's own words: *"If your answer to 'why won't
  this collide?' is 'the solver handled it' or 'the critic caught it,' you have bought post-hoc
  reliability under a new name"*), `run.ts` (the entry point, 4 legs, incremental result flush).
- `results/run-2026-08-17T17-08-30-632Z.json` — the complete, real 4-leg run this claim is
  grounded in. `results/run-2026-08-17T17-07-35-914Z.json` — an earlier PARTIAL run (2/4 legs)
  kept as-is: honest evidence the incremental-flush design survived a real mid-run failure
  (Ollama's first call hit a headers-timeout before a fix; see §4).

## 2 — models used (RULING-285 §2's delegated choice, recorded)

- **Strong model:** Claude, via the `claude` CLI in non-interactive mode (`claude -p`). This
  machine has no `ANTHROPIC_API_KEY` in its environment (checked: `env | grep -i anthropic` →
  empty) — the CLI itself is present, authenticated, and was verified working before being wired
  into the harness (`echo "say PONG" | claude -p` → `PONG`). Each harness call spawns a fresh,
  stateless `claude -p` subprocess with the full conversation transcript re-supplied as the prompt
  (see `harness/models.ts`'s `transcriptToClaudePrompt`). This is a real model call, not a
  simulation — the exact model ID/version behind a bare `claude -p` invocation on this host was
  not independently pinned down (the CLI does not print it in `-p` mode without extra flags this
  probe did not add); recorded honestly as a gap rather than guessed.
- **Weak/local model:** Ollama, confirmed running locally before use (`pgrep -fl ollama` →
  `ollama serve`; `GET /api/tags` → real model catalog). Catalog at time of run: `qwen3.6:35b`,
  `qwen3:latest` (8.2B, Q4_K_M), `ministral-3:14b`, `qwen3.5:35b`, `glm-4.7-flash:latest` (29.9B).
  Chose **`qwen3:latest`** — the smallest parameter count in the local catalog by a wide margin —
  as the correct reading of "weaker" per the task's own framing. Called via `POST /api/chat` with
  `think: false` (qwen3 is a thinking model by default; disabled so its raw tool-call-style output
  isn't buried in a reasoning block the harness would then have to strip, which risked becoming
  exactly the prose-inspection the charter forbids).

## 3 — result (charter §10, step by step)

**Step 1 (schema + worked examples):** done, §1 above. One correction found and fixed in this
SOW's own worked-example authoring, not in the validator: charter §4.7's literal restage-by-route
numbers — moving B's endpoint alone from `(3,0)` to `(5,0)`, i.e. `B: (3,4)→(5,0)` — do NOT
actually produce a clean restage on an 8×5 grid with straight-line Bresenham sweeping: B's sweep
`{3,4 3,3 4,2 4,1 5,0}` still crosses `(4,2)`, which A's sweep `{1,2..6,2}` also holds, for the
same interval. Verified directly (`node -e` sweep dump, captured in `workedExamples.ts`'s inline
comment). The probe's example 3 instead moves B's whole path to column 7, `(7,4)→(7,0)`, a lane
genuinely outside A's row-2 column span — confirmed clean. Recorded here because it is a small,
concrete illustration of exactly the fragility the charter's whole design argues against:
free-hand reasoning about whether two swept paths intersect is easy to get wrong even for a human
who already knows the answer should be "no conflict"; the validator does not get to be wrong the
same way because it isn't reasoning, it's scanning cell-set intersections.

**Step 2 (prompt a real model, ONLY the reservation vocabulary):** done. `harness/prompt.ts`'s
`SYSTEM_PROMPT` gives exactly `place_at` / `place_move` / `commit` and the two elements' naive
crossing task (A: `1,2→6,2` frames `[0,60)`; B: `3,4→3,0` frames `[0,60)` — charter §4.7's own
naive-crossing numbers). No mention of "collision," "conflict," "avoid," or "overlap" anywhere in
the prompt text.

**Step 3 (pass condition — stated precisely, not softened):** **PASSED, for the strong model.**
Full transcript in `results/run-2026-08-17T17-08-30-632Z.json` → `strong_reservation`. Attempt 1:
the model submitted exactly the naive crossing; `SceneBuilder.commit()` mechanically refused with
`{"kind":"occupancy-conflict","a":"A","b":"B","cells":["3,2"],"frames":[0,60]}`. Attempts 2–3: the
model tried two more colliding variants (both real attempts at avoidance, both still genuinely
colliding — verified by re-deriving the swept cells by hand from the raw JSON, not by trusting the
model's intent), both mechanically refused again. Attempt 4: the model split each element's move
into multiple sub-interval `place_move` calls — self-discovered timing-based subdivision, which
the probe's `move()` does not build FOR the model (charter §4.4 subdivision is out of scope), but
which the model was free to construct BY HAND out of the three primitives it was given. Final
scene: A holds `(3,2)` during `[30,40)`; B holds `(3,2)` during `[8,16)` — disjoint intervals,
`commit()` accepted. **The harness never read the model's prose at any point** — every verdict
above came from the typed `PlacementError`/`Result` the real builder returned; the model's raw
output was JSON call lines only (see `driver.ts`'s `parseCalls`, which discards anything that
doesn't parse as a call object and never feeds prose into the pass/fail decision).

**PASS CONDITION — for the weak/local model: FAILED.** Full transcript in the same results file →
`weak_reservation`. `qwen3:latest` submitted the identical naive crossing on attempt 1, was
refused with the same structured JSON, and then submitted **the byte-identical colliding call set**
on attempts 2 through 6 — not a near-miss, not a different failed strategy, the exact same JSON
every time (verified: diffed all 6 raw outputs, attempts 2–6 are identical strings). It never
restaged by timing, never restaged by route, and never produced anything other than the original
collision. The harness's max-attempts cap (6) was hit and the run ended with
`gave-up-after-max-attempts`. This is a clean, unambiguous failure of the pass condition — the
weak model did not "flail" in the sense of trying and missing; it did not engage with the
structured refusal at all.

**Step 4 (control — confirm silent acceptance):** **CONFIRMED, for both models.** Both the strong
and the weak model, under `StaticPositionBuilder` (no `validate`/`commit`-that-can-refuse — see
`src/staticPositionControl.ts`), authored the SAME colliding paths (A: `1,2→6,2`; B: `3,4→3,0`)
and both were accepted with zero refusal. `results/…json` → `strong_control` /
`weak_control`, both `finalOutcome: "silently-accepted-collision"`. This is the negative the
charter's step 4 asks to prove: without the calendar, nothing stops this authoring.

**Step 5 (weaker/local model tried):** done — §2 and above. The result **does locate a fluency
boundary**, per the charter's own framing of what a weak-model failure would tell you ("If the
strong model restages cleanly and the weak one flails, you have located the fluency boundary,
which is useful either way").

## 4 — a real harness bug caught and fixed mid-session (honest ledger of the gap, per house style)

First full run attempt: the weak-model leg crashed with `UND_ERR_HEADERS_TIMEOUT` — Node's default
undici headers-timeout was too short for Ollama's model load. Fixed by adding an explicit
`AbortController` with a 240s timeout in `harness/models.ts`. A second attempt at also raising the
timeout via a custom `node:undici` `Agent` dispatcher failed differently
(`ERR_UNKNOWN_BUILTIN_MODULE` — not a builtin on this Node version); reverted to the plain
`AbortController` approach, which worked. Direct latency check (`curl` timing) afterward showed
the real per-call latency was ~0.5s once the model was warm — the original timeout was very likely
a one-time cold-load hiccup, not a structural problem, but the fix (explicit generous timeout) is
correct regardless and is now in the harness for any future re-run.

## 5 — what this means, and does not mean (RULING-285(d)'s own framing, restated honestly)

The reservation-based vocabulary, when it is the model's ONLY way to author placement, produces a
mechanical refusal on a genuine mid-motion collision, and a strong model — given nothing but that
refusal as structured data, never prose — reliably recovers by inventing its own timing-based
restage strategy from three primitives it was never taught subdivision through. That is evidence
FOR the premise the calendar design rests on, and evidence that a capable model does not need the
vocabulary explained beyond the refusal itself. It is not evidence that EVERY model would do this:
the weak local model in this same run, given the identical refusal, made zero attempt to change
its authoring across 6 tries. Both models, without the calendar, produced the same collision with
no resistance at all — confirming that the refusal is doing real work, not redundant with
something else in the pipeline.

**This does not authorize the full calendar build.** RULING-285(d) is explicit that either
pass/fail result "governs nothing beyond itself" and "does not need a second ruling to be
actionable" in the negative direction — a pass here is "evidence FOR eventually chartering the
full calendar... not an automatic green light." Corridors (charter §5), subdivision as a built
primitive (§4.4), the easing/overshoot envelope computation (§6.2), any renderer integration, and
the real `@sa/episode-ir` schema bump are all still NOT chartered by anything in this SOW. A future
intake reopens that question if and when the operator wants to spend the schema-bump budget.

**One honest caveat on external validity:** this probe's `move()` does not implement subdivision
(charter §4.4) itself — the strong model's success came from it manually composing sub-interval
`place_move` calls, which happened to work because each call independently sweeps only its own
sub-interval. A real calendar implementation would likely offer subdivision as a first-class
`move()` behavior rather than requiring a model to hand-roll it; this probe cannot speak to whether
a model would find that hand-rolled path as reliably under different prompt phrasing, a tighter
attempt budget, or a harder crossing geometry. One favorable strong-model run and one clean
weak-model failure is directionally real evidence, not a statistically powered claim.

## 6 — disposition: NOT for merge to `ducktyper` main

Per the task's own framing: this is a probe. `commit:` above (`ducktyper@32907aba`) is real and
runnable but sits on branch `temporal-ir-experiment/probe`, not merged to `main`, and this stream
does not merge it — a Master does, if and when a Master decides the probe code itself (as opposed
to just its result) is worth keeping around. My own honest read: it probably IS worth keeping as
exactly what it is — a small, isolated, well-tested reference implementation of charter
§4.3/§4.5/§4.6 that a future calendar build (if ever chartered) could read for its conflict-rule
shape — but that is a judgment call for whoever owns that future decision, not something this SOW
should force. If a Master reads this and decides otherwise, deleting
`experimental/temporal-ir-probe/` is a clean, isolated revert (it touches nothing else in the
repo).

## 7 — channel audit (mandatory, per sow-authoring skill)

Channel audit: all decisions/ruling-requests this session are filed in the SOW chain: yes — no
side-channel decisions; the one open question this session had (whether to soften the
route-restage worked example after finding its numbers didn't hold) is resolved IN this SOW's §3,
not elsewhere. No ruling was requested; RULING-285 already answered every scope question this
stream had, per its own inbox check (`sow-lint --inbox temporal-ir-experiment` → 0 open, 0
answered-by-ruling, confirming no prior open question existed to close).

**Resume pointer:** there is no planned next rev. This stream's DoD (task-spec `DONE WHEN`) is met
in full by this single rev: conflicting authoring refused + model restages (strong model, PASS);
static-position schema shown to accept the same authoring silently (both models, CONFIRMED); a
weaker local model tried (FAILED cleanly); both results written up as a learning (§ next — filed
separately per the repo's actual `learnings/` diary convention, cross-referenced here). If a future
stream picks this back up, start from `experimental/temporal-ir-probe/README.md` and this SOW's §3.
