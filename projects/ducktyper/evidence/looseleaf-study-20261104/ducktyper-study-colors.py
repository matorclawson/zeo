import json
from pathlib import Path
def l(h):
 c=[int(h[i:i+2],16)/255 for i in [1,3,5]];c=[v/12.92 if v<=.03928 else ((v+.055)/1.055)**2.4 for v in c];return sum(a*b for a,b in zip(c,[.2126,.7152,.0722]))
def contrast(a,b):
 x,y=sorted([l(a),l(b)],reverse=True);return round((x+.05)/(y+.05),4)
rows=[{'foreground':a,'background':b,'ratio':contrast(a,b),'purpose':p} for a,b,p in [('#F4EFE2','#2F4A43','canonical chalk on board'),('#F4DA9A','#2F4A43','existing theme warm yellow on board'),('#DCB46A','#2F4A43','canonical brass on board'),('#B1CCC4','#2F4A43','canonical sea glass on board'),('#F4EFE2','#F4DA9A','white chalk cannot be used as sticky-note text'),('#2F4A43','#F4DA9A','dark board text on warm filled note')]]
Path('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/looseleaf-study-20261104/static-palette-contrast-analysis.json').write_text(json.dumps({'method':'WCAG sRGB analytical comparison of cited tokens, not a render or theme acceptance test','pairs':rows},indent=2)+'\n');print(rows)
