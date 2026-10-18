# K2 contact sheet: per rendered deck, main (left) vs the camera branch (right)
# for every slide whose delivered bytes changed, each pair labelled.
import json, hashlib, sys
from PIL import Image, ImageDraw
R = "/Volumes/ZeoWork/tmp/ducktyper/c5"
out = sys.argv[1]
decks = ["973-fixture-backpressure-slides", "975-rasa-local-global-tools", "999-phase0-test"]
sha = lambda f: hashlib.sha256(open(f, "rb").read()).hexdigest()
rows = []
for d in decks:
    b = json.load(open(f"{R}/k2-base/{d}/carousel.receipt.json"))["slides"]
    a = json.load(open(f"{R}/k2/{d}/carousel.receipt.json"))["slides"]
    rep = json.load(open(f"{R}/k2/{d}-raster/raster.report.json"))
    for sb, sa in zip(b, a):
        fb, fa = f"{R}/k2-base/{d}/{sb['file']}", f"{R}/k2/{d}/{sa['file']}"
        if sha(fb) == sha(fa): continue
        s = next(x for x in rep["slides"] if x["index"] == sa["index"])
        cams = []
        for cl in s["cameraClaims"]:
            c = cl["claim"]
            cams.append(f"P{int(cl['panel'].split(':')[2]) + 1} " + (f"s={c['s']:.2f} {c['shot']} / {c['bound']}" if "s" in c else f"refused {c['refused']}"))
        rows.append((f"{d[:3]} S{sa['index']}: " + "; ".join(cams), fb, fa))
T = 360; H = 40
sheet = Image.new("RGB", (2 * T + 30, len(rows) * (T + H) + 10), "white")
dr = ImageDraw.Draw(sheet)
for i, (label, fb, fa) in enumerate(rows):
    y = i * (T + H) + 10
    dr.text((10, y), label + "   [main | camera]", fill="black")
    for j, f in enumerate((fb, fa)):
        im = Image.open(f).convert("RGB"); im.thumbnail((T, T))
        sheet.paste(im, (10 + j * (T + 10), y + 20))
sheet.save(out)
print(out, len(rows), "changed slides")
