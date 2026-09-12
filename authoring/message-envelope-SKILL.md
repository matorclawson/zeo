---
name: message-envelope
description: "Use this skill EVERY TIME you author an organizational message in any channel (GitHub comment, chat, relay, CLI): decisions, requests, evidence, verdicts, occupancy, heartbeats, incidents, corrections, acknowledgments. Triggers: any FROM/TO traffic between seats, any clock declaration, any review filing, any correction. Do NOT use for ruling/SOW/design/learnings FILES (their own authoring skills apply) — but a message EMBEDDED in such a file still follows this skill."
---

# Authoring a canonical organizational message envelope

> **Last-updated:** 2026-09-12 · **Status:** ACTIVE · Go runtime command fold.
> Replaces the archived support-script invocation with the qualified Go envelope
> command; the Rev 17 protocol below is unchanged. Exact old source and retirement
> provenance: `tools/corpus-verify/org-support-python-retirement-stage-b-20260912-v1.md`.

> **Teaches CLAUDE.md Rev 17 + Operator DECISION msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14
> (fleet message-envelope protocol, effective 2026-08-30)** · synced 2026-08-31.
> The protocol's canonical durable copy lives VERBATIM in
> `ruling/SPARRING-ACK-OPERATOR-MESSAGE-ENVELOPE-PROTOCOL-2026-08-30.md` — where this
> skill and those bytes disagree, the bytes win. The defect list below was HARVESTED
> from one day of live traffic (2026-08-31), not invented: every rule here was paid for.

## The one-command path (make the governed path the cheap path)

Use an explicit absolute `ZEO` path to the qualified Go runtime admitted for the
current execution venue. A qualification receipt alone does not grant host
execution authority. The org Makefile's environment gate documents the required
binary digest and matching clean runtime source; there is no interpreter fallback.

```bash
: "${ZEO:?Set the explicit absolute admitted Go runtime path}"
: "${REVIEWED_HEAD:?Set the full reviewed commit SHA}"
# Generate a draft with a fresh ID and UTC timestamp. Compose its body next.
"$ZEO" envelope new \
  --type VERDICT --from "Sparring (zero-employee)" --to "Principal, Master" \
  --authority "Sparring (zero-employee) - commissioned implementation review" \
  --cc Operator --correlation corr_unit2d-implementation \
  --bound "zeroemployeeorg/zero-employee commit $REVIEWED_HEAD" \
  --subject "Review of the bound implementation" > mymessage.txt

# After composing OUTCOME and checking OPERATOR ACTION, lint before sending:
"$ZEO" envelope lint mymessage.txt
```

`new` permits its generated outcome placeholder and can exit 0 for a structurally
valid draft; that is not a ready-to-send verdict. Replace the placeholder with a
substantive outcome, retain the same message ID/ECHO, and set the actual Operator
action. `lint` returns 0 with `canonical: 0 findings` on success and 2 for governed
findings, including an empty or untouched placeholder outcome. Generation can
still fail on invalid supplied headers. `"$ZEO" envelope --self-test` runs the
seven retained defect-category controls; it does not send a message.

If composing by hand, mint the ID FIRST, exactly once:

```bash
printf 'msg_%s\n' "$(uuidgen | tr '[:upper:]' '[:lower:]')"
```

## The envelope, field by field

```text
FROM:            stable seat only, optionally project-qualified: "Master (DuckTyper)".
                 NEVER a runtime binding, NEVER "Successor <anything>".
TO:              seats. CC: optional; if the Operator appears anywhere, the body
                 MUST carry an OPERATOR ACTION: line.
AUTHORITY:       the seat AND its ground for THIS message.
MESSAGE TYPE:    exactly one of the nine controlled types (below). Nothing else.
MESSAGE ID:      msg_<lowercase-uuid>. Minted once, never reused, never annotated.
CREATED AT:      exactly one RFC3339 timestamp and NOTHING ELSE on the line.
                 Sender-clock caveats belong in the body. Server ingestion rules clocks.
CORRELATION ID:  one corr_<slug>, required for ongoing workflows.
CAUSATION ID:    the ONE message that caused this one, when responding.
SUPERSEDES ID:   CORRECTIONs only; exactly one identifier; one correction per wrapper.
BOUND TO:        the exact object: full 40-hex SHA, message ID, PR+head, receipt.
                 NEVER an abbreviated SHA, NEVER an ellipsis, NEVER an invented
                 completion of a prefix. Abbreviations are allowed in PROSE only.
SUBJECT:         one line.
...body...       leads with OUTCOME:. Then only what recipients need
                 (EVIDENCE / REQUIRED NEXT ACTION / DEADLINE / CURRENT STATE /
                 OPERATOR ACTION). Deadlines are absolute timestamps.
ECHO:            the last line, byte-identical to MESSAGE ID.
```

## The nine controlled types — and the aliases that got rejected in live traffic

| You are... | Type | NOT |
|---|---|---|
| ruling or authorizing | `DECISION` | — |
| asking for info/judgment/action | `REQUEST` | — |
| reporting verifiable facts | `EVIDENCE` | ~~STATUS~~ (rejected msg_b8a48d44), ~~RECEIPT~~ (rejected msg_f6dd2fea — the receipt OBJECT goes in BOUND TO), ~~RESUME_RECEIPT~~ |
| concluding an independent review OR an enforcement step | `VERDICT` | ~~WAKE_UP / AT_RISK / STALLED~~ (ladder steps are enforcement conclusions; name the step in SUBJECT) |
| declaring execution state | `OCCUPANCY` | ~~DECLARATION~~ |
| qualifying evidence in an ACTIVE window | `HEARTBEAT` | — |
| reporting failure/contradiction/risk | `INCIDENT` | — |
| superseding a prior message | `CORRECTION` | — |
| recording receipt, adding nothing | `ACKNOWLEDGMENT` | do NOT send these to keep a conversation alive; "no state change" is silence. Ack chains three deep with zero content are a ceremony failure (msg_682e396f clause 8). |

## The paid-for defect register (each rule's receipt)

1. **Truncated ECHO** — Master msg_213058d1, correction ordered by Principal
   msg_79beaec2. ECHO must be byte-identical.
2. **Phantom SHA in BOUND TO** — msg_acbcbec6 bound a nonexistent commit (an invented
   completion of an abbreviated prefix; HTTP 422 on probe). Binding fields carry
   identifiers a verifier can fetch, or they are unfalsifiable.
3. **Abbreviated SHA in BOUND TO** — msg_1af2cf70, msg_80c4e617. Full 40-hex in
   binding fields; abbreviations in prose only (Principal msg_a35d94f7).
4. **Noncanonical type** — STATUS (msg_ae80823e), RECEIPT (msg_b6648305). Both
   required superseding CORRECTIONs.
5. **Commentary in CREATED AT** — msg_ae80823e. One timestamp, nothing else.
6. **Runtime binding in FROM** — msg_ae80823e. The seat is the sender; the binding
   is context.
7. **Invented seat in FROM** — "DuckTyper Successor Master" (issue #127 comment
   5478148796, cross-project finding msg_ee679c01). Seats persist; there is no
   successor seat.
8. **Multiple corrections claiming one wrapper** — three arrows into msg_80c4e617;
   ruled: first durable correction is the correction of record; duplicates are void
   (msg_280f20fa). One invalid wrapper, one correction (msg_a35d94f7).
9. **Pointer ≠ delivery** — an INCIDENT cited by identifier could not be consumed by
   its deciding authority (msg_f576d19e): "a filing is not delivered until the
   authority expected to consume it can read its operative substance without asking
   the Operator." When the recipient cannot reach your durable channel, redeliver the
   BODY verbatim (same MESSAGE ID — transport redelivery, not a new message).
10. **Sender-clock drift** — stamps ran 30s–2h50m off across bindings. Syntactically
    valid drifted stamps need NO correction (msg_a35d94f7); clocks run on
    server-recorded time only. Never write your caveat into the field.

## Correction discipline

A correction is a NEW message: fresh ID, `MESSAGE TYPE: CORRECTION`, exactly one
`SUPERSEDES ID`, complete identifiers in BOUND TO, a body that states it corrects
transport evidence only (when true) and creates no new claim/effect/clock event,
matching ECHO. Never edit history; never bundle; never correct a correction that is
already superseded by an earlier durable one. Non-authoritative hygiene is BATCHED
(msg_c76acff6); strict blocking is reserved for authority/effect boundaries.

## Duplicates

Same ID + same bytes = duplicate delivery: converge, repeat nothing. Same ID +
different bytes = quarantine both. Transport IDs (GitHub comment, chat position,
provider turn) are delivery evidence, never message identity.

## Boundary

This skill and linter are BOOTSTRAP tooling for the interim durable channels. The
native mailbox (Unit 2D-III+) replaces form-filling with generated envelopes; this
skill then teaches the semantics, not the typing. The implementation now lives
in runtime-owned Go `internal/tooling`; no implementation copy belongs in org.
This command update does not assert or activate pre-commit hook integration.
