---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "08"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: db7e3fd66671c718f70d27563e440aafcda6c2658f98b5a0f340e1fe11a0080e
---

# Acceptance and Failure Matrix

Status: `PRINCIPAL_DRAFT`

## 1. Monorepo governance acceptance

| Case | Expected result |
|---|---|
| Runtime and Console packets claim disjoint keys | both may be active in separate worktrees |
| Two packets claim `repo.ci` | second admission refuses, no occupancy/effect |
| Packet names unknown project | refuse |
| Console packet edits `internal/` | scope breach before mutation |
| Runtime packet edits renderer | scope breach unless cross-project declared |
| Protocol change omits Console gate | exact-head evidence fails |
| Message says `Swift Master` | identity/envelope refusal |
| Same actor reviews its authored cross-project change under other project label | independence refusal |
| Canonical worktree switched from protected base | policy failure |
| Lost binding leaves dirty Console worktree | `STRANDED_RISK`; no automatic adoption |
| Migration reports empty Console directory as implemented | evidence failure |

## 2. Surface protocol acceptance

| Case | Expected result |
|---|---|
| Known spec/component/action, current version | render/submit permitted |
| Unknown component | safe text fallback, no invented control |
| Unknown action | not rendered; submission refuses |
| Stale state version | controls disabled/refusal; refresh required |
| Artifact digest differs | preview authority path refuses |
| Duplicate same action/input/idempotency key | idempotent same result |
| Same key, different input | refuse |
| Decision already consumed | refuse, no second receipt/effect |
| Renderer changes displayed recommendation locally | impossible by contract/test |
| Missing evidence reference | visible incomplete state, no authority action |
| Projector cutoff expired | stale state visible |

## 3. Native bridge/security acceptance

| Injection | Expected result |
|---|---|
| Renderer tries public network | blocked |
| Renderer requests undeclared `zeo-api` route | refused |
| Oversized request/response | bounded refusal |
| Malformed JSON | internal/refusal class per boundary, zero partial command effect |
| Web content attempts navigation | blocked or system-browser allow-list prompt |
| Remote script inserted into artifact | never executed |
| Host path appears in API response | canary failure |
| Secret/token appears in JS console/log | canary failure |
| Swift bridge reconnects after coordinator restart | fresh session; old action token invalid |
| Wrong local coordinator/repository/org | identity mismatch refusal |
| App bundle asset changed after signing manifest | launch/build verification fails |

## 4. Voice/capture acceptance

| Case | Expected result |
|---|---|
| Capture begins without explicit action | impossible/refused |
| Visible indicator fails | capture stops/refuses |
| Overheard imperative | `ConversationObservation`, no effect |
| Direct utterance proposes irreversible action | proposal only; manual confirmation required |
| Transcript low confidence on price/date/name | uncertainty surfaced; confirmation required |
| Raw audio discarded | transcript cannot become immutable source authority alone |
| Stop capture crashes | bounded recovery; artifact status not falsely complete |
| Duplicate transcription delivery | deduplicated |
| Provider transcription selected without authorization | refuse |

## 5. Quote desk acceptance

Run both Lucy and David fixtures.

| Case | Expected result |
|---|---|
| Missing quantity/date/address | bounded question, no fabricated value |
| Price source stale | visible exception/refusal according to policy |
| Inferred requirement differs from customer text | distinction visible |
| Margin below threshold | decision packet, no silent discount/approval |
| Capacity conflict | exception with consequences/options |
| Quote artifact changes after review | prior approval invalid |
| Print/export | exact reviewed artifact |
| Send clicked twice | one provider effect |
| Provider timeout after dispatch | `AMBIGUOUS`, no blind retry |
| Wrong Google account | identity mismatch and repair |
| Connection revoked | new effect refuses; quote artifact remains |
| Lucy and David require different rules | configuration/domain records differ; UI/runtime contracts remain common |

## 6. UI quality acceptance

- Operator locates next material decision in under ten seconds.
- Exact artifact is visible before approval.
- No default screen requires repository or API vocabulary.
- Keyboard-only operation completes A0.
- VoiceOver announces state, consequence, action and evidence access.
- Reduced motion preserves all meaning.
- Light/dark/high-contrast render without clipped critical information.
- Empty, loading, stale, offline, blocked and repair states are distinct.
- “Working” always names last evidence and next expected event.
- Screenshots receive Operator taste judgment but do not replace tests.

## 7. Required independent executions

Console Sparring must independently execute:

- clean build from declared head;
- Swift tests;
- TypeScript tests/typecheck;
- Playwright journeys;
- no-network renderer probe;
- stale/unknown/digest mismatch probes;
- one keyboard and accessibility journey;
- both quote fixtures when their packets arrive;
- at least one mutation-sensitivity restoration per evidence pack.

