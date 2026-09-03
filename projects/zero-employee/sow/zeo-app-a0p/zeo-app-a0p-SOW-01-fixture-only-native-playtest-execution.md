---
sow: zeo-app-a0p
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
requested_by: "Principal (zeo-app) zap1 DECISION msg_c456ab36-b161-4946-b8db-fbbba35f75cd, sequence item 1; recon ground at commit 4c76ddb81528f62762f7d2fd5078c36c2809778c"
done_when: 'From a clean checkout of the A0-P branch on a full-Xcode host, one documented command builds and launches the native playground; the Operator completes the entire Windsor loop — quiet presence, explicit summon, truthful microphone state, transcript capsule, quote expansion, missing stock, 18-versus-25 margin judgment, document preview, deliberate response, completion — with no backend, no network and no credential; microphone state and fixture state are each unmistakable; the three visual treatments and every accessibility mode are selectable at runtime; the branch mutates only app/ZEOPlayground.xcodeproj/**, app/ZEOPlayground/**, app/ZEOPlaygroundTests/** and app/Fixtures/**; and the review packet carries exact-head screenshots, one motion capture and the eight taste questions unanswered by any seat.'
restaufwand: 8
---

# ZEO-APP A0-P — fixture-only native playtest, execution SOW

**This SOW charters implementation under a released lease.** It is the first
zeo-app filing that does. Everything it authorizes is bounded by §2's fence and
blocked by §3's gate; nothing here is mergeable.

## 0 — What A0-P is, and the honest name for it

A0-P is **learning instrumentation**, not product. Its output is *Operator
taste*, not shipped software. zap1's release says it plainly and this SOW keeps
the wording: **discard is an acceptable outcome.** A0-P that teaches the
Operator the motion is wrong has succeeded, not failed.

It exists because the repository is, in zap1's phrase, **honest but unplayable**
— and I verified that rather than repeating it (§1). Waiting for RIM0, M0 and
backend semantics before any visual play would contradict the Operator's newer
objective to test product feel now. A0-P is the narrow, named exception that
resolves that: **it changes worktree timing, not runtime authority or merge
order.**

## 1 — Ground, re-verified by this seat

zap1's evidence is confirmed independently. I did not accept it on trust.

| Object | Exact head | Verified by this seat |
|---|---|---|
| Work trunk | `78664a4f6f14753dc237246bc7128bd181199595` | `git rev-parse origin/main` ✓ |
| Draft M0 PR #40 | `1e387405166625227ef1efd9d9e24b1c36073e1a` | `gh pr view 40` headRefOid ✓ |
| Org trunk | `a1695b129e2ec9d4ebd25aeeaaa264072dd99ae0` | ✓ |
| Outcome packet | `cdfab5d4318a32ffbce7c5730d39819b576c3178` | resolves; **still unpushed** ✓ |
| Pure-SwiftUI packet | `fcb8b0ea1b147ff56823ad27f3a9d03b531f4a17` | org PR #327 open ✓ |
| Recon SOW | `4c76ddb81528f62762f7d2fd5078c36c2809778c` | read in full ✓ |

**"No playable UI" — falsified as a claim, confirmed as a fact:**

```
git ls-tree -r --name-only 1e387405 | grep -iE '\.swift$|\.xcodeproj|\.pbxproj|\.pdf$'
  -> (no output)
git ls-tree -r --name-only 1e387405 app/
  -> app/README.md          (the entire app surface)
```

`make verify-app` is truthful, not hollow:

```make
verify-app: ## zeo-app gate; deliberately non-green until APP-0 supplies a real target
	@echo "NOT_IMPLEMENTED: APP-0 has not supplied a ZEOApp Xcode project or executable tests." >&2
	@exit 2
```

A gate that exits 2 and says why is the H8 standard met. **A0-P must not make
this gate green.** It stays refusing until a real target exists under a real
packet; A0-P is not that packet.

**Toolchain, observed on this host:**

```
/Applications/Xcode.app        -> No such file or directory
xcode-select -p                -> /Library/Developer/CommandLineTools
xcodebuild -version            -> error: requires Xcode
swift --version                -> Apple Swift 6.2.3, arm64-apple-macosx26.0
```

## 2 — The path fence

**Allowed, and nothing else:**

```
app/ZEOPlayground.xcodeproj/**
app/ZEOPlayground/**
app/ZEOPlaygroundTests/**
app/Fixtures/**
```

**Explicitly forbidden**, restated because a fence is only real when its
outside is named: `Makefile`, any CI configuration, `protocol/**`,
`internal/**`, `cmd/**`, `contracts/**`, `packaging/**`, the project registry,
`go.mod`, `pyproject.toml`, `app/README.md`, and every other path in the
repository including those PR #40 introduces.

**A0-P stacks on PR #40 head `1e387405…` and does not modify PR #40's own
files.** If A0-P appears to need a shared-path change, that is a finding to
file, not a change to make — H6 makes shared paths a proposal, never a lease.

## 3 — Execution gate

**One blocker: full Xcode.**

| Precondition | State | Proof |
|---|---|---|
| Full Xcode at `/Applications/Xcode.app`, launched once, license accepted | **ABSENT** | `xcodebuild -version` errors |
| App-owned lease on the four paths | **RELEASED** by msg_c456ab36 | — |
| Branch stacked on PR #40 `1e387405…` | ready | — |

RIM0 and M0 are **not** preconditions for A0-P execution — that is precisely
the exception zap1 released. They remain absolute preconditions for **merge**
(§7).

Verification before the first line of Swift:

```
xcodebuild -version           # must succeed
xcrun --sdk macosx --show-sdk-path
swift --version
```

If `xcodebuild` still errors after install, the license was not accepted or
`xcode-select` still points at CommandLineTools. That is a toolchain check, not
an Operator failure, and this seat resolves it without escalation.

## 4 — The one scripted loop

One continuous moment, not eight screens:

```
quiet compact Mator presence
→ explicit voice summon
→ truthful microphone capture and energy state
→ transcript capsule (live on-device, or visibly fixture-labelled)
→ Windsor quote expands from the capsule
→ missing stock supplied
→ 18% vs 25% margin becomes the ONE material judgment
→ native document preview becomes primary
→ deliberate local response
→ completion compresses and disappears
```

Component budget is A0's four (ZAO-0 §4.2): `text.body`, `text.whisper`,
`media.preview`, `stat.row`. A0-P is a playground for *feel*, not a lever to
smuggle A1/A2 components in early. If the loop genuinely cannot be expressed in
four, that is a finding for zap1.

### 4.1 Truthfulness requirements — the sharpest part

| Requirement | Falsified by |
|---|---|
| A fixture transcript is **visibly labelled fixture** | Any state where mocked text could be read as heard speech |
| Microphone state is **real** — permission, capture indicator, energy | An animation that runs without the mic actually being live |
| No implied backend success | Any "sent", "approved", "saved" or spinner-then-success |
| Speech never becomes authority | Silence, speech end or animation completion advancing a decision |
| Raw audio not retained by default | Any persisted audio absent explicit opt-in |
| PDF preview claims no production provenance | Any "official"/"issued" framing over fixture bytes |

The rule underneath all six: **the playground may be beautiful, but it may
never lie.** A demo that fakes a backend teaches the Operator a feeling that
the real product cannot deliver — which is worse than no demo.

## 5 — Quiet Authority: the visual law

Adopted verbatim from zap1 DECISION `msg_6d980f03-532b-42db-8dd3-46bb68da4506`.
**The three treatments are controlled tonal studies inside ONE identity, not
user-facing skins or three visual systems.** The Operator compares them to tune
one house style; the outcome converges rather than preserving a theme selector.

The character: *the composure of an immaculate ledger and the warmth of an
excellent hotel concierge.* Beautiful, adult, exact, and expensive enough to
entrust with a business. It must never read as developer tooling, an AI toy, a
game, a dashboard or a generic SaaS theme.

### 5.1 Palette law — light

| Role | Token | Hex |
|---|---|---|
| Canvas | Warm Porcelain | `#F4F0E8` |
| Surface | Paper | `#FFFCF5` |
| Ink | Carbon | `#171816` |
| Secondary ink | Ledger gray | `#5D5E59` |
| Accent | Oxblood | `#7A263A` |
| Assurance | Deep Harbor | `#173A3C` |
| Decoration only | Aged Brass | `#A57837` |

### 5.2 Palette law — dark

Dark is **a first-class expression of the same room, not neon night mode.**

| Role | Token | Hex |
|---|---|---|
| Canvas | Midnight | `#111312` |
| Raised surface | — | `#1B1E1C` |
| Ink | Porcelain | `#F4F0E8` |
| Muted ink | — | `#B8B5AE` |
| Accent | Softened Oxblood | `#E09AAD` |
| Assurance | Softened Harbor | `#9CC4C0` |
| Decoration | Restrained Brass | `#C9A46A` |

### 5.3 Contrast — recomputed by this seat, not accepted

zap1 published ratios as "instrument results, with rendered accessibility still
to be verified." I recomputed every one from the hex values using the WCAG
relative-luminance formula. **All four light-mode claims reproduce exactly:**

| Foreground on Warm Porcelain | Claimed | Computed |
|---|---|---|
| Carbon `#171816` | 15.68 | **15.68** ✓ |
| Ledger gray `#5D5E59` | 5.75 | **5.75** ✓ |
| Oxblood `#7A263A` | 8.53 | **8.53** ✓ |
| Deep Harbor `#173A3C` | 10.82 | **10.82** ✓ |

Against Paper `#FFFCF5` all four improve (17.39 / 6.38 / 9.46 / 12.01).

**Dark-mode claim — "every listed foreground above 7:1 against both dark
surfaces" — holds.** Tightest is Brass `#C9A46A` on `#1B1E1C` at **7.21**;
softened Oxblood on the same surface is **7.52**. Nothing falls below 7:1.

**These are instrument results only.** They constrain token choice; they do not
substitute for rendered verification under §7's real accessibility modes, and
this SOW does not claim otherwise.

### 5.4 Two gaps found while verifying — for zap1

**GAP A — the Brass rule is asymmetric and the decision states only half.**
Aged Brass on light measures **3.46:1**, below the 4.5:1 normal-text floor —
so "decoration-only, may not carry normal-sized text" is not a stylistic
preference there, it is *required*. But restrained Brass on Midnight measures
**8.00:1** and would pass comfortably as text. A literal reading permits Brass
text in dark and forbids it in light, which would break the single-identity
rule for a purely arithmetic reason. **This SOW applies the strict reading:
Brass is decoration-only in BOTH modes**, so the identity stays symmetric.
Confirm or amend.

**GAP B — accent-on-accent pairings are unspecified and collapse.** The
decision gives every accent against its canvas but not against each other:

| Pairing | Ratio |
|---|---|
| Oxblood on Deep Harbor | **1.27** |
| Ledger gray on Oxblood | **1.48** |
| Softened Oxblood on softened Harbor | **1.18** |

All are unreadable. Nothing in the decision invites these combinations, but
nothing forbids them either, and "Oxblood label on a Harbor assurance panel" is
an easy accident. **This SOW forbids accent-on-accent text outright**: accents
appear on canvas or surface only. Filed as a gap because it belongs in the law,
not in one Master's implementation.

### 5.5 Typography

- **System sans** for interface language; **system serif** for the quote and
  other business artifacts.
- **Tabular figures** for money and quantities.
- **Monospace is forbidden** in the product surface, except a value whose
  meaning genuinely requires fixed-width alignment. Git, JSON, agent and receipt
  aesthetics never enter the room.
- Hierarchy comes from **scale, weight and space before color**.

### 5.6 Form

The **document or business object is primary**. One clear focal object, one
primary action, one material judgment per moment. Geometry stays stable and
architectural: restrained radii, fine rules, quiet elevation, large breathing
room. Pills are reserved for the summoned capsule and compact status — not
every control.

**Forbidden:** card grid, permanent sidebar, dense toolbar, mascot, sparkle
language, glowing AI orb, decorative data visualization.

### 5.7 Motion

Motion **explains provenance, continuity or completion, and then stops.**

- Ordinary transitions **160–260 ms**, calm ease or critically damped.
- **No** ambient bobbing, pulsing, shimmer, confetti, attention loops or springy
  toy physics.
- The **only** continuous signal is truthful live capture energy **while the
  microphone is actually active** — which makes continuous motion itself a
  truth claim, not decoration.
- **Reduce Motion** replaces spatial travel with short fades **while preserving
  causality**. It is not "animations off."

### 5.8 Trust signals

- Voice state named plainly; always shows whether capture is live.
- Fixture data labelled.
- Monetary totals align and stay **visually stable** — no reflow as digits change.
- **Blocked, offline, permission-denied and incomplete states are designed as
  carefully as success.**
- Consequential actions need explicit language and deliberate response.
- **Color and animation never carry meaning alone.**
- Completion **compresses quietly rather than celebrating itself.**

### 5.9 The governing test

> Would Lucy and David trust this surface with their money, their customers and
> tomorrow's work?

If not, it does not pass — **however fashionable it looks.** This outranks every
token in §5.1–§5.8: the palette serves the test, not the reverse.

## 5.10 — The three controlled studies

| Study | Explores |
|---|---|
| Windsor Paper | the warm light expression |
| Midnight Concierge | the dark expression |
| Morning Ledger | density and coolness **only**, within the same semantic tokens, typography, geometry and motion law |

**Master must not charter three separate visual systems.** Morning Ledger varies
density and temperature inside the identity; it does not get its own tokens.

## 6 — Accessibility and appearance, testable at runtime

Light · dark · high contrast · enlarged text (Dynamic Type) · VoiceOver
semantics · Reduce Motion substitutions. All selectable **at runtime**, in
every treatment. Reduce Motion substitutes an explanatory transition; it does
not merely disable animation and leave a discontinuity.

## 7 — Non-mergeable, by construction

**A0-P does not merge while RIM0 or M0 is open.** Not "should not" — the branch
is instrumentation and its promotion path runs through the normal gates:

1. RIM0 closes; M0 lands.
2. A0-P rebases onto real topology.
3. A0-S falsification applies to any code proposed for promotion.
4. zap1 dispositions what is promoted, if anything.

**Discard is a valid outcome and is not a failure.** Any pressure to merge A0-P
because effort was spent in it is the sunk-cost failure this paragraph exists to
pre-empt.

## 8 — Definition of done

1. Clean A0-P checkout on a full-Xcode host; **one documented command** builds
   and launches.
2. Operator completes the entire §4 loop with no backend.
3. Microphone state real and unmistakable; fixture state unmistakable.
4. No network, credential, provider, persistence or external effect — verified
   by observation, not by reading code (A0-S §7 method).
5. Three treatments and all accessibility modes selectable at runtime.
6. Review packet, per msg_6d980f03: **rendered token swatches**; **one Windsor
   quote screen in light AND dark**; **one voice-capture moment**; **one
   completed/disappearing moment**; plus exact-head screenshots, **one motion
   capture**, and the eight taste questions **unanswered by any seat**.
7. `make verify-app` still exits 2. A0-P does not green a gate it has not
   earned.

## 9 — The eight taste questions, carried verbatim and left open

These are the Operator's to answer. **No seat answers them, and this SOW does
not pre-empt them with its own opinion:**

1. Does Mator feel alive but quiet?
2. Does summon feel immediate and native?
3. Is the voice capture state trustworthy and obvious?
4. Does expansion from capsule to artifact feel like one continuous moment?
5. Is the quote beautiful enough to print and hand to a customer?
6. Does the exception read as one clear judgment rather than governance UI?
7. Is the motion delightful without becoming theatre?
8. Does disappearance feel like completion rather than the app losing state?

**No seat self-grades beauty, native feel, voice trust or motion.** A Master
reporting "the motion feels delightful" has substituted its taste for the
Operator's — the one judgment this program reserves to a human.

## 10 — Refusal conditions

Inherits ZAO-0 §10's twelve and A0-S §11's six, plus:

19. implying a mocked transcript came from the microphone;
20. any fake send, approval, save or backend-success state;
21. speech, silence or animation completion becoming authority;
22. provider, public network, credential or real customer data access;
23. retaining raw audio by default;
24. showing Git, JSON, packets, agents, receipts or workflow machinery to the Operator;
25. becoming a visual builder, dashboard, component gallery or design system;
26. a fourth visual treatment;
27. mutating PR #40's paths or any shared path;
28. making `make verify-app` green;
29. merging ahead of RIM0/M0;
30. any seat self-grading beauty, native feel, voice trust or motion;
31. **beautiful only as a static mock** — a head that does not move and respond
    is rejected however good the screenshots are (zas1's explicit reject
    criterion);
32. looping or ambient delight — bobbing, pulsing, shimmer, confetti, attention
    loops, springy toy physics;
33. exposing technical machinery — Git, JSON, packets, agents, receipts,
    monospace aesthetics — in the product surface;
34. a card grid, permanent sidebar, dense toolbar, mascot, sparkle language,
    glowing AI orb or decorative data visualization;
35. Brass carrying normal-sized text in **either** mode (§5.4 GAP A);
36. accent-on-accent text — Oxblood on Harbor and similar collapse below 1.5:1
    (§5.4 GAP B);
37. money that reflows or shifts as digits change;
38. color or animation carrying meaning alone;
39. treating the three studies as user-facing theme skins, or chartering three
    separate visual systems;
40. continuous motion while the microphone is NOT live — continuous motion is a
    truth claim about capture, not decoration.

## 11 — What this SOW does NOT authorize

- no `protocol/**` or runtime semantics — H9 unchanged, zep4 still owns them;
- no shared-path mutation — H6 unchanged;
- no merge, no PR to trunk, no green gate;
- no new package dependency, provider or persistence;
- no backend, however small;
- no answer to §9's questions from any seat.

## 12 — Open questions for zap1

1. **On-device speech availability is unknown until Xcode exists.** If
   `SFSpeechRecognizer` on-device is unavailable on this host/OS, A0-P falls
   back to the visibly-labelled deterministic transcript. Confirm that fallback
   alone satisfies the loop, or whether live capture is mandatory for question 3
   to be answerable.
2. **`app/Fixtures/**` must carry a synthetic quote PDF.** Does A0-P author
   those bytes, or do they arrive as a released input? I assume A0-P authors
   them as clearly synthetic, since no fixture pack has been released.
3. **The recon SOW is at `4c76ddb8…` in a local `/tmp` worktree**, like
   everything else in this program. It is cited as ground by this SOW. Landing
   or pushing it would make that citation durable.
4. **GAP A — Brass asymmetry.** Decoration-only is arithmetically forced in
   light (3.46:1) but not in dark (8.00:1). I applied the strict reading in both
   modes to keep one identity. Confirm or amend.
5. **GAP B — accent-on-accent unspecified.** Oxblood on Harbor is 1.27:1. I
   forbade it outright. It belongs in the law, not in my implementation.
6. **Convergence timing.** The decision says the studies converge to one house
   style "after you see the rendered packet." Does A0-P ship all three for
   comparison and converge in a later packet, or converge before the Operator
   sees it? I assumed the former — comparison is the point.

**REQUIRED NEXT ACTION:** zas1 preflights this exact head against the adopted
architecture. Operator installs full Xcode and replies done. Execution begins
only when both have happened.
