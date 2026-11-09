sow: zeoapp-SOW-32

# Export text amendment v2: Council 6086 disposition

Council zc-zapp32-schema-6086-v1 / ans_ca4b1d36593af2c3 agrees the closed schema
and contract subject to A/B. Architect ans_2f91bdf9834f34f2 leaves order unchanged.
This additive draft supersedes the old text acceptance rule, not authoritative
stored feedback. Old drafts remain evidence. No source111 head changes.

A: all five text-pattern occurrences now refuse CR/U+000D and C1 U+0080-009F
as well as C0 except LF/TAB and DEL. The regex does not implement Unicode B.

B: propose fixed Unicode17.0.0 data, never host/runtime latest-Unicode tables:
https://www.unicode.org/Public/17.0.0/ucd/DerivedCoreProperties.txt
for Default_Ignorable_Code_Point, and
https://www.unicode.org/Public/17.0.0/ucd/extracted/DerivedGeneralCategory.txt
for Cn and Cs. Version directory confirmed through official ReadMe at
https://www.unicode.org/Public/17.0.0/ucd/ReadMe.txt .

Before implementation review, acquire exact official input bytes, record hashes
and license, generate a deterministic sorted/merged forbidden scalar-range table
from those exact named properties, and pin the generated table digest and Unicode
version in source. Table generation must check source version/property presence,
range ordering and scalar coverage. Missing/mismatched table refuses export;
no fallback to regex or host libraries. Input data/table generation and class
mutation tests have NOT RUN in this design amendment.

Reject every Default_Ignorable_Code_Point plus General_Category Cn and Cs and
the explicit control rule A. This covers bidi controls, zero-width ignorable
characters, FEFF, variation selectors and tags by data membership, not a hand
list. Apply to all text after strict JSON escape decoding and before display or
export; UTF8 decoding alone does not reject escaped surrogate values. No silent
normalization or removal. Preserve authoritative source feedback and return a
precise blocked-export explanation identifying the field/code point without
rendering the offending control. Export cannot claim complete when blocked.

Implementation tests must include membership and boundary vectors for each
property class, bidi embeddings/isolates, zero-widths, FEFF, BMP and supplementary
variation selectors/tags, Cn, Cs/escaped lone surrogate and surrogate pair parsing,
plus CR/C1; positives include LF/TAB, ordinary assigned Unicode letters and
non-ignorable combining marks. Valid surrogate pairs decode to their scalar
before membership checks. Default-ignorable emoji variation/joiner sequences
are rejected under the Council rule even if users expect them to render.
This narrower export acceptance is explicit; it is not a claim to prevent all
confusable glyphs, shaping differences or visual disagreement.

A future Unicode upgrade requires reviewed input/table hashes and migration
semantics; it must not silently relabel historical proof or alter stored text.
All byte bounds, parser checks, closed objects, reference/checkpoint checks,
no-truncation and advisory-only K1-K3 requirements remain unchanged.

Draft checks: JSON parse, exactly five corrected text patterns, exhaustive
0..159 control-rule truth-table check using Python regex as a design check,
not proof of the eventual JSON-schema engine or Unicode table implementation.
Native/app/property-table/integration tests remain NOT_RUN.
