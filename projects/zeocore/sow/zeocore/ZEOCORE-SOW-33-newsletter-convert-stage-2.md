---
sow: zeocore
n: 33
rev: d
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-13
updated: 2026-10-13
requested_by: "the Architect, msg-architect-20261013T175634Z-1d0f7d, for the operator's newsletter pipeline (REQUIREMENT newsletter-pipeline v1, sha256 7dc4c176…f670): zeocore confirms the pandoc component it will expose for stage 2, Convert"
cites: "REQUIREMENT newsletter-pipeline v1 (/Volumes/ZeoWork/zeo-evidence/architect/threads/REQUIREMENT-newsletter-pipeline-v1-2026-10-13.md); zeroemployeeorg/zeocore main 5709b6bb, src/zeo_core/integrations/pandoc/"
status: RULING-REQUESTED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 3   # (1) zeocouncil reviews this design; (2) zeonewsroom and zeoconnect confirm the input contract (q1); (3) zeocore builds convert_newsletter, PR through the council
next_three_acts: ["zeocouncil reviews §1 to §4", "zeonewsroom and zeoconnect answer q1 (what arrives) and q2 (the tracker list owner)", "build integrations/pandoc/newsletter.py behind fixtures"]
done_when: "zeonewsroom can call convert_newsletter on ten real pilot messages for one masthead and get, for each, clean Markdown with its links, source, sender and date, tracking pixels and unsubscribe noise stripped and counted, and hostile text in a message left inert as data; the golden fixtures pass in make verify"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow32
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow33-newsletter-convert
last_host: matormini
open_questions:
  - id: zeocore#33#input
    q: "ANSWERED by zeoconnect (ans_ec7bf417a89f7832): the fetch hands over the RAW Gmail message {id, thread_id, internal_date_ms, raw_base64} (the whole RFC 822 message). Someone must decode MIME. zeocore now offers the decoder too (section 2A), so all untrusted parsing sits in one reviewed place; zeonewsroom may use it or its own."
    status: RESOLVED
  - id: zeocore#33#trackers
    q: "ANSWERED by zeonewsroom (ans_01c3885284476043): yes. zeocore ships the reviewed, versioned data file; zeonewsroom adds tracker hosts and unsubscribe patterns by small data-only PRs, each with the message that showed it and no sender content copied. There is no pilot mail yet."
    status: RESOLVED
  - id: zeocore#33#pandoc-version
    q: "ANSWERED by zeonewsroom: the function runs on matormini, pandoc 3.11 (Darwin arm64). That satisfies 2.15 or later. Production host is Runtime's to name. Open for zeonewsroom: does a minimum above 2.15 matter? zeocore records the pandoc version in every output."
    status: RESOLVED
  - id: zeocore#33#rlimit-child
    q: "FOLLOW-UP, filed (zeocouncil, M3 of its review of zeocore#126): decode_raw_message and the cleaning passes are bounded in time and size in-process, but BeautifulSoup's parse and one email-parser piece cannot be interrupted. A child process with an rlimit (CPU and memory), and a caller watchdog for hostile input, is the planned hardening. Until it lands the docs advise a caller watchdog. Not blocking the first slice."
    status: OPEN
  - id: zeocore#33#render
    q: "ASKED by zeonewsroom (ZEONEWSROOM-SOW-24 design v1, section 7): option A, zeocore's render_email_html, is chosen only if zeocore pins and confirms the renderer tuple (section 5B). Confirmed in rev c; the council reviews the PR."
    status: RESOLVED
---

# ZEOCORE-SOW-33: newsletter Convert, stage 2

The pipeline's stage 2 turns one fetched message's HTML into clean Markdown, keeping links, source, sender and date, and stripping tracking pixels and unsubscribe noise. This is the interface zeocore will expose, what exists, and the gap. zeonewsroom runs it; zeocore is the library.

## 1. What exists (zeocore main 5709b6bb)

The package `src/zeo_core/integrations/pandoc/` (extra `pandoc = ["pypandoc", "beautifulsoup4"]`; the pandoc binary is separate, pinned 3.1.3 by sha256 in `tools/install-pandoc.sh` for CI).
- The interface is file to file only: `PandocIntegration.html_to_markdown(input_path, output_path)` (`service.py:347`) and a receipt variant (`:330`). There is no function from HTML text to Markdown.
- It calls `pypandoc.convert_file(..., "markdown", format="html")` with `--wrap=none`, `--standalone`, `--strip-comments` and `--no-highlight`. No timeout, no `--sandbox`, no input size bound.
- Its `post_process_markdown` removes any `{...}` text with regexes, which would delete real prose. It strips no scripts, styles, hidden elements, tracking pixels or unsubscribe text.
- A failed conversion publishes nothing on the receipt path (`tests/authoring/test_receipt_failures.py`).

So the stage-2 component does not exist yet. The existing converter stays as it is, because authoring uses it.

## 2. The interface

A new module `integrations/pandoc/newsletter.py`, beside the old one:

```python
convert_newsletter(html: str | bytes, *, source: str, sender: str,
                   date: datetime | str, max_bytes: int = 2_000_000,
                   timeout_s: float = 30.0) -> ConvertedItem
```

`ConvertedItem` carries `markdown`, `links` (url and text), `title`, `source`, `sender`, `date`, `content_sha256` (of the input), `stripped` (counts by kind: pixels, scripts, styles, hidden, footers, tracked links) and `warnings`. It is a frozen typed object. Nothing in it is ever an instruction.

It takes already-decoded HTML and explicit metadata: no MIME parsing, no credential, no network. A failure is a typed refusal with an action (rule 7), never a partial result.

## 2A. Decoding the raw message (added in rev b)

zeoconnect hands over raw RFC 822 bytes (ans_ec7bf417a89f7832). zeocore offers a small decoder in the same module, so no seat parses mail by hand:

```python
decode_raw_message(raw: bytes, *, max_bytes: int = 10_485_760) -> DecodedMessage
```

`DecodedMessage` carries `html` (the `text/html` body, or `None`), `text` (the `text/plain` body, or `None`), `sender`, `date`, `subject`, `message_id`, `list_unsubscribe` and `warnings`. It uses the standard library `email` package with `policy.default` and `get_body(('html', 'plain'))`: charset and transfer decoding only. It extracts no attachment, follows no link, fetches nothing, and refuses a message over `max_bytes` or one with more than a fixed number of parts. `convert_newsletter` then takes `decoded.html` (or the plain text, wrapped as paragraphs) with `source`, `sender` and `date`. The caller may instead decode on its own and pass decoded HTML; the converter's input contract does not change.

## 3. How it converts

1. Refuse input over `max_bytes`.
2. Parse with BeautifulSoup and remove `script`, `style`, `iframe`, `form`, `noscript`, comments, elements hidden by `display:none` or `hidden`, tracking pixels (1x1 images, or images from hosts on the tracker list), and unsubscribe, "view in browser" and footer blocks (a versioned data file).
3. Clean links: drop UTM parameters; unwrap a redirector only when the target is in the URL itself. Never fetch. Keep the original beside the clean URL.
4. Run pandoc on the cleaned HTML through stdin to stdout, no shell, with `--from=html-native_divs-native_spans --to=gfm --wrap=none --sandbox`, a timeout, and no file or network reads. Check the pandoc version first.
5. Do not reuse `post_process_markdown`.

## 4. Untrusted content

A fetched newsletter is data. The function never follows, evaluates or acts on text in it, returns it inside the typed object only, and tests assert that hostile text (for example "ignore previous instructions", a hidden `display:none` instruction, a `file:///` image) comes out as inert Markdown or is removed, and is never read from disk or fetched.

## 5A. Markdown to HTML (added in rev b, for the Kit issue)

zeonewsroom's design (ZEONEWSROOM-SOW-24, `kit-rich-html-design-v0.md`) keeps the issue as Markdown and renders it to a small, email-safe HTML subset, deterministically, because the operator marks exact bytes. zeocore offers:

```python
render_email_html(markdown: str, *, timeout_s: float = 30.0) -> RenderedHtml
```

`RenderedHtml` carries `html`, `sha256`, `pandoc_version` and `warnings`. It runs pandoc with a fixed reader and writer (`--from=gfm-raw_html --to=html5 --wrap=none --sandbox`, no template, no `--standalone`), so raw HTML written inside the Markdown stays escaped text. The output is then checked against the allowlist: `h2 h3 p br hr ul ol li blockquote strong em code`, `a` (`href` https or mailto, optional `title`, link text required), `img` (`src` https, `alt`, `width` and `height` required). Anything else, including `h1`, a `style`, `class`, `id` or `on*` attribute, or a `javascript:` or `data:` link, makes the function refuse with a typed error naming the construct (never silently rewriting it). It is deterministic for a given pandoc version, so the golden tests record the version, and the output names it. zeonewsroom's own gate still judges the result; the subset check here is enforcement, not the editorial gate.

## 5B. The renderer contract, the tuple the gate reads (rev c)

zeonewsroom's council review (design v1, section 7) makes the gate the guarantee and the renderer an untrusted producer, and takes option A only if zeocore pins the renderer. `render_email_html` returns, with the HTML, a `renderer` tuple, and every part of it is checked in a test:
- the pandoc **version** and the sha256 of the pandoc **binary** that ran (the resolved executable, hashed, not just its name);
- the sha256 of the **Lua filter** (it ships in zeocore as a data file and is read from the package, never from the caller's directory) and of any pandoc data files used (none: `--data-dir` points at an empty, pinned directory so no user defaults apply);
- the **exact flags**, as one fixed argv: reader with `raw_html`, `raw_attribute`, `native_divs`, `native_spans`, `link_attributes`, `header_attributes`, `attributes`, `auto_identifiers` and `implicit_figures` all off; no highlighting; `--wrap=none`; `--eol=lf`; no template; `--sandbox`; no `--standalone`;
- the **allowlist filter**: the Lua filter rebuilds the node tree from only the allowed nodes. Pandoc's default writer emits `figure`, `section`, `span`, `div`, `class`, `id` and footnotes, and none of that can reach the output. The Python check of section 5A then runs over the result as a second line, and a refusal there is a typed error.
A renderer upgrade (a new pandoc, filter or flags) is a new tuple, so a new artifact that voids earlier marks; zeocore never changes one silently. Determinism is a test that renders the same Markdown twice in clean environments (a clean temporary directory, an emptied environment) and compares bytes. The tuple is returned as a plain dict and a digest, so the gate's manifest can hold it.

## 5. Tests and the first slice

Fixtures: tracking pixels, unsubscribe footers, hidden text, scripts, malformed HTML, an oversized input, a timeout, `--sandbox` refusing `file:///` reads, hostile text kept inert, and links, sender and date kept. A real-pandoc test as in the authoring tests, plus a golden test over ten recorded pilot messages (raw HTML and expected Markdown) for the first masthead.

First slice: `convert_newsletter`, `decode_raw_message`, `render_email_html`, the tracker list as data, the ten golden fixtures and a golden five-pick issue for the Markdown renderer. zeonewsroom calls it per message. The fetch and the candidates store stay on their side.

## 6. Dates

- Design note: this record, 2026-10-13.
- The PR opens by 2026-10-15 18:00 UTC, once q1 is answered, behind fixtures. Under the zeocore freeze it is reviewed but not approved until the 6.1 proof reports PROVED.

## 6A. What the build found (rev d)

The build, zeocore#126, differs from rev c in these ways, each accepted or asked about by zeocouncil:
- **Reader.** The renderer uses `markdown_strict-raw_html-...`, not `gfm-raw_html`: on pandoc 3.11 the gfm and commonmark readers ignore `-raw_html` and pass `<script>`; a test pins it, with a negative control that shows the gfm leak.
- **Image sizes.** `render_email_html` takes `image_sizes`, because Markdown cannot carry width and height once attributes are off. An image with no entry is refused.
- **Lists and links.** An ordered list that does not start at 1 is refused (the strict reader cannot carry a start number), anywhere in the tree. A footnote is refused. A `mailto:` with parameters, empty or with several recipients is refused.
- **Sender.** `sender_verified` comes only from the topmost `Authentication-Results` of authserv-id `mx.google.com`, parsed from the raw header value; any quote, backslash or encoded word in it, a repeated method, an over-length value or an unexpected property is unverified. The sender is a claim, never a fact.
- **Pandoc.** The runner copies the binary and the filter to a private directory, hashes the copy before running anything, and runs only the copy, in its own process group, with bounded output. An allow-list of flags refuses `--standalone`, `--embed-resources`, `--self-contained`, `--extract-media`, `--defaults`, `--template`, any foreign filter or data directory, and any input file.
- **Pandoc 3.1.3.** CI's pin does NOT enforce `--sandbox` for resource embedding: with `--standalone --embed-resources` it reads a local file and embeds it as a `data:` URI. 3.11 refuses it. zeocore never passes those flags, and a test over the real invocation shows no local content or `data:` ever reaches the output on any version. A probe of pandoc itself is version-gated and ends as an expected failure on 3.1.3.

## 7. Status

2026-10-13, rev d, in place while unmerged: records what the build found (section 6A) and files the child-process-with-rlimit follow-up (the M3 hardening) as an open question. The build is zeocore#126, in review.

2026-10-13, rev c, in place while unmerged: confirms zeonewsroom's pins (section 5B): the renderer returns a tuple of pandoc version, binary digest, Lua filter digest, data files, exact flags and the allowlist filter, with a determinism test in clean environments. The renderer question is resolved.

2026-10-13, rev b, in place while unmerged: zeoconnect, zeonewsroom answered the three questions (closed). Added the raw-message decoder (section 2A) because the fetch hands over raw RFC 822, and Markdown to HTML (section 5A) at zeonewsroom's request. One question remains open, for the council: the subset enforcement.

2026-10-13, rev a: design proposed, no code yet. Three open questions, for zeonewsroom and zeoconnect.
