import os, pathlib, subprocess, sys
root=pathlib.Path(sys.argv[1]); tool=root/'gh-architect-v6-readonly-repos-20261012.sh'
env=os.environ.copy();env.update(GH_ARCHITECT_DRYRUN='1',GH_ARCHITECT_LOG=str(root/'wrapper-decisions.tsv'))
cases=[]
for repo in ['rodriveracom/zeoarchitect','RasaHQ/rasa-community-resources','rodriveracom/zeomerger','rodriveracom/zeocouncil']:
    for suffix in ['/pulls','/pulls/6']:
        cases.append((['api','repos/'+repo+suffix,'--jq','.head.sha'],0))
    for method in ['POST','PATCH','PUT','DELETE']:
        # v5's existing own-repo PR POST needs fields; without them it refuses.
        cases.append((['api','repos/'+repo+'/pulls/6','-X',method],40))
cases.extend([
(['api','repos/rodriveracom/unknown/pulls/6'],40),
(['api','repos/rodriveracom/zeomerger/issues/6/comments','-f','body=fixture'],40),
(['api','repos/rodriveracom/zeomerger/pulls/6/merge','-X','PUT'],40),
(['api','repos/RasaHQ/rasa-community-resources/contents/x'],40),
(['api','repos/rodriveracom/zeomerger/../zeoarchitect/pulls/6'],40),
(['api','repos/rodriveracom/zeomerger%2Fpulls/6'],40),
(['api','repos/rodriveracom/zeomerger/pulls/6','-X','GET','-f','body=fixture'],40),
(['api','repos/rodriveracom/zeomerger/pulls?state=open'],0),
(['api','repos/rodriveracom/zeoarchitect/pulls','-f','title=fixture','-f','head=fixture','-f','base=main'],0),
(['api','repos/rodriveracom/zeocouncil/pulls','-f','title=fixture','-f','head=fixture','-f','base=main'],40),
(['api','repos/rodriveracom/org-zeroemployeeorg/issues/796/comments','-f','body=fixture'],0),
(['api','repos/rodriveracom/org-zeroemployeeorg/issues/999999/comments','-f','body=fixture'],40),
])
for args,expected in cases:
    result=subprocess.run(['/bin/bash',str(tool)]+args,env=env,capture_output=True,text=True,timeout=5)
    assert result.returncode==expected,(args,result.returncode,result.stdout,result.stderr)
    if expected==0:assert result.stdout.startswith('ALLOWED '),result.stdout
print('PASS',len(cases),'route decisions; dry-run only; gh never called')
