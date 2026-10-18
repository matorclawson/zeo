# A rich-HTML body for Kit newsletters: design v1

**Replaces:** design v0 (`kit-rich-html-design-v0.md`, sha256 `5c85a9e2e77a53b9...`) and its addendum (`kit-rich-html-design-v1-addendum.md`, sha256 `258eb767293845ee...`). Both stay in the record unchanged.
**Why:** the council's design review of v0 (`ans_4c200e616de6baa8`, 3 HIGH, 5 MEDIUM, 5 LOW) and zeoapp's two ordering conditions (`ans_c3efb0d47f79b53c`). Every finding is answered in section 12.
**Status:** a design. Nothing is built, called or sent. No credential was read.
**Rulings behind it:** the Architect's q48 (a rich-HTML body for profrod's newsletter); SOW-21 section 4 (the ready mark, the effect owner acts on the marked artifact by digest, never a rebuild).

## 1. The guarantee is the gate, run on what Kit stores

The renderer is not the guarantee. **The gate is, and it runs on the bytes Kit stored**, not on the bytes we meant to send. The order is therefore:

1. render the issue's Markdown to HTML (section 7);
2. **gate** the HTML, the subject and the preview text (section 6);
3. **accept** (the operator's `accept` decision, section 3): the content may become a **non-public draft**;
4. `kit.newsletter.create_draft`;
5. `kit.newsletter.inspect_draft`: compare the digest Kit returns with the one Newsroom computes from what it sent (section 5);
6. **gate again on the stored bytes** (when Kit returns them: `include_content`, section 5);
7. the operator previews the stored draft and marks it **ready** (`authorize_publication`, section 3), and the mark names the digest of the stored bytes;
8. the send operation's owner re-inspects at send and refuses unless everything matches (section 4).

**Not covered, and said so (an explicit operator-decided exclusion):** Kit's template wrapper, its **link wrapping and click tracking, and its open-tracking pixel**, added at send time, are not part of the stored `content` and are not covered by the mark. The operator accepts that, or turns them off in Kit. The test send after the mark is a verification, not part of the mark.

## 2. The issue is Markdown; fetched HTML is never used

- The source is the Markdown the Desk holds in a typed revision: the issue's picks (each with its https link, source, sender, date and reason) and its prose.
- Fetched newsletters contribute **text only, through stage 2**. No fetched HTML, no fetched image URL, no fetched link wrapper reaches the body. Each pick links to its **unwrapped primary source**, taken from the stage-2 and stage-3 metadata.
- Markdown is itself an input that can carry raw HTML. The renderer contract (section 7) turns that off, and fetched text is escaped.

## 3. Two human acts, kept apart (this resolves an ordering problem)

The Desk already has two decisions, and a Kit draft is made after the first, not the second.

| Act | Desk decision | What it permits | What it is not |
|---|---|---|---|
| **Accept** the content | `accept` | creating a **non-public Kit draft** (`publication_authorization` stays `not_authorized`) | not a send, not a mark |
| **Ready** the stored draft | `authorize_publication` (the human final touch, SOW-21) | the send operation may act, **on this stored digest only** | not a send by itself |

Why two: the operator must see the stored draft **before** he marks it ready, and the draft must exist for that. So the draft is made after an accept and before the mark, and the mark names what the draft stores. Nothing is sent, aired or rendered final before the ready mark. A non-public draft is none of those.

**The preview before the first mark (zeoapp's condition 1).** The operator's test send is a verification **after** the ready mark, never the bootstrap preview that creates it. The preview before the first mark is the stored non-public draft: the stored `content`, subject and preview text (from `include_content`), shown in a provider-qualified preview. Until a connected preview exists in the App, the operator opens the non-public draft in Kit itself (a read-only act, no send). A body-only preview inside the App is labelled **incomplete** and cannot enable Ready. A test send that has not run is `NOT_RUN` and is never preview evidence.

## 4. The effect owner acts on the stored digest, and re-inspects (council H2)

- **The handoff posts frozen bytes.** It carries the content-addressed bytes the operator marked and **never calls the renderer**. `render_kit_html` runs before the accept, not at the handoff, and the render's output is stored in the revision with its digest.
- **The send operation's owner is zeoconnect** (stage 8, to be built; the Broker has no send operation today). It **re-inspects the draft at send** and refuses unless all of these match the marked tuple: the stored content digest, the audience, the template, the sender, and an unexpired, unrevoked mark covering the target.
- **The race between inspect and send is named, not hidden.** Kit's draft stays mutable until sent. The window is the time between zeoconnect's re-inspect and Kit accepting the send; it is bounded by doing the two in one operation, and an edit made in Kit inside that window is a known residual risk.
- **An edit made in Kit voids the mark.** The stored digest then differs from the marked one and the send refuses. Final touches go through the Desk, never in Kit.
- Fixtures (section 10) include an edit in Kit after the mark, a handoff that re-renders, and a mark presented for a different digest.

## 5. What Kit stores, and how exact bytes are checked

zeoconnect's answer, from its code and not yet from a live Kit call (`ans_49e45ba68d9d9282`): `inspect_draft` returns `provider_content_digest` (sha256 of `json.dumps({subject, content, preview_text}, sort_keys=True)` as Kit returned them, default separators), `provider_version`, `delivery_state`, and `matches_creation_content`; it does **not** return the HTML. It does not know whether Kit rewrites it. No plain-text part is visible.

- **Newsroom computes the same digest locally** from the `(subject, content, preview_text)` it sent and compares it with `provider_content_digest`. A match proves Kit stored exactly our bytes. A mismatch is a **stop**, not a repair.
- **Stored bytes are what gets gated** (council H1). The gate needs them, so this design **asks for `include_content` on `inspect_draft`** (bounded, read-only; zeoconnect offered to build it in its stage-7/8 PR). With it, step 6 gates Kit's stored HTML. Without it, the design relies on a digest match, which proves our bytes are stored but cannot show what Kit changed if it differs.
- **Questions still open for zeoconnect (q52, extended):** does Kit wrap lines or use quoted-printable; does Kit escape the preview text; does `inspect` expose a template version or digest (zeoconnect said the template is in the Broker's observation record but not in the answer); and is a Kit-made plain-text part a **second, ungated body**, which must be gated or excluded (an explicit exclusion if it cannot be read)?
- **The template is a mutable Kit object** (council M5). Bind its version or digest if `inspect` exposes one, and check it at send; if not, it is an **explicit exclusion** tied to q45, and the post-mark test send is how the operator sees the template. The template id alone never establishes as-sent equivalence (zeoapp's condition 2).

## 6. The gate: `gate email`

Verb: `zeo-newsroom gate email --manifest FILE --profile FILE|house`. It **reads the tuple manifest as a file**, never the subject or preview text from argv.

### The tuple manifest (council H3)

One canonical JSON file. The verdict names its digest and the SOW-21 mark maps onto it. Fields:

| Field | Meaning |
|---|---|
| `body` | the HTML (or its path and sha256) |
| `subject`, `preview_text` | exact text |
| `sender` | the sender address |
| `template` | the template id, and its version or digest if known, else the explicit exclusion |
| `audience` | a **stable segment or tag id**, never a name; membership changes are out of scope |
| `renderer` | identity: pandoc version and binary digest, the filter's digest, the data files' digest, the exact flags |
| `gate` | the gate-profile digest and the rules version |
| `picks` | each pick's https link, to check against the body |

### What it checks

**An email-only map. No global attributes.** It does not reuse `gate rendered`'s allowlist (council M1).

| Element | Allowed attributes |
|---|---|
| `h2`, `h3`, `p`, `br`, `hr`, `ul`, `ol`, `li`, `blockquote`, `strong`, `em`, `code` | none |
| `a` | `href` (required), `title` |
| `img` | `src`, `alt`, `width`, `height` (all required) |

No `id`, `class`, `style`, `title` on other tags, `role`, `lang`, `dir`, `aria-*`, `srcset`, `sizes`, `target`, `loading`, and **no `data-*`: always P0, and no profile may relax it** (council L3). A fenced code block is refused (there is no `pre`): only inline `code` (council L4).

**Links and images match positively.** After entity decoding and the removal of NUL and format characters, `a href` must match `https://` or, on `a` only, `mailto:`; `img src` must match `https://`. Refused: relative and protocol-relative URLs, `userinfo` in the URL, an IP literal in any form (dotted, decimal, hex, bracketed IPv6), a non-default port, `javascript:`, `data:` and everything else.

**Images are a tracking and IP-leak surface** (council M2). An image host that is not on an **owned, re-hosted list** is P0. No stage-2 image URL is ever carried over (an image copied from a subscriber newsletter can be personalised to the operator). A known ESP click host is P0 as a link. The owned list and the ESP click-host list are reviewed data files.

**Subject and preview text** (council M3): CR, LF and every other C0 control are refused (header injection); bidi and format (Cf) characters are **refused, not stripped**; the pattern checks run after NFKC and the Cf strip; the length unit is Unicode code points, with limits to be pinned in the data file (proposed: subject at most 90, preview at most 140); no forged `Re:` or `Fwd:`; the preview is not a copy of the subject. Whether Kit escapes the preview text is asked of zeoconnect.

**The checks `gate rendered` already has, each kept as its own `gate email` mutation and fixture:** the element stack and the well-formedness checks, the unfinished-tag check on the parser's leftover, quote-aware tag ends, the C0 control refusal, NFKC and format-character stripping before the text patterns.

**The picks.** Every pick in the typed revision has its https link, and that link **appears as an `href`** in the body (council L1). Alt and title text get the same format-character strip and pattern checks as visible text (L2). The verdict names the **gate-profile digest**; no profile may relax an email P0 (L3).

**The visible text** is checked against the operator's rejected patterns (process narration, self-justification) and the avoid-ai-writing pass.

## 7. The renderer, and q51

**The gate is the guarantee, never the renderer.** So the renderer is chosen for the smaller surface, and held to a contract.

**Contract** (council M4 and q51): the Markdown reader has `raw_html`, `raw_attribute`, `native_divs`, `native_spans` and generic attributes (`link_attributes`, `header_attributes`, `attributes`) **off**; `auto_identifiers`, `implicit_figures` and highlighting **off**; `--wrap=none`, `--eol=lf`, no template; fetched text is escaped; the output goes only through an **allowlist filter that rebuilds the nodes** and emits only the subset. Pandoc's writer by default emits `figure`, `section`, `span`, `div`, `class`, `id` and footnotes, so the filter must remove them, and anything outside the subset is a typed refusal.

**Option A** (zeocore's component, `render_email_html`, ZEOCORE-SOW-33 rev b section 5A) is **chosen only if zeocore pins and confirms**: the pandoc version and **binary digest**, the **Lua filter and data-file digests**, the exact flags above, all carried in the tuple manifest. zeocore has confirmed Markdown to HTML and the subset check; it has not yet confirmed those pins. **Asked of zeocore.** **Option B** (a small renderer over a pinned parser in Newsroom) has the smaller surface, and needs a new third-party parser, which needs the operator's agreement through the Architect.

Either way: a renderer or parser **upgrade is a new artifact** and voids marks, and **determinism is tested by rendering twice in clean environments**.

## 8. Interface changes in Newsroom (when approved)

- A typed newsletter revision that keeps the Markdown and the picks, so rendering is always from Markdown and never from stored HTML.
- `render_kit_html(revision, configuration)` runs **before the accept** and stores its output with the manifest; **the handoff never calls it**, and a P0 from the gate refuses the accept.
- The existing escaped-paragraph `render_kit_revision` stays for plain issues, so nothing that works today changes.
- `KitConfiguration` gains the stable audience id and the template binding.
- No credential, no provider call in a test.

## 9. The first slice

Prof Rod, if the Architect rules it (q49). One label, ten messages, one ranked list, one issue, **one non-public draft**, the operator's preview of the stored draft, the ready mark on its digest, then **the test send to the operator** (verification, after the mark). The slice's own draft is the proof of what Kit stores.

## 10. Fixtures and mutations

A golden five-pick issue that renders to fixed bytes; each refused construct once; a fetched string that tries to inject markup (it must come out as escaped text); a `javascript:` link; an image without `alt`; an image from a host off the owned list; an ESP click host; relative, protocol-relative, userinfo, IP-literal and non-default-port URLs; an unclosed tag; a quoted `>` in an attribute; a C0 control in the subject; a bidi character in the preview text; header injection by CR and LF; a fenced code block; a pick whose link is missing from the body; Kit returning a different digest; an edit in Kit after the mark; a handoff that re-renders; a mark for a different digest; two renders in clean environments giving the same bytes; and a mutation manifest like the gate's, with a mutation for each check.

## 11. What this design does not do

No send, no schedule, no list work, no fetching. It does not choose the template. It does not claim Kit's rendering equals ours: the template wrapper, link wrapping, tracking and any Kit-made plain-text part are excluded unless the operator or zeoconnect shows otherwise.

## 12. The council's findings, one by one

| Finding | Answer |
|---|---|
| H1 | §1 order; §5: gate on Kit's stored bytes via `include_content`; the exclusion of Kit's send-time wrapping and tracking stated |
| H2 | §4: the handoff posts frozen bytes; the send owner re-inspects; an edit in Kit voids the mark; the race named; fixtures |
| H3 | §6: one tuple manifest read as a file, with sender, renderer identity and the gate-profile digest; the verdict names its digest |
| M1 | §6: an email-only map, positive https, the refusals, each existing check its own mutation |
| M2 | §6: owned image host list, no stage-2 image URLs, primary-source links, ESP click hosts P0 |
| M3 | §6: C0, bidi and Cf refused in the subject and preview, patterns after NFKC, length unit |
| M4 | §7: the renderer contract |
| M5 | §5: template version or digest if exposed, else an explicit exclusion |
| L1 to L5 | §6, §5 |
| INFO | §6 (a stable audience id) |
| q51 | §7: the gate is the guarantee; A only with the pins; B otherwise |
| zeoapp 1 and 2 | §3 and §5 |
