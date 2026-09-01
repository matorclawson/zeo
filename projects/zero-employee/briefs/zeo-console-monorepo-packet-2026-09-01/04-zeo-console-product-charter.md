---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "04"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: 219edc5b8a81473b1285d0815ffcb1b2a560f4e35455f9e98924d839a13c0ddb
---

# ZEO Console Product Charter

Status: `PRINCIPAL_DRAFT`

## 1. Product statement

ZEO Console is the native macOS presence through which one human Operator understands, guides and judges a zero-employee organization.

It is not an administration dashboard. It is the place where Mator becomes perceptible, material decisions become legible, work becomes inspectable, and completed value becomes a familiar artifact.

Initial audience: the Operator, for real dogfood and demonstration.  
Product direction: Lucy from the ice-cream shop and David from the print shop.  
Launch thesis: **voice-first input, artifact-first output, surface-ephemeral interaction**.

## 2. Desired experience

Most of the time, ZEO is a quiet menu-bar presence showing one truthful state:

- available;
- listening;
- transcribing;
- working;
- waiting for a decision;
- blocked;
- repair required;
- offline.

The Operator invokes Mator by menu-bar action, keyboard shortcut or explicit voice capture. A compact surface expands only when a question, comparison, artifact, exception or repair needs attention.

When the need resolves, the active surface disappears. The underlying record remains retrievable.

## 3. Console v0: exactly five capabilities

### Presence

Receipt-grounded view of:

- outcomes and active mandates;
- accountable seats;
- current work state;
- blockers;
- attention deadlines;
- last evidence time;
- non-delivery and stale evidence;
- local coordinator and connection health.

No activity theater. A spinning animation cannot substitute for evidence.

### Decision inbox

Renders a `DecisionPacket` containing:

- question;
- why now;
- business consequence;
- reversible/irreversible classification;
- options;
- recommendation;
- dissent;
- deadline and safe default;
- exact artifact/evidence drill-down.

The response creates a bound `OperatorResponseReceipt` only after deliberate manual action.

### Artifact review

Native preview of content-addressed:

- quotes;
- documents and PDFs;
- spreadsheets/tables;
- images and thumbnails;
- video cuts;
- transcripts;
- diffs.

The exact reviewed artifact digest is visible in evidence details and bound to the decision.

### Capture

- push-to-talk utterance;
- explicit meeting/session recording;
- visible recording and transcription state;
- local artifact creation;
- transcript classified as derived evidence with uncertainty;
- correction and confirmation path.

No ambient covert recording. No voice-only irreversible authorization.

### Operating log

Chronological receipts for:

- work accepted/completed/refused;
- decisions;
- effects;
- resource consumption;
- failures;
- retries;
- recoveries;
- non-delivery;
- connection repair.

Provides bounded export for field reports without exporting credentials, model internals or private host paths.

## 4. First business function: governed quote desk

Common capability:

```text
inquiry
→ requirements
→ missing information
→ governed calculation
→ exception judgment
→ quote artifact
→ deliberate send approval
→ communication
→ follow-up
```

### Lucy fixture

Lucy receives an event or catering inquiry. ZEO extracts date, location, guest count, products, dietary constraints and delivery needs; checks menu, pricing, capacity and calendar; asks only missing questions; prepares a branded quote; surfaces capacity/discount exceptions; sends after policy-required approval.

### David fixture

David receives a print inquiry. ZEO extracts quantity, dimensions, stock, finish, artwork state, delivery address and deadline; consults pricing/production rules; detects margin or capacity exception; prepares a printable quote; sends and follows up.

The same quote contracts serve both fixtures. Business rules and templates differ; the product architecture does not.

## 5. Release slices

### A0 — honest interaction proof

- menu-bar presence;
- real local coordinator health;
- one receipt-grounded `DecisionPacket`;
- one exact PDF/artifact preview;
- one deliberate response;
- one response receipt;
- operating-log entry;
- fixture data only where explicitly labeled.

### A1 — local quote artifact

- capture/import inquiry;
- structured requirements;
- missing-information surface;
- local rule/table lookup;
- quote generation;
- exception surface;
- print/export;
- no external send required.

### A2 — connected quote

- Google identity/connection projection;
- Drive/Sheets read through zeocore/ZEOconnect;
- Gmail draft;
- exact `gmail.send_approved_quote` effect;
- effect receipt, ambiguity handling and follow-up.

### A3 — internal media dogfood

- podcast artifact review;
- transcript and video evidence;
- publication decision;
- governed publishing effect;
- outcome evidence.

Media validates generality; it does not replace Lucy/David acceptance.

## 6. Non-goals

- General workflow builder
- Developer console
- ChatGPT-style permanent chat transcript as the product
- CRM replacement
- Accounting suite
- Social-media dashboard
- Arbitrary tool/API browser
- Agent avatar theater
- Generated executable interfaces
- Mobile client in the first release
- Background ambient recording
- Full Maria-ready onboarding or Unit 11 release claim
- Console-owned policy, credentials or organizational state

## 7. Product acceptance

The first function passes when Lucy and David can each, with different business configuration:

1. provide or receive an inquiry;
2. understand what ZEO extracted;
3. correct missing or wrong information naturally;
4. see only material exceptions;
5. review a professional quote;
6. print or export it;
7. deliberately authorize sending when connected;
8. retrieve the quote later by customer/job description;
9. distinguish what was observed, inferred, decided and executed;
10. recover from a failed connection without developer vocabulary.

