# Private copy reader — bounded Markdown increment

sow: zeoapp-SOW-34, Architect 0533 bound proofreader plan amendment

Product source349328edad454a352482a4a66df8581e4137c378 displays the immutable,
SHA-verified owner copy through an escaped DOM subset. Headings, paragraphs,
single-line ordered/unordered lists, strong/emphasis, code fences/inline code,
rules and labelled HTTPS links are rendered. HTML remains literal text. Image
syntax becomes an explicit HTTPS link; no image fetch or raw HTML parser runs.
Unsupported Markdown remains literal or within this documented subset; this is
not a complete CommonMark implementation. No new dependency was installed.

Source mapping uses raw LF-only Unicode codepoint offsets, not rendered text
search. Visible text fragments get exact marked offsets; formatting-only and
separator/escape spans retain original finding/range metadata on visible source
context. A wholly blank passage gets a labelled context target. Source content
and editorial decisions remain separate; showing a suggestion never edits copy.

The 10 Node controls include an independent review regression:
APP-READER-SOURCE-ANCHOR-GAP-01 found that an internal escape backslash or a blank
separator could have no Show-in-copy target in1ce. The repair covers those exact
ranges, a blank-only document, overlap and link/code delimiter contexts. Existing
Unicode, repeated-quote, malformed-anchor, hostile HTML/protocol and parser bounds
controls remain. Fresh26 Python backend/state controls and actual6a desktop/mobile
browser checks are requested in the same bounded light envelope; their results
must be read from actual receipts. Priorb918 browser PASS does not qualify349.

Synthetic session/ACL/in-memory store remain explicit test components. The App
production review factory/import/ACL provisioning, Connect identity-only client
adaptation, actual registration/custody and host installation are separate gaps.
No real signed-in production screen, phone/host, public-preview or whole App gate
acceptance is claimed by source/static checks.
