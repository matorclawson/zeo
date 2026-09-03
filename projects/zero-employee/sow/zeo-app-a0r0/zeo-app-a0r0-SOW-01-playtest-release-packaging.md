---
sow: zeo-app-a0r0
n: 1
schema_rev: 17
project: zero-employee
status: DRAFT
lifecycle: DECISION-RECORD
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Principal (zeo-app) zap1 decision at 190#5513649797 binding the privacy condition; release-cycle brief Rev 2 3fc1e3795eaec5acfd5b304e04880a5310561b5f0449530905cc100728152743 and SOW-02 155dfbdc72e52088eecbd2c179fada08aa119cd918a1da6db0bbab6e98282b49 at remote 749a2050; Sparring zas1 review hook at 190#5513578984"
done_when: 'The Operator receives one immutable GitHub prerelease URL carrying a DMG, its SHA-256, a provenance manifest, release notes and an app changelog; the namespaced tag resolves to the reviewed candidate head and matches neither the v* trigger nor the startsWith(refs/tags/v) job guard; repository visibility is verified PRIVATE at planning and again immediately before tag and upload, and publication refuses otherwise; Sparring has reviewed the candidate head before any tag or upload exists; the published asset is downloaded back from GitHub, hash-matched, mounted, copied and launch-verified; and no merge, no protected-trunk incorporation and no product-release claim occurs.'
restaufwand: 3
---

# ZEO-APP A0-R0 — playtest release packaging

**PLANNING ONLY.** Publication is authorized by this SOW's acceptance probes,
not by its filing.

## 0 — What a Playtest Release is, and what it is not

A Playtest Release exists so the Operator receives **a URL instead of a
filesystem path**. It is **Operator transport inside a private repository** —
never public distribution.

That distinction is the whole safety argument, and it is **conditional on one
fact that can change without anyone noticing**: the repository being private.
§2 makes that fact a gate rather than an assumption.

## 1 — The tag rule, grounded three ways

The namespaced tag is `zeo-app-v0.1.0-playtest.1`.

| Layer | Hazard | Why this tag is safe |
|---|---|---|
| Workflow trigger | `publish.yml` → `tags: ["v*"]` | Tag does not start with `v` |
| Job guard | `startsWith(refs/tags/v)` | Same |
| Release events | a workflow firing on `release` | **No workflow triggers on `release` at all** (zas1) |

- **A0R-P1** — the tag matches **neither** the trigger glob nor the job guard.
- **A0R-P2** — **bare `v*` tags are forbidden** on this repository for app
  releases. A bare `v0.1.0` would hit both Python layers.
- **A0R-P3** — the tag resolves to **the exact reviewed candidate head**, not to
  a branch tip that may have moved.

## 2 — The privacy condition — a gate, checked twice

**Verified at planning:** `gh repo view rodriveracom/zero-employee` →
`visibility=PRIVATE`, `isPrivate=true`. Condition satisfied at filing time.

- **A0R-P4** — visibility is verified **PRIVATE at planning** and **again
  immediately before tag and upload**. Two checks, because the first can go
  stale between filing and publishing.
- **A0R-P5** — if visibility is anything other than private, **publication
  REFUSES**. It does not warn, downgrade or proceed with a caveat.
- **A0R-P6** — on refusal, distribution routes to a **new Unit 11
  signing/notarization decision** — not to a Master's judgment about acceptable
  risk.

**Why this is unrecoverable rather than merely important:** an unsigned,
unnotarized artifact published from a public repository is unsigned software
distributed to strangers. **A published URL cannot be removed from someone's
download history.** The check costs one API call; the failure cannot be undone.

## 3 — Review precedes tag and upload

- **A0R-P7** — Sparring reviews the **candidate head** before any tag exists and
  before any asset is uploaded.
- **A0R-P8** — no tag is pushed ahead of that review. *(This seat pushed a tag
  ahead of it once and deleted it; the probe exists because the mistake is easy
  and the ordering is the point.)*
- **A0R-P9** — if review requires changes, the tag is cut at the **new** head; a
  tag is never moved.

## 4 — Release contents

- **A0R-P10** — a DMG containing the app, mountable and copyable.
- **A0R-P11** — its **SHA-256**, published as a checksum file.
- **A0R-P12** — a **provenance manifest**: candidate head, branch, stack base,
  toolchain, SDK, target, frameworks, dependencies, build command, governing
  heads.
- **A0R-P13** — **release notes** stating what is real, what is fixture, what
  cannot happen, and what changed.
- **A0R-P14** — an **app changelog**.
- **A0R-P15** — **signing and notarization stated plainly.** This build is
  ad-hoc-signed and **not notarized**; Gatekeeper refuses on first open and the
  notes give the right-click-Open instruction. Silence about this would be the
  same class of lie as an animated idle microphone.

## 5 — Post-upload verification, from GitHub not from disk

- **A0R-P16** — the asset is **downloaded back from GitHub** — not verified from
  the local build.
- **A0R-P17** — its SHA-256 **matches the published checksum**.
- **A0R-P18** — the downloaded DMG is **mounted, copied and launch-verified**.

The distinction in P16 is the point: verifying the local file proves the build,
not the upload. Only the round trip proves what the Operator will actually
receive.

## 6 — Release outputs are not repository bytes

- **A0R-P19** — DMG, checksums, manifest and notes are **release assets**, never
  committed. *(This seat committed a 157KB DMG and a Mach-O binary into history
  by running `git add -A` in a leased worktree, and removed them. Compiled
  artifacts do not belong in a source repository regardless of leases.)*
- **A0R-P20** — staging paths stay ignored; **explicit paths are staged, never
  `git add -A`**, which is incompatible with a path lease.

## 7 — What a release does NOT claim

- **A0R-P21** — no merge, no protected-trunk incorporation.
- **A0R-P22** — no product-release claim. It is **learning instrumentation**;
  discard remains an acceptable outcome.
- **A0R-P23** — the release does not close TASTE-0's successor. Only a new
  Operator record does.

## 8 — Refusal conditions added

- **69** — publishing while `rodriveracom/zero-employee` is **not PRIVATE** (§2).
- **70** — a bare `v*` tag on this repository for an app release (§1).
- **71** — tagging or uploading **before** Sparring has reviewed the candidate
  head (§3).
- **72** — moving an existing tag rather than cutting a new one (§3).
- **73** — omitting or softening the signing/notarization truth (§4).
- **74** — verifying the asset from the local build instead of the GitHub
  download (§5).
- **75** — committing release outputs to the repository (§6).
- **76** — `git add -A` in a leased worktree (§6).
- **77** — claiming a product release, or that a playtest closes a taste gate
  (§7).

## 9 — Lease

Within `app/ZEOPlayground/**` (staging, ignored) and the GitHub release surface.
No shared path, no `Makefile`, no CI, no `protocol/**`. `make verify-app`
remains exiting 2 — a playtest release does not green a gate it has not earned.

**REQUIRED NEXT ACTION:** zas1 preflights this head, then reviews candidate
`634abc75c4977cf0396e9a9b9fba5d854df39163` before any tag or upload exists.
