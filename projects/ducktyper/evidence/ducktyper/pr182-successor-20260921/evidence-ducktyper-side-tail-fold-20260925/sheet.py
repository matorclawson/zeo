# Side-by-side sheet: base run | branch run, for named deck slides.
# usage: sheet.py <base> <branch> <out.png> deck:slide ...
import sys, glob
from PIL import Image, ImageDraw
base, branch, out, *items = sys.argv[1:]
C = '/Volumes/ZeoWork/tmp/ducktyper/c5'
def img(run, deck, i):
    f = glob.glob(f'{C}/{run}/{deck}/*_S{i}_linkedin-carousel.png')[0]
    return Image.open(f).convert('RGB')
s = 0.42; rows = []
for it in items:
    deck, i = it.rsplit(':', 1)
    rows.append((deck, i, img(base, deck, i), img(branch, deck, i)))
w, h = rows[0][2].size; W, H = int(w * s), int(h * s); lab = 22
o = Image.new('RGB', (2 * W + 10, len(rows) * (H + lab)), 'white'); d = ImageDraw.Draw(o)
for k, (deck, i, a, b) in enumerate(rows):
    y = k * (H + lab); d.text((4, y + 4), f'{deck[:3]}{"@" + deck.split("@")[1] if "@" in deck else ""}-S{i}  [{base} | {branch}]', fill='black')
    o.paste(a.resize((W, H)), (0, y + lab)); o.paste(b.resize((W, H)), (W + 10, y + lab))
o.save(out); print(o.size)
