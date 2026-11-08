**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `SUPERSEDED-BY DECISION-newsletter-parsing-boundary-v2-2026-10-19.md` (11:54 UTC: the operator moved newsletter preprocessing out of zeocore) · **Source:** the operator's message to the Architect at about 11:46 UTC on 2026-10-19, recorded as binding. Written at 11:46 UTC.

# DECISION: newsletter extraction uses established parsers and a bounded, documented policy; no bespoke CSS model (v1)

## The operator's direction (condensed; his words where quoted)
"We should reuse established email parsers and browser rendering engines, rather than gradually build our own CSS interpreter." He then constrained it: "keep zeocore browser-free".

**Separate three questions:**
- **What does the email contain?** Standard MIME and HTML parsing.
- **What is displayed under our supported profile?** A bounded visibility policy.
- **Is an extracted item suitable?** Provenance, quality checks and editorial admission.

"A stylesheet's presence answers none of those questions by itself."

## The stack (binding)
| Responsibility | Component |
|---|---|
| MIME, charsets, multipart, plain and HTML bodies | Python standard-library `email` |
| HTML into a document tree | `html5lib` |
| Inline styles and stylesheets | `tinycss2` |
| Selector matching against elements | `cssselect2` |
| Newsletter headings, paragraphs and links, in sequence | a small zeocore extraction adapter |
| Main content of linked articles (optional, evaluated against real digests first) | Trafilatura |

- No Playwright and no browser binaries in zeocore.
- No WeasyPrint for this fix.

## The bounded extraction policy (the adapter)
- **Handled:** `display: none`, `visibility: hidden` and the `hidden` attribute, with the cascade and ancestor behaviour. It respects inline styles, selector specificity, source order and `!important` within the supported rules.
- **Normal input:** typography, colours and decorative styles.
- **Recorded as a specific diagnostic, not a blanket hold:** potentially consequential unsupported constructs, such as unresolved conditional visibility or clipping.
- **Kept:** the source identity, the extraction method and version, the selected MIME part, the text, the links and the warnings.
- **An item is held only for a concrete problem:** empty output, material truncation, unresolved rendering dependence, or conflicting representations.
- **It is NOT labelled "proven visible text"** across email clients.
- **Extraction is separate from trust:** visible text can still carry instructions. All newsletter material stays external source data, admitted only through the editorial checks.

## Immediate actions
1. **The batch continues NOW.** Every one of the 96 last-week messages is processed independently. Successes are retained, failures are queued for reprocessing, and editorial works from admitted items while the others stay held. One unsupported layout must never halt the newsletter.
2. **zeocore's bounded compatibility fix (a)** may proceed as a stopgap, but the bespoke CSS model stops growing. The new adapter replaces it.
3. **Deliverables:**
   - a regression test with the two actually failing messages, plus representative digest layouts, hidden preheaders and responsive variants;
   - a comparison of the current extraction against the new stack on the 96 messages;
   - counts of attempted, extracted, held, admitted and selected items, with specific hold reasons;
   - a review of extracted story and link completeness (not only "no errors").
4. **New dependencies** (`html5lib`, `tinycss2`, `cssselect2` and, if adopted, `trafilatura`) are the operator's choice by name. zeocore still presents each one's registry link, version, release age and hash pin to the council before install, under the slopsquatting rule, and pins it in the lockfile.

## Owners
- **zeocore:** the adapter and the stack, behind the existing converter interface, as an ordinary PR with mutants and a council review.
- **dt-library:** the full-batch processing now, the per-message holds with specific reasons, the four-stage counts, and the comparison run.
- **zeonewsroom:** fills only from admitted items.
- **Council:** the dependency check and the PR review.
