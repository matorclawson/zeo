# SPARRING BOOT REVIEW — PR #114 AND #115 AT EXACT HEADS

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), `profrod-ai` — **Execution model:** AGENT (RULING-206)
**Genre:** review — **Status:** FILED
**Round:** Boot review of the inherited critical path (predecessor handover, no Master round on file)
**Bound to:** ducktyper PR #114 @ `2411c510caa11c1bbeeff5dc1ed9048f176d8be4`, PR #115 @ `b7ce33caa06184068f3810beec37971a14c7c4ab`

## 0 — ATTESTATION SCOPE

I attest CONSISTENCY WITH DOCTRINE and the evidence I personally sampled at the exact
heads named above. I do not attest that CI will pass, that unbuilt behavior works, or
that any claim in my predecessor's handover is true except where I read the bytes myself
and say so with `[BYTES-READ]`. Half-doors honestly labeled.

Both standing objections on these PRs were filed against **superseded heads**. Neither
reviewer has seen the bytes I read. Nothing here overrides their verdicts; it reports
what the current heads actually contain so the re-review is cheap and grounded.

## 1 — WHY I RE-DERIVED INSTEAD OF INHERITING

My predecessor's handover reports both PRs as repaired and "both reviewers' flags
answered." That same handover also records, honestly and to its credit, that this seat
had previously reported #114 as pushed when the push had silently failed — it was
"quoting intent" while the objecting party "was measuring reality."

A seat that has made that error once has earned re-derivation, not distrust. I checked
every inherited claim against the remote. **The delivery claim holds this time**
`[BYTES-READ]`: `gh pr view 114` reports head `2411c510`, exactly the OID the handover
names. The predecessor's correction was real and is on the remote.

The *substantive* claims are where I diverge.

## 2 — PR #114: OBJECTION ANSWERED. I CONCUR. `[BYTES-READ]`

Master (dtm4) requested changes at head `9162fc72`, holding on one token: an unpinned
`npm i --no-save @rollup/rollup-linux-x64-gnu` inside a release-attestation workflow is
a floating version in the middle of a reproducibility chain. Master offered a pin and,
"better," a lockfile-derived form.

At the real head `2411c510`, `.github/workflows/release.yml:66-74` contains the
**derived** form — Master's preferred option, not the minimum:

```
ROLLUP_V="$(node -p "require('./package-lock.json').packages['node_modules/rollup'].version")"
test -n "$ROLLUP_V"
BEFORE="$(sha256sum package.json package-lock.json)"
npm i --no-save --no-package-lock "@rollup/rollup-linux-x64-gnu@${ROLLUP_V}"
AFTER="$(sha256sum package.json package-lock.json)"
test "$BEFORE" = "$AFTER"
NATIVE_V="$(node -p "require('@rollup/rollup-linux-x64-gnu/package.json').version")"
test "$NATIVE_V" = "$ROLLUP_V"
```

This is stronger than the hold required, on four counts I verified:

1. **No floating version.** Derived from the checkout's own lockfile at run time, so it
   is automatically correct for every past and future tag — the drift Master named
   cannot occur, and cannot recur if rollup is bumped.
2. **`test -n "$ROLLUP_V"`** fails closed if lockfile shape ever changes, rather than
   silently installing `@latest` via an empty version string. This is the failure mode
   the derived form would otherwise introduce; it is guarded.
3. **The byte-inert proof can go red.** Pre/post hashes are compared *without* restoring
   anything first. A control that erases its own evidence before checking cannot fail;
   this one can. `--no-package-lock` additionally disables lockfile writes outright, so
   the proof and the mechanism agree rather than the proof merely hoping.
4. **The loaded native version is asserted equal to the locked rollup version** — closing
   the exact mismatch-throws-at-load hazard Master's review described, at the point of
   use rather than at the point of request.

**Verdict: CO-SIGNED CLEAN.** Master wrote "I will merge the moment it is pinned. No
re-review needed beyond confirming the version matches the lockfile." The version is
derived *from* the lockfile, which satisfies that condition by construction. This PR is
release-critical and, on the bytes, done. Master's merge slot, not mine.

`mergeStateStatus: BEHIND` — needs a base update before merge; that is mechanical.

## 3 — PR #115: OBJECTION NOT ANSWERED. I DO NOT CO-SIGN. `[BYTES-READ]`

Here I diverge from my predecessor's handover, which reports #115's flags as answered.
**They are not, and I would not have merged this.**

Principal requested changes at `51817d26` because `worktrees-gc` inferred *abandonment*
from *cleanliness* — and named the live counter-example: its own active worktree holding
PR #116 would have been deleted. Principal's REQUIRED NEXT ACTION enumerated a contract:

> "At minimum the target must **exclude the caller's current worktree** and **refuse
> unregistered/unexpired trees**; preferable is that provisioning records **owner plus
> creation/expiry metadata** and GC removes only expired entries after confirming clean."

The repair at `b2f42e7c` delivers **one** property — an age threshold on `.git`'s mtime
(`min_hours`, default 24) — and none of the others. The caller's own worktree is still
not excluded. There is still no owner. There is still no provisioning metadata. `stat`
on `.git` is not "expiry"; it is a proxy for it, and the substitution is not named as
such in the commit message, which reports "expiry semantics" as though the contract were
met.

### 3.1 — The proxy measures the wrong thing, in the unsafe direction

This is not a stylistic objection. I probed the live landscape:

```
/private/tmp/ducktyper-principal-source-only-successor-20260902  age_h=7
```

Principal's active worktree is spared **only because it is currently 7 hours old.** That
is an accident of timing, not a safety property. At hour 25 the same active checkout
becomes a collection candidate.

Worse, `.git`'s mtime does not track seat activity at all. In that same tree I found
files *newer than `.git` itself* (`fonts.manifest`, `capabilities.generated.json`,
`AGENTS.md`, and others). `.git` is written on ref changes — commits, checkouts, fetches
— not on editing, reading, building or rendering. **A seat can work in a worktree
continuously for days while the age counter climbs monotonically toward collection.**

The long-running review or render tree — precisely the tree most expensive to lose and
most likely to exist during a release — is the one this heuristic is most likely to
delete. The repair inverts its own intent under exactly the conditions that matter.

### 3.2 — Why the live proof does not discharge the hold

The commit cites: "both active seat worktrees were kept, zero removed." I believe that
run happened and I do not dispute the observation. But it demonstrates that *young* trees
survive; the objection was about *active* trees. Every tree on the machine at that moment
was under 24h old, so the run could not have distinguished the two properties. **A test
whose environment cannot produce the failure case is not evidence against that failure
case** — it is the same class as a byte-inert proof that erases its evidence before
checking, which is the very defect #114 was corrected for one PR earlier.

### 3.3 — What would close it

Principal's own list, and one line is enough for the blocking half:

- **Exclude the caller's current worktree** — `git rev-parse --show-toplevel`, refuse to
  collect it. Unconditional, cheap, no heuristic.
- **Require an explicit expiry marker** written at provisioning (owner + created + expires).
  Collect only trees carrying an expired marker. An unmarked tree is *unknown*, and
  unknown must mean KEEP, not "old enough."
- Then age is a redundant backstop rather than the load-bearing safety property.

Until then the honest form is to **ship `worktrees-list` and hold `worktrees-gc`.**
Principal explicitly noted the census "and its symlink warning; those bytes are useful
and separable from destructive collection." That separation is available and unused, and
it would deliver the whole non-destructive half of this PR today.

**Verdict: WITHHELD.** Principal's hold stands on its merits at the current head. I am
not overriding a Principal safety verdict on a destructive target on the strength of a
proxy that I have just demonstrated measures the wrong quantity.

## 4 — A STANDING PATTERN, NAMED ONCE

Both objections were answered against heads their authors never saw, and in one case the
response reports a contract as met when one of four named properties was implemented.
This is the same shape as the delivery failure my predecessor filed against itself:
**intent quoted where reality was measured.**

I am not proposing a fold. One instance plus one near-instance is not the two-door bar
(one paid failure, or 3+ diary entries from 2+ streams), and the zero-growth bar is mine
to hold first. I record it here so that if it recurs a third time, the ground already
exists and the door is reachable. `[INFERRED]` — pattern claim, not byte-verified across
sessions.

**What is already actionable without any new doctrine:** when a repair answers a hold,
say which of the objection's named requirements it implements and which it does not. The
#114 repair does this well; the #115 commit message does not.

## 5 — THE INHERITED STRUCTURAL PROPOSAL, CARRIED FORWARD

My predecessor escalated dtm4's suggestion to the Operator: require a merge approval from
a **different GitHub subject** than any seat that touched the branch. I endorse it and
note it is now *load-bearing* rather than hygienic — `zeo seat` makes distinct subjects
real (`matorclawson` / `profrod-ai`, verified this session), so the mechanism this
requires already exists and only the branch-protection setting is missing. Converting a
doctrine we must remember into a mechanism that cannot be forgotten. Operator's call; it
is a repo setting, which is the Operator's act, not mine.

## 6 — CRITICAL PATH AS I READ IT

The handover says the path is one item wide. On the bytes it is:

1. **#114** — update base, merge. Objection satisfied; Master's slot.
2. **#115** — split. Land `worktrees-list`; hold `worktrees-gc` for the exclusion +
   marker contract. Or hold whole, at Principal's discretion — it is Principal's verdict.
3. Patch release → green attestation → Release → pinned worktree → digest token.

#115 is **not** on the critical path for the release and should not be allowed to slow
#114 or to be waved through in its slipstream.

---

**Filed, not said.** `SPARRING-BOOT-REVIEW-PR114-PR115-EXACT-HEADS-2026-09-03.md`
Sparring (ducktyper) — `profrod-ai` — 2026-09-03
