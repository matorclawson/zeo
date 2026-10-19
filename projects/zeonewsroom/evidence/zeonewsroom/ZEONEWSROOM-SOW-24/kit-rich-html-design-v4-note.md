# Kit rich-HTML body: design v4 note (2026-10-13)

**Reads with:** v1, v2 and the v3 note, all unchanged. v1 plus v2 plus v3 plus this note is the design. Nothing is built beyond the gate, nothing is sent, and no credential was read.
**Why:** the council's code review of `gate email` at 02d6dc35 (`ans_0e4a14d130a3e4c1`: 1 HIGH, 4 MEDIUM, 5 LOW), zeoconnect's finding that Kit renders Liquid in API broadcasts (`msg-zeoconnect-20261013T200530Z-42c2d1`), and the Architect's rule on it (`msg-architect-20261013T200716Z-444c49`).

## 1. Kit evaluates Liquid in API-created broadcasts, so the gate refuses it

zeoconnect reports, from Kit's documentation and **not yet from a draft**:

- **Content is evaluated at send.** Kit's create-a-broadcast API reference, https://developers.kit.com/api-reference/broadcasts/create-a-broadcast, says, of content on starting-point templates, to keep "the wrappers, images, inline styles and Liquid tags, including `{{ unsubscribe_url }}` and `{{ address }}`", and that without an unsubscribe link the broadcast cannot be sent. So content is Liquid-evaluated at send.
- **Subject lines are evaluated too.** Kit's Liquid FAQ, https://help.kit.com/en/articles/2502633-basic-email-personalization-with-liquid-faqs, lists filters as unsupported "in subject lines", so subjects are Liquid-evaluated. The API page gives no description for `subject` or `preview_text`, so the preview text is treated the same.

**The rule, as the Architect set it:**

- `{{` and `{%` (and `{#`) are **P0 in the body, in every `href`, in the subject and in the preview text** when they come from candidates or composition. This is what `gate email` does today.
- **The only Liquid allowed is a fixed, template-owned tag that Newsroom inserts itself** (`unsubscribe_url`, `address`), never anything taken from content.
- **`subscriber.*` never appears in any link.** A merge tag in a link would put each reader's address in a URL.

## 2. If the content must carry the unsubscribe tag, Newsroom adds a fixed footer after the gate

The design assumed the Kit template supplies the footer, the address and the unsubscribe link, and that our content is only the body. If instead the API's content must carry `{{ unsubscribe_url }}` and `{{ address }}`, the gate (which refuses all Liquid in what composition produces) would refuse the one thing the email needs.

**The way out, if it is needed:** the issue's content is gated **without** any Liquid; then Newsroom appends **one fixed, constant footer block** that holds exactly those two tags and nothing else. The footer is a constant in the code, reviewed once; it is part of the body's digest, so the operator's ready mark covers it; and a test pins that it contains only those two tags. Content can never reach it, so no fetched text can become Liquid.

**Open, with zeoconnect (asked):** whether Kit's template wraps our content with its own footer, or the content must carry the tags. A non-public draft answers it. Until it does, the gate refuses all Liquid and the footer is not built.

## 3. The host: refuse, don't decode (the council's HIGH on 02d6dc35)

The Architect's note asks to percent-decode and IDNA-map the host before the allowlist check. `gate email` does something stricter, and the reason matters: **it refuses a host that is not plain ASCII letters, digits and hyphens in labels** (a percent escape, a fullwidth digit, an ideographic dot all fail). A link in an issue comes from a pick's primary source, which is written once by a person or taken from a candidate's unwrapped link; an internationalised name is written in its punycode form. Refusing is safer than decoding, because a decoder that disagrees with a browser by one rule is the bypass the council found. If a legitimate pick needs a non-ASCII host, its punycode form is the input.

The same code now also refuses: a host whose last label is a number (decimal or `0x`) as an IPv4 address; a bracketed host; userinfo; a port other than 443; a backslash; and any zero-width, format or control character in a URL (a browser does not ignore them, so they are refused and not stripped).

## 4. What else the review changed

A link inside a link; link text compared with its host after normalisation; a `mailto:` that is exactly one plain address and must match its own text; bidi controls in the body (P0) and other format characters (reported); C1 controls and Unicode line breaks in the header; ASCII digits only in an image size; the manifest digest over the file; the verdict naming what is carried but not checked (renderer, template, sender, audience); and mutations for every guard the council listed.
