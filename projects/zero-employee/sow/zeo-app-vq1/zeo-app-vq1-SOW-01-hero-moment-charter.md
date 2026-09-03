---
sow: zeo-app-vq1
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: 'On the Operator Mac, the merged PR #45 voice path drives one hero
  sequence: a small disembodied ZEO presence expands on invocation, shows a
  restrained live transcript, materializes the Windsor quote as the visual
  protagonist with the margin exception attached to it (not replacing it),
  offers David''s decision on a floating glass shelf with effect and
  reversibility stated before the click, then contracts away as the
  completed artifact moves forward - composed and legible in a 13-inch
  MacBook window, using Liquid Glass only on ZEO''s transient presence and
  controls and never on the quote/money/decision layer, with no avatar,
  mascot, face, or glowing orb. Voice casting is explicitly OUT of this
  SOW''s acceptance (see Non-goals); the Operator''s render-and-listen
  verdict on the visual sequence is the only closing act, and it is not
  substitutable by any seat.'
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: 'Operator directive 2026-09-03, chartering VQ-1 from org PR #408
  (ZEO-APP-CHIEF-OF-STAFF-IDENTITY-AND-VISUAL-QUALITY-RECON-2026-09-03.md),
  with voice casting explicitly deferred per the Operator''s own choice
  (AskUserQuestion, 2026-09-03: "Charter VQ-1 now, defer voice casting")'
---

# SOW-01: VQ-1 — one polished hero moment, voice casting deferred

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `DESIGN`

## 0. Provenance and exact ground

This charter is downstream of two documents, both verified against real bytes
before this SOW was written, not assumed from prose:

- **The identity/visual-quality recon** — org PR #408,
  `projects/zero-employee/briefs/ZEO-APP-CHIEF-OF-STAFF-IDENTITY-AND-VISUAL-QUALITY-RECON-2026-09-03.md`,
  `requested_by: operator directive 2026-09-03`. Documentary only; authorized
  no app mutation. Its structural findings (generic presence, quote confined
  to a 420pt scroll view, judgment replacing rather than staying attached to
  the quote, zero Liquid Glass, no matched-geometry transitions, no proven
  13" composition) are adopted as this SOW's problem statement.
- **The Operator's direct charter message, 2026-09-03**, naming the visual
  system explicitly: Things 3 craftsmanship (typography/spacing/tactile
  controls/alignment/finishing — not its task-manager layout); voice-first,
  visual-layer-supports-not-replaces-conversation; ephemeral
  expand-then-recede behavior; Liquid Glass selectively (presence + floating
  controls only, per
  [Apple's Materials HIG](https://developer.apple.com/design/human-interface-guidelines/materials),
  which explicitly advises against glass in the content layer); disembodied
  presence (no avatar/mascot/face/cartoon/orb — identity from voice, timing,
  language, and a restrained abstract mark); artifact-first composition (the
  quote is the protagonist, ZEO never competes with the outcome).

**PR #45 is merged** — merge commit `1b2a17b813d74a6b538724c2bb5c409eaab3ef33`
on top of the reviewed head `d306efa1edd7050847ceb684ea9d8ef6d2247314`,
reviewed PASS by Sparring zas3 (org 190#5530344380: two amendments
discharged — negation-aware resolver, retry affordance on capture failure —
Level-4 trace re-run and confirmed intact, no stub/literal reintroduced).
**Landed on `stream/zeo-app-gatekeeper-repair/sow-01`, not yet reconciled
onto the playtest candidate stack** (`master/zam1/zeo-app-playtest2-candidate`
still sits one merge behind at `dce8a3d4`). Whoever picks up this SOW's
implementation must either build from `1b2a17b8` directly or trigger that
stack reconciliation first — check before assuming the candidate branch is
current.

## 1. Scope — the hero sequence, exactly as chartered

```text
small ZEO presence
→ "Listening to you"
→ restrained live transcript
→ "Preparing the Windsor quote"
→ quote physically materializes as the visual protagonist
→ margin exception stays attached to the quote (not a replacement screen)
→ decision controls appear on a floating glass shelf, effect + reversibility
  stated before the click
→ completed artifact moves forward
→ ZEO recedes
```

The same customer, quantity, date, total, margin, and send-state stay
spatially and semantically connected throughout. This must read as one
object changing responsibility, not navigation between five screens — the
recon's own diagnosis of the current build's core defect.

## 2. Material law, binding on this build

- **Liquid Glass**: ZEO's transient presence and the floating decision
  shelf only. **Never** on the quote, money, explanation, or decision
  content — those stay opaque paper/porcelain. This is Apple's own
  guidance, not a house preference:
  [HIG — Materials](https://developer.apple.com/design/human-interface-guidelines/materials)
  explicitly separates the glass functional layer from the content layer
  and advises against overuse.
- **No embodiment**: no avatar, mascot, face, cartoon character, or glowing
  orb anywhere in this sequence. ZEO's identity in this SOW comes from
  timing, restraint, language, and an abstract mark — not from voice
  (deferred, see Non-goals).
- **Artifact-first**: when the quote materializes, it is the visual
  protagonist. The margin exception is an attachment to it, not a
  replacement of it — directly repairing the recon's
  `MarginJudgment.swift:19-62` finding (prose + stacked button cards
  currently destroy the spatial relationship between customer, total,
  margin, and choice).
- **Craftsmanship reference is Things 3's finishing, not its architecture.**
  Adopt: spacing discipline, tactile control states, alignment, obsessive
  microcraft. Refuse: task list, sidebar, or any permanent list/dashboard
  surface — this is a voice-invoked ephemeral moment, not an app shell.
- **13-inch MacBook window** is the proof surface. The recon flagged that
  the current 620×680 minimum has no demonstrated composition at that size;
  this SOW must show one, not assert one.

## 3. Non-goals — named so nobody overreads this SOW's PASS later

This is the same discipline zas3 held PR #45 to, applied in advance rather
than after the fact:

- **Voice casting is explicitly OUT OF SCOPE for this SOW's acceptance.**
  The Operator chose this split directly (2026-09-03): charter VQ-1 now
  against the current placeholder voice (`en-GB` fallback, resolves to
  `Daniel`, confirmed MALE by zas3 — `AVSpeechSynthesisVoiceGender.male`,
  `190#5530344380` §4), and defer the female-voice casting work to a
  separate follow-on packet. **Do not treat a finished VQ-1 build as
  needing to sound right** — it explicitly will not yet. The follow-on
  packet inherits, unresolved: zero installed en-GB female voices on the
  reference host; the only installed female English voice is literally
  named `Samantha`, which the recon's own §3.2 forbids keying selection
  to; zero enhanced/premium voices installed at all (`quality=1` on every
  candidate), so "warm, natural" is gated on an OS asset download, not
  reachable by rate/pitch tuning. That packet needs an explicit voice-asset
  precondition (a real download, System Settings → Spoken Content) before
  any Operator listen verdict is meaningful.
- **Retrieval is not in scope.** `WindsorQuote` remains the existing
  synthetic fixture. Fidelity to David's real document stays unknown until
  a real quote reference is supplied and privacy-approved — that is a
  separate, Operator-gated precondition, not this SOW's problem.
- **Mator→ZEO renaming (the 4 active-string locations the recon found) is
  not this SOW's job** unless the implementer finds it's genuinely load-bearing
  for the hero sequence's copy (e.g. "Speak to Mator" appears in a screen
  this SOW rebuilds anyway). If touched, touch only what the sequence
  itself requires; do not go hunting the other locations as a side quest.
- **This SOW does not close the Operator's perceptual checkpoint on the
  existing voice loop.** That checkpoint (does speaking to the app actually
  work) is independent and unaffected by whether VQ-1 lands.

## 4. Acceptance — mechanical and perceptual, not conflated

**Mechanical gates** (a stream/reviewer can verify these without judgment):
- The hero sequence's every state transition is driven by real app state
  (voice capture state, transcript, resolved intent, decision outcome) —
  never a button assigned directly to the next visual state with no
  underlying cause. This is the same Level-4 trace standard zas3 bound
  itself to on PR #45; apply it here on the *visual* chain, goal-backward
  from the rendered quote/decision back to the state that caused it.
  Any link resolving to a hardcoded transition or unconditional animation
  is HOLLOW regardless of how polished it looks.
- Liquid Glass usage is confined to presence + floating shelf, verified by
  reading the actual material/effect modifiers applied to each view, not
  by description.
- The quote and margin exception remain one spatially continuous object
  through every state change — verified by tracing the shared identity
  (matched geometry or equivalent) across transitions, not merely present
  in the same screen.
- Runs and is screenshottable/recordable in a 13-inch MacBook-sized window
  (1280×800 or the equivalent point size) without clipping or overflow.

**Perceptual acceptance — the Operator alone, no seat may substitute
(refusals 30/50/63):**
- Does the sequence feel like one composed object changing responsibility,
  not five screens?
- Does the craftsmanship read as Things-3-caliber finishing?
- Does the artifact (the quote) feel like the protagonist, with ZEO never
  competing with it?
- Is the disembodied-presence rule actually satisfied on screen — no felt
  avatar/mascot quality even without a literal face?

A stream or Sparring reporting "all mechanical gates green" is not
permission for any seat to declare VQ-1 done. Only the Operator's render
verdict closes this SOW, exactly as it closed nothing on PR #45's
predecessor builds until an Operator actually opened them.

## 5. Sequencing note

Reconcile `stream/zeo-app-gatekeeper-repair/sow-01` → the playtest candidate
stack before or alongside implementation start, so VQ-1 doesn't get built
on a branch that later needs an awkward rebase. Not this SOW's blocking
precondition, but flagged so the implementing stream doesn't discover it
mid-build.
