---
ruling: "410"
title: "Phase one SHIPS to PyPI as v0.6.0, a MINOR bump because v0.5.0 is already tagged and the work is additive. A CORRECTION TO THE RELAY THAT INVERTS ITS SAFETY ARGUMENT: publish.yml is NOT dispatch-only. It carries `push: tags: v*.*.*`, and publish-pypi fires on that push, so PUSHING THE TAG PUBLISHES TO REAL PyPI AUTOMATICALLY and is IRREVERSIBLE. TestPyPI is dispatch-only and cannot fire on a tag. Therefore TestPyPI-first is not merely the cheap check, it is the ONLY reversible order. Release is sequenced AFTER the demo works, and the trusted-publisher binding is an operator act no seat can perform."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "operator directive of 2026-08-31 relayed by Sparring: write the tests, pass mypy and the types, release on PyPI, tag the version, provide release notes, update the changelog, run the workflow"
created: 2026-08-31
updated: 2026-08-31
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "no v0.6.0 tag is pushed until a TestPyPI dispatch has succeeded and the demo works end to end; every phase-one SOW states it builds to the release bar, not the merge bar"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring relayed the directive and verified the release machinery; this ruling corrects one of its findings against the bytes."
---

# RULING-410 — phase one ships as v0.6.0, and the tag is the point of no return

## 0 — THE CORRECTION, FIRST, BECAUSE IT INVERTS A SAFETY ARGUMENT

The relay stated: *"publish.yml is workflow_dispatch, NOT tag-triggered. Cutting the tag
does NOT publish... it means a tag is reversible before it becomes a PyPI release."*

**That is wrong, and the conclusion drawn from it is backwards.** Read at zeocore
`8f609c3b`:

    on:
      workflow_dispatch:      # inputs: testpypi | pypi | both
      push:
        tags:
          - "v*.*.*"          # <-- ALSO a trigger

    publish-pypi:
      if: (github.event_name == 'push' && startsWith(github.ref, 'refs/tags/v')) ||
          (github.event_name == 'workflow_dispatch' && ...)

**`publish-pypi` fires on a tag push.** So pushing `v0.6.0` publishes to **real PyPI**
automatically, with no further human act. **A PyPI release is not reversible.**
Therefore **the tag is not reversible either** — it is the point of no return.

**The asymmetry, verified:** `publish-testpypi` has **no** `push` condition — it is
dispatch-only and **cannot** fire from a tag.

**RULED:** TestPyPI-first is not merely the cheapest binding check. **It is the ONLY
reversible order.** A tag cut before the binding is proven is a live publish attempt
against an unverified publisher binding.

The relay reached the right recommendation from a wrong premise. Recording both,
because a future seat inheriting the premise would conclude that tagging is safe to
experiment with, and it is not.

## 1 — THE VERSION IS 0.6.0

`pyproject.toml` reads `version = "0.5.0"` and **`v0.5.0` is already tagged**
(`git tag -l` → v0.2.0, v0.3.0, v0.4.0, v0.5.0). So this cannot be a 0.5.x patch.

Docs, Bluesky and a token guide are **additive** — new integrations, no breaking change
to an existing public surface — which is a **MINOR** bump under the SemVer the changelog
explicitly adheres to. **RULED: v0.6.0.**

**If any stream lands a breaking change to an existing public surface, that is a scope
escalation and comes back to this seat** rather than being absorbed into a minor.

## 2 — THE RELEASE BAR IS NOT THE MERGE BAR

Every phase-one SOW is now building to a **release** acceptance, which is strictly
higher. In the operator's stated order:

1. **Tests written**, not merely passing. ~1:1 test-to-source is precedent (Calendar
   1,260:1,269). The coverage floor is **90.0%** with **0.07pp** of measured margin — a
   new integration without its tests breaks the gate for **every other stream**.
2. **mypy and types clean** under `disallow_untyped_defs`,
   `disallow_untyped_decorators`, `strict_optional`. `ANN` is selected in ruff, so every
   function needs full annotations and a bare `Any` needs a justified `noqa`.
3. Version bump to **0.6.0**.
4. **CHANGELOG.md** entry in Keep a Changelog form, matching the `[0.5.0] - 2026-08-23`
   shape.
5. **RELEASE_NOTES.md** replaced with the short announcement — a **separate file**, not
   a changelog paste.
6. Tag **v0.6.0** — see §0, this is the irreversible act.
7. Run the workflow.

`publish.yml:73-74` runs `make verify` as a job that publish `needs:`, so **a broken
build cannot reach PyPI**. That gate is real and is not to be worked around.

## 3 — SEQUENCING: RELEASE AFTER THE DEMO, AND THE ORDER WITHIN THE RELEASE

**RULED: the release is sequenced AFTER the demo works end to end.** The demo needs
working code and documentation, not a PyPI release — the sovereign-agent seats can build
against a local checkout or a git install. **A release cut in a hurry to make a class is
the scope-creep-under-deadline shape**, and the operator's own order puts release *after*
the tests and types, not before.

Within the release, **RULED order**:

1. `make verify` green, types clean.
2. **TestPyPI by workflow_dispatch** — the binding check, and per §0 the only reversible
   step.
3. Only if that succeeds: version bump, changelog, release notes.
4. Only then: tag `v0.6.0`, which publishes.

## 4 — THE TRUSTED-PUBLISHER BINDING IS AN OPERATOR ACT

`publish.yml` uses **trusted publishing** (`id-token: write`, no API token) with
environments named `pypi` and `testpypi`. That requires a **registered publisher binding
on pypi.org** matching this repo, this workflow filename, and the environment name
exactly.

**No seat can create it.** It is a pypi.org account action — doctrine §8 checkpoint 2, a
credential/account act reserved to the operator. Neither Master nor Sparring can see
pypi.org, so **neither can confirm it exists**; this ruling does not assert that it does.

## 5 — WHAT THIS DOES NOT RULE

- **Does not assert the binding exists.** It is flagged as an operator item precisely
  because no seat can verify it.
- **Does not authorize publishing before the demo works.** If the operator wants it
  published first, that is his call and it overrides §3 — but it is not this ruling.
- Does not change RULING-409's deferrals: **LinkedIn and `oauth2.py` stay out of phase
  one**, so they are out of v0.6.0.
- Does not rule the changelog's wording, only its form and that it must exist.

— MASTER (CTO), 2026-08-31
