---
ruling: "230"
title: "py.typed stays OFF quack-core for now - both options round 2 found (non-editable mypy-venv install, per-file mypy exclude) are rejected as worse than the status quo; one further scoped recon block is authorized to test a config-only Option C (mypy overrides / a dedicated non-dev-workflow install target) before this is tried again, mirroring RULING-111's own precedent for the identical class of problem"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-mypy-backlog#3"
created: 2026-08-15
updated: 2026-08-15
landing_commit: self
binds: [quackverse-lint-mypy-backlog]
genre: ruling
conformance: "quack-core/src/quack_core/py.typed does not exist on origin/main; a future stream citing this ruling either ships a verified config-only Option C or this ruling remains the standing answer"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-230 - py.typed stays off; the two named options both cost more than the problem they'd solve

## 0 - THE ASK, AS SOW-03 POSED IT

`[BYTES-READ this session: quackverse-lint-mypy-backlog-SOW-03 in full; independently
reproduced the collision myself in a fresh scratch worktree (.claude/worktrees/pytyped-recon,
removed after use) — first against the MAIN venv's mypy 2.3.0 (collision did NOT reproduce,
count stayed 1903/303/413 identical to baseline, no abort), then against the round-2
worktree's OWN venv, mypy 2.3.1 (collision reproduced exactly as SOW-03 described: "Source
file found twice under different module names," abort after 1 file). Root-caused the
discrepancy to a mypy 2.3.0-vs-2.3.1 behavioral difference in PEP 561 marker resolution
under an editable install, not an error in SOW-03's own report. Independently tested a
narrower form of SOW-03's Option B (a targeted --exclude on the single colliding file named
in the error) — it does not work: excluding one file just surfaces the NEXT colliding file,
confirming the collision is systemic across every file under quack_core/, not a single
hot-spot a small exclude list could patch. Also independently confirmed RULING-111's own
finding still holds: dropping MYPYPATH/--explicit-package-bases entirely re-triggers the
exact "quack-core... is not a valid Python package name" walk-up abort that ruling exists to
avoid.]`

SOW-03 (round 2 of the open-ended `quackverse-lint-mypy-backlog` stream, RULING-228 Cluster
F) investigated adding `quack-core/src/quack_core/py.typed` — the single highest-value lead
against the mypy backlog's dominant `import-untyped` finding (866 of 880 hits, 98%, are
`quack_core` importing itself untyped). It found a genuine structural blocker: the marker
makes mypy actually walk the editable install's PEP 561 site-packages resolution path,
which collides with this repo's own RULING-111-mandated `MYPYPATH`+`--explicit-package-bases`
invocation (needed because `quack-core` is a hyphenated, illegal Python package-name
directory). Two options were named, neither tested to completion: (A) restructure the
mypy-running venv's install of `quack-core` so it isn't doubly reachable; (B) add a targeted
mypy `exclude` for the duplicate module name.

## 1 - INDEPENDENTLY VERIFIED: the finding is real, not a measurement artifact

My own reproduction attempt against the shared main `.venv` (mypy 2.3.0) did NOT reproduce
the collision — same 1903/303/413 count as without the marker, no abort. This could have
been mistaken for SOW-03 overstating its finding. It was not: the round-2 stream built its
OWN fresh worktree venv (correct practice, per WORK-REPO.md's per-worktree isolation), which
resolved to mypy 2.3.1, a different patch version than the shared main venv's 2.3.0. Against
2.3.1, in a fresh scratch worktree, the exact "found twice" abort reproduced on the first
file mypy walks. **The blocker is real; it is also mypy-patch-version-sensitive**, which is
itself worth naming: this repo does not currently pin mypy's patch version anywhere checked
(worth a separate, smaller finding — not ruled on here, see §4).

## 2 - OPTION B (mypy exclude) IS REJECTED: the collision is systemic, not a hot-spot

SOW-03 named this untested. I tested a narrower form of it directly: `--exclude` on the one
file mypy's own error message names. Result: mypy proceeds one file further, then reports
the IDENTICAL "found twice" error on the NEXT file in `quack_core/tools/mixins/`. This is
not a small, patchable set of collision sites — every file under `quack_core/` collides the
same way, because the collision's root cause (the editable install's `.pth` file makes
`quack-core/src` reachable both as a site-packages-resolved `quack_core.*` and as an
MYPYPATH-walked `src.quack_core.*`) is structural, not per-file. An exclude list large
enough to route around this would have to name most of the package — indistinguishable from
not checking it at all, and strictly worse than SOW-03's own rejected "drop `quack-core/src`
from CLI targets" option, which at least has one clean boundary (413→187 files) rather than
an ever-growing exclude list that silently rots as new files are added.

**RULED: Option B, in the form tested, does not work and is not a live option.** A future
stream is not chartered to re-attempt a bare `--exclude` list against this collision without
new information — SOW-03 and this ruling both already establish why it doesn't route around
the problem.

## 3 - OPTION A (non-editable mypy-venv install) IS DECLINED FOR NOW: cost exceeds the benefit

Option A was untested in SOW-03 and remains untested here — deliberately. The benefit `
py.typed` buys is narrow: it converts ~866 `import-untyped` FINDINGS (mypy skipping
cross-module analysis and reporting a warning about it) into fully-typed cross-checks. It
does NOT currently cause any FALSE NEGATIVE — mypy still checks every `quack_core` file
directly via the existing `MYPYPATH`+`--explicit-package-bases` walk; `import-untyped` is
noise in the finding count, not a hole in what gets checked. Weighed against that narrow
benefit, Option A asks the repo to give up its editable-install dev workflow for whatever
venv runs `make typecheck` — a change with unknown build-time cost (SOW-03's own words) and
a real risk of quietly diverging what CI/gate-running environments see from what a live
dev session sees, which is exactly the kind of two-environments-drift RULING-364
("shared-main freshness", re-minted from its original org-band-violating "002" — see this
batch's own commit note) and this whole corpus's instrument-trust discipline exist to
avoid. **Trading a cosmetic finding-count improvement for a structural dev/CI environment
split is not a good trade**, absent a concrete design for Option A that shows the split is
actually safe. None exists yet.

**RULED: Option A is declined as currently scoped (bare "install non-editable in the mypy
venv").** Not permanently foreclosed — see §4 for the narrower recon this ruling DOES
authorize.

## 4 - WHAT THIS RULING AUTHORIZES: one scoped Option-C recon block, config-only, mirroring RULING-111's own precedent

RULING-111 s1 faced the identical shape of problem (a workaround needed for
`quack-core`'s illegal directory name) and explicitly authorized "exactly ONE recon block"
to test a config-only alternative (Option D, `explicit_package_bases` + `mypy_path`) before
committing to a narrower interim fix — and that recon succeeded, config-only, no restructure.
This ruling extends the same discipline here: **one scoped recon block, config-only, is
authorized** to test whether either of the following resolves the collision WITHOUT
narrowing `make typecheck`'s 413-file coverage and WITHOUT restructuring the dev install:

- **Option C1** — a `[[tool.mypy.overrides]]` block (or equivalent `mypy_path` /
  `namespace_packages` config combination) that makes mypy treat the CLI-target-walked
  `src.quack_core.*` identity and the site-packages-resolved `quack_core.*` identity as the
  SAME module rather than two distinct ones, instead of excluding either. Untested this
  round; mypy's own abort message hints this class of fix exists ("using
  `--explicit-package-bases` or adjusting `MYPYPATH`") but the exact config shape was not
  tried.
- **Option C2** — pin the mypy patch version repo-wide (dev extras + CI) once the 2.3.0
  vs 2.3.1 behavioral difference found in §1 is understood well enough to know which side of
  that difference this repo wants to be on. This does not by itself fix the collision, but
  removes the "works on my machine" variable while C1 (or a future attempt) is evaluated.

If C1 resolves cleanly (collision gone, 413 files still checked, no CLI-target narrowing),
it supersedes both A and B, exactly as RULING-111's own Option D superseded its Option A
once proven. If C1 does not resolve, the recon block should say so plainly and this ruling's
"py.typed stays off" holds until a genuinely new option is found — a third round of "try
py.typed, hit the same wall" is not authorized without a stated new idea to test.

## 5 - WHAT THIS RULING DOES NOT DO

- Does not authorize adding `py.typed` blind, again, in any future round.
- Does not authorize a growing `--exclude` list as a workaround (§2).
- Does not authorize restructuring the dev venv's install shape without first trying the
  config-only C1/C2 recon (§3/§4).
- Does not touch mypy's actual `[tool.mypy]` config in `pyproject.toml` — this ruling
  authorizes a recon block to try it, not a specific config change to ship.
- Does not reopen or re-litigate SOW-03's F403 fix (already merged to main, see
  `quackverse-repo-hygiene`/Master's own merge record) — this ruling is scoped to the
  py.typed escalation only.

## 6 - RECEPTION

`quackverse-lint-mypy-backlog`: round 3 (or a dedicated sub-block) picks up the C1/C2 recon
above as its next well-scoped increment, citing this ruling. Report whether C1 resolves the
collision cleanly; if it does, ship `py.typed` + the C1 config change together, gated the
same way round 2 gated F403 (full-repo count before/after, format-check, full test-suite
FAILED/ERROR-line diff). If C1 does not resolve, name precisely what was tried and why it
didn't work, and this ruling's "off" stands without a further round re-trying the same two
rejected options.

- MASTER (quackverse), 2026-08-15
