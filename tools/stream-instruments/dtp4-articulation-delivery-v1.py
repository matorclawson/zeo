# PROVES: Delivery instruments consume corrected manifests with variable drawing counts.
# PAID-FAILURE: A fixed sixteen-tile assumption omits newly authored components.
# proven-at: UNPROVEN until offline archive QA.
from pathlib import Path
base=Path(__file__).parent
s=(base/'dtp4-canonical-fit-review-v4.mjs').read_text()
s=s.replace("const normalizedScores=JSON.parse(await readFile(root+'/proportion-regression.json','utf8')).records;","const normalizedScores=[];")
a=s.index('<h2>Canonical fit — before and after</h2>');b=s.index('<h2>Exploded parts kit',a)
s=s[:a]+'''<h2>Articulation corrections</h2><div id="fitEvidence"></div><p class="muted">The previous candidate and this correction use the same player and camera. Check the neck, waistband, sleeve direction and hands at the marked times.</p><p><a href="timestamp-contact.png" download>Quackster at 2.85, 4.60 and 6.19 seconds</a> · <a href="pose-contact.png" download>All six poses</a> · <a href="corrections.json" download>Correction record</a> · <a href="articulation-regression.json" download>Joint and visibility checks</a></p>''' +s[b:]
a=s.index("function select(id){");b=s.index("$('canonical').innerHTML",a)
s=s[:a]+'''function select(id){$('fitEvidence').innerHTML='<img style="width:100%;height:auto" src="'+id+'/before-after.png" alt="Previous and corrected '+id+'"><p>Previous candidate (left) · articulation correction (right)</p>';''' +s[b:]
s=s.replace("$('parts').innerHTML=", "$('count').textContent=Object.keys(kit.drawings).length+' drawings';$('parts').innerHTML=")
s=s.replace('Canonical measurements now guide the assembled proportions. ProfRod has a sleeve-free trunk and full trousers; Mator is fitted to his three-quarter stance; Quackster’s open gloves attach at their cuffs. Compare both motion styles, then inspect the measured differences below.','ProfRod has a visible neck and waist, corrected sleeves and more wrist clearance. Quackster’s hands keep one consistent cuff layer. Mator has smaller forearms, larger hands and matching foot direction.')
s=s.replace('The original keeps its original pose and perspective at a fixed height independent of the candidate. Residual maps expose differences; they do not certify likeness.','The original keeps its original pose and perspective at a fixed height independent of the candidate. Prior image-fit scores do not grade this correction.')
s=s.replace('Measured fit with preserved prior results · 48 drawings','Articulation correction · 49 drawings').replace('48 drawings','49 drawings')
s=s.replace('targeted-prompts.json','generation.json').replace('kit-index.json','corrections.json')
s=s.replace('ducktyper-canonical-fit-v2.zip','ducktyper-articulation-v1.zip').replace('review-v9.html','review.html')
(base/'dtp4-articulation-review-v1.mjs').write_text(s)
s=(base/'dtp4-canonical-fit-qa-v2.mjs').read_text().replace('review-v8.html','review.html').replace('drawings:16','drawings:Object.keys(kit.drawings).length').replace("count(),16)","count(),id==='profrod'?17:16)").replace('profrod:9','profrod:10').replace("'sleeve-l-straight');","id==='profrod'?'sleeve-r-straight':'sleeve-l-straight');").replace('PASS 48','PASS 49')
(base/'dtp4-articulation-qa-v1.mjs').write_text(s)
s=(base/'dtp4-canonical-fit-portable-qa-v2.mjs').read_text().replace('ducktyper-canonical-fit-v2.zip','ducktyper-articulation-v1.zip').replace('portable-qa-canonical-fit-v2.json','portable-qa-articulation-v1.json').replace("count(),16)","count(),id==='profrod'?17:16)")
(base/'dtp4-articulation-portable-qa-v1.mjs').write_text(s)
s=(base/'dtp4-canonical-fit-package-v2.py').read_text().replace('ducktyper-canonical-fit-v2.zip','ducktyper-articulation-v1.zip').replace('review-v9.html','review.html').replace('package-audit-canonical-fit-v2.json','package-audit-articulation-v1.json').replace('==48','==49').replace("'drawings':48","'drawings':49").replace("==16","==(17 if char=='profrod' else 16)")
a=s.index("readme='''");b=s.index("'''",a+11)+3
s=s[:a]+'''readme=\'''DuckTyper articulation correction — 2026-09-09

Open review.html without a server. All 49 transparent parts, three manifests, six eight-second 24fps source clips and three comparisons are included. Download links work offline.

ProfRod: separate neck, exposed waistband, corrected sleeve handedness and extended wrist attachments. Quackster: stable behind-cuff hands across every variant with cuff registration and increased clearance. Mator: forearms 20 percent smaller, hands 45 percent larger, boots facing consistently with the three-quarter stance.

corrections.json records assembly changes; generation.json records the built-in imagegen neck prompt and source. Previous identity drawings are preserved. kit.json is authoritative for artwork hashes and assembly. articulation-regression.json tests actual painted contact, unoccluded neck/waist/hand coverage, layer order at 2.85/4.60/6.19 and full motion containment. Prior fitting scores do not grade this correction. Human visual acceptance remains separate. Production canonical artwork is not replaced.
\''' '''+s[b:]
(base/'dtp4-articulation-package-v1.py').write_text(s)
print('Created four delivery instruments')
