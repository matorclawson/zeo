# PROVES: The previous right chin, unrelated SVG paths, parts and motion commands are preserved.
# PAID-FAILURE: Whole-frame pixel error does not establish local geometry preservation.
# proven-at: rodriveracom/ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7
import json
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

prior, current = map(Path, sys.argv[1:])
checks = []
def check(name, condition):
    checks.append({'name': name, 'passed': bool(condition)})
    assert condition, name

old_xml = ET.fromstring((prior / 'parts/head.svg').read_text())
new_xml = ET.fromstring((current / 'parts/head.svg').read_text())
check('Head SVG root is identical', old_xml.attrib == new_xml.attrib)
check('31 source paths retained', len(old_xml) == len(new_xml) == 31)
changed = [i for i, (a, b) in enumerate(zip(old_xml, new_xml)) if ET.tostring(a) != ET.tostring(b)]
check('Only black outline and two brown hair fills changed', changed == [0, 3, 4])
right = 'C 1415.635 1671.075 1358.175 1721.347 1314.95 1738.44 L 1314.95 1761.27'
check('Earlier right chin correction retained', right in new_xml[0].attrib['d'])
for f in sorted((prior / 'parts').glob('*.svg')):
    if f.name != 'head.svg':
        check('Unchanged part ' + f.name, f.read_bytes() == (current / 'parts' / f.name).read_bytes())
for style in ['paper', 'smooth']:
    a = json.loads((prior / (style + '-scene.json')).read_text())
    b = json.loads((current / (style + '-scene.json')).read_text())
    check(style + ' 192 exact frame commands', len(b['frames']) == 192 and a['frames'] == b['frames'])
    different = [(x, y) for x, y in zip(a['assets'], b['assets']) if x != y]
    check(style + ' exactly one of 26 assets changed', len(a['assets']) == len(b['assets']) == 26 and len(different) == 1)
    x, y = different[0]
    check(style + ' asset metadata retained', {k:v for k,v in x.items() if k not in ['tree','digest']} == {k:v for k,v in y.items() if k not in ['tree','digest']})
    for i, (old, new) in enumerate(zip(x['tree']['children'], y['tree']['children'])):
        check(style + ' compiled path matches source ' + str(i), new['attrs']['d'] == new_xml[i].attrib['d'])
        if i not in changed:
            check(style + ' unrelated path retained ' + str(i), old == new)
        else:
            check(style + ' path styling retained ' + str(i), {k:v for k,v in old['attrs'].items() if k != 'd'} == {k:v for k,v in new['attrs'].items() if k != 'd'})
    # Reverse the recorded local edits and demand the entire original head tree.
    edits = json.loads((current / 'hair-edit-v1.json').read_text())['report'][0]['edits']
    for e in reversed(edits):
        for i in e['indices']:
            d = y['tree']['children'][i]['attrs']['d']
            check(style + ' unique corrected segment ' + str(i), d.count(e['newEdge']) == 1)
            y['tree']['children'][i]['attrs']['d'] = d.replace(e['newEdge'], e['oldEdge'])
    check(style + ' all geometry outside recorded segments retained', x['tree'] == y['tree'])
report = {'passed': True, 'changedSourcePaths': changed, 'checks': checks}
(current / 'hair-geometry-v1.json').write_text(json.dumps(report, indent=2) + '\n')
print(str(len(checks)) + ' geometry checks passed')
