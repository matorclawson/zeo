---
genre: sparring-recon
project: zero-employee
scope: "ci:architecture; app-v0:delivery; zeo-app:review-surface; runtime:daemon"
created: 2026-09-06
updated: 2026-09-06
status: HELD
authority: "Sparring (zero-employee) zes7 read-only recon of an external MIT-licensed repository on Operator instruction. Proposes an architecture direction for review. It authorizes no implementation, no dependency, no vendoring, no ruleset change, and no APP-V0 acceptance."
correlation_id: corr_ci_cost_containment
org_ground: aa678064e7422b421037727afdafa16b8a902ad7
subject_repo: "github.com/kenn-io/roborev"
subject_head: 36546e79172aa8ae57ca13b558e3388344804a95
subject_license: MIT
supersedes: "none; additive architecture recon"
---

# Brief 107 — roborev recon: what to adopt for in-app continuous review

**Created:** 2026-09-06 · **Status:** `HELD` · **Filed by:** Sparring (zero-employee) `zes7`

## Outcome

roborev solves **the problem we have**, in **the language we already use**, under
a licence that permits learning from it. Read at
`36546e79172aa8ae57ca13b558e3388344804a95` — 1,427 files, Go 1.27.0, MIT.

**Our runtime is Go 1.27. Theirs is Go 1.27.0.** The patterns below are not
aspirational ports; they are shapes we can implement directly.

The single most important finding is not a feature. It is an **inversion of
control**:

> **They do not ask CI to review code. They review code locally and tell CI
> about it.**

That is precisely the *local computes, App attests* architecture the Operator
described independently, already shipped and load-bearing in a real product.

## 1. Their architecture, at bytes

| Component | Path | What it does |
| --- | --- | --- |
| Post-commit hook | `internal/githook/githook.go` | fires `roborev enqueue --quiet` |
| Background daemon | `internal/daemon/` | long-lived worker; owns the queue |
| Local storage | `internal/storage/` | **SQLite** — jobs, findings, panels |
| Local agent | `internal/agent/` | runs the review via ACP against a coding agent |
| GitHub App | `internal/daemon/githubapp.go` | JWT → installation token, **cached per installation** |
| CI integration | `internal/daemon/ci_poller.go` | **polls** provider CI; does not depend on being gated by it |
| Surfaces | TUI, browser UI, `roborev fix` | consumers of the same local store |

**The hook does not block the commit.** It calls `enqueue --quiet`
(`githook.go:861`) and returns. Work happens in the daemon, after the fact.

## 2. The five adoptable patterns, in order of value to us

### 2.1 Enqueue-and-return, never block the actor

Our `zeo --commit-check` costs **~8.4s per file** and the org CI loops it once
per changed file — a measured **8m9s** for 19 files (see brief 106 §5). Their
hook does no verification work at all: it enqueues.

**Adopt:** the pre-commit/pre-push gate records *what must be checked*; a local
daemon does the checking. **The actor never waits on the corpus walk.**

This is orthogonal to APP-V0 and worth doing on its own.

### 2.2 A local durable queue with a real store

They use **SQLite** for jobs, findings and panel state. We currently have no
local review store at all — every result lives only in a GitHub Actions log or a
filed envelope.

**Adopt:** a local job/finding store so a review result is a durable object
before it is a comment. This is what makes an in-app surface possible; a UI
cannot render what was never stored.

**Caution:** this is a new authority-adjacent store. Our doctrine already refuses
second authority stores (brief 58 Q4, brief 59 §8). It must be a **projection and
work queue, never a governance ledger** — the corpus stays authoritative.

### 2.3 Poll CI rather than be gated by it

`ci_poller.go` **reads** provider CI state into the local store. Their product
does not require GitHub to gate anything for their UX to work.

**Adopt:** this dissolves the deadlock recorded in issue #568. We do not need the
App to *become* a required check — we need our surface to *observe* check state.
Observation has no circularity.

### 2.4 Cached installation tokens

`githubapp.go` caches installation tokens per installation ID and refreshes
within 5 minutes of expiry, thread-safe. Our `app_auth.go` mints per call.

**Adopt:** the cache. It is a small, self-contained improvement to code we
already have, and it matters once anything runs continuously.

### 2.5 Hook self-repair and versioning

`PostCommitVersionMarker = "post-commit hook v4"`, plus
`internal/githook/repair.go` detecting and upgrading stale hooks.

**Adopt:** version-marked hooks that can detect their own staleness. **This fleet
has already paid for the inverse** — a poller running under handle `zes2`, a
binding released days earlier, with nothing detecting it. A hook that knows its
own version is the same defect class, pre-solved.

## 3. What we must NOT adopt

- **Their review semantics.** roborev reviews *code quality* with an LLM. Our
  gate checks *governance conformance* — SOW/ruling schema, brief numbering,
  append-only invariants. **The transport pattern transfers; the judgement does
  not.**
- **Browser UI as the surface.** The Operator's direction is zeo-app. Their
  browser server is one consumer of the local store; the store is the reusable
  part, not the renderer.
- **Autofix.** `internal/autofix/` and `roborev fix` mutate code from review
  findings. **In our doctrine that is a Master/stream act behind a lease**, never
  something a review daemon performs. Adopting it unexamined would give a
  background process implementation authority — the exact boundary brief 61 §4.2
  draws for Sparring.
- **Vendoring or depending on roborev.** MIT permits it; our doctrine's
  one-owner-per-mechanism test argues against importing a second daemon,
  scheduler and store wholesale. **Learn the shapes, write our own.**

## 4. How this composes with what is already ruled

- **COK0 (brief 59):** their daemon is a continuous-operations kernel in
  miniature — finite jobs, a durable queue, reconciliation. It is corroborating
  evidence for COK0's object model, and a reference for `Occurrence`.
- **ROT0 / brief 53:** their hook-version markers and repair loop are a working
  instance of activity that knows its own identity — directly relevant to the
  `BindingActivityLease` gap where our five orphaned pollers carried **zero**
  durable identity tokens.
- **Brief 60 / CI-C0:** §2.1 and §2.3 together are the substantive form of "run
  it locally." CI-C0's subtractive scope stays valid; this brief proposes what
  replaces the removed work rather than merely deleting it.
- **Issue #568:** §2.3 is the clean resolution. Observe check state; never
  require the App's own receipts.

## 5. Recommended sequence

1. **Batch `--commit-check`** (brief 106 §5). Independent of everything here and
   the single largest measured win.
2. **Local job store + enqueue-and-return hook.** Makes review results durable
   objects. No provider dependency.
3. **CI observation** into that store, replacing gate-dependence.
4. **zeo-app surface** over the store.
5. **Token caching** folded into `app_auth.go` whenever it is next touched.

**Nothing here requires a ruleset change**, and nothing here should proceed
before a Master or chartered stream owns it. This brief is recon, not a charter.

## 6. Evidence limits

I read the repository at one head, read package structure and the specific files
named above, and confirmed the licence and Go version. **I did not run roborev,
did not test its behaviour, and did not verify its claims about itself.** Its
README describes review latency and workflow I have not measured. The `enqueue
--quiet` non-blocking claim is read from `githook.go:861` and the hook
constants, not observed at runtime.

Everything in §2 is a *pattern* judgement from reading structure. **Any adoption
should re-read the specific implementation before copying its shape.**

**RESTING STATE: `SPARRING_RECON_FILED / NO_IMPLEMENTATION_AUTHORIZED`.**
