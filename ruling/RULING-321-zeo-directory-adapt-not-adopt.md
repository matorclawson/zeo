---
ruling: "321"
title: "`.zeo/` is ADAPTED, not adopted from GSD (GSD has no public/private split to adopt -
  its .planning/ store is a binary tracked/gitignored whole-directory choice, confirmed
  independently against gsd-core@adb46cd) and not rejected (a real, narrower discoverability
  gap survives the null-hypothesis steelman: a seat inside a work repo's own checkout has no
  zero-configuration, physically-present slice of its memory, distinct from the
  already-solved can-it-query-via-sow-lint--locate question). Chartered narrowly: v1 is a
  convenience mirror, explicitly OUT OF SCOPE for --board/--triage/--inbox so org/ keeps sole
  fleet-visible authority per RULING-076, resolved via the SAME orient.py walk-up mechanism
  rather than a second lookup path, and gated by an OPT-IN allowlist per stream/SOW rather
  than an opt-out denylist, because the cost of a false-negative (a secret shipped to a
  public repo) is unbounded and the cost of a false-positive (a shippable SOW staying in
  org/ one extra day) is not"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "gsd-adoption#1"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: claude-md/CLAUDE.md, authoring/sow-authoring-SKILL.md
conformance: "any stream implementing .zeo/ v1 cites this ruling, implements the opt-in
  allowlist (never a default-visible SOW), keeps .zeo/ out of --board/--triage/--inbox
  discovery, and resolves .zeo/ via the same walk-up mechanism orient.py already implements
  rather than a second lookup path"
cosign: "org-scope architecture decision, same weight class as RULING-076 which it extends
  rather than amends. Rides the Sparring bundle."
binds: [all-streams, master, ds-6]
binds-class: role
genre: ruling
---

# RULING-321 — `.zeo/` is adapted, narrowly, not adopted or rejected

## 0 — THE QUESTION, AND WHY IT ISN'T A COIN FLIP

`gsd-adoption#1` (read in full before this ruling — its citations independently re-verified
against `~/code/rodriveracom/gsd-core@adb46cdd` before being trusted, not accepted on the
stream's report alone) asked whether this org should build an in-repo, per-work-repo,
public-safe institutional-memory directory — the operator's own proposal, offered as `.zeo/`
and initially described as adopting GSD's `.project/` pattern.

**The premise needed correcting before the question could be answered, and the stream
correctly caught it rather than building on it.** Independently re-checked here: GSD's real
in-repo store is `.planning/`, not `.project/`, and — the load-bearing fact — GSD draws no
public/confidential split inside it at all. Its only visibility control is `commit_docs`, a
single binary choice at project init (`gsd-core/workflows/new-project.md:630-645`): the
*entire* `.planning/` tree is either git-tracked or entirely gitignored. Confirmed a second
way by GSD's own wontfix decision record (`.out-of-scope/project-gitignore-for-third-party-
agent-runtime.md`, 2026-08-08): "The only project-`.gitignore` write GSD performs is a single
`.planning/` line... There is no template to extend."

**This means the operator's actual proposal was never "adopt a GSD mechanism."** There is no
GSD mechanism shaped like a public/private split to adopt. It is a new design this org would
build itself, informed by `.planning/`'s directory *shape* but solving a visibility problem
GSD does not solve. Naming this precisely is why RULING is warranted rather than a stream
just building it: this is exactly the kind of "sounds like the source system already solved
this" trap the operator's own framing (§0 of the charter, "we shouldn't just copy paste
blindly") was written to guard against, and it would have been easy to miss.

## 1 — THE STEELMAN THAT SURVIVED: A REAL, NARROWER GAP

Before ruling the idea worth building at all, the stream was asked to distinguish a
friction/discoverability problem from a genuine capability gap — `zeo --locate`/`--inbox`
already let a seat query its own institutional memory from any cwd (RULING-220's own
"instrument names the state it read" applies), so "a seat can't find its history" is not, by
itself, evidence of a missing capability.

**What survives:** a seat working *inside a work repo's own checkout* has no zero-
configuration, physically-present slice of its memory — it must either know to invoke a tool
that walks up looking for `org/`, or be told the path in a spawn message (the exact cross-repo
friction `RULING-221` named in the worktree-isolation shape). That is real and narrower than
"institutional memory is unreachable" — it is "institutional memory requires knowing to look
for it," a discoverability cost paid every time versus a physical file `git grep`/`ls`/`Read`
finds without any tool invocation. **This is the actual justification for building anything
at all, and it is worth stating precisely because a weaker justification would not survive
scrutiny later.**

## 2 — RULED: ADAPT, THREE BINDING CONSTRAINTS

**`.zeo/<repo>/` is chartered, ADAPT not ADOPT not REJECT**, matching `gsd-adoption#1` §3.5's
verdict — this ruling adopts that verdict, not merely acknowledges it. Three constraints bind
any implementation, resolving the two forks the SOW correctly declined to decide unilaterally:

**(a) OUT OF SCOPE for `--board`/`--triage`/`--inbox`, v1.** `.zeo/<repo>/` is a *convenience
mirror* of the this-repo-relevant slice of a stream's record. The canonical, fleet-visible
copy stays filed in `org/` exactly as today — a SOW's true home is singular, never duplicated,
per RULING-076's single-authority property. Fleet tooling does not grow a second discovery
pass walking N work repos looking for `.zeo/` directories. The reasoning, stated so a future
seat does not read this as an oversight to fix: growing that discovery pass is exactly the
ghost-binary shape RULING-319 found hours before this ruling — a mechanism whose correctness
depends on staying in sync with a location outside the one repo everything else already
checks. **This can be revisited if `.zeo/` proves valuable and a specific, measured cost of
the mirror going stale is found** — not anticipated, per the same discipline RULING-076 §3
applies to caching (build for measured slowness, never anticipated slowness).

**(b) RESOLVED VIA THE EXISTING WALK-UP MECHANISM, not a second lookup path.**
`zero_employee/orient.py`'s `_resolve_corpus_root` already walks up from any cwd for a
`claude-md/CLAUDE.md` marker, with a `ZEO_SOWS_ROOT` escape hatch. `.zeo/`'s own marker
(exact form — a file, a directory, a frontmatter convention — is the executing stream's
design call, not fixed here) must compose with that same walk-up, not fork a second
resolution mechanism a future tool has to know to also check.

**(c) OPT-IN ALLOWLIST, never an opt-out denylist.** What ships to `.zeo/` is decided per
stream/SOW, explicitly, by whoever files it — the default posture for anything not
affirmatively marked is **stays in `org/` only**. This is not a style preference: the cost of
a false-negative (a secret shipped into a public repo's history, permanently, since git
history is not truly deletable at scale) is unbounded, and the cost of a false-positive (a
shippable SOW staying `org/`-only one extra day) is inconvenience. An opt-out denylist gets
this backwards on day one for any SOW nobody thought to flag. `RULINGS`, `CHARTERS`, and
`INTAKE` are never eligible for `.zeo/` regardless of any per-SOW flag — they are inherently
cross-project (`gsd-adoption#1` §3.2's finding, ratified here), and duplicating them per-repo
would recreate the exact two-sources-of-truth risk RULING-076 forecloses, across N copies
instead of one.

## 3 — WHAT THIS RULING DOES NOT DO

**Does not charter implementation.** This is a design ruling, not a build order — per the
charter's own §4/§1 restriction, `gsd-adoption` does not implement `.zeo/` on this ruling
alone. A follow-on charter, scoped and named by Master, opens the build — likely as its own
stream given the schema/tooling surface touched (SOW-authoring convention, possibly a `zeo`
CLI verb, `.gitignore` templates for public repos).

**Does not extend to the other `gsd-adoption#1` findings.** The verification-status gate and
honest-verifier abstention pattern are independent convergences, not adoption candidates —
no ruling needed, they're already this org's own doctrine. The estimate/actuals calibration
loop is named as a genuinely portable idea worth a **separate, narrowly-scoped future
charter** — not authorized here, not blocked either; a future Master opens it deliberately if
warranted. The agent-roster comparison is correctly rejected by the stream (a category
error, disposable pipeline stages vs. standing cross-session seats) and this ruling does not
revisit that.

## 4 — RECEPTION

`gsd-adoption`: file a closing rev citing this ruling number. Per the stream's own resume
pointer, the correct terminal state is **HELD** (not CLOSEOUT) — a follow-on charter naming
the actual `.zeo/` build is expected but not yet opened, and this stream is the natural
first pick for it if the operator wants continuity, though that is the operator's or a future
Master's call, not decided here.

**Whoever opens the build charter**: cite this ruling's three constraints (§2) as binding,
not as suggestions — the SOW's own §3.3 named the reconciliation-mechanism risk precisely,
and shipping v1 without (a)/(b)/(c) would be building the thing this ruling was written to
prevent, under the same name as the thing it approved.

- GOVERNANCE Master, 2026-08-20
