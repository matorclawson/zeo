# QuackVerse — Custom Linter Strategy (the determinism layer)

**Purpose.** Turn the architecture's boundaries from *documented rules a little Claude might follow* into *code checks that fail the build when violated.* A doctrine document is probabilistic; a linter is deterministic. This handout is how we build that determinism layer — what to lint, with what tools, and the standing loop that makes it compound over time. It is the operational companion to the QuackVerse master document (Rev 2, PART V-bis).

**The core realization (adopt as a mental model).** *Anything parseable by code can be linted.* A linter is not just style-checking — it is a meta-programming/determinism layer on top of the agents. Every recurring mistake a little Claude makes is a candidate for a check that makes that mistake impossible to commit. Linters are cheap to write (often a small prompt's worth of code) and they compound: the codebase accrues guarantees enforced by code, not by hoping the model remembers the doctrine.

---

## THE STANDING LOOP (this is the practice, not a one-time task)

```
bad agent behavior observed
        ↓
write a linter that detects it   ← cheap; do this the FIRST time it recurs
        ↓
wire it into make verify-full (and, if fast, into the agentic turn)
        ↓
(optionally) add the rationale to the doctrine doc
```

- **Trigger:** the *second* time a little Claude makes the same class of mistake, don't just correct it in review — write the linter. Review doesn't scale and isn't deterministic; the linter is both.
- **Cheapness is the point:** these are small. A grep-based check is a few lines. Don't over-engineer them — a linter that catches 95% of a bad pattern in five lines beats a perfect AST analyzer you never finish.
- **Two speeds:** heavy checks run in CI / `make verify-full`; light checks (sub-500ms) can hook straight into the agentic turn so the Claude self-corrects *before* proposing (see §In-loop below). For our relay model — where every round-trip is a human paste — moving checks in-loop is especially valuable.

---

## WHAT TO LINT (the rules that enforce the taxonomy — priority order)

These make the master document's dependency arrows (§8) unconstructable rather than merely stated. Priority = build the directional ones first; they're the cheapest and they protect every subsequent change.

### Tier 1 — Dependency direction (the taxonomy boundary; cheapest, highest value)
Each is "layer X must not import layer Y." All are grep- or import-linter-checkable:
1. **A Capability must never import a Tool.** Scan the capability package for imports of the tool package; fail on any hit. (This is the single most important one — it's the exact drift that muddied December.)
2. **An Integration must never import a Capability, a Tool, or a Plugin.** Integrations are leaves.
3. **A Plugin must not import Tools or Capabilities.**
4. **Nothing may import a Tool** except other Tool-internal code. (Tools are top; nothing depends on them.)
5. **Producer packages (`quackcore`, `quackintegrations`, `quackplugins`) must never import consumer code** (Capabilities/Tools). This enforces the public/private pip boundary at the source level — the moment a public package imports private code, the boundary is breached.

### Tier 2 — fs directionality (from the fs brief; same shape, inside the core)
6. **`_internal` must not import `service`.** (Lower layer can't know the adapter.)
7. **`_ops` must not import/return Result objects.** (Only `service` manufactures Results.)
8. **Nothing below `service` returns a Result type** (they raise / return bare values).

### Tier 3 — Contract & hygiene (some already specced; formalize as linters)
9. **No test-detection in production code:** `inspect.stack()`, `"pytest" in sys.modules`, `_is_test_environment` in shipped paths. (This is the existing `hygiene-check` — it's already a custom linter; it's the template for all the others.)
10. **No `.success` or `.data` on result objects** (the fs migration target: `ok` + inline only). Fails on the old contract so callers can't regress.
11. **No hardcoded secrets or absolute paths** (`sk-...` patterns, `/Users/...`, api keys). Catches the leaked-key class of mistake at commit time.
12. **No hardcoded URLs** (the friends' example) where a config value should be used — for a media company hitting many endpoints, this prevents URLs creeping into code instead of config.

### Tier 4 — earned over time
Add a linter the second time any *new* bad pattern recurs. This tier is never "done" — it grows with the codebase. Candidates will emerge from watching the little Claudes: a specific wrong import, a forbidden construct, a required decorator that got skipped.

---

## TOOLING (pick the cheapest tool that catches the pattern)

- **grep / ripgrep checks** — for the direction rules and simple pattern bans. Milliseconds. The `hygiene-check` make target is the existing template: grep the relevant package, fail with a clear message + file:line if a forbidden pattern appears. **Start here for Tier 1** — the direction rules are literally "grep the capability package for tool imports."
- **`import-linter`** (Python package, `lint-imports`) — purpose-built for *layered import contracts*: you declare layers and "forbidden" contracts, and it enforces them. This is the right tool for the ring model and the producer/consumer boundary because it understands the whole import graph, not just line-level text. Encode the §8 arrows and the public/private boundary as `import-linter` contracts. Runs in `make verify-full`.
- **`ast-grep`** (`sg`) — structural, syntax-aware pattern matching across languages; fast (<500ms). Use it when a grep would false-positive (e.g. "a function of this shape inside a component of that type") — it matches the *syntax tree*, not text. Fast enough to run in-loop.
- **ruff** (already in the stack) — for the standard Python lints; custom rules can complement, not replace, the above.

**Rule of thumb:** direction/boundary → `import-linter`; simple banned patterns → grep in a make target (like `hygiene-check`); structural/shape patterns → `ast-grep`. Don't reach for the heavy tool when grep suffices.

---

## WIRING: verify-full, pre-commit, and in-loop

- **`make verify-full`** already runs the hygiene checks; add each new linter as a step (or fold into a single `make lint-arch` that runs all the import contracts + pattern bans). This is the hard gate — a violation goes red, the change can't land.
- **pre-commit hook** — the lighter linters belong here too: guaranteed to run in reasonable increments without anyone prompting for it, and over time the rules "diffuse into memory" (the Claudes stop making the mistake because they keep seeing it caught). Pre-commit is the between-CI safety net.
- **In-loop (the high-leverage one for the relay model)** — the sub-500ms checks (grep-based direction rules, ast-grep patterns) can run *inside the agentic turn*: the little Claude runs them on its own proposed diff before handing it to the operator, or the operator's paste-back includes the linter output. Either way the Claude corrects itself in the same turn instead of a human discovering it a round-trip later. Because our model relays through a human, every round-trip saved is a human paste saved — so in-loop linting pays off more here than in a normal agent setup.

---

## THE JUDGMENT HALF: the Capability-vs-Tool skill doc (what linters CAN'T enforce)

Linters enforce *direction* (a capability can't import a tool). They cannot enforce *meaning* — "is this outcome-agnostic (Capability) or outcome-committed (Tool)?" is semantic. That call needs a **skill document** a little Claude consults when deciding where new logic belongs. Outline for that skill doc (to be written as its own artifact):

- **The test question:** *Does this logic encode a specific end-deliverable, format, or consumer identity?*
  - **Yes** → it's a **Tool** (or tool-internal logic). Outcome-committed.
  - **No — it's reusable across outcomes** → it's a **Capability** (once a second tool needs it — §9 earned-formalization).
- **The leakage tell:** if a "capability" mentions a specific tool, brand, format, or final destination ("...for QuackShorts' 9:16 TikTok upload"), it has leaked into tool-logic. Refactor the opinion up into the tool; keep the capability outcome-agnostic.
- **The graduation rule:** a capability starts as a well-factored function *inside* a tool. It only moves to the shared capability layer when a **second** tool needs it. Don't pre-abstract. (Rule of three.)
- **Worked example (QuackShorts):** extract-soundtrack → ASR → choose-best-moments → recut → upload-to-social. Extract-soundtrack, ASR, choose-best-moments, recut = capability candidates (outcome-agnostic; another video tool would reuse them). The *specific chain ending in a specific social upload* = the Tool. "Upload to social" is an Integration call; "choose best moments" is a Capability with real judgment; the orchestration of the whole into a published short is the Tool.

The linter locks the direction so the most common drift is impossible; the skill doc guides the judgment the linter can't make. Together they hold the line that pure naming failed to hold in December.

---

## GOVERNANCE NOTE
Building the **Tier 1 direction linters is a "build now" item** (master §24) — they're cheap and they protect every subsequent change by the little Claudes, including the whole QuackResearch build and the fs completion. The heavier ones and the skill doc follow as the patterns they guard actually come into play. Do not turn "build a comprehensive linter suite" into its own substrate project — write each linter the moment its bad pattern recurs, keep them cheap, and let the set grow by need. The linters serve shipping; they are not a thing to perfect before shipping.
