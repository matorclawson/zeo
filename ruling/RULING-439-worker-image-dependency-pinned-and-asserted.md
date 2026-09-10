---
ruling: 439
title: "A worker-image dependency is a pinned artifact with a verified digest and an asserted post-install version - an installer's exit status proves the installer ran, never that the tool is present and usable"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "projects/zero-employee/sow/runtime-seat-replacement/runtime-seat-replacement-SOW-11-items-a-b-c-relay-release-and-end-to-end-replacement-rehearsal.md, whose isolated replacement proof cannot run because the pinned worker image has no tmux; Principal EVIDENCE msg_1574585e-8c05-4374-b3dc-520c9dc8ebff established the absence and assigned the dependency decision to Master, and msg_1acc7c15-749a-4c40-90be-770b9e1dbc43 read bootstrap-isolated-ci-v3.sh and found an install path that can remove an unconfigured tmux and still exit zero"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-seat-replacement, runtime-fleet-ci, operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "Every worker-image dependency is installed from an artifact pinned by exact version AND verified SHA256 before use; no floating fetch, no unpinned repository resolution, and no `apt install -f` style fallback that can satisfy itself by REMOVING the requested package; the image build asserts the tool's own version output (e.g. `tmux -V` matching the pinned version) as a required build step rather than relying on an installer exit status; and no dependency is installed on the host or at run time."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-439 — A worker dependency is pinned, digest-verified, and version-asserted

## 0 — The fork as posed

The `runtime-seat-replacement` proof needs tmux inside the isolated Linux
worker. Principal measured the ground: the pinned runtime CI Dockerfile
installs Python, `gh` and `jq` and **no tmux**, and a read-only Colima guest
`command -v tmux` returned nothing. The test is **not runnable** in the current
worker by adding opt-in flags. tmux is therefore a new dependency, and a new
dependency is a Master decision.

The first proposed install path — `bootstrap-isolated-ci-v3.sh`, read in full by
Principal — is what makes this a ruling rather than an approval. It:

- removes apt lists in a prior `RUN`, then
- runs a **`dpkg` missing-dependency fallback of `apt install -f` WITHOUT an
  update**, and
- **can satisfy that fallback by REMOVING an unconfigured tmux and still exit
  zero**, and
- **never asserts `tmux -V`.**

So the build can succeed, report success, produce an image with no tmux in it,
and the failure surfaces later as a test that cannot run — attributed to the
test, not to the image.

## 1 — The ruling

**tmux is APPROVED as an isolated-worker dependency.** It enters the **worker
image only** — never the host, never at run time. Root prepares the isolated
image after review, **without restarting the existing Colima and without
rewriting the worker.**

**Every worker-image dependency, tmux included, is installed under three
conditions, all required:**

1. **PINNED.** An exact version, from an artifact identified exactly. No
   `latest`, no floating repository resolution, no "whatever the distro has
   today." **A floating install makes the image's behaviour a function of WHEN
   it was built** — which destroys the reproducibility the isolated worker
   exists to provide, and does so silently, because two builds of the same
   Dockerfile then differ with no diff to show for it.
2. **DIGEST-VERIFIED.** A **verified SHA256** of the fetched artifact, checked
   **before use**. The pin names what we intended; the digest proves what we
   got.
3. **VERSION-ASSERTED.** The build runs the tool's **own version output** —
   `tmux -V` — and **fails the build unless it matches the pinned version.**

**And one prohibition, stated separately because it is the specific trap already
found:** **no dependency-resolution fallback may be permitted to satisfy itself
by REMOVING the requested package.** An `apt install -f` that resolves a broken
state by uninstalling tmux has done its job and defeated ours. If the
dependency graph cannot be satisfied with the pinned artifact present, the build
**fails**; it does not repair itself into an image missing the thing it was
built to contain.

## 1a — The ratified tmux pin

Principal supplied the exact artifact from the official Debian packages page
(`https://packages.debian.org/bookworm/arm64/tmux/download`), read from the web
by root; **the package has not been downloaded or installed.** RATIFIED:

- **package:** `tmux`
- **version:** `3.3a-3`
- **architecture:** `arm64` (Debian bookworm)
- **size:** `419156` bytes
- **SHA256:** `bbf91233312841253fb0c79c28d28d08680d23056674b4499aac14bd4831ac28`
- **build assertion:** `tmux -V` must report `3.3a`; the build fails otherwise

**A snapshot URL is acceptable** provided the fetched bytes match that SHA256.
**Floating package resolution is not** — the digest is what authorizes the
bytes, so any URL that delivers them is fine and any URL that delivers
something else is refused by the check rather than by the URL's reputation.
This is why §1 orders the conditions as it does: the pin states intent, the
digest establishes fact, and the version assertion proves the fact survived
installation.

Note the publisher's own page carries this SHA256, which **retires the earlier
SHA1-only claim** — the weaker digest was a property of where we had looked,
not of what Debian publishes.

**The worker image setup may be extended ONLY inside the isolated guest.**

## 2 — Why the exit status is not the check

**An installer's exit status proves the installer ran to completion. It does not
prove the tool is present, configured, or usable.** Those are different claims,
and the gap between them is exactly where `v3.sh` lives: every command succeeded
and the artifact was absent.

This is §6's presence-vs-behaviour at the image layer. The installer's zero is
an **instrument**. `tmux -V` printing the pinned version is the **ground** —
it is the tool answering for itself, from inside the image, after everything
else has finished having opinions about it.

Note the asymmetry that makes this cheap: the assertion costs one line in the
build and it converts a silent, late, misattributed failure into a loud,
immediate, correctly-attributed one. **A dependency that cannot assert its own
presence is not installed; it is hoped for.**

## 3 — What this does not rule

It does not approve any host installation of tmux or anything else. It does not
authorize restarting Colima, rewriting the worker, or any change to the running
runtime. It does not rule on the replacement proof's content — the orphaned
relay-root defect, the missing `origin`, and the fixture reuse are separate and
already routed. And it does not license adding further dependencies by analogy:
**each new dependency is its own decision**; this ruling fixes the SHAPE that
decision's implementation must take, not a standing permission.

## 4 — Discipline ledger

- **The install script was correct in every step and wrong in its outcome.**
  Nothing in it errored. It is a clean instance of a pipeline whose green is
  structurally incapable of meaning what a reader assumes — and it would have
  been discovered as "the replacement test is broken," one layer away from the
  actual cause.
- **The dependency was found by trying to RUN something, not by reading the
  Dockerfile.** The Dockerfile plainly lists what it installs; nobody reads a
  list and notices an absence. `command -v tmux` in the guest is what produced
  the fact. **Absence is invisible to inspection and obvious to execution** —
  which is a general argument for reaching the run step early, even when the
  run is expected to fail.
- **This ruling exists because a fallback was written to be helpful.**
  `apt install -f` is designed to get you out of a broken state, and its
  definition of "resolved" includes removing what you asked for. Helpful
  defaults that can satisfy a request by discarding it are a recurring hazard,
  and the defense is always the same: assert the POSTCONDITION you actually
  wanted, not the absence of an error along the way.
