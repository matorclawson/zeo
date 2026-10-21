"""Generate the Rasa newsletter v2 modules (HubL/Jinja-compatible) from the RasaHQ/brand tokens (a3b78c78).

Each module folder: module.html, module.css, fields.json, meta.json. Field NAMES match the existing emails' saved values
(read through ZEOconnect) so existing drafts keep working. Colours are literal HEX (email clients ignore CSS variables).
"""
import json, os

INK, CREAM, BRIGHT, CARD, CARD2, BORDER, MUTED, SUBTLE = "#181210", "#FAF6F0", "#FFFBF5", "#F3EEE7", "#EDE8E0", "#C8C0B6", "#524A43", "#696157"
LINK, PINK, PINK200, PINKSOFT = "#AA1E54", "#E85A91", "#F6BDD3", "#FCE7EF"
SANS = "'STK Bureau Sans',Arial,Helvetica,sans-serif"
SERIF = "'STK Bureau Serif',Georgia,'Times New Roman',serif"
MONO = "'STK Bureau Sans Mono','Courier New',Courier,monospace"

BTN = """{# bulletproof button: table cell + anchor for every client, VML round-rect for Outlook desktop. args: label, url, bg, fg, border #}
{% macro button(label, url, bg, fg, border, new_tab) %}
<table role="presentation" cellpadding="0" cellspacing="0" border="0" style="border-collapse:separate;">
  <tr>
    <td align="center" bgcolor="{{ bg }}" style="background-color:{{ bg }};border:1px solid {{ border }};border-radius:4px;mso-padding-alt:14px 28px;">
      <!--[if mso]><v:roundrect xmlns:v="urn:schemas-microsoft-com:vml" xmlns:w="urn:schemas-microsoft-com:office:word" href="{{ url }}" style="height:48px;v-text-anchor:middle;width:{{ 200 if (label|length) * 9 + 64 < 200 else (label|length) * 9 + 64 }}px;" arcsize="8%" strokecolor="{{ border }}" fillcolor="{{ bg }}"><w:anchorlock/><center style="color:{{ fg }};font-family:Arial,Helvetica,sans-serif;font-size:16px;font-weight:bold;">{{ label }}</center></v:roundrect><![endif]-->
      <!--[if !mso]><!-- --><a class="btn" href="{{ url }}"{% if new_tab %} target="_blank"{% endif %} style="display:inline-block;padding:14px 28px;font-family:{{ sans }};font-size:16px;line-height:20px;font-weight:bold;color:{{ fg }};text-decoration:none;">{{ label }}</a><!--<![endif]-->
    </td>
  </tr>
</table>
{% endmacro %}
""".replace("{{ sans }}", SANS)


def field(name, label, type_, default=None, **kw):
    f = {"name": name, "label": label, "type": type_}
    if default is not None:
        f["default"] = default
    f.update(kw)
    return f


LINKDEF = {"url": {"type": "EXTERNAL", "href": "", "content_id": None}, "open_in_new_tab": True, "no_follow": False}
URLDEF = {"type": "EXTERNAL", "href": "", "content_id": None}
MODULES = {}

# ---------------------------------------------------------------- hero
MODULES["rasa-email-hero"] = dict(
    label="Rasa email hero (ink, cream logo, serif title)",
    fields=[
        field("logo_src", "Logo URL (cream PNG on ink)", "text", ""),
        field("logo_link", "Logo link", "url", {"type": "EXTERNAL", "href": "https://rasa.com", "content_id": None}),
        field("logo_width", "Logo width (px)", "number", 160),
        field("issue_label", "Issue label", "text", ""),
        field("title", "Title", "text", ""),
        field("subtitle", "Subtitle", "text", ""),
        field("intro", "Intro (rich text)", "richtext", ""),
        field("signoff", "Sign-off (optional)", "text", ""),
    ],
    css="",
    html=f"""{{# RASA EMAIL HERO: ink background, cream logo and text, serif title (brand a3b78c78). Inline styles only. #}}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="{INK}" style="border-collapse:collapse;background-color:{INK};">
  <tr><td class="gutter" style="padding:40px 24px 8px 24px;">
    {{% set lh = (module['logo_link']['url']['href'] if module['logo_link'] and module['logo_link']['url'] else (module['logo_link']['href'] if module['logo_link'] else '')) or 'https://rasa.com' %}}{{% if module['logo_src'] %}}<a href="{{{{ lh }}}}" style="text-decoration:none;"><img src="{{{{ module['logo_src'] }}}}" alt="Rasa" width="{{{{ module['logo_width'] or 160 }}}}" style="display:block;width:{{{{ module['logo_width'] or 160 }}}}px;max-width:100%;height:auto;border:0;"></a>{{% else %}}<span style="font-family:{SERIF};font-size:28px;color:{BRIGHT};">Rasa</span>{{% endif %}}
  </td></tr>
  <tr><td class="gutter" style="padding:48px 24px 0 24px;">
    {{% if module['issue_label'] %}}<div style="font-family:{MONO};font-size:12px;line-height:16px;letter-spacing:1px;text-transform:uppercase;color:{PINK200};">{{{{ module['issue_label'] }}}}</div>{{% endif %}}
  </td></tr>
  <tr><td class="gutter" style="padding:16px 24px 0 24px;">
    <h1 class="h1" style="margin:0;font-family:{SERIF};font-size:52px;line-height:56px;font-weight:400;letter-spacing:-1px;color:{BRIGHT};">{{{{ module['title'] }}}}</h1>
  </td></tr>
  {{% if module['subtitle'] %}}<tr><td class="gutter" style="padding:20px 24px 0 24px;"><div class="lede" style="font-family:{SANS};font-size:20px;line-height:28px;color:{BRIGHT};">{{{{ module['subtitle'] }}}}</div></td></tr>{{% endif %}}
  {{% if module['intro'] %}}<tr><td class="gutter rt rt-invert" style="padding:16px 24px 0 24px;font-family:{SANS};font-size:16px;line-height:24px;color:{BORDER};">{{{{ module['intro'] }}}}</td></tr>{{% endif %}}
  {{% if module['signoff'] %}}<tr><td class="gutter" style="padding:16px 24px 0 24px;font-family:{MONO};font-size:12px;line-height:16px;color:{BORDER};">{{{{ module['signoff'] }}}}</td></tr>{{% endif %}}
  <tr><td height="48" style="height:48px;line-height:48px;font-size:0;">&nbsp;</td></tr>
</table>
""",
)

# ---------------------------------------------------------------- section header
MODULES["rasa-email-section-header"] = dict(
    label="Rasa email section header (mono eyebrow, serif heading)",
    fields=[
        field("eyebrow", "Eyebrow", "text", ""),
        field("heading", "Heading", "text", ""),
        field("theme", "Theme", "choice", "light", choices=[["light", "Light"], ["dark", "Dark"]]),
    ],
    css="",
    html=f"""{{# RASA EMAIL SECTION HEADER: light = ink title + taupe-700 label; dark = cream on ink. #}}
{{% set dark = (module['theme'] == 'dark') %}}
{{% if module['eyebrow'] or module['heading'] %}}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-collapse:collapse;">
  {{% if module['eyebrow'] %}}<tr><td class="gutter" style="padding:0 24px 12px 24px;font-family:{MONO};font-size:12px;line-height:16px;letter-spacing:1px;text-transform:uppercase;color:{{{{ '{PINK200}' if dark else '{MUTED}' }}}};">{{{{ module['eyebrow'] }}}}</td></tr>{{% endif %}}
  {{% if module['heading'] %}}<tr><td class="gutter" style="padding:0 24px;"><h2 class="h2" style="margin:0;font-family:{SERIF};font-size:40px;line-height:44px;font-weight:400;letter-spacing:-.4px;color:{{{{ '{BRIGHT}' if dark else '{INK}' }}}};">{{{{ module['heading'] }}}}</h2></td></tr>{{% endif %}}
</table>
{{% endif %}}
""",
)

# ---------------------------------------------------------------- cards
MODULES["rasa-email-content-cards"] = dict(
    label="Rasa email content cards (bright panel, serif title, ink button)",
    fields=[
        field("button_gradient", "Button gradient (leave empty: solid ink)", "text", ""),
        field("cards", "Cards", "group", [], occurrence={"min": 0, "max": 12, "sorting_label_field": "headline"}, children=[
            field("headline", "Headline", "text", ""),
            field("body_copy", "Body copy (rich text)", "richtext", ""),
            field("image", "Image", "image", {"src": "", "alt": "", "loading": "lazy"}),
            field("image_shape", "Image shape", "choice", "rounded", choices=[["rounded", "Rounded"], ["square", "Square"], ["circle", "Circle"]]),
            field("card_style", "Card style", "choice", "light", choices=[["light", "Bright panel"], ["feature", "Ink feature"], ["dark", "Ink feature (legacy dark)"], ["purple", "Ink feature (legacy purple)"], ["lavender", "Taupe panel (legacy lavender)"]]),
            field("button_label", "Button label", "text", ""),
            field("button_link", "Button link", "url", URLDEF),
        ]),
    ],
    css="",
    html=BTN + f"""{{# RASA EMAIL CONTENT CARDS: bright cream panel, 16px radius, serif 28/32 title, solid ink button (no gradient, no image/VML background). #}}
{{% for card in module['cards'] %}}
{{% set feature = card['card_style'] in ['feature', 'dark', 'purple'] %}}
{{% set soft = (card['card_style'] == 'lavender') %}}
{{% set href = (card['button_link']['url']['href'] if card['button_link'] and card['button_link']['url'] else (card['button_link']['href'] if card['button_link'] else '')) %}}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-collapse:separate;margin:0 0 20px 0;">
  <tr><td class="gutter" style="padding:0 24px;">
    <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="{{{{ '{INK}' if feature else ('{CARD}' if soft else '{BRIGHT}') }}}}" style="border-collapse:separate;background-color:{{{{ '{INK}' if feature else ('{CARD}' if soft else '{BRIGHT}') }}}};border:1px solid {{{{ '{INK}' if feature else '{CARD2}' }}}};border-radius:16px;">
      <tr><td class="card-pad" style="padding:24px;">
        {{% if card['image'] and card['image']['src'] %}}{{% if card['image_shape'] == 'circle' %}}<img src="{{{{ card['image']['src'] }}}}" alt="{{{{ card['image']['alt'] }}}}" width="160" height="160" style="display:block;width:160px;max-width:100%;height:160px;border:0;border-radius:80px;margin:0 0 20px 0;">{{% else %}}<img src="{{{{ card['image']['src'] }}}}" alt="{{{{ card['image']['alt'] }}}}" width="504" style="display:block;width:100%;max-width:504px;height:auto;border:0;border-radius:{{{{ '0' if card['image_shape'] == 'square' else '12px' }}}};margin:0 0 20px 0;">{{% endif %}}{{% endif %}}
        <h3 class="h3" style="margin:0 0 12px 0;font-family:{SERIF};font-size:28px;line-height:32px;font-weight:400;color:{{{{ '{BRIGHT}' if feature else '{INK}' }}}};">{{{{ card['headline'] }}}}</h3>
        <div class="rt{{{{ ' rt-invert' if feature else '' }}}}" style="font-family:{SANS};font-size:16px;line-height:24px;color:{{{{ '{BORDER}' if feature else '{INK}' }}}};">{{{{ card['body_copy'] }}}}</div>
        {{% if card['button_label'] and href %}}<div style="padding-top:20px;">{{{{ button(card['button_label'], href, '{PINK}' if feature else '{INK}', '{INK}' if feature else '{BRIGHT}', '{PINK}' if feature else '{INK}', card['button_link']['open_in_new_tab']) }}}}</div>{{% endif %}}
      </td></tr>
    </table>
  </td></tr>
</table>
{{% endfor %}}
""",
)

# ---------------------------------------------------------------- insight list
MODULES["rasa-email-insight-list"] = dict(
    label="Rasa email insight list (numbered, serif h3, taupe dividers)",
    fields=[
        field("items", "Items", "group", [], occurrence={"min": 0, "max": 12, "sorting_label_field": "headline"}, children=[
            field("headline", "Headline", "text", ""),
            field("body_copy", "Body copy (rich text)", "richtext", ""),
            field("link_label", "Link label (optional)", "text", ""),
            field("link_url", "Link URL (optional)", "url", URLDEF),
        ]),
    ],
    css="",
    html=f"""{{# RASA EMAIL INSIGHT LIST: mono index, serif h3 22/28, ink text, dark-pink underlined links, taupe-300 dividers. #}}
{{% for item in module['items'] %}}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-collapse:collapse;">
  <tr><td class="gutter" style="padding:0 24px;"><table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-collapse:collapse;border-top:1px solid {BORDER};">
    <tr>
      <td width="44" valign="top" style="width:44px;padding:20px 0;font-family:{MONO};font-size:12px;line-height:28px;color:{MUTED};">{{{{ '0' if loop.index < 10 else '' }}}}{{{{ loop.index }}}}</td>
      <td valign="top" style="padding:20px 0;">
        <h3 class="h3" style="margin:0 0 8px 0;font-family:{SERIF};font-size:22px;line-height:28px;font-weight:400;color:{INK};">{{{{ item['headline'] }}}}</h3>
        <div class="rt" style="font-family:{SANS};font-size:16px;line-height:24px;color:{INK};">{{{{ item['body_copy'] }}}}</div>
        {{% if item['link_label'] %}}{{% set lhref = (item['link_url']['url']['href'] if item['link_url'] and item['link_url']['url'] else (item['link_url']['href'] if item['link_url'] else '')) %}}{{% if lhref %}}<div style="padding-top:12px;font-family:{SANS};font-size:16px;line-height:24px;"><a href="{{{{ lhref }}}}" style="color:{LINK};font-weight:bold;text-decoration:underline;">{{{{ item['link_label'] }}}}</a><span style="color:{LINK};">&nbsp;&rarr;</span></div>{{% endif %}}{{% endif %}}
      </td>
    </tr>
  </table></td></tr>
</table>
{{% endfor %}}
""",
)

# ---------------------------------------------------------------- CTA band
MODULES["rasa-email-cta-band"] = dict(
    label="Rasa email CTA band (ink, cream text, pink button with ink label)",
    fields=[
        field("heading", "Heading", "text", ""),
        field("subheading", "Subheading", "text", ""),
        field("button_label", "Button label", "text", ""),
        field("button_link", "Button link", "url", URLDEF),
    ],
    css="",
    html=BTN + f"""{{# RASA EMAIL CTA BAND: ink background, cream serif heading, pink button with ink label (brand a3b78c78 pink button). #}}
{{% set href = (module['button_link']['url']['href'] if module['button_link'] and module['button_link']['url'] else (module['button_link']['href'] if module['button_link'] else '')) %}}
{{% if module['heading'] or href %}}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="{INK}" style="border-collapse:collapse;background-color:{INK};">
  <tr><td class="gutter" style="padding:64px 24px 0 24px;"><h2 class="h2" style="margin:0;font-family:{SERIF};font-size:40px;line-height:44px;font-weight:400;letter-spacing:-.4px;color:{BRIGHT};">{{{{ module['heading'] }}}}</h2></td></tr>
  {{% if module['subheading'] %}}<tr><td class="gutter" style="padding:16px 24px 0 24px;font-family:{SANS};font-size:18px;line-height:26px;color:{BORDER};">{{{{ module['subheading'] }}}}</td></tr>{{% endif %}}
  {{% if module['button_label'] and href %}}<tr><td class="gutter" style="padding:28px 24px 64px 24px;">{{{{ button(module['button_label'], href, '{PINK}', '{INK}', '{PINK}', module['button_link']['open_in_new_tab']) }}}}</td></tr>{{% else %}}<tr><td height="64" style="height:64px;font-size:0;line-height:0;">&nbsp;</td></tr>{{% endif %}}
</table>
{{% endif %}}
""",
)

# ---------------------------------------------------------------- footer
MODULES["rasa-email-footer"] = dict(
    label="Rasa email footer (ink, cream logo, tagline, socials; legal row stays in the template)",
    fields=[
        field("logo_src", "Logo URL (full https URL; wins over base + file)", "text", ""),
        field("asset_base", "Asset base URL (folder, trailing slash)", "text", "https://rasa.community/newsletter/issue-1/"),
        field("logo_file", "Logo file name (cream PNG)", "text", "rasa-logo-horizontal-cream.png"),
        field("logo_link", "Logo link", "url", {"type": "EXTERNAL", "href": "https://rasa.com", "content_id": None}),
        field("logo_width", "Logo width (px)", "number", 140),
        field("tagline", "Tagline", "text", ""),
        field("socials", "Socials", "group", [], occurrence={"min": 0, "max": 8, "sorting_label_field": "alt"}, children=[
            field("alt", "Label", "text", ""),
            field("icon_file", "Icon file name (optional)", "text", ""),
            field("link", "Link", "url", URLDEF),
        ]),
    ],
    css="",
    html=f"""{{# RASA EMAIL FOOTER: ink background, cream logo, readable taupe text. Unsubscribe link and postal address are in the TEMPLATE (legal row). #}}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="{INK}" style="border-collapse:collapse;background-color:{INK};">
  <tr><td class="gutter" style="padding:0 24px;">
    {{% set lh = (module['logo_link']['url']['href'] if module['logo_link'] and module['logo_link']['url'] else (module['logo_link']['href'] if module['logo_link'] else '')) or 'https://rasa.com' %}}{{% set fsrc = module['logo_src'] or ((module['asset_base'] ~ module['logo_file']) if module['logo_file'] else '') %}}{{% if fsrc %}}<a href="{{{{ lh }}}}" style="text-decoration:none;"><img src="{{{{ fsrc }}}}" alt="Rasa" width="{{{{ module['logo_width'] or 140 }}}}" style="display:block;width:{{{{ module['logo_width'] or 140 }}}}px;max-width:100%;height:auto;border:0;"></a>{{% endif %}}
  </td></tr>
  {{% if module['tagline'] %}}<tr><td class="gutter" style="padding:20px 24px 0 24px;font-family:{SERIF};font-size:22px;line-height:28px;color:{BRIGHT};">{{{{ module['tagline'] }}}}</td></tr>{{% endif %}}
  {{% if module['socials'] %}}<tr><td class="gutter" style="padding:20px 24px 0 24px;font-family:{SANS};font-size:15px;line-height:24px;color:{BORDER};">
    {{% for s in module['socials'] %}}{{% set sh = (s['link']['url']['href'] if s['link'] and s['link']['url'] else (s['link']['href'] if s['link'] else '')) %}}{{% if sh %}}<a href="{{{{ sh }}}}" style="color:{BORDER};text-decoration:underline;margin-right:16px;">{{% if s['icon_file'] %}}<img src="{{{{ module['asset_base'] }}}}{{{{ s['icon_file'] }}}}" alt="{{{{ s['alt'] }}}}" width="24" height="24" style="vertical-align:middle;border:0;">{{% else %}}{{{{ s['alt'] }}}}{{% endif %}}</a>{{% endif %}}{{% endfor %}}
  </td></tr>{{% endif %}}
</table>
""",
)

# ---------------------------------------------------------------- lead article (NEW)
MODULES["rasa-email-lead-article"] = dict(
    label="Rasa email lead article (NEW: eyebrow, serif title, standfirst, byline, body, takeaways, button)",
    fields=[
        field("eyebrow", "Eyebrow", "text", "Lead article"),
        field("title", "Title", "text", ""),
        field("headline", "Headline (alternative to Title)", "text", ""),
        field("standfirst", "Standfirst", "text", ""),
        field("byline", "Byline", "text", ""),
        field("image", "Image", "image", {"src": "", "alt": "", "loading": "lazy"}),
        field("body", "Body (rich text)", "richtext", ""),
        field("summary", "Summary (rich text; used when Body is empty)", "richtext", ""),
        field("image_caption", "Image caption", "text", ""),
        field("takeaways_title", "Takeaways title", "text", ""),
        field("takeaways", "Takeaways", "group", [], occurrence={"min": 0, "max": 6, "sorting_label_field": "text"}, children=[field("text", "Takeaway", "text", "")]),
        field("button_label", "Button label", "text", ""),
        field("button_link", "Button link", "url", URLDEF),
    ],
    css="",
    html=BTN + f"""{{# RASA EMAIL LEAD ARTICLE (new, sits after the hero): serif 44/48 title, 20/28 standfirst, mono byline, 18/28 body, takeaways panel, ink button. #}}
{{% set href = (module['button_link']['url']['href'] if module['button_link'] and module['button_link']['url'] else (module['button_link']['href'] if module['button_link'] else '')) %}}
{{% set ttl = module['title'] or module['headline'] %}}{{% set bdy = module['body'] or module['summary'] %}}
{{% if ttl %}}
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-collapse:collapse;">
  {{% if module['eyebrow'] %}}<tr><td class="gutter" style="padding:0 24px 12px 24px;font-family:{MONO};font-size:12px;line-height:16px;letter-spacing:1px;text-transform:uppercase;color:{MUTED};">{{{{ module['eyebrow'] }}}}</td></tr>{{% endif %}}
  <tr><td class="gutter" style="padding:0 24px;"><h2 class="h2" style="margin:0;font-family:{SERIF};font-size:44px;line-height:48px;font-weight:400;letter-spacing:-.8px;color:{INK};">{{{{ ttl }}}}</h2></td></tr>
  {{% if module['standfirst'] %}}<tr><td class="gutter lede" style="padding:16px 24px 0 24px;font-family:{SANS};font-size:20px;line-height:28px;color:{MUTED};">{{{{ module['standfirst'] }}}}</td></tr>{{% endif %}}
  {{% if module['byline'] %}}<tr><td class="gutter" style="padding:16px 24px 0 24px;font-family:{MONO};font-size:12px;line-height:16px;color:{MUTED};">{{{{ module['byline'] }}}}</td></tr>{{% endif %}}
  {{% if module['image'] and module['image']['src'] %}}<tr><td class="gutter" style="padding:24px 24px 0 24px;"><img src="{{{{ module['image']['src'] }}}}" alt="{{{{ module['image']['alt'] }}}}" width="552" style="display:block;width:100%;max-width:552px;height:auto;border:0;border-radius:12px;"></td></tr>{{% if module['image_caption'] %}}<tr><td class="gutter" style="padding:8px 24px 0 24px;font-family:{MONO};font-size:12px;line-height:16px;color:{MUTED};">{{{{ module['image_caption'] }}}}</td></tr>{{% endif %}}{{% endif %}}
  <tr><td class="gutter rt" style="padding:24px 24px 0 24px;font-family:{SANS};font-size:18px;line-height:28px;color:{INK};">{{{{ bdy }}}}</td></tr>
  {{% if module['takeaways'] %}}<tr><td class="gutter" style="padding:8px 24px 0 24px;">
    <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" bgcolor="{CARD}" style="border-collapse:separate;background-color:{CARD};border-radius:16px;"><tr><td class="card-pad" style="padding:24px;">
      <h3 class="h3" style="margin:0 0 12px 0;font-family:{SERIF};font-size:24px;line-height:30px;font-weight:400;color:{INK};">{{{{ module['takeaways_title'] }}}}</h3>
      <ol style="margin:0;padding-left:22px;font-family:{SANS};font-size:16px;line-height:24px;color:{INK};">{{% for t in module['takeaways'] %}}<li style="margin:0 0 8px 0;">{{{{ t['text'] }}}}</li>{{% endfor %}}</ol>
    </td></tr></table>
  </td></tr>{{% endif %}}
  {{% if module['button_label'] and href %}}<tr><td class="gutter" style="padding:24px 24px 0 24px;">{{{{ button(module['button_label'], href, '{INK}', '{BRIGHT}', '{INK}', module['button_link']['open_in_new_tab']) }}}}</td></tr>{{% endif %}}
</table>
{{% endif %}}
""",
)

root = os.path.join(os.path.dirname(os.path.abspath(__file__)), "rasa-newsletter-email", "v2", "modules")
for name, m in MODULES.items():
    d = os.path.join(root, name + ".module")
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "module.html"), "w").write(m["html"])
    open(os.path.join(d, "module.css"), "w").write(m["css"])
    json.dump(m["fields"], open(os.path.join(d, "fields.json"), "w"), indent=2, ensure_ascii=False)
    json.dump({"label": m["label"], "css_assets": [], "external_js": [], "global": False, "help_text": "Rasa newsletter v3 module (brand a3b78c78). Field names match the live old modules; legacy card styles and link shapes are read.",
               "host_template_types": ["EMAIL"], "is_available_for_new_content": True, "smart_type": "NOT_SMART", "tags": [], "module_id": None}, open(os.path.join(d, "meta.json"), "w"), indent=2)
print("modules:", sorted(MODULES))
