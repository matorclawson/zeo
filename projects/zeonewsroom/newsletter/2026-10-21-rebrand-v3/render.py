"""Render the filled newsletter v2 locally with Jinja (HubL subset) for a static preview. Not HubSpot: a faithful stand-in for the tags used."""
import base64, json, os, re, sys, urllib.request
import jinja2

R = os.path.dirname(os.path.abspath(__file__))
W = json.load(open("/Volumes/ZeoWork/zeo-evidence/zeonewsroom/issue-draft/v15/create-v16.json"))["draft"]["content"]["widgets"]
LEAD = json.load(open(R + "/lead-article.json"))


def link(url):
    return {"url": {"type": "EXTERNAL", "href": url, "content_id": None}, "href": url, "type": "EXTERNAL", "open_in_new_tab": True, "no_follow": False}


DATA = {k: dict(v["body"]) for k, v in W.items() if k != "preheader"}
DATA["lead_article"] = {
    "eyebrow": LEAD["eyebrow"], "title": LEAD["title"], "standfirst": LEAD["standfirst"], "byline": LEAD["byline"],
    "image": {"src": LEAD["image"], "alt": LEAD["alt"]},
    "body": "".join(f"<p>{p}</p>" for p in LEAD["paragraphs"]),
    "takeaways_title": LEAD["takeaways_title"], "takeaways": [{"text": t} for t in LEAD["takeaways"]],
    "button_label": LEAD["button_label"], "button_link": link(LEAD["url"]),
}
# the sample email drops the guide card that the lead article already covers
DATA["updates_cards"]["cards"] = [c for c in DATA["updates_cards"]["cards"] if "sign-off-an-agent-action-register" not in c["button_link"]["href"]]
if os.environ.get("LEGACY"):  # saved values of the OLD modules: legacy card styles, circle images, href-only url objects, text-less logo_link object
    for i, c in enumerate(DATA["updates_cards"]["cards"]):
        c["card_style"] = ["purple", "lavender", "dark", "light"][i % 4]
        c["image_shape"] = "circle" if i == 0 else c.get("image_shape", "rounded")
        c["button_link"] = {"href": c["button_link"]["href"], "type": "EXTERNAL", "content_id": None}
    DATA["footer"]["logo_link"] = {"href": "https://rasa.com", "type": "EXTERNAL", "content_id": None}
    DATA["footer"]["logo_src"] = "https://rasa.community/newsletter/issue-1/rasa-logo-horizontal-cream.png"
    DATA["footer"]["socials"] = [{"alt": "LinkedIn", "icon_file": "", "link": {"href": "https://www.linkedin.com/company/rasa", "type": "EXTERNAL"}}]
    DATA["hero"]["logo_link"] = {"href": "https://rasa.com", "type": "EXTERNAL", "content_id": None}
SUFFIX = "legacy-" if os.environ.get("LEGACY") else ""
PRE = W["preheader"]["body"]["value"]

env = jinja2.Environment(autoescape=False, undefined=jinja2.ChainableUndefined, loader=jinja2.FileSystemLoader(R + "/rasa-newsletter-email/v2/modules"))


def render_module(name, path):
    tpl = env.get_template(path + ".module/module.html")
    return tpl.render(module=DATA.get(name, {}))


src = open(R + "/rasa-newsletter-email/v2/template/rasa-newsletter-v2.html").read()
src = re.sub(r"\{%\s*module\s+\"(\w+)\"\s+path=\"\.\./modules/([\w-]+)\"[^%]*%\}", lambda m: "{{ render_module('%s','%s') }}" % (m.group(1), m.group(2)), src, flags=re.S)
src = re.sub(r"\{%\s*text\s+\"preheader\"[^%]*%\}", "{{ preheader }}", src)
ctx = dict(render_module=render_module, preheader=PRE, content={"name": "Rasa newsletter, issue 1"}, unsubscribe_link="https://example.invalid/unsubscribe",
           view_as_page_url="https://example.invalid/view", site_settings={"company_name": "Rasa Technologies", "company_street_address_1": "Example street 1", "company_street_address_2": "",
           "company_city": "Berlin", "company_state": "", "company_zip": "10115", "company_country": "Germany"})
html = jinja2.Environment(autoescape=False, undefined=jinja2.ChainableUndefined).from_string(src).render(**ctx)
html = re.sub(r"<!--\s*(templateType|isAvailable|label)[\s\S]*?-->", "", html, count=1)
open(R + "/preview/" + SUFFIX + "filled.html", "w").write(html)


def fetch(url):
    f = R + "/cache/" + re.sub(r"[^A-Za-z0-9._-]", "_", url)
    if not os.path.exists(f):
        try:
            open(f, "wb").write(urllib.request.urlopen(url, timeout=20).read())
        except Exception as e:
            return None
    return f


def inline_images(h):
    def sub(m):
        url = m.group(2)
        f = fetch(url)
        if not f:
            return m.group(0)
        mime = "image/webp" if url.endswith(".webp") else "image/png" if url.endswith(".png") else "image/jpeg"
        return m.group(1) + "data:%s;base64,%s" % (mime, base64.b64encode(open(f, "rb").read()).decode())
    return re.sub(r'(src=")(https://[^"]+)', sub, h)


full = inline_images(html)
open(R + "/preview/" + SUFFIX + "desktop.html", "w").write(full)
phone = full.replace("@media only screen and (max-width:620px)", "@media all")
phone = phone.replace("<body", '<body data-phone="1"', 1)
open(R + "/preview/" + SUFFIX + "phone.html", "w").write(re.sub(r"(<body[^>]*>)", r'\1<div style="width:375px;margin:0 auto;overflow:hidden;">', phone, count=1).replace("</body>", "</div></body>"))
print("rendered", len(html), "bytes;", "images inlined:", full.count("data:image"))
