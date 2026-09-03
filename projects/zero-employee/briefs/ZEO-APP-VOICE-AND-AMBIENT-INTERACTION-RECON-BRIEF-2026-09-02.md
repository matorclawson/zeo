---
brief: zeo-app-voice-and-ambient-interaction-recon
n: 37
slug: zeo-app-voice-and-ambient-interaction-recon-2026-09-02
project: zero-employee
genre: brief
created: '2026-09-02'
updated: '2026-09-02'
status: ACTIVE
prepared_by: 'Principal zap1 (zeo-app)'
source_work_head: c7005ac868ed7232eb0c509cf2377e2ebcc6c7c2
source_org_head: cfc62f95ef8a9ec9ddf8739db564ab5c9546f62f
correlation_id: corr_zero_employee_console_program
provenance: 'Principal hard-byte recon of BUILD-0, the installed Apple SDK, and official Granola, Wispr Flow, and Apple product/platform documentation observed 2026-09-02.'
authority: 'Research ground for Principal DECISION msg_180807fb-35b5-410b-b1c7-76f4293ad518. This brief does not authorize implementation, transport selection, shared-path mutation, merge, or runtime semantics.'
---

# ZEO App voice and ambient interaction recon

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `ACTIVE`

## 0. Outcome

BUILD-0 proves the Windsor decision loop, but not the product relationship the Operator
wants to test. The current app is one fixed SwiftUI window whose views directly mutate a
local six-case `Moment` enum. Its listening step is intentionally simulated. There is no
microphone, menu-bar presence, external event source, event queue, reconnect/recovery
behavior, dark appearance, or Weekly Briefing.

The useful lessons from Granola and Wispr Flow are not their artwork. They are interaction
truths:

1. capture begins through an unmistakable user act;
2. the product remains quietly reachable when another application is foregrounded;
3. listening, processing, provisional text, final text, cancellation, and failure are
   visibly different states;
4. a failed insertion or interrupted capture remains recoverable;
5. generated text retains a route back to its evidence;
6. ambient presence is earned by current work, never by decorative continuous motion.

ZEO should apply those truths to Quiet Authority, not imitate either product's trade dress.

## 1. Exact BUILD-0 ground

Observed at work head `c7005ac868ed7232eb0c509cf2377e2ebcc6c7c2`:

- `app/ZEOPlayground/ZEOPlaygroundApp.swift:15-23` declares one `WindowGroup` with a
  content-sized minimum frame.
- `ZEOPlaygroundApp.swift:25-32` declares the six visual moments.
- `ZEOPlaygroundApp.swift:34-37` stores the moment and judgment directly in SwiftUI state.
- `ZEOPlaygroundApp.swift:76-113` advances the whole loop through button closures; no
  producer, feed, mailbox, socket, observer, or runtime adapter exists.
- `ZEOPlaygroundApp.swift:12` truthfully promises no network, credentials, persistence, or
  external effect.
- `app/ZEOPlayground/build-playground.sh:21` declares macOS 14.0 minimum and line 28
  compiles an arm64 macOS 14 target.
- `app/ZEOPlayground/QuietAuthority.swift:14-29` implements only the light Windsor Paper
  palette. Its motion interval is 160–260 ms and Reduce Motion substitutes the shorter
  transition (`QuietAuthority.swift:44-52`).

This is correct BUILD-0 scope, not a defect report. The next packet must replace simulated
interaction with truthful local behavior without retroactively claiming BUILD-0 did more.

## 2. Granola — transferable product evidence

Official documentation observed 2026-09-02:

| Source | Hard observation | ZEO implication |
|---|---|---|
| [Transcription](https://docs.granola.ai/help-center/taking-notes/transcription) | Recording starts explicitly; the desktop app captures microphone and system audio without a meeting bot; a visible live indicator remains reachable from other apps; stop and resume are explicit. | ZEO capture must be summoned and truthfully indicated. A quiet menu-bar or transient presence can keep the active moment reachable without a permanent dashboard. |
| [Granola 101](https://docs.granola.ai/help-center/getting-started/granola-101) | Calendar-linked notes and quick notes share a restrained notepad model. | Start from the user's work object, not from an empty conversational shell. |
| [Writing notes](https://docs.granola.ai/help-center/taking-notes/taking-notes-in-granola) | User-authored notes guide the later AI output. | User language and corrections are primary evidence, not decoration around generated prose. |
| [AI-enhanced notes](https://docs.granola.ai/help-center/taking-notes/ai-enhanced-notes) | Generated notes can be traced back to transcript or raw-note evidence. | Every material generated claim needs inspectable provenance; no confidence theatre. |
| [Notifications](https://docs.granola.ai/help-center/taking-notes/notifications) | A compact notification can summon or reposition the working surface. | Ephemeral arrival should deep-link to one current task instead of building a notification centre. |
| [Privacy and data](https://docs.granola.ai/help-center/consent-security-privacy/security-privacy-data-faqs) | Capture is explicit; notes and transcripts are private by default; desktop audio is not retained after transcription. | Default to no raw-audio retention and make the privacy state legible before capture. |

The signature lesson is continuity without occupation: the application can remain present
and returnable while yielding the screen to the user's business.

## 3. Wispr Flow — transferable voice evidence

Official documentation observed 2026-09-02:

| Source | Hard observation | ZEO implication |
|---|---|---|
| [Starting dictation](https://docs.wisprflow.ai/articles/6409258247-starting-your-first-dictation) | Hold-to-talk begins capture, release ends it, bars and sound indicate listening, and Escape cancels. | Push-to-talk is the safest first ZEO voice gesture; cancellation is part of the primary path. |
| [Hands-free mode](https://docs.wisprflow.ai/articles/6391241694-use-flow-hands-free) | Hands-free is a separately entered locked mode with a persistent bar and explicit stop/cancel behavior. | Hands-free must never be inferred from a long press or animated presence; if added, it is an unmistakable mode. |
| [Keyboard shortcuts](https://docs.wisprflow.ai/articles/2612050838-supported-unsupported-keyboard-hotkey-shortcuts) | Capture, command, cancel, copy, and paste-recovery gestures are distinct and conflicts are validated. | ZEO needs an explicit shortcut model and conflict/error states, not one magical key with contextual authority. |
| [Command mode](https://docs.wisprflow.ai/articles/4816967992-how-to-use-command-mode) | Command capture is separate from ordinary dictation and can be cancelled before application. | Speech-to-text and speech-to-intent are separate states; neither is execution authority. |
| [Paste recovery](https://docs.wisprflow.ai/articles/7971211038-fix-text-not-pasting-after-dictation) | The last transcript remains recoverable when insertion fails. | A failed transition must preserve the user's words and offer a deterministic recovery action. |
| [Security FAQ](https://docs.wisprflow.ai/articles/3467817258-security-and-compliance-faq) | Retention and model-training controls are explicit product policy. | ZEO must state local retention behavior in product language; silence is not consent. |

The signature lesson is reversibility: every capture has a cancel path and every failed
handoff preserves recoverable user work.

## 4. Apple platform ground

Official Apple documentation and the installed macOS 26.5 SDK were checked on 2026-09-02:

- [`AVAudioEngine.inputNode`](https://developer.apple.com/documentation/avfaudio/avaudioengine/inputnode)
  is the native microphone input surface. The implementation must validate input
  availability, channel count and sample rate before installing a tap.
- [`SpeechAnalyzer`](https://developer.apple.com/documentation/speech/speechanalyzer) and
  `SpeechTranscriber` consume asynchronous analyzer input and expose asynchronous results.
  The installed SDK's public Swift interface marks both `@available(macOS 26.0, ...)`.
- BUILD-0's macOS 14 floor therefore cannot use `SpeechAnalyzer` unconditionally. Raising
  the deployment target would be a product decision, not an implementation convenience.
- [`AsyncStream`](https://developer.apple.com/documentation/swift/asyncstream) adapts
  callback/delegate producers to `AsyncSequence`. Its installed public interface shows the
  default buffering policy is `.unbounded`; ZEO must select and test an explicit bound.
- [`MenuBarExtra`](https://developer.apple.com/documentation/swiftui/menubarextra) supplies
  native persistent reachability while the main window is inactive.
- [Popover guidance](https://developer.apple.com/design/human-interface-guidelines/popovers)
  supports small transient related tasks, automatic dismissal, and smooth size change; it
  is not a warning surface.
- [`DistributedNotificationCenter`](https://developer.apple.com/documentation/foundation/distributednotificationcenter)
  is documented as insecure, lossy and subject to unbounded latency. It is unsuitable for
  an authoritative runtime event seam.

## 5. Resulting voice truth model

These are local interaction substates inside the adopted moment kinds, not new product
moment kinds or protocol registry entries:

```text
idle
→ permission-needed | opening-input
→ listening-live
→ processing-after-stop
→ transcript-proposal-partial
→ transcript-proposal-final
→ accepted-for-local-review | cancelled | failed-recoverable
```

Required truths:

- no energy motion before a live input tap succeeds;
- no "listening" claim after input interruption or route change;
- provisional and final words are visually and semantically distinct;
- Escape cancels without applying text or creating authority;
- the last transcript survives a recoverable downstream failure;
- microphone denial, unavailable input, busy input, recognition failure and unsupported
  locale each have designed states;
- raw audio is not retained by default;
- deterministic transcript fixtures remain visibly labelled as fixtures;
- voice produces a proposal only. Judgment and external effects require their governed
  deliberate action.

## 6. What the recon does not license

This evidence does not license copying competitor visuals, choosing a runtime transport,
inventing a wire schema, adding a network dependency, making capture always-on, turning a
waveform into proof of transcription, or allowing speech to authorize an effect.

All current findings from this recon are present in this brief: yes.
