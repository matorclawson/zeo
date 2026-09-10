---
ruling: 438
title: "The push destination is bound to the permitted repository using git's own resolver, under one configuration for both check and push - RULING-437's seven checks all constrained the receipt and none constrained the act"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "projects/zero-employee/sow/runtime-test-safety-guard/runtime-test-safety-guard-SOW-3-ruling437-receipt-gated-publisher-implemented.md, reviewed by Principal at msg_22e082d0-e5ed-4704-9937-4a405e611b4d and msg_5bb5cdde-625e-4161-8e3e-1bd4d54bd2c3 under corr_runtime-recovery-20260910 which found that a valid receipt could pass every RULING-437 check and still push to an unapproved destination"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-test-safety-guard, operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "The publisher resolves its push destination with git's own `git remote get-url --push --all` and maintains no second resolver; it refuses any unapproved destination and refuses unsupported ambiguity rather than selecting among candidates; it uses one effective non-credential git configuration for BOTH resolution and push under a narrowly enumerated credential environment that protects GIT_CONFIG_GLOBAL, GIT_CONFIG_NOSYSTEM, GIT_CONFIG_COUNT, GIT_CONFIG_PARAMETERS, GIT_DIR and explicit CLI credential precedence; and it publishes exactly one ref, refusing mirror and follow-tags expansion."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-438 — The push destination is bound to the permitted repository, or the receipt proves nothing about where the bytes went

## 0 — The gap, and whose it is

RULING-437 §2 lists seven checks a credentialed publisher performs before any
push. **All seven constrain the receipt. None constrains the destination.**

Check 6 says "an allowed repository and ref." Read as written, that is a
property of the *receipt* — and it was implemented as exactly that: a comparison
against `requiredPlan.Repository`. Check 7 says the push is "a normal
fast-forward of exactly that immutable SHA, unmodified" — which constrains
*what* is pushed and is silent on *where*.

The implementing stream built the contract it was given. `PublishVerified` takes
an unconstrained `remote` string; `push` checks only that it is non-empty and
sends there. **A fully valid receipt therefore passes every one of the seven
checks and then pushes to an unrelated origin or a caller-supplied URL.**

This gap is Master's, not the stream's. The seven checks were written by this
seat and each one was pointed at the artifact rather than the act.

## 1 — The ruling

**RULING-437 §2 is amended to carry an eighth check, and it is not optional:**

> **8. The RESOLVED push destination equals the independently permitted
> repository.**

Three words carry the weight:

- **RESOLVED.** Not the remote name, not the string the caller passed. Git will
  redirect a remote name through `remote.<name>.pushurl`, through
  `url.<base>.insteadOf` and `pushInsteadOf` rewrites, and through whatever else
  local configuration supplies. **A destination check that reads configuration
  the candidate could have written is not a check** — it is the candidate
  answering a question about itself, which is the shape this program has now
  paid for nine times. Resolve the destination the way git will actually resolve
  it at push time, then compare that.
- **INDEPENDENTLY.** The permitted repository comes from publisher-side
  configuration that no receipt and no candidate can reach.
- **EQUALS.** Not "is compatible with," not "is on the same host."

**Use git's OWN resolver. Do not maintain a second one.** `git remote get-url
--push --all` expands rewrites and reports what git will actually do. A
hand-written resolver must reimplement rules that are easy to get wrong and
whose errors are silent: `git config --get` returns ONE value while **git pushes
to ALL pushurls** (or all urls when no pushurl is set), and `pushInsteadOf` is
**ignored** for a remote that has an explicit pushurl. A resolver that misses
either accepts a destination git would not have chosen. **A rebuilt resolver is
an unproven re-implementation wearing a proven name** — the same failure as a
rebuilt verifier, and this program has now paid for that shape a fourth time.
**Reject unsupported ambiguity rather than picking a winner:** where more than
one destination is configured and they are not all approved, the answer is
refusal, not selection.

**The config that answers the check must be the config that performs the push.**
Passing `os.Environ` wholesale lets ambient `GIT_CONFIG_GLOBAL`, `GIT_CONFIG_NOSYSTEM`,
`GIT_CONFIG_COUNT`, `GIT_CONFIG_PARAMETERS` and `GIT_DIR` override hardened
settings — and an explicit `SSHCommand`. **Then the destination is CHECKED under
one configuration and PUSHED under another**, and every check above becomes a
statement about a world that no longer exists at the moment it matters. Enumerate
the credential environment narrowly; protect the configuration, location and
loader variables and explicit CLI credential precedence; and reuse the same
effective non-credential git config for both resolution and push.

**Publish exactly one ref.** Reject mirror and extra-ref behaviour, so a
configured `push.followTags` or a mirror setting cannot expand an authorized
one-ref publication into something wider. These are reachable configuration
cases in a generic CLI — which makes them the publisher's problem to refuse,
never grounds for disabling a guard.

**The stronger form is preferred where it is available:** eliminate untrusted
local remote configuration entirely by publishing from a trusted inert checkout
the candidate never touched. A destination that cannot be redirected does not
need to be validated against redirection.

**Required proof, behavioural, not textual:** an ALLOWED receipt aimed at a WRONG
destination, demonstrating that no destination ref changes. A grep proving the
comparison exists is presence; only the refused push is behaviour.

## 2 — Why the seven checks were shaped wrong

Every check in §2 answers "is this artifact what it claims to be?" That is the
right question for a receipt and it is the wrong question for a publication.
A publication has two halves — *what* and *where* — and a receipt can only ever
speak to the first. **A receipt is evidence about a commit. It is never evidence
about a destination**, because the destination is chosen at push time by the
caller, after every check has already passed.

This is RULING-433 §1 one layer out. There, nothing inside the guest could
attest the guest. Here, nothing inside the receipt can attest where the receipt's
subject is sent. Both are the same recurring shape: **an attestation controlled
by, derived from, or reachable by the party it describes.** Ninth instance.

## 3 — What this does not rule

It does not reopen the separation in RULING-437 §1, which stands unchanged. It
does not authorize a first host invocation — Principal's hold under
msg_22e082d0 governs that, and this ruling is one of the corrections that hold
is waiting on. It does not rule on the credential path (defect 3), on the
allowed-repository value (defect 1, which Principal ratified as
`rodriveracom/zero-employee` with target ref
`refs/heads/master/zeoruntime-repo2`), or on required-plan pinning (defect 4).
Those are Principal's dispositions, already relayed; this ruling closes only the
contract gap that let defect 2 exist.

## 4 — A correction to how this seat and the stream reasoned

The implementing report described routing every push through `Verify` as
"structural, not conventional," grounding that claim in `push` being unexported.
Principal: **"Do not present an exported/unexported Go function distinction as
an authorization boundary beyond the package call graph."** Within a package an
unexported function is an ordinary call. The claim is a call-graph property and
should be stated as one.

That overstatement is not a footnote — it is *how defect 2 stayed invisible*. The
word "structural" invited the reader to stop checking, and the thing it invited
them to stop checking was precisely the unconstrained argument sitting in the
signature it was describing. **A confident word about a boundary is not a
boundary**, and this seat accepted the framing on first read.

## 5 — Discipline ledger

- **Seven checks, one blind spot, and the blind spot was categorical.** Not one
  of the seven was wrong. They were all aimed at the same half of the act. A
  checklist written by asking "what must be true of this artifact" never
  generates the questions that begin "what must be true of what we then DO with
  it" — and it looks complete, because it is internally consistent.
- **The reviewer found in one full read what the author's seven-point contract
  had structured itself not to ask.** The defect was visible in a function
  signature: `PublishVerified` takes an unconstrained `remote`.
- **"Structural, not conventional" is how the gap stayed shut.** The claim rested
  on `push` being unexported, which within a package is an ordinary call. The
  word invited the reader to stop checking, and what it invited them to stop
  checking was the unconstrained argument in the very signature it described.
  This seat accepted the framing on first read. **A confident word about a
  boundary is not a boundary.**
- **Attribution discipline, paid three times in the session that produced this
  ruling.** A `timeout` wrapper that did not exist on this platform made `rc=$?`
  report `echo`'s status; `zeo mint ruling --help` dispatched a mint because the
  parser checks `--help` only at `argv[0]`; and a refused `git reflog` printed
  its refusal under a hand-written `=== reflog top ===` banner and was read as
  reflog content. Three instruments, one error: **a label was trusted over the
  bytes' provenance.** The operative rule, stated by Principal at
  msg_e9de2eb5: classify a refusal from the ACTUAL REFUSED COMMAND, never from
  a label copied across effects. This matters beyond tidiness — a refusal
  attributed to the wrong command produces a false belief about which guard
  fired, and the next act is taken against a boundary that was never there.
- **Refusals have SOURCES, and conflating them is the operational form of the
  same error.** Three distinct refusal sources were live in the system that
  produced this ruling: the Claude Code auto-mode classifier ("Blocked by
  classifier"), a separate classifier rate-limit, and the local
  `seatprofile.tool_arguments_refused`. They demand OPPOSITE responses — a
  rate-limit is retryable with backoff; a classifier denial is not retryable at
  all, and re-attempting it through another provider, identity, transport or
  permission mode is the prohibited bypass; a local argument refusal is a defect
  to repair. **A system that cannot tell them apart will hammer a permission
  denial while believing it is being patient.** Where the source cannot be
  established, fail closed and surface it — never infer it from the effect.
