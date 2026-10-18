import hashlib,json,os,pathlib

def sha(p): return hashlib.sha256(pathlib.Path(p).read_bytes()).hexdigest()
base='/Users/rodbot/.local/share/zeo/messenger/bin/'
expected={'zmsg':'081dc2b7d2f08179b70abfea1e2156035bc7dadd9d511ce2e94d1ce6e3eca8a1',
'zmsg-remote':'a121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68',
'zmail-notify-recovery-20261011':'1f1c7d010a4792a902f474c9fb1a4f7f4fa0e4703d139540cc62a75221a64e2b',
'zeo':'6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081'}
checks={n:sha(base+n)==h for n,h in expected.items()}
checks['alias']=os.readlink('/Users/rodbot/.local/bin/zmail')==base+'zmail-notify-recovery-20261011'
settings=json.loads(pathlib.Path('/Users/rodbot/.claude/settings.json').read_bytes())
hooks=settings.get('hooks',{}).get('UserPromptSubmit',[])
checks['notification_hook']=len(hooks)==1 and len(hooks[0].get('hooks',[]))==1 and hooks[0]['hooks'][0].get('command')==('[ "$(/usr/bin/shasum -a 256 '+base+'zmsg-remote | /usr/bin/cut -d \' \' -f1)" = "'+expected['zmsg-remote']+'" ] || { echo "zmsg: recovery notification client hash mismatch" >&2; exit 2; }; exec '+base+'zmsg-remote notify --hook UserPromptSubmit')
checks['node_map']=sha('/Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json')=='d3d7c5131af6a270fa27ab91ac6c6d49ad49c20ebe408da7572d04ddb0437d37'
checks['wake_map']=sha('/Users/rodbot/.local/share/zeo/messenger/deploy/codex-seats.json')=='6583194b66c29e975caff688605f56868b3a80e094734298c729b74b5c75f460'
print(json.dumps({'spec':'rt-shared-recovery-check/v1','checks':checks,'result':'PASS' if all(checks.values()) else 'DRIFT','limit':'Metadata/configuration pins only; no delivery, automatic wake or live admission proof.'},indent=2))
raise SystemExit(0 if all(checks.values()) else 1)
