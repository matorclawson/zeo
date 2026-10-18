# Kit rich-HTML body: addendum to design v0 (2026-10-13, after zeoconnect's and zeocore's answers)

Design v0 (`kit-rich-html-design-v0.md`, sha256 `5c85a9e2e77a53b9...`, pin 65b7cb80) stays unchanged. This addendum records what the two owners answered and what follows.

## 1. The renderer (q51): option A is available, the council confirms

zeocore answered (ZEOCORE-SOW-33 rev b, section 5A, sha256 `e9aab3274851f3f9...`): `render_email_html(markdown)` returns `RenderedHtml(html, sha256, pandoc_version, warnings)`, using pandoc with a fixed reader and writer (`--from=gfm-raw_html --to=html5 --wrap=none --sandbox`, no template), so raw HTML written inside the Markdown stays escaped text. The output is then checked against exactly the subset in v0 section 4: `h2 h3 p br hr ul ol li blockquote strong em code`, `a` with https or mailto and link text, `img` with https `src`, `alt`, `width`, `height`. Anything else makes it refuse with a typed error naming the construct, never silently rewriting. It is deterministic per pandoc version and names the version. matormini has pandoc 3.11; no minimum above 2.15 is needed.

- **The subset in v0 section 4 is the source of truth.** zeocore enforces it; Newsroom's gate judges the result again, so the two checks stay independent.
- zeocore asks to be told if the image width and height rules or the https-only link rule change. They do not change in this addendum.
- This makes **option A** (zeocore's component) the recommendation with a named owner and an interface. It still needs the council's review of zeocore's PR (zeocore's date: by 2026-10-15 18:00 UTC). Option B (a pinned parser in Newsroom) is no longer needed unless the council rejects A.

## 2. What Kit stores, and how the exact bytes are checked (q52)

zeoconnect answered from the code, not yet from a live call:

- `inspect_draft` returns **no HTML**. It returns `provider_content_digest` (sha256 of `json.dumps({subject, content, preview_text}, sort_keys=True)` as Kit returned them), `provider_version`, `provider_result_digest`, `delivery_state` (`draft` while public is false and send_at is null), and **`matches_creation_content`**: true only if the digest of what Kit returned equals the digest recorded when `create_draft` ran.
- It is **not known whether Kit rewrites the HTML**. `matches_creation_content: false` means Kit changed the subject, content or preview text, but not what changed.
- **No plain-text part is visible.** The only way to see the email as delivered is the stage-8 test send to the operator.

Consequences for the design:

1. **Newsroom can check the exact bytes itself.** It knows the `(subject, content, preview_text)` it sent, so it computes the same digest locally and compares it with `provider_content_digest`. A match proves Kit stored exactly our bytes. The check needs no content to be returned.
2. **A mismatch is a stop, not a repair.** If Kit rewrote the HTML, the draft is not the artifact the operator marked ready, and the issue is not sent. To see what Kit changed, zeoconnect offers an `include_content` option on `inspect_draft` (bounded, read-only), which it will put in its stage-7/8 PR if asked. **Yes, asked**: it is the only way to learn whether the rewrite is harmless.
3. **The cheapest proof is the first slice's own draft**: one draft with the fixed HTML, a browser approval of the exact preview, then `inspect_draft` and `matches_creation_content`. It answers the normalisation question for that HTML before anything is sent.
4. **The as-sent preview for slice 1 is the operator's test send** (stage 8). Nothing in the App can show the email as delivered until a send operation exists.

## 3. Stage 1 (for the record)

zeoconnect says stage 1 is mostly built (`labels.list`, `messages.read_page`) and that the missing piece is the Google connection in WEB, which it has asked the council about. Its design is zeoconnect seat SOW 16 (branch `zeoconnect/seat-sow-16-newsletter-pipeline-20261013`, commit f9198080, not pushed); it will line it up against the program plan and answer by 2026-10-15.
