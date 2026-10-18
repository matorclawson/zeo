# Kit rich-HTML body: design v2 (amendments to v1)

**Reads with:** design v1 (`kit-rich-html-design-v1.md`, sha256 `0363c3a9a3d57ba8...`), which stays unchanged. **v1 plus this document is the design;** where they differ, this one governs.
**Why:** the council's verdict on v1 (`ans_06344a7da03e0ef6`: approve in principle, 2 MEDIUM and 4 LOW before build), zeocore's pins (ZEOCORE-SOW-33 rev c section 5B) and zeoapp's two residual decisions (`ans_48623dbdd57a249b`).
**Status:** a design. Nothing is built, called or sent.

## 1. The digest check is mandatory (verdict, on H1)

The local recompute **must equal** `provider_content_digest`, and a mismatch is a **hard stop**, at the draft check and again at the send re-inspect. A match proves Kit stores exactly our gated bytes, so `include_content` becomes a **second check**, not something the design depends on.

Two digests, never confused:

| Digest | Over | Canonical form | Computed by |
|---|---|---|---|
| **provider digest** (Kit's, as zeoconnect reports it) | `{subject, content, preview_text}` as stored | `json.dumps(obj, sort_keys=True)`, default separators, **`ensure_ascii=True`** (LOW 1) | Newsroom recomputes it; zeoconnect's `inspect_draft` returns Kit's |
| **manifest digest** (ours) | the whole tuple manifest | RFC 8785 (JCS) through `zeo_creator`'s `canonical_digest` | Newsroom |

Fixtures: non-ASCII text, a character that JSON escapes, an emoji, and a string whose escaped and unescaped forms differ, each recomputed to the same provider digest.

## 2. One binding digest: the mark names the manifest's (MEDIUM 1)

If the mark named only the stored content, the sender, the audience and the template would be bound by nothing the human did. So **the ready mark names ONE digest: the manifest's.** This is written the same way in the design's sections on the mark (v1 sections 1, 3, 4 and 6).

- The manifest **gains the Kit draft id and the provider content digest**, which exist only after `create_draft`. So there are **two forms**: the **pre-draft manifest** (body, subject, preview text, sender, template, stable audience id, renderer identity, gate profile digest, picks) is what the **accept** names; the **final manifest** adds the Kit draft id and `provider_content_digest` and is what the **ready mark** names.
- **zeoconnect compares the whole final manifest at send:** the draft id, the provider digest, the audience, the template, the sender, and the mark's expiry and revocation.
- The manifest is read as a file. For a body given by path, the gate **hashes and gates the same buffer, read once** (LOW 2); better, the body travels **inline** in the manifest. The manifest's canonical JSON is RFC 8785.

## 3. The draft stays non-public and unscheduled (MEDIUM 2)

A Kit broadcast can carry `send_at` (scheduled) and a public or web-feed flag. A draft that has either, or that is edited in Kit to have either, is a send or a publication without the mark.

- **Creation:** `create_draft` sends `send_at: null` and `public: false`. (zeocore's `BroadcastDraft.to_api` already fixes both; a test pins it.)
- **Inspection:** the draft check and **the send re-inspect read `delivery_state`, `send_at` and `public`** and **refuse anything but an unscheduled non-public draft.**
- **Asked of zeoconnect:** that `inspect_draft` return `send_at` and `public` explicitly (it reports `delivery_state`, derived from them). If it cannot read them, that must be answered **before the slice**.
- **Fixture:** a draft that is scheduled, and one that is public, each refused at the check and at the send.
- With this the council agrees that the draft comes after the accept and before the ready.

## 4. The checks (LOW 3 and 4)

- **`mailto:`** refuses query parameters (`cc`, `bcc`, `body`, `subject`, or any `?`).
- **Link text that looks like a URL must have the same host as its `href`.** A link reading `https://example.com/jobs` that goes to another host is refused (a common phishing shape). Fixture.

## 5. The renderer: zeocore's pins are in (q51)

zeocore confirmed all of it (rev c section 5B): `render_email_html` returns a renderer tuple with the pandoc version and **the sha256 of the binary that actually ran**; the sha256 of the Lua filter (a zeocore package data file, never read from the caller's directory) and of any data files (none: an empty pinned `--data-dir`); the exact flags as one fixed argv (the reader's `raw_html`, `raw_attribute`, `native_divs`, `native_spans`, `link_attributes`, `header_attributes`, `attributes`, `auto_identifiers` and `implicit_figures` off, no highlighting, `--wrap=none`, `--eol=lf`, no template, `--sandbox`, no `--standalone`); and an **allowlist filter that rebuilds the node tree from only the allowed nodes**, so `figure`, `section`, `span`, `div`, `class`, `id` and footnotes cannot reach the output, with the Python subset check as a second line. The tuple comes back as a plain dict plus a digest for the manifest. The determinism test renders the same Markdown twice in clean environments. zeocore will prove the flags against real pandoc (the local 3.11 and CI's 3.1.3) and say beforehand if a flag differs across versions.

**So the council's condition for option A is met on paper**; the PR still has to prove it, and the council reviews it. **A renderer upgrade is a new tuple and voids marks.**

## 6. Two decisions carried openly (zeoapp's residuals)

These are **not** satisfied by this design; they are decisions with owners.

1. **The preview exclusions.** v1 excludes Kit's template wrapper, its link wrapping, its tracking pixel and any Kit-made plain-text part from the mark. **No operator ruling on that exclusion exists yet.** Until the operator rules (or the Architect on his behalf), and until an adopted disable-or-accept policy is pinned, the App claims no as-sent preview and enables no Ready from a body-only preview. Owner: **the operator through the Architect**; the question is stated for him in the slice-1 package.
2. **The effect race.** A Kit draft is mutable; even if the re-inspect and the send are one operation, there may be a bounded window in which an edit in Kit slips in. That is **not** the atomic, frozen-artifact effect of the joint note's section 4.3. It is carried as an explicit **reconciliation and decision of record** with the effect owner (zeoconnect) and the Architect: either the Broker can make inspect and send one atomic operation (asked of zeoconnect) or the residual risk is accepted in writing, with the semantics for a refused or uncertain send stated. The App's ordering confirmation is not its acceptance of the risk.

A manual, read-only Kit preview by the operator is an explicitly labelled **temporary** workflow, not the connected stage-6 preview, and the App never auto-opens Kit or borrows credentials.

## 7. What this changes in the earlier text

| v1 | v2 |
|---|---|
| the mark names the stored-content digest | the mark names the **final manifest** digest |
| `include_content` needed for the gate on stored bytes | the digest equality is the check; `include_content` is a second one |
| the draft is non-public | and unscheduled, checked at the draft and at send |
| the renderer waits for zeocore's pins | the pins are in; the PR proves them |
