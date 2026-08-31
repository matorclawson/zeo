---
brief: zero-employee-console-program
n: 22
slug: zeo-surface-language-grounded-normative-draft
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: PRINCIPAL-DRAFT-FOR-SPARRING-CHALLENGE
prepared_by: 'Principal zep2'
provenance: 'Operator ZEO Surface Language proposal of 2026-08-31, normalized against the adopted Unit 3/9 disposition, Unit 2D charter, current work-repository tree, W3C WCAG 2.2 contrast/target criteria, and the unavailable-at-filing canvas.'
---

# ZEO Surface Language — grounded normative draft

## 0. Authority and correction notice

Everything in this brief remains **PROPOSED**. It binds nobody until the appropriate ruling lands. The ten-artboard “ZEO Console” canvas is Operator taste evidence, but its bytes were not available to this Principal; no visual fidelity verdict is claimed.

This draft corrects one material ownership error in the Operator proposal and in Principal briefs 20–21: the adopted F1 disposition keeps Unit 9 as **Ephemeral software and organizational learning lifecycle** and returns Mator decision-packet, portfolio and briefing scope to Unit 3's **Organization model and Chief-of-Staff experience**. The surface language therefore does not extend Unit 9. It projects the Unit 2D Operator decision object through Unit 3's Chief-of-Staff/presentation contract and consumes Unit 5 attention policy.

The Operator proposal's reference to companion file 19 maps in this branch to briefs 20 and 21; numbering drift creates no authority.

## 1. Position and ownership

The surface language is the versioned contract by which ZEO composes ephemeral human-facing moments and the fixed native vocabulary by which the Console renders them.

| Concern | Owner |
|---|---|
| Operator identity binding and base `OperatorDecisionPacket` invocation boundary | Unit 2D |
| Decision meaning, judgment provenance, Chief-of-Staff composition, portfolio/briefing truth | Unit 3 |
| Attention materiality, coalescing, deferral/resurface and measurement | Unit 5 |
| Content-addressed artifact acceptance/provenance | Unit 8 contracts as consumed by Unit 3 |
| Versioned surface schemas and generated bindings | repository-root `protocol/` |
| Native layout, accessibility mechanics and rendering | `console/` |

The composer owns what is said and the ordered semantic content. The renderer owns native layout, platform accessibility, focus, interaction mechanics and deterministic formatting of typed locale/time values. Neither renderer nor composer calculates new organizational truth. The Console holds no credentials, appends no journal and invokes mutations only through governed response-ingestion use cases.

## 2. Normative principles

1. **The unit is the moment.** An authority moment exists for exactly one human act and disappears when resolved. Resident navigation is limited to Today, the Brief and the Log.
2. **One question per authority moment.** More than one authority-consuming act refuses with `SURFACE_MULTIPLE_QUESTIONS`.
3. **Plain words; machinery one deliberate disclosure away.** Internal jargon is blocked from production surfaces. “Show the paperwork” opens provenance.
4. **Evidence is shown.** An artifact decision carries the exact artifact or a faithful, provenance-bound preview; otherwise `SURFACE_EVIDENCE_UNBOUND`.
5. **Recommendation plus safe exit.** Every authority moment offers a recommended route where one exists and a legible, reachable zero-external-effect exit. Decline and defer remain distinct typed responses.
6. **Weight line.** Every authority moment states consequence and undoability in one plain sentence derived from the decision's classification.
7. **Voice in, artifacts out, hands for authority.** Voice creates utterances/drafts only. Authority consumption requires a deliberate manual act. Irreversible acts require an accessible strengthened confirmation and never accept voice.
8. **Attention is measured honestly.** Forecast and observed active attention are separate; neither may truncate required evidence.
9. **Reuse is announced, never inferred.** A reusable answer may propose a StandingPolicy, but does not silently activate one.
10. **Six moment kinds.** New kinds require a ruling. Shells and chrome are not moment kinds.

## 3. Moment model

### 3.1 Kinds

- `QUICK_CHECK`: one prepared yes/no act, optionally with preview or up to three headline facts.
- `PICK_ONE`: two to four finished artifacts; each artifact is an option action. Blinding comes from the comparison object. “Neither works — let's talk” is mandatory.
- `FILL_GAP`: one fact only the human can provide. Suggestions disclose provenance in plain words.
- `EXCEPTION`: one standing boundary was reached; two to four reasoned options, recommendation and any recorded dissent.
- `REVIEW`: full-window long-form artifact judgment.
- `BRIEF`: read-only period projection. It contains business results, attention account, at most one strategy teaser and paperwork disclosure in that order.

“Talking to Mator” is voice chrome, not a seventh kind. Today and Log are resident projections, not kinds. A BRIEF may reference or preview child moment IDs, but cannot inline their authority actions. Opening a child creates a separate one-question surface. A strategy prompt likewise opens a separate child moment and can create only a mandate draft.

### 3.2 Candidate envelope after correction

```yaml
schema: zeo.surface-moment/v1
moment_id: mom_<uuid>
kind: QUICK_CHECK | PICK_ONE | FILL_GAP | EXCEPTION | REVIEW | BRIEF
presentation:
  locale: en-GB
  timezone: Europe/London
  as_of: <RFC3339>
subject:
  operator_decision_id: dec_<uuid> | null
  mandate_id: man_<uuid> | null
  work_packet_id: packet_<uuid> | null
attention_forecast:
  label_key: QUICK_10S | WORTH_30S | WORTH_2M | WORTH_5M | REVIEW_ESTIMATE
  expected_seconds: <positive integer>
deadline: <RFC3339|null>
weight:
  class: REVERSIBLE | RECOVERABLE | IRREVERSIBLE
  template_key: <class-compatible key>
  slots: {<typed values>}
evidence: [<source artifact + preview derivation refs with digests>]
body: [<ordered component instances, each with fallback_text>]
actions: [<typed action instances>]
expiry:
  at: <RFC3339|null>
  safe_action_ref: <declared zero-external-effect response route>
drilldown_ref: <receipt-grounded reference>
```

The attention receipt is a separate immutable output object, never a field later written into the input spec. Authority-consuming kinds require exactly one `operator_decision_id`; BRIEF requires none at root. Every action maps to one declared decision option/response route. Unknown, stale or digest-mismatched renderings display readable fallback and paperwork but disable authority consumption.

The proposed free-form `weight.copy` becomes a class-bound template key plus typed slots. This makes `SURFACE_WEIGHT_CLASS_MISMATCH` mechanically checkable. Typed timestamps remain authoritative; the renderer may format “Thursday noon” using the bound locale/timezone/as-of context without inventing content or allowing a stale “tomorrow”.

### 3.3 Action model

Actions have a semantic role (`PRIMARY`, `OPTION`, `SAFE_EXIT`, `LINK`), response route, label and confirmation policy. `PICK_ONE` uses two to four `OPTION` actions rather than a fictitious single primary. `SAFE_EXIT` is mandatory except at BRIEF root and causes no external business effect; its internal deferral/decline receipt is still recorded. `IRREVERSIBLE` requires strengthened deliberate confirmation.

## 4. Component vocabulary v1

The proposed eleven components are retained as the v1 ceiling:

| Component | Constraints |
|---|---|
| `text.question` | Exactly one on authority moments; zero at BRIEF root; target ≤14 words. |
| `text.body` | ≤2 sentences on cards; ≤4 on REVIEW/BRIEF sections. |
| `text.weight` | Exactly one on authority moments; derived from class-compatible template. |
| `text.whisper` | Never sole carrier of evidence, status or action meaning. |
| `media.preview` | Source digest plus preview digest and derivation receipt; full artifact reachable. |
| `media.compare` | 2–4 complete options; selectable; comparison/blinding object controls labels. |
| `stat.row` | Maximum three tiles; measurement/estimate kind preserved. |
| `choice.set` | 2–4 options; at most one recommended; dissent cannot be omitted. |
| `input.number` | Typed unit/currency; suggestions carry human-readable provenance. |
| `input.text` | Short answers only; long answers route to voice capture. |
| `timeline.list` | Status uses icon plus words, never color alone. |

Every component instance carries `fallback_text`. Composition rejects an unknown component under its own schema. A renderer receiving a newer schema/component renders fallback text and paperwork, records `SURFACE_COMPONENT_UNKNOWN`, and disables authority actions. No executable content crosses the boundary.

Renderer-owned: native layout, focus order, semantic accessibility labels, Dynamic Type/zoom behavior, action-row mechanics, accessible strengthened confirmation, entrance/dismissal, and platform formatting from typed values. Composer-owned: question/context/recommendation/dissent/evidence selection, semantic order, measurement class and action bindings. The renderer may not reorder or omit semantic content.

## 5. Copy contract

### 5.1 Voice and honesty

Mator speaks first-person singular to one person in their vocabulary. Completed work is stated in past tense only when an acceptance receipt supports it; proposals are offers. Uncertainty remains visible. Copy may simplify but never turn a failure into success.

### 5.2 Time promises

The proposed labels remain defaults: “quick check — 10 seconds”, “worth 30 seconds”, “worth 2 minutes”, “worth 5 minutes — grab a coffee”, “one thing only you know”, and “outside your usual rules — your call”. REVIEW uses a typed estimate because a long-form artifact cannot honestly be forced into a five-minute enum.

Forecast overrun is calibration evidence, never authority to hide evidence or rush the Operator. Repeated overrun requires relabeling or decomposition.

### 5.3 Numbers and time

At most three headline numbers. Money uses Operator currency and appropriate precision. Measured and estimated values retain explicit kind. Qualitative evidence never becomes a fabricated percentage. Relative date text is rendered from a typed timestamp plus locale/timezone/as-of and refreshes or expires correctly.

### 5.4 Weight templates

- `REVERSIBLE`: says when/how it can change.
- `RECOVERABLE`: says the recovery boundary and what happens after it.
- `IRREVERSIBLE`: says exactly what becomes final/public and that it cannot be undone.
- mixed bundles name the irreversible and recoverable parts separately.

### 5.5 Jargon

The initial forbidden lexicon is: mandate, packet, attempt, seat, binding, lease, receipt, journal, projection, predicate, effect, authorization, idempotency, reconcile, quarantine, SHA, commit, PR, worktree, provider, adapter, allowance, variance, EffectAuthorization and DecisionPacket, including controlled inflections.

The production composer blocks `SURFACE_JARGON_LEAK`; it is not a warning. Matching uses token/inflection rules rather than unsafe substring matching. The lexicon is versioned test data and grows from real leaks. The translation register includes “show the paperwork”, “being checked”, “waiting on …”, “quiet since … — I'm checking why”, “next time, I'll know”, “outside your usual rules”, “my suggestion”, “one caution”, and the safe-default sentence.

## 6. Visual tokens — taste accepted as proposal, accessibility not yet passed

The Operator-proposed v1 palette, type, shape, spacing and motion values are preserved as taste input, including paper `#F7F5F0`, card `#FFFFFF`, ink `#22211E`, accent `#B5563A`, Lora/Georgia questions, system sans UI, 20px cards, 44px minimum hit target, and one entrance/one dismissal with waveform as the only persistent animation. Dark mode remains one later decision.

Mechanical WCAG 2.2 contrast checks show the token set is not yet safe as a normative text palette:

| Foreground/background | Ratio | Result for normal text |
|---|---:|---|
| ink/card | 16.10:1 | pass |
| body/card | 7.89:1 | pass |
| secondary/paper | 5.21:1 | pass |
| muted/card | 3.67:1 | fail |
| whisper/card | 2.73:1 | fail |
| accent/card | 4.82:1 | pass |
| accent/paper | 4.42:1 | fail |
| caution/card | 3.21:1 | fail |
| ok/card | 3.31:1 | fail |

Ground: WCAG 2.2 Success Criterion 1.4.3 requires 4.5:1 for normal text and 3:1 for large text; 2.5.8 requires pointer targets of at least 24×24 CSS px or sufficient spacing. The proposed 44px target is the stricter product default, but size alone does not prove focus, keyboard, screen-reader or motor accessibility.

Until an Operator taste decision supplies accessible text variants, `muted`, `whisper`, `caution` and `ok` may be decorative/non-text only; status always carries words. `#96452E` is a mechanically viable accent-text candidate (6.05:1 on paper), not adopted taste. Lora is not assumed present on macOS: bundling, licence/provenance, fallback metrics and snapshots require an explicit dependency/packaging decision before implementation.

Snapshot tests prove deterministic regression, not visual correctness. The ten canvas exports must be content-addressed with export scale, color profile, font versions and source-artboard identity, then the Operator judges actual native renders.

## 7. Interaction and authority

Voice capture preserves the verbatim utterance and a separate interpretation proposal. It cannot synthesize a tap. Ambiguity, expiry, stale projection, unknown component, artifact mismatch or unauthorized action causes zero external effect.

Hold-to-confirm is the default irreversible mechanism but cannot be the only one. The renderer must provide an accessibility-equivalent deliberate two-step confirmation that does not depend on sustained pressure, fine motor control or voice assent. The decision object—not the spec—determines reversibility, and the renderer cannot weaken confirmation.

Decline and defer are typed separately. Deferral resurface belongs to Unit 5 and remains suppressed until deadline/materiality changes. Expiry takes only the declared safe route and the next Brief reports it plainly.

## 8. StandingPolicy candidate

StandingPolicy belongs to Unit 3 as a versioned authority object sourced from judgment; Unit 5 may apply it within scope and raise attention when scope fails. It is not a Unit 9 learned procedure.

The safe lifecycle is two-stage:

1. A FILL_GAP answer creates the immediate judgment/result and may create a `StandingPolicyProposal` containing exact value, explicit bounded scope, provenance, expiry/revisit triggers and plain-language preview.
2. A separate one-question authority moment activates that proposal as immutable `StandingPolicy`. No behavior, context, suggested bound or repeated choice silently activates policy.

Every application records the policy version and evaluated conditions. Out-of-scope or changed conditions refuse with `STANDING_POLICY_SCOPE_EXCEEDED` and open an EXCEPTION. Supersession creates a new version; revocation preserves history. Arbitrary condition maps are insufficient: question classes and condition keys require a governed registry and typed evaluators.

The Console v0 has no sixth resident “Library” screen. “Your rules” is a Log/paperwork drill-down or an ephemeral REVIEW/QUICK_CHECK moment until a later scope decision adds a resident surface.

## 9. Attention accounting

`opened_at → acted_at` wall time is not reliable attention: backgrounding the app would count absence. The receipt therefore records wall interval separately from active foreground/focused duration and measurement limitations. Deferral time is excluded. No keystrokes, audio content or surveillance telemetry is required.

The Brief renders period active-attention minutes and a plain decomposition. Every number opens to records. The ≤4h/week Unit 11 ceiling remains the hard persona fixture; minutes are the design target. The Brief's under-two-minute readability is tested with real content.

At most one strategy teaser appears. It must be grounded in value evidence, cannot fabricate urgency, opens a separate moment and can produce only a mandate draft.

## 10. Golden fixtures and probes

The proposed ten fixture identities are retained: Today; A Decision; Quick Check clip; Talking to Mator; Pick One DuckTyper; Ship It DuckTyper; Quick Check Lucy; Fill a Gap Lucy; Exception David; The Brief Lucy. “Talking to Mator” validates chrome/utterance flow, not a seventh moment kind.

Required structural/behavioral probes include: jargon leak; two authority acts; BRIEF with inline action; missing or punished safe exit; wrong/missing weight; omitted dissent; irreversible via voice or without accessible deliberate confirmation; stale/expired/digest-mismatched response; preview not bound to source; more than three stats; false precision; unsupported completion; unknown component crash or still-enabled action; immediate nag after deferral; automatic StandingPolicy activation; scope/drift misuse; strategy-as-ops; failure copy reading as success; relative-time rollover; background interval counted as attention; font missing; keyboard/focus/VoiceOver path; reduce-motion; zoom; contrast failure; and schema/binding generation drift.

Refusal/finding vocabulary begins with the Operator list and adds `SURFACE_SCHEMA_UNSUPPORTED`, `SURFACE_FALLBACK_MISSING`, `SURFACE_RENDER_DIGEST_MISMATCH`, `SURFACE_BRIEF_INLINE_AUTHORITY`, `SURFACE_CONFIRMATION_INACCESSIBLE`, `STANDING_POLICY_NOT_ACTIVATED`, and `ATTENTION_MEASUREMENT_INVALID`.

## 11. Corrected packetization

- **SL-0 — rulings and evidence intake:** settle the laws in brief 23; attach/harden canvas bytes; no implementation.
- **SL-A — protocol design:** schemas, compatibility policy, refusal taxonomy and ten data fixtures may be designed now. Implementation/acceptance waits for the base Unit 2D decision contract and required Unit 3 decision/judgment semantics to be operative.
- **SL-B — native renderer:** after monorepo topology ruling, accessible component library, fallback, action mechanics and deterministic snapshots. No live authority consumption until upstream gates pass.
- **SL-C — Unit 3 composer:** after the base decision object plus Unit 3 decision/judgment/Chief-of-Staff contracts are accepted, merged and post-merge verified.
- **SL-D — Unit 5 attention:** after the Unit 5 attention slice is operative.
- **SL-E — StandingPolicy:** ruling first, then Unit 3 object/lifecycle and Unit 5 application/exception integration.

No SOW is promoted and no implementation packet is released by this brief.

