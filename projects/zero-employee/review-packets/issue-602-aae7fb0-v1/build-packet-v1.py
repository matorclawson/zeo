"""Build immutable issue 602 review payloads from exact Git objects.
PROVES: payload coverage and byte hashes, not implementation correctness.
PAID-FAILURE: outside reviewers could not read repository links in the prior packet.
"""
import hashlib
import json
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent
RUNTIME = Path('/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/principal-zeo-runtime-recovery-20260907')
RECOVERY = Path('/Users/rodbot/code/zeroemployeeorg/recovery/20260907-runtime-outage')
HEAD = 'aae7fb06ce0f774e843da521619ed60a3a16caf0'
BASE = '9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7'

def git(*args):
    return subprocess.check_output(['git', '-C', str(RUNTIME), *args])

def newfile(name, data):
    with (ROOT / name).open('xb') as output:
        output.write(data)

def sha(data):
    return hashlib.sha256(data).hexdigest()

changed = [line.split('\t', 1) for line in git('diff', '--name-status', BASE, HEAD).decode().splitlines()]
assert len(changed) == 57 and {status for status, _ in changed} == {'A', 'M'}
paths = [path for _, path in changed]
context = [
 'internal/terminal/store.go', 'internal/buildidentity/buildidentity.go',
 'internal/buildidentity/buildidentity_test.go', 'internal/domain/id.go',
 'internal/service/fence.go', 'internal/service/peer_darwin.go',
 'internal/service/peer_linux.go', 'internal/service/peer_other.go',
 'internal/service/recovery_test.go', 'Makefile', 'go.mod', 'go.sum',
 '.github/workflows/ci.yml',
]
assert not set(paths) & set(context)
# Full changed files, not excerpts. Context is explicitly identified separately.
order = sorted(paths + context, key=lambda p: (
  0 if p.startswith('internal/service/terminal') or p.startswith('cmd/zeo/terminal') else
  1 if p.startswith('internal/terminalactivation/') or p.startswith('internal/processidentity/') else
  2 if p.startswith('internal/seatprofile/') else
  3 if p.startswith('internal/terminal/') else
  4 if p.startswith('internal/service/') or p in ['cmd/zeo/main.go','internal/buildidentity/buildidentity.go','internal/domain/id.go'] else
  5 if p.startswith('contracts/') else 6, p))
blocks, manifest = [], []
for path in order:
    data = git('show', HEAD + ':' + path)
    # Reject real credential-shaped values and concrete host SSH-key references.
    for pattern in [rb'-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----',
                    rb'\b(?:gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{30,})',
                    rb'/Users/[^\s"\x27]+/\.ssh/[^\s"\x27]+']:
        assert not re.search(pattern, data), 'credential-shaped source requires review: ' + path
    text = data.decode('utf-8')
    lines = text.splitlines(keepends=True)
    pieces = [''.join(lines[n:n+250]) for n in range(0,len(lines),250)] or ['']
    assert ''.join(pieces).encode() == data
    source_id = f'S{len(manifest)+1:03d}'
    manifest.append({'id':source_id,'path':path,'kind':'changed' if path in paths else 'unchanged context','bytes':len(data),'lines':len(lines),'sha256':sha(data),'pieces':len(pieces)})
    language = 'go' if path.endswith('.go') else 'json' if path.endswith('.json') else 'yaml' if path.endswith(('.yml','.yaml')) else 'markdown' if path.endswith('.md') else 'text'
    for n, piece in enumerate(pieces):
        first=n*250+1; last=first+len(piece.splitlines())-1
        fence='`'*max(3,1+max((len(m.group()) for m in re.finditer(r'`+',piece)),default=0))
        heading=f'### {source_id} — `{path}` — lines {first}–{last}, segment {n+1}/{len(pieces)}\n\n'
        note=f'Full-file SHA-256: `{sha(data)}`. Classification: {manifest[-1]["kind"]}. '
        note+='Concatenate this file’s numbered segments without headings/fences to recover the exact file.\n\n'
        block=heading+note+fence+language+'\n'+piece+('' if piece.endswith('\n') else '\n')+fence+'\n\n'
        blocks.append((source_id,block))

modified=[path for status,path in changed if status=='M']
patch=git('diff','--no-ext-diff','--no-color','--unified=12',BASE,HEAD,'--',*modified).decode()
patchlines=patch.splitlines(keepends=True)
for n in range(0,len(patchlines),300):
    piece=''.join(patchlines[n:n+300])
    blocks.append(('PATCH',f'### Exact patch for modified existing files — diff lines {n+1}–{n+len(piece.splitlines())}\n\nNew files are included in full in the source sections; this patch records all modifications to pre-existing files. Segments are consecutive and unabridged.\n\n````diff\n'+piece+'````\n\n'))
assert ''.join(''.join(patchlines[n:n+300]) for n in range(0,len(patchlines),300))==patch

# Actual logs, not re-created sample output. Remove terminal escapes only.
logs=[]
for name in ['terminal-commit-options-verify-01.log','terminal-console-live-aae7fb0.log']:
    raw=(RECOVERY/name).read_bytes()
    text=raw.decode()
    clean=re.sub(r'\x1b(?:\[[0-?]*[ -/]*[@-~]|\([A-Z])','',text)
    logs.append({'file':name,'original_sha256':sha(raw),'display_sha256':sha(clean.encode()),'transformation':'ANSI terminal escapes removed only'})
    blocks.append(('EVIDENCE',f'### Actual operator-run log: `{name}`\n\nOriginal SHA-256: `{sha(raw)}`. ANSI terminal escapes removed for display; no result lines omitted. This is implementer-provided evidence, not an independent run.\n\n````text\n'+clean+'````\n\n'))
checks=json.loads(subprocess.check_output(['gh','pr','view','85','--repo','rodriveracom/zero-employee','--json','headRefOid,statusCheckRollup'],text=True))
assert checks['headRefOid']==HEAD
blocks.append(('EVIDENCE','### GitHub check result snapshot for the exact head\n\nThese fields were read from GitHub; no reviewer needs access to the linked CI pages to see the reported conclusions.\n\n```json\n'+json.dumps(checks,indent=2)+'\n```\n\n'))

parts=[];content='';ids=[]
for source_id, block in blocks:
    assert len(block.encode())<43000
    if content and len((content+block).encode())>43000:
        parts.append((ids,content));content='';ids=[]
    content+=block
    if source_id not in ids:ids.append(source_id)
if content:parts.append((ids,content))
partmeta=[]
for n,(ids,content) in enumerate(parts,1):
    body=f'## Self-contained implementation packet — Part {n:02d}/{len(parts):02d}\n\nSnapshot: `{HEAD}`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.\n\n'+content
    data=body.encode();assert len(data)<45000
    name=f'part-{n:02d}.md';newfile(name,data)
    partmeta.append({'n':n,'file':name,'source_ids':ids,'sha256':sha(data),'bytes':len(data)})
newfile('source-manifest.json',(json.dumps({'head':HEAD,'base':BASE,'changed_files':changed,'sources':manifest,'parts':partmeta,'logs':logs},indent=2)+'\n').encode())
original=json.loads(subprocess.check_output(['gh','issue','view','602','--repo','rodriveracom/org-zeroemployeeorg','--json','title,body'],text=True))
newfile('previous-issue-body.md',original['body'].encode())
newfile('previous-issue-title.txt',(original['title']+'\n').encode())
print(json.dumps({'changed_files':len(paths),'context_files':len(context),'parts':len(parts),'bytes':sum(p['bytes'] for p in partmeta),'largest_part':max(p['bytes'] for p in partmeta)}))
