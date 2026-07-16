# QuackVerse — Execution Kanban & Little-Claude Directives (post-recon)

**Where we are.** Act 1 recon is done (five lanes reported). It converged on a single finding: three of the four blockers trace to **one unfinished `core/fs` migration**. The architecture is sound; the branch is mid-cutover. The master document (Rev 2) and the fs brief (Rev 2) are the governing artifacts. This board turns all of that into who-does-what.

**The fleet re-shapes to fit the work.** Five parallel Claudes was right for *investigation* (five independent submodules to read). It is **wrong** for the fs completion, which is one deeply-coupled refactor where five hands would collide and muddy the very boundary the fs brief protects. So: **respawn, don't continue** — the recon Claudes were scoped to read-only "record warts, don't fix"; the next work is code-changing under opposite rules. Their findings persist in the artifacts; the agents were ephemeral by design. Spawn build-role Claudes with build directives.

**Governing artifacts every build Claude gets:**
- `QuackVerse-Master-Document-Rev2.md` — the taxonomy, the frozen contract, the governance line.
- `SOW-QuackResearch-Build-and-Investigation-Rev2-with-Operating-Protocol.md` — PART 0 (how we work: relay, grep-first, paste-safe, APPLY≠COMMIT).
- The relevant track brief below.

---

## THE BOARD

```
┌─ TRACK C: Tier-1 Linters ─────────┐   (build FIRST — cheap, guards everything else)
│  1 Claude · independent · 1–2 days │
└────────────────────────────────────┘
            ↓ guards
┌─ TRACK A: core/fs Completion ─────┐   (the load-bearing repair; unblocks the fleet)
│  1 Claude · SINGLE coherent work   │   ← governed by fs brief Rev 2
│  NOT parallelized                  │
└────────────────────────────────────┘
            ↓ unblocks
┌─ TRACK B: Forward-Fixes ──────────┐   (small; some downstream of A)
│  1 Claude · sequential-ish         │
└────────────────────────────────────┘
            ↓ then
┌─ QuackResearch Act 2 build ───────┐   (gated on A+B; not started until green)
└────────────────────────────────────┘

┌─ TRACK D: First HUD by hand ──────┐   (ORTHOGONAL — gated on NOTHING — runs the whole time)
│  operator + 1 Claude · creative    │   ← this is what actually grows the buffer 0→1
└────────────────────────────────────┘
```

**Reading the board:** C guards A; A unblocks B; A+B gate the QuackResearch build; **D runs in parallel with all of it and depends on none of it.** The critical path to a shipped comic runs through D, not through A. A is the critical path to *automation*, which is the second comic, not the first.

---

## TRACK C — Tier-1 Direction Linters  ·  1 Claude  ·  BUILD FIRST

**Why first:** cheap (grep-level), and they make the taxonomy/fs boundaries *unconstructable* — so they protect Track A and every subsequent change by every later Claude. A linter that lands before the fs work means the fs Claude cannot violate directionality even by accident.

**Directive:** Build the Tier-1 linters from `QuackVerse-Custom-Linter-Strategy.md`, wired into `make verify-full` (and pre-commit where fast). Specifically:
- `_internal` must not import `service`; `_ops` must not return/​import Result types (fs directionality).
- Producer packages must not import consumer code (public/private boundary — even if the physical pip split isn't done yet, encode the rule now).
- Capability→Tool import ban and Integration-is-a-leaf ban — encode now even though Capabilities/Tools barely exist yet, so they're enforced from the first line of consumer code.
- Formalize existing hygiene as linters: no test-detection in production, no `.success`/`.data` on results, no hardcoded secrets/paths.
**Tooling:** grep-in-make-target (template = existing `hygiene-check`) for simple bans; `import-linter` for the layered import contracts. Keep them cheap; don't build a cathedral.
**Done when:** `make verify-full` fails on each forbidden pattern with a clear file:line message, and passes clean on the current tree (or flags exactly the known-broken spots as expected).
**Scope discipline:** Tier-1 only. Tiers 2–4 grow by need later. Do not gold-plate.

---

## TRACK A — `core/fs` Completion  ·  1 Claude  ·  THE LOAD-BEARING REPAIR

**Why one Claude, not five:** this is a single coupled refactor governed by one brief with one set of invariants (directionality above all). Parallel hands would collide on shared files and violate the boundary. One Claude, holding the whole brief, finishing forward.

**Directive:** Complete the `core/fs` migration per `quack_core-fs-Vision-Invariants-Brief-Rev2.md`. That brief is binding — read it first, honor every invariant, **finish forward, never revert backward.** In order:
1. **Read `fs/ARCHITECTURE.md` against live bytes** (it's the closest thing to a design doc; confirm it still matches the branch before trusting it).
2. **Recon the sandbox constructor** (does `FileSystemService.__init__` already take a per-instance `base_dir`/roots? — sizes the allowed-roots task from bytes; Chad confirmed per-instance + allowed-roots is the intended direction).
3. **Finish the outward migration:** `_internal` (settled — don't revisit) → `_ops` (stop it catching/returning Results) → `service` (the only adapter). 
4. **Universalize the result contract:** every `*Result` → `ok` + inline; delete `.success` and `.data`-wrappers; delete the `_normalize_fs_result` shim.
5. **Fix the stranded callers FORWARD:** `integrations/core/base.py` routes through `FileSystemService` (do NOT re-widen the facade / re-export `coerce_path`); `tool_runner.py` + `_build_error_manifest` read `.ok` + inline.
6. **Implement allowed-roots sandbox:** resolve-then-check against any allowed root; per-instance; safe-by-default; never `allow_absolute=True` as the escape.
7. **Landmines per the brief's verdicts:** keep `fs/utils` + `expand_user_vars` (temporary); remove `context` re-export if unused; replace/remove `_is_file_locked`.
**Done when:** every acceptance-bar item in the fs brief holds — directionality intact, contract universal, callers forward, sandbox allowed-roots, a real `run_on_file` completes end-to-end, `make verify-full` green on clean install, service contract tests pass, public contract documented at the service layer.
**Unblocks:** every integration `initialize()` (LLM/Gmail/Pandoc) and the runner — i.e. the whole QuackResearch Act 2 build.

---

## TRACK B — Forward-Fixes  ·  1 Claude  ·  small, some downstream of A

**Directive:** the small, independent forward-fixes recon found. Some are trivially standalone; some depend on Track A landing first (noted).
- **Gmail one-line import (independent, do anytime):** `integrations/google/config.py:23` → import `_normalize_path` from `config.loader`, not `config.models`. Call site already matches. One line.
- **`quack-runner` packaging (independent):** add `pyproject.toml` declaring a `quackcore` dependency, so `ToolRunner` installs and imports without a `PYTHONPATH` hack.
- **Runner result-shape (DEPENDS ON A):** this is really part of the fs migration (§A.5) — coordinate so it's done once, not twice. If Track A owns `tool_runner.py`'s FS reads, Track B owns only the packaging.
- **`llms/service` — do NOT touch:** the split-out `integration.py` is inert dead code; ignore it (don't "finish" or delete it in this pass — it's a later deliberate call). QuackResearch uses the resolving monolith.
- **Pandoc binary:** document that any machine running the pandoc reduce step needs the `pandoc` binary installed separately from the `[pandoc]` extra. (Not a code fix — an environment note for the QuackResearch build + ops.)
**Done when:** Gmail imports clean; `quack-runner` installs as a package; the pandoc-binary requirement is documented. **Scope discipline:** these fixes only. Record any other wart; do not fix it here.

---

## TRACK D — First HUD by hand  ·  operator + 1 Claude  ·  GATED ON NOTHING

**Why this is on the board at all, and at the top of what matters:** the comic buffer is at zero. Tracks A/B/C are the *automation* path — they don't produce a comic. **This track is the only one that grows the buffer 0→1, and it depends on none of the others** — no fs migration, no integrations, no runner, no key.

**Directive:** produce ONE published-quality HUD, by hand.
1. **Define the content contract** — the `DailyHudContent` / `HudNewsItem` JSON schema (master + QuackResearch SOW §3). Bound headline/summary lengths so "text too long for the HUD" is unconstructable.
2. **Hand-author ONE valid instance** — one day's content, written by hand (or with ad-hoc LLM help), conforming to the contract. No pipeline, no QuackResearch tool.
3. **Render/publish it through the HUD format** to get comic #1 in the buffer.
**Done when:** one HUD is published (or publish-ready) and the buffer is 1, not 0. **This is the highest-value item on the board** even though it touches no QuackVerse code.

---

## GATING & ORDER (the dependency truth)

- **Start now, in parallel:** Track C (linters), Track D (first HUD). Neither blocks on anything; both are cheap-to-start and high-value.
- **Track A** starts as soon as C's directional linters exist to guard it (or concurrently if you'd rather — C just makes A safer).
- **Track B**'s independent items (Gmail, runner packaging) can go anytime; its A-dependent item waits for A.
- **QuackResearch Act 2 build** does NOT start until A + B are green and integrations `initialize()` works. It was always gated on the fs repair.
- **The reorg / pip-split / registry-unification / capability-extraction** (master PART VI) is **buffer-gated long road** — not on this board. It's designed (Rev 2) and waits for buffer.

---

## FLEET SUMMARY (how many Claudes, what kind)

| Track | Claudes | Kind | Gated on | Parallel? |
|---|---|---|---|---|
| C — linters | 1 | build (linter) | nothing | yes (independent) |
| A — fs completion | 1 | build (refactor) | C (soft) | **no — single coherent work** |
| B — forward-fixes | 1 | build (small) | partly A | mixed |
| D — first HUD | 1 + operator | creative/editorial | **nothing** | yes (orthogonal) |
| QuackResearch Act 2 | (later) | build | A + B green | — |

**Total active now: ~3 build Claudes (C, A, B) + 1 HUD Claude + operator.** Not five. The number follows the work. When the QuackResearch build starts, it re-expands — but the build is one coherent tool, so likely 1–2 Claudes, not five. Five was an investigation shape; it does not persist into the build.

---

## STANDING RULES FOR EVERY BUILD CLAUDE (the relay discipline)
- **Grep first, live bytes win.** Cite file:line. The cards are stale; the repo is truth.
- **APPLY ≠ COMMIT.** One idempotent, uniquely-named change at a time; prove it in a sandbox; the operator applies; `make verify-full` must pass before commit.
- **Finish forward, never revert backward** (especially Track A — never re-widen a facade or restore an old contract to make a caller work).
- **Every change passes `make verify-full`** (format-check → ruff → mypy strict → hygiene/linters → pytest+coverage). Green mypy is necessary, not sufficient — the test run is the verdict, and the test must exercise the real path (no test-detection in production).
- **Anchored count-checked edits for small changes; full-file replacement for anything structural** (Python indentation makes mis-placed patches silent).
- **Record warts; fix only your track's scope.** Don't let a fix balloon into a refactor.
- **When unsure, preserve the boundary and ask.** A question costs a message; a muddied boundary costs the vision.
```
