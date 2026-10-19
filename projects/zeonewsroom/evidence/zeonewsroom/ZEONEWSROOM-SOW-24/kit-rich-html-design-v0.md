# A rich-HTML body for Kit newsletters: design v0

**Ruling:** the Architect, 2026-10-13: profrod's newsletter gets a rich-HTML body (q48). Design it now; it goes to the council.
**Status:** a design. Nothing is built, called or sent. No credential was read.
**Owner:** zeonewsroom. **Consulted, not decided here:** zeoconnect (what Kit stores and returns), zeocore (the pandoc component), profrod-ops (the issue shape).

## 1. The problem

`kit_handoff.render_kit_revision` builds the draft's `content` from the revision's text: it splits on blank lines and wraps each part in an escaped `<p>`. Version 1 says so in its docstring: original rich HTML is not reused. So a Prof Rod issue today would have no links, no headings, no lists, no images and no structure. A curated issue of five picks, each with a reason and a primary-source link (profrod-ops's issue shape), cannot be written in it.

What the Kit side takes (zeocore's `BroadcastDraft`): a `subject`, a `content` string, a `preview_text`, a sender address, an `email_template_id` and an audience. The draft is never public and never scheduled by the draft operation. Sending is a separate operation (`SendBroadcast`) that needs the draft's digest, render evidence and an audience policy. **The Broker offers this seat only `kit.newsletter.create_draft` and `kit.newsletter.inspect_draft` today.**

## 2. What changes, in one sentence

The issue is kept as **Markdown** (what the operator edits, what the gate reads, what is attributed); a deterministic renderer turns it into a **small, email-safe HTML subset**; a gate judges that HTML; the exact HTML bytes are what the operator marks ready and what goes into `content`.

## 3. The source of truth is Markdown, never fetched HTML

- The issue's source is the Markdown the Desk holds in the revision (stage 5 composes it; the operator edits it in place, SOW-21).
- **Fetched newsletters never contribute HTML.** Stage 2 converts them to Markdown; stages 3 to 5 work on Markdown; only the final render produces HTML. So nothing a fetched email contains can reach the body as markup.
- Every pick carries its source link, sender and date, and a one-sentence reason (profrod-ops's contract). The renderer keeps them.

## 4. The HTML subset (the template supplies the look)

The body carries **structure only**; Kit's template (`email_template_id`) supplies fonts, colours, width, dark mode, header, footer and the unsubscribe link. We never write the unsubscribe link or the footer.

| Allowed | Notes |
|---|---|
| `h2`, `h3` | no `h1`: the subject is the title |
| `p`, `br`, `hr` | |
| `ul`, `ol`, `li` | |
| `blockquote` | for a quoted source line, with attribution in the next paragraph |
| `strong`, `em`, `code` | |
| `a href` | `https` only (`mailto:` allowed); link text required; `title` optional |
| `img src alt width height` | `https` absolute URL only; **`alt` required** (may be empty only for a decorative image); `width` and `height` required; no `data:` image; no 1-pixel image |

**Refused (P0):** `script`, `style`, `iframe`, `object`, `embed`, `form` and its controls, `svg`, `math`, `link`, `meta`, `base`, any `on*` attribute, any `style`, `class`, `id` or `data-*` attribute, `javascript:` and `data:` links, a link to a bare IP address, an unclosed or unmatched tag. **P1:** an `http` link, a link whose text is a bare URL (readable but ugly), an image from a host that is not on the issue's declared list.

This is the rendered-HTML allowlist (`gate rendered`) cut down for email: no tables, no `time`, no `details`, no layout. If a pick needs a table, it goes in as a list.

## 5. How the Markdown becomes HTML, and which renderer

The renderer must be **deterministic** (the same Markdown gives the same bytes, since the operator marks bytes) and **must not emit anything outside the subset**.

| Option | For | Against |
|---|---|---|
| A. zeocore's pandoc component, Markdown to HTML with a fixed writer and a filter to the subset | one component for both directions; stage 2 already needs pandoc | not yet confirmed to expose Markdown-to-HTML; the filter is more to review |
| B. a small renderer in Newsroom over a pinned parser | no new component, easy to hold to the subset | a new dependency; parser upgrades change bytes |

**Recommendation: A, if zeocore confirms it (asked with stage 2).** Pandoc's output is then passed through the gate; anything outside the subset fails the gate instead of being trusted to the writer. Fall back to B, in its own PR, if A isn't available by the time the build starts. This is the council's decision (q51).

## 6. The gate judges the HTML

A new verb, `zeo-newsroom gate email --body FILE --subject TEXT --preview TEXT --profile FILE|house`, built on the same parts as `gate rendered`: the element stack, the well-formedness checks, the link rules, the control-character and charset rules where they apply, and the rejected-pattern check on the visible text. It checks:

- the subset above, with its P0 and P1 rules;
- the visible text against the operator's rejected patterns (process narration, self-justification) and the avoid-ai-writing pass;
- the subject (length, no `Re:` or `Fwd:` forged prefix, no all-caps urgency) and the preview text (length, not a repeat of the subject);
- that **every pick has a link** and each link is on the `https` allowlist;
- that no link is a known tracking redirect of someone else's email (a fetched mail's tracking URL must not be republished: the pick must link its primary source).

The verdict names the body's sha256, which is the artifact the operator marks ready.

## 7. The exact bytes, and the check after Kit stores them

- The artifact is `(body bytes, subject, preview text, template id, audience reference)`. The ready mark binds the digest of all of them (SOW-21).
- The draft is created with `kit.newsletter.create_draft`; then `kit.newsletter.inspect_draft` reads back what Kit stored. **Open question for zeoconnect: does Kit normalise the HTML it stores, and what does inspect return?** If Kit rewrites it, the check compares after a documented normalisation; if it doesn't, the bytes must match exactly.
- **The operator must see it as it will be sent.** Kit wraps the body in the template, so our own preview is only the body. The honest first slice has the operator's **test send** (stage 8) as the as-sent preview; until a send operation exists, the operator opens the draft in Kit. The newsletter "as sent" preview inside zeoapp is slice 2 (q45).

## 8. Interface changes in Newsroom (when the design is approved)

- A typed revision content for a newsletter that keeps the Markdown and the picks, so `render_kit_revision` renders from Markdown and never from a stored HTML string.
- `render_kit_html(revision, configuration)`: Markdown to the subset, through the chosen renderer, then the gate; **a P0 refuses the handoff**.
- The existing `render_kit_revision` (escaped paragraphs) stays for plain-text issues, so nothing that works today changes.
- `KitConfiguration` is unchanged: connection, audience, template.
- No credential, no provider call in a test.

## 9. Tests and fixtures

A golden issue (five picks) that renders to fixed bytes; every refused construct above, one case each; a fetched-email string that tries to inject markup (it must come out escaped text); a Markdown link to `javascript:`; an image without `alt`; an unclosed tag; a 1-pixel image; a body that is the same after a re-render (determinism); and a mutation manifest like the gate's.

## 10. What this design does not do

No send and no schedule. No list work. No fetching. It does not decide the template (profrod-ops and the operator choose it in Kit), and it does not claim Kit's rendering equals ours.

## 11. Questions

1. **q51, for the council:** pandoc through zeocore (A, recommended) or a pinned parser in Newsroom (B).
2. **For zeoconnect:** what does Kit store and what does `inspect_draft` return (normalised or exact)? Does Kit make its own plain-text part?
3. **For profrod-ops and the operator:** which template, and is a plain headline-and-list shape acceptable for slice 1 with the template providing the look?
