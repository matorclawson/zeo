---
brief: zeo-app-chief-of-staff-identity-and-visual-quality-recon
rev: 1
project: zero-employee
genre: brief
created: '2026-09-03'
updated: '2026-09-03'
status: FINDING
prepared_by: 'zeo-app-visual-quality-recon stream'
provenance: 'Operator direction on 2026-09-03, zero-employee PR #45 at d306efa1edd7050847ceb684ea9d8ef6d2247314, current org doctrine at 5a6b8c6b2afb3edbec724ded689abb964ecba91b, and primary product/platform sources linked below.'
authority: 'Hard-byte recon and proposed execution packet. The Operator decision retiring Mator from the app operating role, retaining Mator/Prof Rod/Quackster as cartoon-universe characters, and naming ZEO as the Chief of Staff is adopted input. This brief authorizes no app mutation, merge, ambient capture, external effect, or imitation of a real performer or copyrighted character.'
---

# ZEO App Chief-of-Staff identity and visual-quality recon

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `FINDING`

## 0. Outcome

The app now has a real local voice-to-quote path, but it does not yet have the
identity, voice casting, composition, artifact quality, or choreography required
to feel like a best-in-class voice-native product.

The Operator has settled the identity and the public vocabulary:

> **ZEO is the product and organization system. Zeo is its spoken, relational
> presence: your Chief of Staff, pronounced “Zee-oh.” Zeo has a warm, natural,
> distinctly female voice and a composed presence.
> Conversation is the default; visual UI materializes only for understanding,
> evidence, artifacts, or authority.**

Mator, Prof Rod, and Quackster remain cartoon characters in the wider ZEO
universe. They are not the product's Chief of Staff, authority source, first-run
guide, or default operating surface. Removing Mator from the application does
not delete the character; it stops asking a new user to learn fictional lore
before she can trust the software that will run her organization.

“Like *Her*” is treated as a relational-quality direction—attentive, warm,
emotionally intelligent, unhurried, concise—not as permission to imitate
Samantha, Scarlett Johansson, or any identifiable performance. The product must
develop its own voice.

This is a semantic migration, not a global string replacement. ZEO already names
the application; Zeo now names the single Chief-of-Staff relationship. In
speech, that presence normally says “I”; it does not narrate itself as a second
agent, mascot, or separate brand. The narrow public ontology is deliberate:
`ZEO` → `Zeo, your Chief of Staff` → `Zero Employee Organizations`. Character
names do not enter the critical path. Lowercase casing is semantic, not a new
brand: **ZEO** names the product/system; **Zeo** names the presence people speak
to.

## 1. Ground and confidence

### 1.1 Exact bytes inspected

- Work repo: `rodriveracom/zero-employee` PR #45 at exact head
  `d306efa1edd7050847ceb684ea9d8ef6d2247314`.
- Org repo: `rodriveracom/org-zeroemployeeorg` at
  `5a6b8c6b2afb3edbec724ded689abb964ecba91b`.
- `make verify-app` passed at the work head: 14 command cases, the ZEO voice POC
  tests, Swift build, and the app's ad-hoc signature check were green.
- Source was traced from rendered state through `completedTranscript`,
  `bestTranscription`, recognition request buffer append, and
  `AVAudioEngine.inputNode`. The present voice input is real hardware-backed, not
  a button-driven fixture.

The Sparring PASS at the earlier head does not travel automatically. The Master
reported the two amendments at `d306efa1`; exact-head re-review remains the
governed merge gate. This brief does not alter that head.

### 1.2 What was not verified

- No screenshot could be captured from the current host display. Visual findings
  below are structural proxies from source, not a substitute for Operator eyes.
- No family-business quote bytes were provided to this stream. The current quote
  is synthetic; fidelity to David's real document is therefore UNKNOWN.
- Reference products were inspected through their current first-party public
  material, not through a complete hands-on comparative playtest.
- A voice described in code is not a listen. Final casting and prosody require an
  Operator audio verdict.

## 2. What exists now

### 2.1 The strong part: the loop is no longer hollow

`Summoned.swift:40-43` observes a completed real transcript and resolves it.
`VoiceCapture.swift` reaches the microphone input node, appends live buffers to
the speech-recognition request, and exposes real capture energy.
`Summoned.swift:145-153` turns a supported utterance into the quote state and a
spoken acknowledgement. `VoiceState` and the amended shell provide explicit
denied, unavailable, failed, cancel, and retry paths.

This is the correct foundation to preserve. The visual-quality packet must not
replace the real path with a scripted demo.

### 2.2 The identity is split

The current product title is ZEO (`ZEOPlaygroundApp.swift:14`), but active app
bytes still say Mator in four user- or test-facing locations:

- `VoiceSurface.swift:45` — availability copy;
- `Summoned.swift:132` — unsupported-command example;
- `Summoned.swift:183` — “Speak to Mator”;
- `ZEOPlaygroundTests/main.swift:9-10` — two invocation fixtures.

The resolver does not require the word Mator; it recognizes the quote intent.
That makes the active rename bounded in code, but the doctrine migration is
larger: 31 project files contain historical Mator language. Those records must
remain append-only and gain a superseding pointer/mapping; they must not be
silently rewritten as though the prior product-role decision never existed.
They may continue to describe Mator as a cartoon character where that is the
actual subject.

### 2.3 The spoken identity is not actually cast

`VoiceReply.swift:9-13` sets rate `0.5`, pitch `0.96`, and asks only for
language `en-GB`. It does not select or persist a particular voice identifier,
and therefore cannot prove a stable female voice or a stable Zeo identity.

Apple exposes all device voices, each voice's language, name, quality, gender,
and unique identifier, and permits selection by identifier. A language-only
initializer chooses a language-compatible voice, not a product persona. See
[AVSpeechSynthesisVoice](https://developer.apple.com/documentation/avfaudio/avspeechsynthesisvoice),
[speechVoices()](https://developer.apple.com/documentation/avfaudio/avspeechsynthesisvoice/speechvoices%28%29),
and [init(identifier:)](https://developer.apple.com/documentation/avfaudio/avspeechsynthesisvoice/init%28identifier%3A%29).

### 2.4 The app is sparse, but not yet composed

The source explains why the build can feel competent yet generic:

| Dimension | Hard byte | Consequence |
|---|---|---|
| Presence | `Quiet` renders a 76-point stroked circle with a 7-point dot (`Summoned.swift:173-188`) | No distinctive silhouette; it can be almost any assistant prototype. |
| Controls | Ten `Button` call sites; no custom interaction language binds them into one object | The experience reads as screens with controls rather than one living presence. |
| Type | All three type helpers return system fonts (`QuietAuthority.swift:56-64`) | Legible and native, but no expensive editorial signature yet. |
| Artifact | The 560-point quote is placed inside a `ScrollView` capped at 420 points (`Summoned.swift:86-101`) | The quote behaves like content inside a viewport, not the physical object being reviewed. |
| Judgment | `MarginJudgment` replaces the quote with prose and two stacked button cards (`MarginJudgment.swift:19-62`) | Customer, total, margin exception, and choice lose their spatial relationship. |
| Motion | Two animation call sites; no transitions, matched geometry, or glass effects | State changes fade/ease, but work does not visibly materialize or resolve. |
| Window | Minimum 620×680 with content-size resizing (`ZEOPlaygroundApp.swift:14-18`) | No evidence yet that the hero composition is designed for a 13-inch MacBook window. |
| Data | `WindsorQuote()` is a synthetic Ashgrove Print fixture | Privacy-honest, but not yet the requested reproduction of David's real quote. |

These are source-level observations, not a taste verdict. The resulting
hypothesis is falsifiable: a render could still feel distinctive despite these
mechanisms. Operator eyes decide that question.

## 3. The identity contract

### 3.1 Minimal public ontology

| Concept | Name |
|---|---|
| Product and organization system | **ZEO** — Zero Employee Organizations |
| Spoken, relational presence | **Zeo**, pronounced “Zee-oh” |
| Organizational function | Chief of Staff |
| Underlying execution system | `zeo-runtime` |
| Native application | `zeo-app` |

The language should be natural: “Zeo, prepare the Windsor quote,” “Zeo, what
needs my attention?”, and “Zeo, what happened while I was away?” “Zeo, listen
to this meeting” is valid vocabulary for a future capability, but it grants no
capture authority: meeting listening remains behind its separately chartered
privacy and consent gates.

- **Spoken self-reference:** first person (“I found one thing that needs your
  judgment”), not “Zeo found…” and never Mator.
- **Invocation copy:** “Talk to Zeo” or direct microphone affordance; no agent
  picker, roster, or mascot label.
- **Character universe:** Mator, Prof Rod, and Quackster may appear in explicitly
  optional editorial, education, or entertainment contexts. They never front
  onboarding, request authority, impersonate Zeo, or mediate consequential work.
- **Historical records:** retain Mator text as historical bytes; supersede only
  claims that assign Mator the Chief-of-Staff product role.

This avoids inventing a second relationship under the same roof. Lucy and David
encounter one Chief of Staff, not a product called ZEO containing an unexplained
male cartoon robot with another name. A first launch must answer, without lore:

> **ZEO — meet Zeo, your Chief of Staff.**

That line is a comprehension target, not mandated final marketing copy. The
first-run test is whether Lucy can state what ZEO is and who Zeo is before
she grants microphone access.

### 3.2 Voice character

The target is warm authority rather than “AI voice” performance:

- attentive and emotionally calibrated;
- naturally female, adult, warm, and clear;
- visually disembodied: no female avatar, face, body, mascot, or glowing AI orb;
- concise enough for decisions during calls and meetings;
- calm without becoming breathy, theatrical, seductive, or sleepy;
- conversational phrasing, with meaningful pauses around money and consequence;
- interruptible, never competing with the person speaking;
- explicit about uncertainty, capture state, and whether anything has been sent.

Must not:

- imitate, advertise, or internally key selection to Samantha, Scarlett
  Johansson, or another real/fictional performer;
- use a cartoon character, woman avatar, face, or body for organizational authority;
- flirt, cultivate dependency, guilt the user, or imply a romantic bond;
- hide that speech is synthetic;
- claim “female Zeo voice” while using only a language-code fallback;
- turn every state change into spoken narration;
- speak an external effect as complete before the effect is verified.

### 3.3 Frontend-only casting acceptance

For the local POC, no new network or model dependency is necessary. The next
implementation may use Apple's installed voices, but it must:

1. enumerate compatible installed voices;
2. choose an explicit, reviewed female voice identifier and persist that
   identifier as the Zeo preference;
3. offer one bounded preview during setup or development, not a permanent panel
   of dozens of voice controls;
4. fall back honestly when the chosen voice is absent, with the fallback visible
   in diagnostics and never described as the approved Zeo voice;
5. keep Reduce Motion, VoiceOver, and capture-state truth intact;
6. receive an Operator listen verdict on warmth, clarity, pace, authority, and
   non-imitation.

## 4. External reference stack: principles, not skins

The reference products do not define ZEO's product model or Zeo's character.
They expose specific
craft techniques to adapt.

| Reference | Evidence from the current first-party source | Principle to adapt | Refusal |
|---|---|---|---|
| Things 3 | Cultured Code presents a refreshed, familiar interface with careful hierarchy and native accessibility support. [Things](https://culturedcode.com/things/) · [App Store](https://apps.apple.com/us/app/things-3/id904237743?platform=mac) | spacing, typography, tactile control states, obsessive microcraft | no permanent task manager, sidebar, or list architecture |
| Craft | Craft foregrounds polished, shareable documents and styled artifact presentation. [Craft](https://www.craft.do/) | make the quote the object, with editorial care and physical presence | no block editor or decorative card proliferation |
| Raycast | Compact mode can collapse to only the search bar, expand on input, and collapse after focus is lost. [Raycast search](https://manual.raycast.com/search-bar) | instant invocation, expansion, contraction, and low idle footprint | no command palette vocabulary or dense developer UI |
| Moonlitt | Apple calls out its SwiftUI implementation, easy onboarding, and best-in-class Liquid Glass integration. [2026 Apple Design Awards](https://developer.apple.com/design/awards/) | contemporary SwiftUI finish and platform-native interaction | no celestial ornament or consumer novelty |
| Structured | Its current listing emphasizes one clear timeline and declared support for VoiceOver, Voice Control, contrast, non-color differentiation, and Reduced Motion. [Structured App Store](https://apps.apple.com/us/app/structured-daily-planner-todo/id1499198946?platform=mac) | five-second scanability and friendly accessibility | no planner/timeline product model |

Apple's own material law is the platform authority: Liquid Glass is a distinct
functional layer for controls and navigation, while standard materials belong in
the content layer; Apple explicitly advises against glass in content and against
overuse. [Human Interface Guidelines — Materials](https://developer.apple.com/design/human-interface-guidelines/materials)

Applied to Zeo:

- **glass:** summoned Zeo presence and a transient floating action shelf;
- **opaque porcelain:** judgment and reading;
- **paper:** the quote artifact;
- **depth:** the relationship between those planes;
- **never glass:** money, consequences, long-form text, or the quote itself.

The result should be native without being default and distinctive without
becoming cyberpunk.

## 5. Proposed next packet: VQ-1, one convincing moment

Do not propagate a new design system across every state. First produce one
finished experience that establishes the quality bar.

### 5.1 Scope

Preserve the real local voice path and rebuild only this chain:

```text
compact Zeo presence
→ understood quote request
→ quote materializes as the focal object
→ margin exception remains attached to that quote
→ David decides with effect and reversibility visible
→ completed work contracts away
```

The same customer, quantity, date, total, margin, and send-state must remain
spatially and semantically connected throughout. The transition should feel like
one object changing responsibility, not navigation between five screens.

### 5.2 Inputs

1. A privacy-approved, redacted reference for the family business's real quote,
   or exact structural measurements supplied by the Operator. Do not ingest raw
   customer data into the repo.
2. One approved Zeo voice identifier available on the target Mac, plus a recorded
   fallback observation.
3. A fixed 13-inch MacBook test viewport chosen before composition work begins.

### 5.3 Mechanical acceptance

- zero case-insensitive `Mator` occurrences in active app source and tests;
  historical changelogs and org records are excluded; Chief-of-Staff claims are
  superseded, while genuine character-universe references remain valid;
- “Zeo” is not required as a wake word for the already-supported intent, but all
  examples and visible invocation language use Zeo;
- the approved local voice is selected by identifier; language-only selection is
  a labeled fallback;
- the real microphone and recording-import paths remain Level-4 wired;
- both negation cases and all existing command cases remain green;
- the quote is readable as an artifact at the target viewport without being
  reduced to a small nested-scroll preview;
- the exception and recommendation remain attached to the quote's actual total;
- glass appears only on transient controls/presence, never on artifact or
  consequential prose;
- Reduced Motion preserves causality; VoiceOver states capture, recommendation,
  effect, reversibility, and send-state;
- no external send, network call, credential, persistence, or ambient listening
  enters this packet;
- `make verify-app` passes and the release is signed/notarized under the separate
  release chain.

### 5.4 Perceptual acceptance—Operator and David only

After five seconds, ask:

1. What requires your attention?
2. What is Zeo recommending?
3. Has anything been sent?
4. Does this feel like one Chief of Staff or a sequence of app screens?
5. With the logo removed, is the summoned presence recognizably Zeo without
   becoming a mascot, face, woman avatar, or generic glowing orb?
6. Does the quote feel like the document being judged, or content inside a card?
7. Does the voice feel warm, capable, and distinct without resembling a named
   performer?
8. Does the frame belong in the same craft conversation as the reference stack?
9. Before microphone permission, can Lucy explain what ZEO is and who Zeo is
   without learning a cartoon character or fictional universe?

Confusion is recorded verbatim. No implementation seat self-grades these answers.

## 6. Sequence and collision control

1. Let Sparring re-review PR #45 at `d306efa1`; do not move that head for naming
   or visual work.
2. Merge the voice-correctness slice only after its exact-head verdict.
3. Charter VQ-1 as a new additive branch/PR from the then-current protected base.
4. Apply the ZEO/Zeo identity migration and one-moment visual packet together because
   voice, presence, copy, and choreography must read as one relationship.
5. Build a signed/notarized downloadable playtest through the existing release
   chain.
6. Stop at the Operator listen/render and David five-second tests. Their evidence
   determines whether the language propagates to briefing, blocked, and completion
   states.

The existing voice work is not invalidated. It is the functioning primitive the
new craft layer must honor.

## 7. Carry-forward doctrine

The current law survives unchanged:

- conversation is the default operating surface;
- visual UI exists only for understanding, evidence, artifacts, or authority;
- explicit push-to-talk and imported recordings are the only capture modes in
  this slice;
- ambient/meeting listening requires its own future charter, numbered privacy
  refusals, and an Operator record;
- nothing is sent without visible effect, consequence, and reversibility;
- fixture data remains clearly labeled until a privacy-approved reference exists.

The new binding delta is only identity and quality:

> **Mator is retired from the app's operating role, not erased from the cartoon
> universe. Zeo is the single Chief-of-Staff relationship inside ZEO. Her voice
> and disembodied visual presence must be explicitly authored,
> audibly/visually judged, and
> recognizably Zeo's own. Sparse is not sufficient; the experience must be
> composed.**

## 8. Resume pointer

The implementation owner starts from the merged successor of PR #45, reads this
brief beside the current voice and visual SOW chains, obtains the privacy-approved
quote reference and target voice availability from the Operator, and charters
VQ-1 without editing the existing reviewed branch.
