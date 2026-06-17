# Authoring Ledger — cycle record examples (for contract review)

Companions to `cycle.schema.json` (now revised per Master Claude's rulings + the sandbox grep). The rejection cases are the ones that prove the schema does its job. The live file is `authoring-ledger/cycles.jsonl` — one object per line, no array wrapper.

---

## VALID — `accepted` (human reviewed and approved, no corrections)

```json
{"schemaVersion":1,"cycleId":"920-2026-06-14T15:17:24Z","ts":"2026-06-14T15:17:24Z","episodeId":"920","briefPath":"briefs/920-robot-observer.md","briefHash":"sha256:3f1a3b9c2d4e5f60718293a4b5c6d7e8f90112233445566778899aabbccddeeff","suggesterVersion":"claude-suggester@0.4.1","generated":{"beats":[{"id":"hook-01","beat":"hook","register":"intro","speaker":"duck-mage"}]},"rejected":[],"reviewed":["beat","register","cast"],"outcome":"accepted","corrections":[]}
```

`outcome:"accepted"` ⇒ `corrections` is `[]`. `reviewed` lists what the human was shown at the gate. Clean compile (`rejected:[]`).

---

## VALID — `corrected` (the LS-09a emphasis story as a ledger record)

```json
{"schemaVersion":1,"cycleId":"923-2026-06-14T15:40:02Z","ts":"2026-06-14T15:40:02Z","episodeId":"923","briefPath":"briefs/923-profrod-arc.md","briefHash":"sha256:88ce0a1122334455667788990011223344556677889900aabbccddeeff001122","suggesterVersion":"claude-suggester@0.4.1","generated":{"beats":[{"id":"explain-01","beat":"explain","register":"explainer","emphasis":"high","speaker":"profrod"}]},"rejected":[{"stage":"compile","code":"E234","field":"cast","message":"speaker 'quackster' not in episode cast at beat cta-01"}],"reviewed":["beat","register","emphasis","cast"],"outcome":"corrected","corrections":[{"field":"emphasis","from":"high","to":null,"note":"explain-01 rendered size:md regardless; suppressed per LS-09a"}],"humanNote":"cast diagnostic was a stale brief reference; fixed the brief and re-froze."}
```

`corrected` ⇒ non-empty `corrections`; `from:"high"`/`to:null` (real null, key present). `rejected[]` is engine-ground-truth — `E234` + verbatim message; the friendly explanation lives in top-level `humanNote`, not inside the rejection. `emphasis ∈ reviewed[]` **and** `∈ corrections[]` ⇒ trust does not accrue for emphasis this cycle (correct). Note `corrections[0].field == "emphasis" ∈ reviewed[]` — the write-path subset invariant holds.

---

## VALID — an intent issue-kind as the code (why `code` is no longer digit-terminal)

```json
{"schemaVersion":1,"cycleId":"923-2026-06-14T15:45:00Z","ts":"2026-06-14T15:45:00Z","episodeId":"923","briefPath":"briefs/923-profrod-arc.md","briefHash":"sha256:88ce0a1122334455667788990011223344556677889900aabbccddeeff001122","suggesterVersion":"claude-suggester@0.4.1","generated":{"beats":[{"id":"aside-01","beat":"aside","register":"whisperr"}]},"rejected":[{"stage":"cross-validate","code":"unknown-register","field":"register","message":"register 'whisperr' not in the frozen 13"}],"reviewed":["register"],"outcome":"corrected","corrections":[{"field":"register","from":"whisperr","to":"whisper"}]}
```

This is the case the sandbox grep surfaced: `intent/src/issues.ts` emits issue-KINDS (`unknown-register`) that the compiler maps to E-codes (`unknown-register → E209`). Until a full-tree grep confirms whether the freeze gate captures the raw issue-kind or the post-mapping E-code, the `code` pattern must accept **both** — `unknown-register` (lowercase) passes the relaxed `^[A-Za-z][A-Za-z0-9-]*$`. Tightening to digit-terminal would have **dropped this rejection** — the catastrophic failure Ruling 1 warns against.

---

## INVALID — model prose leaked into a rejection (R1 violation)

```json
{"...":"...","rejected":[{"stage":"compile","code":"i think the cast looked wrong here","field":"cast","message":"the model felt the speaker was off"}],"...":"..."}
```

**Rejected:** `code` (`"i think the cast looked wrong here"`) fails `^[A-Za-z][A-Za-z0-9-]*$` on the spaces — prose cannot pass. (Verified: the relaxed pattern still rejects this and `"the model felt the speaker was off"`.) The hallucinated-memory creep R1 guards against is caught structurally.

---

## INVALID — a stray gloss key inside a rejection (R1, structural)

```json
{"...":"...","rejected":[{"stage":"compile","code":"E234","field":"cast","message":"speaker not in cast","modelReason":"because the brief mentioned quackster"}],"...":"..."}
```

**Rejected:** the rejection object has extra key `modelReason`, and the rejection `$def` is `additionalProperties:false`. There is structurally nowhere to attach model commentary to an engine diagnostic — gloss goes in top-level `humanNote`.

---

## INVALID — `accepted` but with corrections (state contradiction)

```json
{"...":"...","reviewed":["emphasis"],"outcome":"accepted","corrections":[{"field":"emphasis","from":"high","to":null}]}
```

**Rejected:** `accepted` requires `corrections:[]` (first `allOf` rule). A record claiming acceptance while carrying a correction would corrupt the trust query — caught at write.

---

## INVALID — corrected a field that was never reviewed (write-path assertion, NOT schema)

```json
{"...":"...","reviewed":[],"outcome":"corrected","corrections":[{"field":"emphasis","from":"high","to":null}]}
```

**Rejected by the WRITE PATH, not the schema:** `corrections[].field ⊆ reviewed[]` is not declaratively expressible in JSON Schema, so the LS-10a writer asserts it (`corrections.every(c => reviewed.includes(c.field))`) and fails loud. Here `emphasis ∉ reviewed[]` — you cannot correct a field the human never saw. This is the structural completion of R2.

---

## INVALID — unknown top-level key (re-ingestion safety)

```json
{"...":"...","outcome":"accepted","corrections":[],"randomField":"whatever someone appended by hand"}
```

**Rejected:** top-level `additionalProperties:false`. The exact concern — a hand-edit or another track's tool appending an off-shape record gets quarantined on re-ingestion, not silently absorbed.

---

## Disposition (what changed from the first draft, per the rulings)

- **`stage` → string, pending derivation** (Ruling 1). Not a guessed enum. Sandbox grep confirmed the emitter set can't be closed without the compiler (intent emits issue-kinds → compiler assigns E-codes; compiler not reachable). Grep the full tree, enum in v2.
- **`field` → stays string in v1** (Ruling 2). Loose failure (typo) is recoverable/fail-safe; tight failure (dropped correction) is not. Enum in v2 from the same `@sa/intent` Tier-1/2 set the register guard keys off.
- **`code` → relaxed to `^[A-Za-z][A-Za-z0-9-]*$`** (sandbox finding). All reachable E-codes are digit-terminal, but intent issue-kinds are lowercase and may reach the surface; the looser pattern accepts both and still rejects prose. Tighten in v2 only if the grep proves only E-codes surface.
- **`corrections[].field ⊆ reviewed[]`** added as a write-path assertion (Sharpening 1) — documented in the `corrections` `$comment` because JSON Schema can't express it.
- **`reviewed` `$comment`** flags shown≠affirmed, may split `surfaced[]`/`affirmed[]` when editorial (§R) lands (Sharpening 2).
- **`suggesterVersion` `$comment`** flags trust/loop queries must be version-aware — bi-temporal validity (Sharpening 3).
- **`episodeId` `$comment`** flags the `^[0-9]+$` pattern widens for non-numeric slugs.
- **Examples corrected:** the earlier `E-LS-01` was a fabrication — `llm/src/errors.ts` has exception *classes* (`LlmError`, `LlmParseError`, …), not coded diagnostics. Examples now use only verified-shape codes.

### Recon still owed before LS-10a freezes (full-tree, not sandbox)

1. The authoritative **emitter/stage set** — `errors` registry, `01-parse`/`02-validate`/`03-cross-validate`, lint, and whether `materialize`/`render` reject a generation. → enum `stage` in v2.
2. **What the freeze gate captures** in `rejected[].code` — post-mapping E-codes, raw issue-kinds, or both. → decides whether `code` tightens to digit-terminal in v2.
3. **The frozen beat-field name set** (`@sa/intent` Tier-1/2). → enum `field` in v2.
