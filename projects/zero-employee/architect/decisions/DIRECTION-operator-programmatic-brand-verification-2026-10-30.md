# Operator direction: brand and quality are verified by program, not by seats reading

**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

Recorded 2026-10-30T12:21Z by the Architect. Supersedes the 'visual pass side by side by the seat' part of DIRECTION-operator-brand-custodian-and-rasa-official-fonts-2026-10-30.md; dt-proofreader stays custodian. The operator, about 12:20Z, verbatim:

> "operator here, ok dt-proofreader handles it, but remember, it should be programmatic the verification. Perhaps the easiest thing is that for all our image content we have a library of templated for backgrounds, etc, and that we have a sidecar for each content piece in yaml markdown with an IR describing which background was used, which font was used, etc, and then there is a linter that checks all this? what i don't want is that this must be manually reviewed by the seat, we have had this repeatedly in the past, up to 4 seats each check a piece, and they all approve it, i look at it, and it looks awful either visually or content-wise or both"

## Design (Architect, from his words)
1. Template library per property: backgrounds, layouts, type slots, palette, logo placement. A human (the operator or the brand's own team) approves each template once; the approval and the template's hash are recorded. Text slots carry hard limits.
2. Sidecar beside every piece, YAML plus markdown, the IR: template id and hash, fonts by name and file hash, palette, each text block with its slot and size, sources. The RENDERER writes it, never a seat; a seat-written sidecar is only a claim.
3. Linter, exit code decides: schema; template approved and hash matches; fonts allowed for that property; re-rendering from the IR gives the same image hash, so the sidecar cannot lie about the picture; measured checks on the result: text inside its slot, no overflow, minimum size at phone width, contrast, margins; text rules from the property's style guide.
4. The linter is proved on real history: everything he or a brand team rejected must fail, everything approved must pass. Each new rejection adds a case and a rule.
5. A seat's 'approve' is not evidence of quality or brand. Seats build and fix; the linter gates; the human looks at what passed.
6. Content: the same shape: style guide mechanics, terminology, structure (intro, sign-off, one call to action), length limits, each number and quote matched against a saved copy of its source, persona id exists. What no program can judge (is it interesting) goes to the human and does not go to more seats.

## Limit, stated
The linter proves a piece is built from approved parts, within limits. It cannot prove it is beautiful or interesting. Taste moves to where a person decides once, on the templates, and the rejection corpus keeps closing the gap.
