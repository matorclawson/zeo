"""PROVES: Operator-reviewed clips and original face states are copied without byte changes.
PAID-FAILURE: Cropping complete character variants cuts facial contours and carries unrelated skin.
proven-at: DuckTyper 85631309e04b3153f971aaefb77149a5d17ebe43 source inspection.
"""
import pathlib, sys, json, hashlib, shutil
media, output = map(pathlib.Path, sys.argv[1:])
output.mkdir()
rects = {"mator": [478,218,676,307], "profrod": [463,342,638,450], "quackster": [298,262,572,449]}
records=[]
for who in rects:
    for state in ["default","mouth-closed","mouth-mid","mouth-wide"]:
        src=media/"cast-facial-recon-v1"/f"{who}-{state}.png"
        dst=output/src.name
        shutil.copyfile(src,dst)
        assert dst.read_bytes()==src.read_bytes()
        records.append({"file":dst.name,"sha256":hashlib.sha256(dst.read_bytes()).hexdigest()})
    for suffix in ["-actual-episode-speech-v2.mp4","-actual-episode-speech-frame-v2.png"]:
        src=media/(who+suffix); dst=output/src.name
        shutil.copyfile(src,dst); assert dst.read_bytes()==src.read_bytes()
        records.append({"file":dst.name,"sha256":hashlib.sha256(dst.read_bytes()).hexdigest()})
html=['<!doctype html><meta charset="utf-8"><title>Face construction evidence</title><style>body{font:18px system-ui;background:#333;color:white;margin:24px}main{max-width:1500px}section{margin-bottom:50px}.grid{display:grid;grid-template-columns:repeat(4,1fr);gap:12px}svg,video{width:100%;background:#555}p{max-width:90ch}h3{font-size:16px}</style><main><h1>Face construction evidence</h1><p>Original whole-character artwork, enlarged with a viewport. The red rectangle is the exact existing extraction region. It is a diagnostic overlay, not an anatomical boundary. Images have not been edited. Full episode clips below are the operator-reviewed v2 renders.</p>']
for who,(x0,y0,x1,y1) in rects.items():
    viewport="250 110 500 430" if who!="mator" else "300 100 470 340"
    html.append(f'<section><h2>{who}</h2><div class="grid">')
    for state in ["default","mouth-closed","mouth-mid","mouth-wide"]:
        html.append(f'<div><h3>{state}</h3><svg viewBox="{viewport}"><image href="{who}-{state}.png" width="1024" height="1024"/><rect x="{x0}" y="{y0}" width="{x1-x0}" height="{y1-y0}" fill="none" stroke="#ff354f" stroke-width="2"/></svg></div>')
    html.append(f'</div><video style="max-width:650px" controls preload="metadata" src="{who}-actual-episode-speech-v2.mp4" poster="{who}-actual-episode-speech-frame-v2.png"></video></section>')
html.append('</main>')
(output/'review.html').write_text(''.join(html))
receipt={'code':'85631309e04b3153f971aaefb77149a5d17ebe43','rectangles':rects,'rectangleSemantics':'historical extraction only, not independent anatomical truth','records':records,'operatorFeedback':{'mator':'Mouth looks quite natural, best of the three; retain as motion reference, not blanket production approval.','profrod':'Mouth appears too large and bleeds through jaw; try smaller correctly isolated mouth.','quackster':'Open lower beak is cropped, contour lost; examine prepared complete components.'},'qualification':'Mator positive bounded feedback; ProfRod and Quackster mouth construction rejected'}
(output/'receipt.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps({'output':str(output),'copiedFiles':len(records),'byteEquality':True}))
