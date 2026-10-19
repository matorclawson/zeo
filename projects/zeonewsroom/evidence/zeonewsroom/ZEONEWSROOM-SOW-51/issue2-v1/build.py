"""Render issue.json to HTML and plain text. pipeline.py builds the EmailDraft."""

import hashlib
import json
import sys
from html import escape
from pathlib import Path


out = Path(sys.argv[1])
issue = json.loads((out / "issue.json").read_text())

FONT = "font-family:Georgia,'Times New Roman',serif;"
parts = [
    # The preheader: EmailDraft has no preview-text field, so it rides as hidden text.
    '<div style="display:none;max-height:0;overflow:hidden;mso-hide:all;">'
    f"{escape(issue['preheader'])}</div>",
    f'<p style="{FONT}font-size:17px;line-height:1.5;margin:0 0 24px;">'
    f"{escape(issue['intro'])}</p>",
]
lead = issue.get("lead")
if lead:
    # The lead long-read: a heading, paragraphs, and the sources it rests on as links.
    parts.append(
        f'<h2 style="{FONT}font-size:22px;line-height:1.3;margin:0 0 12px;">'
        f"{escape(lead['title'])}</h2>"
    )
    for paragraph in lead["paragraphs"]:
        parts.append(
            f'<p style="{FONT}font-size:17px;line-height:1.55;margin:0 0 16px;">'
            f"{escape(paragraph)}</p>"
        )
    links = " ".join(
        f'<a href="{escape(s["url"], quote=True)}" style="color:#aa1e54;">{escape(s["label"])}</a>'
        for s in lead["sources"]
    )
    parts.append(
        f'<p style="{FONT}font-size:15px;line-height:1.5;margin:0 0 8px;">Sources: {links}</p>'
    )
for item in issue["items"]:
    parts.append(
        f'<h2 style="{FONT}font-size:19px;line-height:1.3;margin:28px 0 8px;">'
        f'<a href="{escape(item["url"], quote=True)}" style="color:#aa1e54;">'
        f"{escape(item['title'])}</a></h2>"
        f'<p style="{FONT}font-size:16px;line-height:1.5;margin:0 0 8px;">'
        f"{escape(item['summary'])}</p>"
        f'<p style="{FONT}font-size:16px;line-height:1.5;margin:0;">'
        f"<strong>Check:</strong> {escape(item['check'])}</p>"
    )
parts.append(
    f'<p style="{FONT}font-size:16px;line-height:1.5;margin:32px 0 0;">'
    f"{escape(issue['closing'])} "
    f'<a href="{escape(issue["closing_url"], quote=True)}" style="color:#aa1e54;">'
    f"{escape(issue['closing_link_text'])}</a></p>"
)
html = '<div lang="en-GB" dir="ltr">\n' + "\n".join(parts) + "\n</div>\n"

lines = [issue["intro"], ""]
if lead:
    lines += [lead["title"], ""] + [p + "\n" for p in lead["paragraphs"]]
    lines += ["Sources: " + "; ".join(f"{x['label']} {x['url']}" for x in lead["sources"]), ""]
for item in issue["items"]:
    lines += [item["title"], item["summary"], f"Check: {item['check']}", item["url"], ""]
lines += [issue["closing"], issue["closing_url"]]
plain = "\n".join(lines) + "\n"

(out / "issue.html").write_text(html)
(out / "issue.txt").write_text(plain)

# email-draft.json is no longer written here: Newsroom's prepare_newsletter_draft
# (pipeline.py) is its only producer, so one payload exists (zeocouncil, SOW-15 LOW 2).
for name in ("issue.json", "issue.html", "issue.txt"):
    print(hashlib.sha256((out / name).read_bytes()).hexdigest(), name)
