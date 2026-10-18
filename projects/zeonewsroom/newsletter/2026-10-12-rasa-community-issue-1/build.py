"""Render issue.json to HTML and plain text, and validate zeocore's EmailDraft shape."""

import hashlib
import json
import sys
from html import escape
from pathlib import Path

from zeo_core.integrations.hubspot.models import EmailDraft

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
for item in issue["items"]:
    lines += [item["title"], item["summary"], f"Check: {item['check']}", item["url"], ""]
lines += [issue["closing"], issue["closing_url"]]
plain = "\n".join(lines) + "\n"

(out / "issue.html").write_text(html)
(out / "issue.txt").write_text(plain)

# Every value marked PLACEHOLDER is HubSpot's or the operator's to supply.
draft = EmailDraft.model_validate(
    {
        "name": f"rasa.community newsletter {issue['issue']} (operator test)",
        "subject": issue["subject"],
        "content": {
            "template_path": "PLACEHOLDER: the qualified template path",
            "plain_text": plain,
            "widgets": {"PLACEHOLDER_rich_text_module": {"body": {"html": html}}},
        },
        "from_name": "rasa.community",
        "from_email": "PLACEHOLDER-reply-to@zeo.ac",
        "subscription_id": "PLACEHOLDER-subscription-id",
        "office_location_id": "PLACEHOLDER-office-location-id",
        "audience": {"list_ids": ["PLACEHOLDER-operator-test-list-id"]},
        "kind": "newsletter",
    }
)
draft.audience.require_recipients()
data = draft.model_dump(mode="json")
(out / "email-draft.json").write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n")
args = {"draft": data}
size = len(json.dumps(args, ensure_ascii=False).encode())
assert size <= 60_000, size
for name in ("issue.json", "issue.html", "issue.txt", "email-draft.json"):
    print(hashlib.sha256((out / name).read_bytes()).hexdigest(), name)
print("create_draft arguments bytes:", size)
