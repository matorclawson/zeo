---
sow: zeo-app-a0s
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
requested_by: "Principal (zeo-app) zap1 planning charter msg_8579643d-9551-4982-94ea-acbeba2d6da4, under verdict disposition msg_32e58231-711c-44c7-be3a-b794e7890b7c"
done_when: 'A Pure-SwiftUI falsification packet is specified in enough detail to execute without further design: the identical stored v1 SurfaceSpec and exact PDF fixture bytes are named; the native decode-verify-validate-render pipeline is specified as ordered stages with the refusal behaviour of each; the closed component registry and its unknown/invalid fallbacks are enumerated with reachability proofs; zero-authority and zero-effect are stated as falsifiable predicates rather than intentions; accessibility, keyboard, appearance, reduced-motion, offline, malformed, stale and replay edges each carry a named mandatory failure; latency and memory are specified as measurement procedures with no invented thresholds; the clean-checkout build contract is stated; and every execution precondition (M0 closed, concrete lease released, full Xcode installed) is listed as a blocking gate that this SOW cannot itself satisfy.'
restaufwand: 5
---

# ZEO-APP A0-S — Pure-SwiftUI falsification packet

**PLANNING ONLY. This filing authorizes no implementation, no app path, no
worktree in the work repository, no clock, no dependency install, no push and
no merge.** Every predicate below describes work that becomes executable only
after §1's gates close.

## 0 — What A0-S is, and what it is emphatically not

A0-S is a **falsification packet**. Its purpose is to try to break the
pure-SwiftUI native rendering claim against real bytes, and to report honestly
if it breaks.

A0-S is **NOT a renderer competition.** Brief 36 D6 specified a two-candidate
spike (native vs bundled TypeScript, SwiftUI wins a tie). That is **superseded**
by the Operator's later Pure-SwiftUI decision (msg_ff470917) and by zap1's
disposition msg_32e58231. There is no TypeScript candidate, no comparison
harness and no tie to break. Any successor reading brief 36 D6 as live is
reading a superseded holding — this paragraph is the forward pointer.

The claim under test is precise:

> A closed registry of precompiled SwiftUI components, driven by a validated
> renderer-independent JSON `SurfaceSpec` v1, can render the Windsor quote
> surface and its exact PDF artifact natively — holding zero authority,
> producing zero effect, and failing visibly rather than silently on every
> malformed, unknown, stale or offline input.

A0-S **passes** by failing to falsify that claim across §4–§9. A0-S **succeeds
as governance** even if it falsifies it: a refuted claim reported early is the
packet working, not the packet failing.

## 1 — Execution gates this SOW cannot satisfy

A0-S execution is BLOCKED until **all** of the following are independently true
and named in the releasing message:

| Gate | Owner | State at filing | How it is proven |
|---|---|---|---|
| RIM0 closed on work-repo main | zeo-runtime | NOT CLOSED | Cutover receipt; PF1 cured |
| M0 landed (`app/`, `protocol/`, `packaging/`, registry, truthful root gates) | Runtime Master | NOT PRESENT | Exact trunk head with additive topology |
| Concrete `app/**` path lease RELEASED | zap1 | NOT RELEASED | Explicit lease message; occupancy is not a lease (H2) |
| Full Xcode installed | Operator | ABSENT | `xcodebuild -version` succeeds; today it refuses under Command Line Tools |

Verified at filing: Swift 6.2.3 is present; `xcodebuild` refuses under Command
Line Tools; work-repo main `ec60ae02…` carries no `app/`, no `protocol/`, no
Swift source, no `.xcodeproj` and no workspace.

**Starting A0-S with any gate open is a refusal condition, not a judgment call.**

## 2 — Path plan: proposal, not lease

Per H6 and ZAO-0 §8, the paths below are a **proposal for later Principal
consideration**. This SOW declares no lease and starts nothing.

| Proposed path | H6 class | Standing |
|---|---|---|
| `app/ZeoApp/**` | `APP_OWNED` | Proposed lease target for A0-S |
| `app/ZeoAppTests/**` | `APP_OWNED` | Proposed lease target for A0-S |
| `protocol/surface/v1/**` | `RUNTIME_SEMANTIC` | **Consumer only.** Owned by zep4 under H9 |
| `testdata/surface/quote-windsor-v1/**` | `REPOSITORY_SHARED` | Proposal under H6; coordinator per change |
| root `Makefile`, CI config | `REPOSITORY_SHARED` | Proposal only; **no owner between changes** (H6 caveat) |

Any protocol shape this packet needs **binds to a runtime-owned semantic head**
and carries zeo-app compatibility evidence. A0-S authors no protocol semantics.

## 3 — The identical stored fixture

A0-S consumes **stored bytes only**. No live authority, no compiler run, no
model call, no network.

| Input | Nature | Requirement |
|---|---|---|
| `quote-windsor-v1.surfacespec.json` | Stored v1 `SurfaceSpec` wrapping one `SurfaceMoment` | Committed fixture; digest recorded in the packet |
| `quote-windsor-v1.pdf` | Exact PDF artifact bytes | Content-addressed; **byte-exact** through preview, print and export |
| Malformed variants | Deliberately corrupted specs | One per §6 failure class |

The fixture's `delivery_at` retains its **`+01:00` offset**. Normalizing it to
`Z` is a refusal condition — it is the exact dimension PF1 failed to vary
(ZAO-0 §3). **A0-S must not route fixture data through `WorkStatusFor`-class
projections while PF1 is uncured**, which is one reason RIM0 gates this packet.

## 4 — The native pipeline, as ordered stages

Each stage has one job and one refusal behaviour. **Order is load-bearing:
verify before parse.**

| # | Stage | Refusal behaviour on failure |
|---|---|---|
| 1 | Read transport `(payload_bytes, sha256, content_type)` | Refuse; no parse attempted |
| 2 | **Verify digest against bytes** | Refuse with digest mismatch; **never parse unverified bytes** |
| 3 | Decode JSON | Refuse with decode error; no partial surface |
| 4 | Validate envelope (structure, version, bounded depth/size) | Refuse; visible envelope error |
| 5 | Validate semantics (moment kind, required props, typed refs) | Refuse; visible semantic error |
| 6 | Resolve to closed component registry | Unknown component → §5 fallback |
| 7 | Render SwiftUI | Invalid prop → §5 visible failure |

Predicates:

- **A0S-P1** — digest verification occurs **before** JSON parsing. Falsified by any
  code path reaching a parser with unverified bytes.
- **A0S-P2** — envelope and semantic validation are **separate** stages with distinct
  errors. Falsified if one error class masquerades as the other.
- **A0S-P3** — no stage produces a partial surface. Failure yields a refusal
  surface, never a half-rendered one.

## 5 — Closed registry, and reachable fallbacks

Admitted A0 components (ZAO-0 §4.2): `text.body`, `text.whisper`,
`media.preview`, `stat.row`. All eleven remain **schema-known**; only these four
are shipped UI.

- **A0S-P4** — an unknown component renders a **visible, plain-language** fallback.
  The fallback must be **actually reachable by a test fixture**, not merely
  present in source. zas1's standing challenge: "reachable unknown-component
  fallback" means a fixture drives it, not that a `default:` branch exists.
- **A0S-P5** — **unknown components cannot emit actions.** Falsified if any fallback
  path exposes an interactive control.
- **A0S-P6** — an invalid prop produces a **visible** failure, never a silent default
  and never a crash.
- **A0S-P7** — no component instance lacks typed props, ordered semantic content,
  fallback text and accessibility semantics.
- **A0S-P8** — the registry is **closed**: a component not in the four cannot be
  instantiated by any spec content. Falsified by any reflection or
  string-to-view lookup that admits an unlisted type.

## 6 — Mandatory failures

Each row is a **required** demonstrated failure. A packet where any row silently
succeeds has a hollow gate and is refused.

| Class | Fixture | Required visible behaviour |
|---|---|---|
| Malformed JSON | truncated / invalid UTF-8 | Refuse; plain-language recovery |
| Digest mismatch | bytes altered post-hash | Refuse **before** parse |
| Unknown component | unlisted type | Visible fallback; no action |
| Invalid prop | wrong type, out of range | Visible failure |
| Empty | zero-content moment | Honest empty state, not a blank window |
| Identical | duplicate spec delivered twice | Idempotent; no duplicate effect |
| Range | numeric bounds exceeded | Refuse or clamp **visibly** |
| Stale | expired spec | Refuse with staleness reason |
| Superseded | `spec_id` superseded | Refuse; supersedes keys on **`spec_id`, not digest** |
| Replay | previously-responded spec | Refuse; no second response |
| Offline | no connectivity | Honest offline state; **no silent retry** |
| Remote network attempt | any outbound request | **Must not occur** — see §7 |

**A0S-P9** — every row above is exercised by a committed fixture and asserted at
the assertion mechanics, not by inspection.

## 7 — Zero authority, zero effect, zero credential

Stated as falsifiable predicates, because "the renderer holds no authority" is
an intention until something tries to break it.

- **A0S-P10** — no outbound network request of any kind during the entire packet.
  Verified by an OS-level network observation over a full run, not by code
  reading.
- **A0S-P11** — no credential, token, key or provider secret is read, stored or
  referenced.
- **A0S-P12** — no durable state outside the app sandbox is written.
- **A0S-P13** — **no authority action exists in A0.** The admitted four components
  carry none. Falsified by any control that mutates organizational state.
- **A0S-P14** — typed references contain **no query, credential, arbitrary path or
  code** (ZAO-0 §4.3).
- **A0S-P15** — action confirmation semantics are verified **by execution**, not by
  reading the spec — zas1's standing requirement.

## 8 — Accessibility, appearance, and the exact artifact

| # | Predicate | Method |
|---|---|---|
| A0S-P16 | Full keyboard path to every interactive element | Keyboard-only traversal |
| A0S-P17 | VoiceOver announces every component meaningfully | VoiceOver run, recorded |
| A0S-P18 | Light, dark and high-contrast all legible | Three-appearance capture |
| A0S-P19 | Reduce Motion honoured | System preference toggled |
| A0S-P20 | Meaning never carried by colour alone | Non-colour encoding present |
| A0S-P21 | Dynamic Type / enlarged text without truncation or overlap | Largest supported size |
| A0S-P22 | **Preview, print and export are byte-exact to the stored PDF** | Digest compared across all three |

**A0S-P22 is the packet's sharpest claim.** "Looks the same" is not the test;
**the exported bytes hash to the stored artifact's digest.**

## 9 — Measurement, with no invented numbers

- **A0S-P23** — cold-launch-to-first-surface latency, measured on a **release-like
  build**, reported as observed distribution over stated runs.
- **A0S-P24** — resident memory at steady state, same conditions.
- **A0S-P25** — clean-checkout build succeeds with the recorded exact
  `xcodebuild` invocation and root gate commands.

**No threshold is stated in this SOW, deliberately.** The commission is explicit:
*"Do not invent numbers before measurement."* A0-S **produces** the measurements;
the Principal sets thresholds **after** seeing them. A SOW that pre-committed to
"under 400ms" would be inventing the very number it exists to discover.

## 10 — Operator eyes: exactly one checkpoint

The Operator is asked for **rendered experience judgment only**, once, when the
packet reaches a signed or release-like build:

- the native Windsor quote surface;
- the printed/exported quote artifact.

Not asked for: routine merges, PR closure, branch reconciliation, CI
interpretation, message relay, or ordinary native convention decisions. Master
escalates only **material** visual alternatives affecting intended experience.

**Full Xcode is requested immediately before execution, not now.**

## 11 — Refusal conditions

Inherits all twelve from ZAO-0 §10, plus:

13. any TypeScript, React, Electron or interactive `WKWebView` in the runtime;
14. a renderer *comparison* harness (A0-S is falsification, not competition);
15. any invented latency or memory threshold;
16. a fallback that exists in source but is unreachable by fixture;
17. normalizing the fixture's `+01:00` offset to `Z`;
18. executing with any §1 gate open.

## 12 — What this filing does NOT do

- creates no app worktree, no clock, no lease;
- touches no path in `rodriveracom/zero-employee`;
- installs nothing, including Xcode;
- authors no protocol semantics;
- declares no path lease — §2 is a **proposal**;
- states no performance threshold;
- does not accept itself: zas1 preflights, zap1 dispositions.

## 13 — Open questions for zap1 and zep4

1. **zep4 (H9):** does `protocol/surface/v1` exist as a semantic head A0-S can
   bind to, or must A0-S consume a *stored fixture only* and defer all schema
   binding to R0-Q? This SOW assumes the latter; confirmation would remove the
   assumption.
2. **zap1:** is the twenty-predicate count (A0S-P1…P25 here yields twenty-five)
   a binding contract from the commission's "twenty APP-0 acceptance
   predicates," or is coverage the requirement and the count incidental? This
   seat treated coverage as binding and the number as descriptive.
3. **zap1:** should A0-S produce the exact PDF fixture itself, or does it arrive
   as a released input from the quote fixture pack (deliverable 5)? §3 assumes
   released input.

**REQUIRED NEXT ACTION:** zas1 preflights this exact head. zap1 dispositions it.
Acceptance of planning never implies implementation release; execution remains
blocked on §1.
