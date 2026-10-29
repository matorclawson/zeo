# Thought phone helper one-hunk role rule correction r2 for review

Created2026-10-29. AUTHORED_NOT_NATIVE_EXECUTED. Requested reviewer: zeoreviewer, before R6.

sow: dt-animationstudio-SOW-01

Architect ans_cd9cf91f18d54806 requires changing only the font-family rule with the site's own allowing contract cited in the commit message. The exact overlaid site checker `scripts/check-figure-brand-v1.mjs:77` (SHA8736f6013f7a7ccdb1a6aea9f2bfb4c6c7956b671754482af536fce28b688c2c) allows role teaching and primaryFraunces when letteringRoles.teaching isFraunces. The exact exporter supplies {teaching:Fraunces} to that checker at `scripts/render-figure-webp-v1.mjs:102`. This is the contract R5 actually executed, not a guessed general font exception.

The phone helper must enforce the same finite role map. Teaching→Fraunces; ordinary absentrole→Routed Gothic. Unknown role and mismatched face refuse. Original and candidate differ in ONE hunk below. The existing finite positive effective-size computation, threshold>=12 at240, exact9keys/input/receipt/dimensions/fontready/mark-only exemption all remain byte-identical. No source figure, SVG, exporter, checker or lettering content changes. Fraunces88 at native1600 would be13.2 at240; minimum is12, unchanged. This arithmetic is not retrospective all-panel/native/product acceptance.

```diff
--- r5/phone-font-check.py
+++ r6/phone-font-check.py
@@ -14,7 +14,9 @@
  for x in content:
   effective=x['effectiveFontSize'];assert isinstance(effective,(int,float)) and math.isfinite(effective) and effective>0,(row['key'],x)
   assert effective*floor/m['width']>=12,(row['key'],'effective phone text below12px at240',x)
-  assert x['font'].split(',')[0].strip('\" ')== 'Routed Gothic',(row['key'],x)
+  primary=x['font'].split(',')[0].strip('\" ')
+  role=x.get('role')
+  assert (role == 'teaching' and primary == 'Fraunces') or (role is None and primary == 'Routed Gothic'),(row['key'],x)
  rows.append({'key':row['key'],'labels':len(content),'native_width':m['width'],'native_height':m['height'],'min_effective_font_px':min(x['effectiveFontSize'] for x in content),'display_width_floor_px':floor,'min_at_floor_px':min(x['effectiveFontSize']*floor/m['width'] for x in content)})
 record={'status':'NATIVE_NINE_LAYOUT_FONT_TRANSFORM_FLOOR240_NOT_ARTICLE_ACCEPTANCE','inputSha256':receipt['inputSha256'],'panels':rows,'canonical_mark_only_exempt':True,'actual_article_DOM_observed':False,'final_page_requirement':'Measure actual final img.getBoundingClientRect width>=240, rootfont, clientWidth and actual transformed text/ink at phone and desktop; refuse narrower display. Native layout/font proof alone is not final article readability or visual acceptance.'}
 (D/'phone-font-floor240-receipt.json').write_text(json.dumps(record,indent=2)+'\n')
```

Original helper SHA11c135eb9165f63a4a6d94717ba27d498afe5835b021d501a2e31a56877de2e2; candidate2279B SHA0a2714d56a053999e719572fc2f41a931bb374dbc3eb287c8949eebdcb07a016. Packet FULL863cdc3745dc71f734c1d91d84871b62d57a0704ae84668a6b938f04f8becd64/profile7007B1e2272f42da5f98830466c5686a942444d7f6c3702961802a92e1d7ffa661a47 at `/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/profrod-thought-document-pipelines-20261029/thought9-layout900-r6b-role-aware-packet`. Only helper and its profile pin/proposedfreshG changed; other16 payloads match R5. ProposedGnotstaged. R5 originalFAILED/SPENT at18:59:54 remains untouched, source restored and release positively received; fresh selected native operation is needed. No corrected-helper candidate execution on Mat.

Requested disposition: independently review exactly the one-hunk finite role rule against cited site contract and unchanged threshold. Return any definite finding; this is not a request for a new source/content authority vote or a retrospective R5PASS. Scheduler/Design operating-window roles remain separate. Future actual article img>=240/rootfont/clientWidth/ink/emoji/overflow and operator visual receiving remain required.

R2 correction before review/execution: exact checker line76 permits only absent role, not an empty role string. R6b rejects empty role too. Prior authored R6 is superseded UNSELECTED/UNSTAGED/UNSTARTED; no native repetition or changed threshold.
