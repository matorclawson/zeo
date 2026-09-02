---
genre: principal-disposition
project: zero-employee
scope: "repository:repo_zero_employee; projects:zeo-runtime,zeo-app"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 disposition of the Operator Pure SwiftUI and product-monorepo commission after reading current corpus, work-repository, runner-image, toolchain, and concurrent-packet bytes."
org_base: 4028cc251ef0358a9081c80b6e74d3ccff50d790
work_repo_base: ec60ae0250f1253d69e17356f669ee90081ea74c
m0_candidate: 4af3aa0435c0ddf431d64e3a33957d2ccfe96ccb
concurrent_runtime_head: 53839c1f9aee751ab941877d61f4e0b76e0976db
commission: ZEO-APP-PRINCIPAL-BRIEF-PURE-SWIFTUI-AND-MONOREPO-COMMISSION-2026-09-02.md
---

# Principal grounded disposition — Pure SwiftUI and the two-project product monorepo

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The Operator commission is adopted with the grounded corrections below. The private
`zero-employee` repository becomes an additive product monorepo with exactly two active
governed project identities:

| Project | State after M0 | Authority boundary |
|---|---|---|
| `zeo-runtime` | `ACTIVE` | Go organizational authority plus the existing Python compatibility/tooling surface; semantic owner of source protocol contracts. |
| `zeo-app` | `PLANNED` until APP-0 | Pure SwiftUI macOS presentation and bounded input under `app/`; consumes admitted runtime protocol. |

`protocol/` is not a third project in phase one. It is an `OWNED_CONSUMED` path owned by
`zeo-runtime`. `packaging/` is a deferred repository-shared release surface, not a fourth
seat domain. This follows RULING-416 H9 and the Operator's present request for
`zeo-runtime` plus `zeo-app`; it avoids creating authorities before independent work
exists.

The former planning name `zeo-console` is superseded prospectively by `zeo-app`. Historical
packet bytes remain append-only evidence. No TypeScript, React, Electron or interactive
web-view renderer survives into APP-0 through APP-3.

## Hard-byte validation

1. Work head `ec60ae0250f1253d69e17356f669ee90081ea74c` is already polyglot: root
   `go.mod`, `cmd/`, `contracts/`, `internal/`, `pyproject.toml`, `src/`, and `tests/`
   exist. The honest runtime language set is Go plus Python, not Go alone.
2. The root Makefile already owns one Python+Go umbrella gate. Moving Go into `runtime/`
   would churn current module identity and Unit 2 evidence without enabling the app.
3. Unit 2D-II's partial substrate is integrated at the base. RIM0's remaining authority
   work is not completed or erased by M0.
4. Open work-repository PR #39 at
   `53839c1f9aee751ab941877d61f4e0b76e0976db` is the GitHub App autonomous-delivery
   packet. Its `APP-V0` label does not mean ZEO App and grants no ownership under `app/`.
   Its paths are disjoint from M0 except that it cures a pre-existing full-gate test
   failure on the base.
5. The local host is arm64 macOS 26.3 with Swift 6.2.3, Go 1.27.0, Python 3.13.7 and uv
   0.10.8, but `xcodebuild` refuses because only Command Line Tools are selected. No
   native app build is claimed locally.
6. The official GitHub `macos-14` image declares deprecation beginning 2026-07-06 and
   removal by 2026-11-02. The current official `macos-15-arm64` image carries Xcode 16.4
   as default and also exposes exact Xcode paths. APP-0 therefore moves app CI to
   `macos-15` arm64 and pins `/Applications/Xcode_16.4.app`, rather than extending the
   repository's already-aging `macos-14` assumption. Ground:
   `actions/runner-images/images/macos/macos-15-arm64-Readme.md` at observation time.

## M0 repository amendment

Candidate `4af3aa0435c0ddf431d64e3a33957d2ccfe96ccb` creates only topology and refusal mechanics:

- projection-only manifests for `zeo-runtime` and `zeo-app`;
- deterministic rejection of duplicate IDs, authority claims, overlapping ownership,
  unsafe absolute paths and nonexistent Make targets;
- six registry tests, five of them negative;
- documented `app/`, `protocol/` and deferred `packaging/macos/` homes;
- `make verify-projects` and `make verify-runtime`;
- a deliberately red `make verify-app` plus red APP-0 placeholder commands;
- CI execution of the registry validator;
- no Swift source, Xcode project, generated binding, protocol schema or fake app.

Evidence at the candidate:

- registry validator: green for both manifests;
- registry tests: `6 passed`;
- Ruff lint and format: green;
- `make verify-go`: green;
- `make verify-app`: exit 2 with `NOT_IMPLEMENTED`, as required;
- full `make verify`: red only at the pre-existing relative-date test later fixed by
  concurrent PR #39 (`1 failed, 1077 passed, 1 skipped`).

M0 may be reviewed now but must not integrate until it rebases after PR #39 and the full
gate passes at the new exact head. No one duplicates the concurrent test fix inside M0.

## APP-0 dispositions

The eighteen commission questions are disposed as follows.

1. **Deployment baseline:** macOS 14.0 minimum for the first product build; CI host is
   `macos-15` arm64. Availability above macOS 14 needs an explicit reason.
2. **Toolchain:** Xcode 16.4 selected by exact `DEVELOPER_DIR`; Swift 6 language mode.
   APP-0 records `xcodebuild -version` and `swift --version` in evidence.
3. **Targets:** one `ZEOApp` macOS application target, `ZEOAppTests`, and
   `ZEOAppUITests`. No internal package graph in APP-0.
4. **Exact APP-0 paths:** `app/ZEOApp.xcodeproj/**`, `app/ZEOApp/**`,
   `app/ZEOAppTests/**`, `app/ZEOAppUITests/**`, `protocol/surface/v0/**`, the four
   APP-0 Make targets, the app CI job, fixture paths, and the required root documentation.
   Runtime command/authority paths are prohibited.
5. **Schema source:** hand-authored JSON Schema Draft 2020-12 under
   `protocol/surface/v0/`, with valid and invalid hard-byte fixtures.
6. **Synchronization:** no new generator dependency in APP-0. Swift value types are
   hand-authored against the minimal schema and mechanically checked through shared
   fixtures. A generator requires its own dependency and drift case before adoption.
7. **Raw JSON:** bounded recursive `JSONValue`, with byte/depth/collection limits before
   decoding and decimal-preserving number handling.
8. **Validation split:** byte/framing bounds, structural envelope validation, Codable
   decode, protocol/version semantics, renderer profile, strict component props, then
   reference/action checks. Codable alone is not treated as schema validation.
9. **Initial registry:** only `briefing_text`, `comparison`, and `artifact_preview` as
   demanded by the quote fixture. Unsupported and invalid-known-component views are
   renderer safety states, not business component kinds. APP-0 has no authority action.
10. **Fixture:** one believable family-print-shop quote JSON fixture plus one exact PDF.
    Synthetic content may exercise mechanics, but the Operator supplies or accepts the
    real business fixture before visual acceptance.
11. **Visual evidence:** menu-bar presence, one quote judgment window, exact PDF preview,
    light/dark, keyboard focus, VoiceOver material facts, and reduced-motion capture.
12. **Root commands:** `make app-build`, `make app-test`, `make protocol-check`, and
    `make verify-app`; APP-0 replaces their M0 refusals with real execution.
13. **CI:** `macos-15` arm64 with Xcode 16.4 selected exactly. Protocol changes run
    runtime and app consumers; app-local changes run app checks.
14. **Performance:** release-like launch-to-first-surface and steady-state memory are
    measured with reproducible fixture runs. Numeric gates are set only after the first
    baseline; no target is invented in this disposition.
15. **Accessibility and print:** XCTest/UI traversal plus an accessibility audit where
    supported, keyboard-only journey, VoiceOver evidence, and PDF digest comparison for
    preview/export. Operator judges perception, not code.
16. **Project/path representation:** the M0 TOML projection and validator. It grants no
    occupancy or path lease; active packet authority remains in the journal/lease plane.
17. **Seats:** fresh `Master (zeo-app)` and `Sparring (zeo-app)` bindings after M0 review.
    They receive no implicit runtime or protocol mutation authority.
18. **Declaration:** exact base/head, project, binding, lease paths, prohibited paths,
    toolchain, fixture digests, commands, visible checkpoint, performance method,
    accessibility evidence, and one bounded Operator taste question.

The Go bridge, helper lifecycle, peer authentication and response authority remain APP-2
decisions. APP-0 must not create an assumption that they share a process or use localhost.

## Review request and sequence

Sparring should attack these claims independently:

1. exactly two projects, with protocol ownership not hidden as shared ambiguity;
2. M0 manifests grant no authority and overlap detection is behavioral;
3. every placeholder app command refuses rather than producing a green hollow gate;
4. PR #39 and M0 remain disjoint and the full-gate dependency is explicit;
5. Xcode 16.4 and the macOS 14 deployment baseline are reproducible on the declared
   runner;
6. the APP-0 component list is earned by the fixture rather than a design-system scaffold;
7. no TypeScript/web runtime re-enters through tooling, preview or bridge language.

Sequence:

```text
PR #39 integrates and certifies
→ M0 rebases, full gate turns green, independent review, integration
→ Operator seats Sparring (zeo-app), then Master (zeo-app)
→ APP-0 declaration at exact integrated M0 head
→ native fixture build and perceptual checkpoint
```

No APP-0 clock, worktree, signed-build claim or visual acceptance exists yet.
