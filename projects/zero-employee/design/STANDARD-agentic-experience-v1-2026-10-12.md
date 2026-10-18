# Agentic experience standard v1: every product usable by an agent, end to end

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE · **Author:** the Architect (runtime seat)

**Why:** the operator, 2026-10-12 about 12:12 UTC, verbatim: "pomar-cc discovered that our agentic experience within pomar is quite weak, we need to improve for all our products the agentic experience, as this is a massive productivity gain, save us tokens and time, and for sure, all of them have issues, specially those that grew out of legacy efforts like ducktyper, where a human was expected in the loop or to be the main operator".

**The model:** this standard is harvested from POMAR-CC's Pomar PR 124, the first product built to it.

## The ten rules

An agent is the main operator of every product. A human may watch, but is never required at a prompt.

1. **No prompts by default.** Every command runs non-interactively. A prompt appears only with an explicit `--interactive` flag, or for a secret typed by a person (and then only on a TTY, refusing otherwise).
2. **Machine-readable output.** Every command that reports something has `--json`, with a versioned schema (`"schema": "<product>.<thing>/v1"`). Human text is the default; JSON is complete, not a summary.
3. **Stable exit codes.** 0 for success, plus a small documented set of codes for distinct outcomes (refused, not found, timed out, still running). Never "1 for everything". Codes are listed in `help --json`.
4. **A machine catalogue.** `<product> help --json` lists every command, flag, exit code and output schema. An agent learns the tool from that, not by reading source.
5. **Wait, don't poll.** Long work has a `wait` (or `run --wait --timeout D`) that blocks until done and returns the job's own result and exit code, so an agent doesn't spend tokens polling.
6. **Doctor with next steps.** `<product> doctor` checks every prerequisite. Each failing check prints the exact next command that fixes it, or names who must act.
7. **Errors say what to do.** Every error names the thing that failed, why, and the next action, in one line. No bare 404s, no stack traces by default.
8. **Idempotent and resumable.** Running a command twice is safe. An interrupted operation resumes or refuses clearly; it never leaves an unknown half-state.
9. **`AGENTS.md` at the repository root.** One page an agent reads first: what the product does, the five commands that matter, how to verify (`make verify`), and what it must never do.
10. **One gate.** `make verify` is the whole gate, including race or concurrency tests where they apply, and a committed pre-push hook runs it.

## What each producer seat does

1. **Audit** the product against the ten rules: for each rule, *meets*, *partly* or *missing*, with one line of evidence (a command, or file:line). File it as a SOW.
2. **Send** the audit and your first PR to the council. The first PR fixes the gaps that cost agents the most tokens or time today. Usually that is rules 1, 2, 4 and 5.
3. **Then** one small PR per gap, in that order, each through the council.

**Legacy products,** built for a human operator (DuckTyper above all, as the operator named it): treat every place that expects a human, such as a prompt, a manual step, a GUI-only path or an eye check, as a gap to close or to declare explicitly as a human checkpoint.

## Done means

An agent with no prior context can do the product's main job, end to end, using only `AGENTS.md`, `help --json` and the product's own commands. No source reading and no human at a prompt.
