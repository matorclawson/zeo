---
design: recorder-intake
sow: zeo-ledger
project: zero-employee
genre: design
created: '2026-10-10'
updated: '2026-10-10'
status: DECIDED
decided_into: "recorder-intake/v1, the contract rodriveracom/zeorecorder implements; the reader is zeorecorder PR 3"
supersedes: recorder-intake-DESIGN-15-closed-response-headers.md
requested_by: "the operator, 2026-10-10: the Recorder reads frontmatter with its own strict reader, not gopkg.in/yaml.v3; and ZEO-LEDGER's promise, made to zeomessenger after DESIGN-15, to state that the Recorder never answers 3xx"
owner_seat: zeo-ledger
evidence: projects/zero-employee/evidence/zeo-ledger/recorder-intake-DESIGN-16/fm-corpus-v1.out
---

QUESTION: which YAML does intake accept in a document's frontmatter, now that the Recorder takes no YAML library?

DECISION: a named subset of YAML 1.2 with the core schema, covering every header form in the legacy org repositories. Everything outside it is refused with its line, never guessed. Separately, the Recorder never answers 3xx.

APPROACHES:
- name: "A, gopkg.in/yaml.v3"
  evidence: "It reads any YAML. It was the dependency checkpoint the operator answered no to on 2026-10-10. Its original repository was archived in 2025. It also resolves more than the contract wants, for example duplicate keys, which yq built on it accepts silently."
- name: "B, the simplest subset: one-line scalars, block maps and lists"
  evidence: "Measured against the three legacy org repositories, that would refuse about 300 headers with block scalars, about 1,500 with values over several lines, and 187 JSON-shaped headers in org-profrod."
- name: "C, a subset sized to the measured corpus, refusing the rest"
  evidence: "Chosen. On 7,111 legacy headers it gives the same values as yq v4.53.3 on all but 11, which it refuses for real duplicate keys."

NOT DECIDING HERE: memory/v2's own field rules, such as which fields must be strings; or how the importer handles a refused legacy header, which the importer design decides.

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DECIDED`, in force as part of `recorder-intake/v1` · **Supersedes:** DESIGN-15, which it incorporates in full

# DESIGN-16: the frontmatter subset, and no redirects

**This is DESIGN-15 with two additions.**

## F1. The frontmatter block

**Where it is:** a first line of `---`, then the block, up to the next line that is `---` or `...`. Trailing spaces on
a fence line are allowed. A leading UTF-8 byte-order mark is skipped. A document with no opening fence has no
frontmatter. An opening fence with no closing one is refused as `frontmatter-unterminated`.

**Accepted:**
- block mappings, and block sequences, including a sequence written at its key's indentation and sequences of mappings;
- plain values continuing on deeper-indented lines, folded with spaces, with an empty line kept as a newline;
- single-quoted values (`''` is a quote) and double-quoted values with YAML's escapes (`\x`, `\u`, `\U` and the named
  ones), both folding over line breaks;
- literal `|` and folded `>` block scalars, with the chomping indicators `-` and `+` and an indentation indicator;
- flow sequences and mappings, nested and over several lines, with a trailing comma allowed;
- a block that is one flow mapping, as JSON-shaped headers are;
- comments, and CRLF line endings.

**Values follow YAML 1.2's core schema:**
- `null`, `~` and an empty value are null;
- `true` and `false` are booleans, and `yes` and `no` are strings;
- decimal, `0o` and `0x` integers, and decimal floats, are numbers;
- everything else is a string, dates included.

**Three cases stay strings,** because JSON cannot carry them: an integer too large for int64, infinity and NaN.

**Writers should quote** a value that looks like a number but is not one. A commit prefix such as `853600e0` is a float
under the core schema, in this reader and in every standard YAML library alike.

**The block must be a mapping.**

## F2. Refusals

| What | Reason |
|---|---|
| over 64 KiB, fences excluded | `frontmatter-too-large` |
| an anchor (`&`) or alias (`*`) | `frontmatter-alias` |
| nesting deeper than 8, the top-level mapping being depth 1 | `frontmatter-too-deep` |
| a key repeated in one mapping | `frontmatter-duplicate-key` |
| no closing fence | `frontmatter-unterminated` |
| a tag, a complex key (`?`), a directive, a tab used as indentation or after a sequence dash, a colon and space inside a plain value, text after a quoted or flow value, a block that is not a mapping, bytes that are not UTF-8, or a carriage return outside a line ending | `frontmatter-invalid` |

**Every refusal names the document line,** for example `frontmatter-duplicate-key: line 7: "project"`.

**The parsed copy is a convenience.** It is never authoritative over the stored bytes (DESIGN-09 section 6).

## F3. No redirects

**The Recorder never answers 3xx.** Every answer is one of the statuses named in DESIGN-09 to DESIGN-15. A proxy or
client treats any 3xx from the socket as a producer defect and does not follow it.

## Fixtures, added

- each accepted form in F1, with its parsed value;
- each refusal in F2, naming its line;
- a block at exactly 64 KiB accepted, and one byte over refused;
- every parsed value encodes as JSON.

## Unchanged

All of DESIGN-15 and the designs it incorporates.
