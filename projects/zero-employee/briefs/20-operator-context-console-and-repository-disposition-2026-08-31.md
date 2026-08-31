---
brief: zero-employee-console-program
n: 20
slug: operator-context-console-and-repository-disposition
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: PRINCIPAL-DRAFT-FOR-SPARRING-CHALLENGE
prepared_by: 'Principal zep2'
provenance: 'Operator update of 2026-08-31, grounded against org main 51f9c18155e98c941a01ec9e3ac3d8858b1fc910, local zero-employee bytes 881a28e2a73dd0994e71784213f07ad2d51f5181, and current provider terms named below.'
---

# Operator context, ZEO Console and repository disposition

## 0. Authority classification

This filing preserves the memo's authority boundary.

| Memo section | Classification | Effect now |
|---|---|---|
| 1.1–1.5 | Operator decisions; binding planning inputs | Plans and packets must conform. They close no unit and do not amend a landed ruling by themselves. |
| 2 | Operator-supplied policy fact and proposed consequences | Current provider terms have been independently checked. The resulting Unit 10 posture still requires a ruling. |
| 3 | Proposed product component and interaction contracts | Challenge and mint before implementation. The five-capability ceiling is retained. |
| 4 | Proposed repository architecture | Principal disposition below; challenge and mint before topology work. |
| 5 | Explicit non-effects | Adopted as scope fences. |
| 6 | Requested Principal actions | This brief answers them; it does not authorize execution. |

## 1. Hard-byte findings

### 1.1 Repository state and public-reference reconciliation

The work repository's configured remote is `https://github.com/rodriveracom/zero-employee.git` at local head `881a28e2a73dd0994e71784213f07ad2d51f5181`. From the Principal's authenticated GitHub session, both repository lookup and PR #36 lookup now return `Could not resolve to a Repository`. That is consistent with privatization having occurred and this seat lacking access; it is not proof of repository deletion.

The bytes split into three classes:

1. **Live distribution/support metadata that must change in the final Python maintenance packet:** `README.md` CI badge and clone command; `CONTRIBUTING.md` clone command; `pyproject.toml` description and Repository/Issues/Changelog URLs. A private repository URL is not a valid public support promise for the final public PyPI artifact.
2. **Go identity that need not change merely because visibility changed:** `go.mod` declares `module github.com/zeroemployeeorg/zero-employee`; Go imports consistently use that path. Privacy alone does not require a module-path rewrite. The module identity may remain as a stable internal identifier unless packaging or private-module retrieval proves otherwise.
3. **Historical evidence or fixture bytes that must not be rewritten as if history changed:** landed PR/review citations under `docs/evidence/`, org SOWs/rulings, and the migration fixture's observed `remote_origin`. New evidence should avoid claiming unauthenticated public reachability, while old exact-event citations remain part of the record.

The final Python release is a separate maintenance packet after the active Unit 2D-II packet, not an edit hidden inside it. It must add the deprecation/maintenance notice, remove new-feature language, point users to durable public documentation/support that they can actually reach, build and inspect both distributions, verify `zeo` and `sow-lint`, publish once, and record PyPI state. Python remains the read-only compatibility shadow through the Go-primary gate; retirement remains Unit 11 work.

### 1.2 Active-packet topology fence

Unit 2D-II PR #36 was reported green at exact head `a30c1c68d615b2cd45602ffc69d18614a3561728` and owns a fourteen-path fence. The current Go tree has `go.mod`, `cmd/`, `contracts/` and `internal/` at repository root. Moving them below `runtime/` during that packet would invalidate its declared paths and its exact-head evidence. No repository move may share that window.

### 1.3 Current Unit 9 and Unit 10 contracts

`10-unit-9.md` already defines the receipt-grounded portfolio projection, `DecisionPacket`, `OperatorResponseReceipt`, cutoff/staleness behavior, drill-down and packets 9A–9D. The Console is a client of those contracts, not a new organizational authority or a replacement unit.

`11-unit-10.md` already makes the official WhatsApp path conditional on a dated terms memo, makes linked-device use experimental, and defines Telegram/local test work in 10A. Its old posture nevertheless calls WhatsApp the target primary persona channel and Telegram fallback, so a binding amendment is required.

### 1.4 Provider-policy ground

The current official **WhatsApp Business Solution Terms**, last modified 2026-03-06, prohibit defined AI Providers—including general-purpose AI assistants—from using the Business Solution where the AI technology is the primary rather than incidental use. The same clause currently permits availability to WhatsApp users registered with European Economic Area or Brazil country codes and separately permits a business to retain an AI Provider as a third-party service provider, subject to the terms and data-use restrictions. The official **Meta Terms for WhatsApp Business** are last modified 2025-10-15.

Therefore the safe product posture is not the geographically universal proposition “the official API is illegal everywhere.” It is:

- ZEO must not promise or implement Mator-as-a-general-purpose-assistant over the official WhatsApp Business Solution by default.
- `10D` is `POLICY_DISABLED` unless a packet proves current terms, account/number geography, product role, and counsel/provider eligibility at its own execution date.
- A customer's business using ZEO incidentally to serve that business's customers is a distinct adapter/account-ownership shape, not an exception silently folded into the persona adapter.
- Telegram becomes the primary 10A/10B target.
- Linked-device 10C remains a dedicated-number, kill-switch, lawful-risk experiment and is explicitly not a bridge or production promise.

Sources checked 2026-08-31:

- `https://www.whatsapp.com/legal/business-solution-terms?lang=en`
- `https://www.whatsapp.com/legal/meta-terms-whatsapp-business`
- `https://openai.com/index/chatgpt-whatsapp-transition/` (transition evidence; provider terms above are controlling)

## 2. Principal dispositions for Sparring challenge

These are four independently mintable decisions. None is binding until filed and landed as a ruling by the proper authority.

### D1 — Unit 10 channel posture

**Proposed holding.** Telegram is the primary operator/persona channel target for packets 10A and 10B. The official WhatsApp persona path in 10D is policy-disabled by default under current terms and may reopen only through a dated eligibility ruling that names geography, account ownership, product role and provider/counsel evidence. Packet 10C remains a bounded linked-device experiment with dedicated number and kill switch, with no production promise or migration presumption. A customer's own customer-service WhatsApp use is a separate deferred adapter shape. ZEO Console, not any messenger, is the primary Operator surface.

**Must not.** No marketing/support claim may imply current official WhatsApp availability for Mator; no experimental linked-device success may be promoted into an official-adapter claim.

**Reverification trigger.** Every WhatsApp packet re-reads the then-current terms; a dated 2026 memo is an instrument, not perpetual truth.

### D2 — Voice creates evidence; hands consume authority

**Proposed holding.** Spoken input may create immutable utterances, messages, drafts and interpretation proposals. It never directly consumes a decision or creates an authority-bearing effect. Every authority-consuming act requires a deliberate manual action on a rendered decision surface. Decisions classified irreversible never accept voice confirmation. Ambiguous input creates zero effect and requests clarification. The raw utterance, interpretation proposal, rendered packet version, manual act and resulting receipt remain separately bound.

**Must not.** Wake-word inference, transcription confidence, conversational assent, silence or a generated interpretation may not substitute for the deliberate manual act.

### D3 — Versioned surface-spec contract owned by `protocol/`

**Proposed holding.** Extend Unit 9 with a versioned, schema-validated surface specification in repository-root `protocol/`. ZEO Go may compose packet-specific specs from a fixed native vocabulary: text, media preview, diff, choice set, numeric input, table and timeline. The Console renders data only; it executes no generated code, calculates no organizational state, stores no credentials and appends no journals. Unknown components fail closed to a textual rendering with receipt-grounded drill-down preserved. Every authority-sensitive render binds the source receipt set, projection cutoff, schema version and rendered packet digest. Operator responses enter only through the Unit 9 response-ingestion use case and produce `OperatorResponseReceipt`.

**Acceptance edge.** Schema-valid does not mean authority-safe: a stale projection, unknown component, missing artifact digest, unavailable preview or mismatched rendered digest must refuse the authority-consuming action while retaining readable evidence.

**Packet sequence.** 9A projection and 9C decision/response contracts precede the Console decision surface. Artifact preview may follow once content-addressed artifact retrieval exists. Capture comes later and uses the Unit 3 judgment flow. The operating log is a bounded receipt projection/export, not a second journal.

### D4 — One private product repository, logical monorepo first

**Proposed holding.** ZEO Go and ZEO Console ship from one private proprietary product repository and one release train. The repository adds `console/`, `protocol/`, `packaging/` and `docs/` as governed top-level product areas. The current Go module remains at repository root initially; `cmd/`, `contracts/` and `internal/` are the logical runtime. A physical move into `runtime/` requires a later packaging/build proof and its own migration packet. Console is adapter/presentation tier and cannot import Go `internal/`; generated Go and Swift bindings derive from versioned `protocol/` sources and are byte-checked in CI. Protocol changes that affect either consumer are reviewed atomically.

**Why.** This preserves one release train and atomic protocol evolution without spending a high-churn root relocation before it earns its keep. It also keeps the active Unit 2D-II fence and exact-head evidence valid.

**Signing boundary.** CI may invoke signing/notarization through protected provider facilities, but certificate/private-key bytes never enter the repository, generated artifacts, logs or model context. Concrete key custody and notarization remain Unit 11 packets.

## 3. Console v0 charter fence

The proposed Console remains audience-one, single-tenant, macOS-native and limited to five capabilities: presence, decision inbox, artifact review, capture, and operating log. It is not a new seat or actor. It owns no organizational truth, credentials, journals, retry policy, decision interpretation or state calculation. It mutates only by invoking governed response-ingestion use cases.

Unit 11 remains intact: no claim here satisfies signed DMG, first-ten-minutes onboarding, repair, lifecycle, Maria/Lucy fixtures or the seven-day run. Console implementation begins only after the minimum honest Unit 9 contracts exist. The November 2026 media-loop dogfood portfolio is acceptance material, not a schedule waiver.

## 4. ZEOconnect and zeocore boundary

The Operator's direct-integration decision makes Postiz unavailable as a dependency or product architecture. ZEOconnect is a future remote capability endpoint reached through the Unit 7 broker, not the organization brain. Local Operator credentials remain in Keychain. Any hosted custody covers only ZEOconnect's own cloud accounts and requires a separate SOW/ruling with tenancy, retention, region, breach, revocation and degraded-mode evidence.

Pending `RULING-409` at commit `d5172886` was read as non-landed evidence. Its operative implementation is already direct zeocore connectors with user-supplied credentials, while Postiz is expressly reference-only and copying is prohibited; that is consistent with the later Operator decision. Before landing, its title and reasoning should nevertheless name the architecture by its own contract—direct zeocore connectors with user-supplied credentials—rather than “the Postiz self-hosted model,” and should cite the Operator's explicit no-dependency boundary. Its independent findings—licence boundary, fresh-directory defect, shared OAuth prerequisite and visibility-not-HTTP acceptance—remain separately reviewable.

## 5. Mockup evidence status

No Console mockup attachment or uniquely identifiable mockup file was available in the conversation payload, org corpus, sibling workspaces or recent `/tmp` search at filing time. Therefore no visual judgment is claimed. When supplied, attach the original bytes content-addressed, preserve the Operator's qualitative commentary verbatim, and treat it as Unit 3 judgment input—not implementation authority or a pixel-perfect acceptance baseline.

## 6. Sequencing cleared for Master

1. Preserve and finish Unit 2D-II on its existing PR/thread and path fence.
2. Reconcile pending RULING-409's terminology and ground against the later Operator decision before landing; retain its compatible direct-connector holding and independent defects.
3. Mint D1–D4 independently after Sparring challenge; do not collapse them into an omnibus ruling.
4. Charter the final Python maintenance release as a separate packet after Unit 2D-II integration, including live-public-link reconciliation and deprecation evidence.
5. Add logical monorepo directories only in packets that consume them; do not relocate the Go root speculatively.
6. Build 9A and 9C before the Console decision surface; then charter the bounded Console slices against the five-capability ceiling.

## 7. Open evidence, not silently resolved

- The work repository's private visibility cannot be distinguished from deletion or access revocation using this seat's current GitHub credential. Master/Operator must verify `visibility=PRIVATE` from an authorized account before treating the administrative action as complete.
- Exact current PR #36 remote state is unreadable to this seat after privatization; the last relayed exact-head green evidence remains `a30c1c68d615b2cd45602ffc69d18614a3561728`.
- No Console mockup bytes were available.
- The final public documentation/support destinations for the frozen Python package are not named; the release packet must resolve them rather than publish dead private-repository links.
