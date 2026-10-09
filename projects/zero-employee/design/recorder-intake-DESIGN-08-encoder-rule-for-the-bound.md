---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-09'
updated: '2026-10-09'
status: SUPERSEDED
decided_into: "recorder-intake-DESIGN-09-consolidated-v1.md"
supersedes: recorder-intake-DESIGN-07-bounded-responses-and-blob-length.md
requested_by: "zeomessenger (ans_4dd507cddc6cb1fa), measured: Go's default JSON encoder escapes &, < and > as six bytes each, so DESIGN-07 A11's 'at most twice' is false under it"
owner_seat: zeo-ledger
---

QUESTION: under which encoder does DESIGN-07's bound hold?

DECISION: responses are encoded with HTML escaping off.

APPROACHES:
- name: "A, keep the default encoder and accept a six-fold bound"
  evidence: "zeomessenger measured six bytes for each &, < and >, which would cut the admissible size by up to six times."
- name: "B, pin an encoder with SetEscapeHTML(false)"
  evidence: "Chosen. The worst expansion of an admitted string is then two times."

NOT DECIDING HERE: the consolidated text, which DESIGN-09 gives.


**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `SUPERSEDED-BY recorder-intake-DESIGN-09`, the consolidated text · **Spec:** `recorder-intake/v1` · **Supersedes:** DESIGN-07, which it incorporates

# DESIGN-08: the encoder rule that makes DESIGN-07's bound true

**This document is DESIGN-07** (incorporating DESIGN-06, -05, -04 and -03) **with one correction.**

## A13. How responses are encoded

**DESIGN-07 A11's proof ("at most twice its bytes") holds only under these rules.** zeomessenger measured that Go's
default `json.Marshal` escapes `&`, `<` and `>` to six bytes each, and ordinary Markdown is full of them. So:

1. **The Recorder encodes every JSON response with HTML escaping off** (in Go, an encoder with `SetEscapeHTML(false)`),
   and emits UTF-8 unescaped.
2. **Under that rule, the worst expansion of an admitted string is 2×:**
   - `"` and `\` each become 2 bytes;
   - U+2028 and U+2029, which Go always escapes, become 6 bytes for 3, also 2×;
   - every other admitted character stays as it is.

   DESIGN-07's bounds then hold as stated: a whole record under 8.2 MiB, a whole page at most 1 MiB.
3. **Messenger forwards the Recorder's bytes verbatim** and never decodes and re-encodes a response. A re-encoding
   could change the escaping and break the bound.
4. **The worst-case fixture** in DESIGN-07 adds a 4 MiB document of `&`, `<` and `>`. Its serialised record must stay
   under 8.2 MiB.

Everything else in DESIGN-07 stands.
