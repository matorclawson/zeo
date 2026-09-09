#!/usr/bin/env python3
# PROVES: committed main-chapter inventory, source hashes and bounded issue-search coverage.
# PAID-FAILURE: chapter counts and imported helpers can be mistaken for a recovered scope decision.
# proven-at: profrodai/sovereign-agent@46bf0c3a017ed708367842051a87cbb3dfddcea5
"""Read committed source; never execute book or runtime code. Refuse evidence overwrite."""

import argparse
import ast
import hashlib
import json
import re
import subprocess
from datetime import UTC, datetime
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--repo', type=Path, required=True)
parser.add_argument('--issues', type=Path, required=True, help='directory with fetched issue JSON')
parser.add_argument('--output', type=Path, required=True)
args = parser.parse_args()

def git(*arguments):
    return subprocess.check_output(['git', '-C', str(args.repo), *arguments])

head = git('rev-parse', 'HEAD').decode().strip()
remote = git('rev-parse', 'origin/main').decode().strip()
manifest = json.loads(git('show', 'HEAD:book/always_on/BOOK.json'))
chapters = []
for chapter in manifest['chapters']:
    path = 'book/always_on/' + chapter['path']
    data = git('show', 'HEAD:' + path)
    source = data.decode()
    prose = re.sub(r'```.*?```', '', source, flags=re.S)
    codes = re.findall(r'^```python\n(.*?)^```', source, re.M | re.S)
    definitions, imports = set(), set()
    for code in codes:
        for node in ast.walk(ast.parse(code)):
            if isinstance(node, (ast.FunctionDef, ast.ClassDef)):
                definitions.add(node.name)
            if isinstance(node, ast.ImportFrom) and node.module and node.module.startswith(
                ('sovereign_agent', 'reference_organizations')
            ):
                imports.add(node.module)
    chapters.append(dict(number=chapter['number'], lesson_id=chapter['lessonId'],
        status=chapter['status'], path=path, sha256=hashlib.sha256(data).hexdigest(),
        lines=len(source.splitlines()), prose_words=len(re.findall(r'\b[\w’-]+\b', prose)),
        python_blocks=len(codes), python_lines=sum(len(code.splitlines()) for code in codes),
        definitions=sorted(definitions), runtime_imports=sorted(imports)))
pattern = r'three (?:new|additional|extra|missing|more) chapters|3 (?:new|additional|extra|missing|more) chapters|nineteen|19 chapters|chapter 17|chapter 18|chapter 19'
issues = []
for number in [603, 207, 377, 374, 524, 595, 656]:
    data = (args.issues / f'sa-recon-issue{number}-v1.json').read_bytes()
    issue = json.loads(data)
    texts = [issue['body'], *(comment['body'] for comment in issue['comments'])]
    matches = [line for text in texts for line in text.splitlines() if re.search(pattern, line, re.I)]
    issues.append(dict(number=number, title=issue['title'], comments=len(issue['comments']),
        url=f'https://github.com/rodriveracom/org-zeroemployeeorg/issues/{number}',
        snapshot_sha256=hashlib.sha256(data).hexdigest(), exact_phrase_matches=matches))
report = dict(created=datetime.now(UTC).isoformat(), product_head=head, origin_main=remote,
    ahead_behind=git('rev-list', '--left-right', '--count', 'HEAD...origin/main').decode().split(),
    tree_difference=git('diff', '--name-only', 'HEAD', 'origin/main').decode().splitlines(),
    method='Count word-regex matches in committed main README text after removing fenced blocks; '
        'includes Markdown tables/captions, excludes front matter, appendices, notebook content. '
        'AST-walk plain Python fences for definitions/imports. No runtime execution. '
        'Exact phrase search is navigation, not proof that no other conversation exists.',
    prose_word_regex=r'\b[\w’-]+\b', chapters=chapters,
    totals=dict(chapters=len(chapters), prose_words=sum(c['prose_words'] for c in chapters),
        python_lines=sum(c['python_lines'] for c in chapters),
        python_blocks=sum(c['python_blocks'] for c in chapters)),
    searched_issue_phrases=pattern, issues=issues,
    script_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
with args.output.open('x') as handle:
    json.dump(report, handle, indent=2)
    handle.write('\n')
print(json.dumps(report['totals']))
print('Issue snapshots:', len(issues), 'exact phrase matches:', sum(len(i['exact_phrase_matches']) for i in issues))
