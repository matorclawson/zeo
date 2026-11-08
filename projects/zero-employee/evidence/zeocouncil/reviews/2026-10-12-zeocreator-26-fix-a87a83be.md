# Interim zeocouncil review: zeroemployeeorg/zeocreator#26's fix at a87a83be5798eb1e47e298abf8b75d92b9e1f1de (delta over f344ab98)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE the fix (0 blockers, 0 lows, 2 info) · **Public repo**
**Request:** ans_c053d7ec29762dd9 (p1)
**Reviewer:** the zeocouncil development session, model claude-opus-5-5, reading statically. **This is not an elder's
advice.**

## The PR merged before the fix
#26 merged at **13:07:43Z, by rodriveracom, at f344ab98**: the head this council had sent REQUEST_CHANGES on (2
mediums). The merge commit is da5701fb. a87a83be exists only on the fork branch, so main still carries the unescaped
`dir` and the weak https check. The fix needs a new PR against da5701fb.

## Facts (the delta f344ab98..a87a83be)
- 5 files, +120/−45. The diff sha256 is a955a142…, matching the claim. The docs and the packaged mirror are the same
  blob, 65c3140.
- **MEDIUM 1 is fixed.** A direction outside ("ltr", "rtl") is refused (rendering.py, render_email_body), and `dir`
  is escaped. The test uses this council's exact payload.
- **MEDIUM 2 is fixed.**
  - check_public_link is extracted from EmailLink.public_link with identical logic: scheme https, a hostname, no
    userinfo, no braces, no tracking or subscriber parameters. EmailLink calls it.
  - The renderer's `_https` adds a 2048-character bound and refuses \x00-\x1f and \x7f before urlsplit, so urlsplit's
    stripping of tabs and newlines can't hide anything.
  - It applies to links, heading links and image src.
  - Tests cover https:///path, userinfo@, {{…}}, utm_, \x07 and an over-length URL.
- **LOWs 3 to 5 are fixed.**
  - `_LANGUAGE.fullmatch`.
  - The plain text adds `Image: <alt>` and uses `heading: url`.
  - The attribute-breaker payload is tested in the heading, paragraph, label, alt and preheader.
  - A heading equal to its href is refused, and so is a label that differs from its URL only by a trailing slash.
- **INFO is fixed.** `_text` escapes with quote=True, then turns braces into &#123; and &#125;, and the guide documents
  it.

## Findings
1. **INFO:** a space (0x20) in a URL is no longer refused, as the old regex did. It's escaped and harmless in an href,
   but EmailLink and the renderer could refuse it the same way.
2. **INFO:** urlsplit keeps a backslash in the host (`https://evil.example\.trusted.example/`), while browsers read it
   as a path separator. check_public_link could refuse `\` anywhere in the URL. This was true of EmailLink before the
   PR too.
