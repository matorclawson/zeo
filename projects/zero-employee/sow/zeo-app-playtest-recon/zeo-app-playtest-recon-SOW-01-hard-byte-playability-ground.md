---
sow: zeo-app-playtest-recon
project: zero-employee
rev: 1
n: 1
schema_rev: 17
created: 2026-09-02
updated: 2026-09-02
requested_by: "operator directive 2026-09-02"
status: FINDING
lifecycle: RECON
issue_first: true
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zap1-zeo-app-playtest-recon
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: principal/zap1/zeo-app-playtest-recon-20260902
last_host: matormini-01.local
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 78664a4f6f14753dc237246bc7128bd181199595
ledger:
  - claim: zeo-app-has-no-playable-ui-at-current-exact-heads
    state: FINDING
    commit: self
    check: "PR #40 head 1e387405166625227ef1efd9d9e24b1c36073e1a: make verify-app exits 2 with NOT_IMPLEMENTED; git tree contains zero Swift files, zero Xcode projects/workspaces, zero visual/PDF assets and zero voice implementation markers; xcodebuild -version exits 1 under /Library/Developer/CommandLineTools"
    gate: "direct behavioral and tree inspection; no work-repo mutation"
---

# ZEO App playtest recon — hard-byte ground for the earliest beautiful native experience

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `FINDING`

## 0. Outcome

There is no playable ZEO App today. The current work-repository trunk is
`78664a4f6f14753dc237246bc7128bd181199595`; it contains no `app/`, Swift,
Xcode project/workspace, PDF fixture, image asset, or voice implementation.
Draft work PR #40 at `1e387405166625227ef1efd9d9e24b1c36073e1a`
adds honest M0 topology only. Its own `app/README.md` says
`NOT_IMPLEMENTED`, and `make verify-app` behaviorally refuses at exit 2.

The host is capable enough for native visual work (Apple M4 Pro, 64 GB,
macOS 26.3, Swift 6.2.3), but full Xcode is absent: `xcode-select -p` returns
`/Library/Developer/CommandLineTools`, `xcodebuild -version` exits 1, and no
`Xcode*.app` exists under `/Applications`. Full Xcode is the only observed
environmental checkpoint between a released fixture packet and an executable
native build.

The backend is not on the critical path to first product feedback. Adopted
bytes already permit a fixture-only renderer and explicitly distinguish
presentation proof from live authority. A zero-network, zero-authority native
playground can exercise the product character, ephemeral transitions, real
microphone affordance, transcript presentation, Windsor quote artifact, and
completion disappearance without claiming any runtime integration.

## 1. Exact ground

| Object | Exact head | Observed truth |
|---|---|---|
| Work trunk | `78664a4f6f14753dc237246bc7128bd181199595` | APP-V0 A+B merged; no app surface |
| Draft M0 | PR #40 `1e387405166625227ef1efd9d9e24b1c36073e1a` | topology, registry, README and refusing gates only |
| Org trunk | `a1695b129e2ec9d4ebd25aeeaaa264072dd99ae0` | adopted zeo-app packet still absent from trunk |
| Outcome packet | `cdfab5d4318a32ffbce7c5730d39819b576c3178` | fixture and product law; local-only source branch |
| Pure-SwiftUI packet | `fcb8b0ea1b147ff56823ad27f3a9d03b531f4a17` | native implementation decision; open org PR #327 |
| Toolchain | local host | Swift 6.2.3 present; full Xcode absent |

`zeo cold-start` was run read-only against the work repository. It completed
five mechanical items and deferred stack-dependent items because the packaged
stack detector has not shipped. It attempted to reuse the already-existing
`ZERO-EMPLOYEE-COLD-START-SOW-01` path; that uncommitted collision was caught,
the existing August 31 file was restored byte-identical, and this uniquely
named finding records the new product-specific recon instead.

## 2. Product bytes that constrain the playground

The later Operator Pure-SwiftUI decision is specific enough to avoid a generic
prototype:

- pure SwiftUI; no TypeScript, React, Electron, interactive `WKWebView`, remote
  components, runtime compiler, or downloaded executable code;
- calm, warm, premium, document-centred and native rather than dashboard-shaped;
- a compact Mator presence that feels summoned, expands only for a meaningful
  moment, then resolves and disappears;
- strong typography, generous spacing, restrained depth and materials,
  excellent document presentation, subtle explanatory motion, and designed
  empty, blocked and offline states;
- David's synthetic Windsor Hotel quote is the first fixture; Lucy is the
  portability check;
- voice is explicit capture, never always-on; transcript remains proposal,
  never authority;
- exact PDF preview, print and export are native artifact behavior;
- keyboard, VoiceOver, enlarged text, light/dark/high-contrast, Reduce Motion
  and non-colour meaning are gates;
- Operator taste is decided from rendered fixture screenshots, motion capture
  or a runnable build, never from code review.

The accepted internal fixture viewer is explicitly disposable instrumentation:
known fixtures, appearance/accessibility variation, malformed input, fallback
and visual regression only; no persistence, sharing, composition or end-user
workflow. That is the correct legal shape for an early playtest.

## 3. What can be real without a backend

All of the following can be real and locally interactive without Go, network,
credentials, organizational state or external effects:

1. A menu-bar or compact Mator presence with truthful local states only:
   resting, listening, understanding, presenting and resolving.
2. Explicit microphone start/stop, permission and capture indicator, waveform
   or energy response, and a local/on-device transcript when available.
3. A deterministic transcript fallback for repeatable visual testing when
   speech recognition is unavailable; it is visibly fixture data, never a
   claimed observation.
4. The Windsor quote sequence: compact invocation → conversation capsule →
   missing-stock prompt → quote review → 18% versus 25% margin exception →
   completion transition.
5. A bundled, synthetic quote PDF and native preview chrome. Print/export may
   be visually exercised over fixture bytes but cannot claim production
   artifact provenance.
6. Three deliberately bounded visual treatments behind a development-only
   appearance selector so the Operator can compare typography, material,
   density, depth and motion without building a design system.
7. Real accessibility and appearance toggles plus Reduce Motion substitutions.
8. Local timing and memory measurements from a release-like development build.

## 4. Earliest useful feedback loop

The first runnable should optimize for taste learning, not architecture count.
One scripted loop is enough:

```text
quiet Mator presence
→ explicit voice summon
→ live or deterministic transcript capsule
→ beautiful Windsor quote expands from the capsule
→ one missing fact is supplied
→ margin exception becomes the only material decision
→ exact-looking document preview becomes primary
→ deliberate local response
→ completion state compresses and disappears
```

The Operator should be able to answer, from the build alone:

1. Does Mator feel alive but quiet?
2. Does summon feel immediate and native?
3. Is the voice capture state trustworthy and obvious?
4. Does expansion from capsule to artifact feel like one continuous moment?
5. Is the quote beautiful enough to print and hand to a customer?
6. Does the exception read as one clear judgment rather than governance UI?
7. Is the motion delightful without becoming theatre?
8. Does disappearance feel like completion rather than the app losing state?

## 5. Fastest honest sequencing assessment

The prior sequence forbids an app worktree before M0 lands. Waiting for RIM0,
M0 integration and backend semantics before any visual play would directly
contradict the newer Operator objective to test product feel now. The narrow
resolution is an explicit Operator/Principal exception for a non-mergeable,
fixture-only experience branch stacked on draft PR #40:

- one app-owned path lease only;
- no `protocol/**`, `Makefile`, CI, runtime, packaging or shared-path changes;
- no network, credentials, backend, authority, persistence or external effect;
- no merge while RIM0 and M0 gates remain open;
- full Xcode before execution;
- zas1 exact-head review and Operator eyes on the runnable artifact;
- promotion into the product only through later M0/A0-S disposition; discard is
  a valid outcome because this is learning instrumentation.

This exception should be named rather than hidden. It changes worktree timing,
not runtime authority or merge order.

## 6. Must-not probes

The playtest must never:

- imply that a mocked transcript came from the microphone;
- turn speech, silence or animation completion into authority;
- show a fake send, approval or backend-success state;
- access a provider, public network, credential or real customer data;
- retain raw audio by default;
- present Git, JSON, packets, agents, receipts or workflow machinery to the
  Operator;
- become a visual builder, dashboard, component gallery or speculative design
  system;
- merge ahead of RIM0/M0 or mutate PR #40's shared paths;
- self-grade beauty, native feel, voice trust or motion. Those require Operator
  eyes and ears.

## 7. Conclusion

The repo is honest but unplayable. The shortest path to useful product truth is
not a backend shortcut; it is a deliberately non-authoritative native experience
playground over exact synthetic fixtures, stacked on M0 topology, reviewed as
throwaway instrumentation, and run as soon as full Xcode exists. This can test
the ephemeral style and voice interaction now while preserving every runtime,
authority and merge gate.

All decisions and findings from this recon are filed in this SOW chain: yes.
