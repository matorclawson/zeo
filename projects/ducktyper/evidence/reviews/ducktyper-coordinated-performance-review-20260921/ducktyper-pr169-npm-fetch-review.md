# PR #169 — bounded npm fetch resilience

Head: `9c20fda557343bb9946c9be7a5ca33a67d562e71`. Base: `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`.

[PR #169](https://github.com/rodriveracom/ducktyper/pull/169) implements the first infrastructure remedy suggested in [the elders' direction](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5754870808). Repeated ECONNRESET failures occurred before tests; the change gives npm four bounded retries for idempotent registry reads (10/20/40/80-second backoff). Tests, lifecycle scripts and pipelines are not retried. Exhausted installation failures remain failures and lane timeouts remain in force.

The docs also record the supported controller-issued fresh-execution command. There is no change to the verifier's zero-rerun rule, workflow digest, installed policy, credentials, or branch protection. Caches remain per-job. This is resilience, not proof that the network defect is fixed.

## Validation

- Full `dt verify`: passed.
- Normal pre-push gate: passed.
- `bash -n ci/run.sh`, `git diff --check`, `node ci/self-test.mjs`: passed.
- Real npm 11 on Node 24.19.0 against a localhost fault server: all four assertions passed.
- Hosted CI: pending at filing; independent review remains required.

The fault probe disables npm's update notifier and only counts the target package path. An exploratory version counted notifier requests too and was rejected; its counts are not used here. The successful probe uses the exact numeric environment settings read from the changed script, with actual wall-clock backoff, not mocked timers. It exercises registry requests, not a full production installation. Local logs remain in `$SA_MEDIA_ROOT/recon/overnight-20260921/ci-fetch/`.

| Scenario | Requests | Exit | Seconds |
| --- | ---: | ---: | ---: |
| default-reset | 3 | 1 | 70.17 |
| configured-reset | 4 | 0 | 70.19 |
| configured-denied | 1 | 1 | 0.15 |
| configured-exhausted | 5 | 1 | 150.17 |

## Exact diff

```diff
diff --git a/ci/run.sh b/ci/run.sh
index 1a7a9fd1..1aefa725 100755
--- a/ci/run.sh
+++ b/ci/run.sh
@@ -22,6 +22,10 @@ git cat-file -e "$base^{commit}"
 job=$(mktemp -d "${TMPDIR:-/tmp}/ducktyper-${lane}.XXXXXXXX")
 export DT_CI_HEAD=$head DT_CI_BASE=$base
 export HOME="$job/home" npm_config_cache="$job/npm-cache"
+# Retry idempotent registry reads inside this execution, never test commands or
+# whole pipelines. Four retries wait 10/20/40/80 seconds; lane timeouts still bind.
+export npm_config_fetch_retries=4 npm_config_fetch_retry_factor=2
+export npm_config_fetch_retry_mintimeout=10000 npm_config_fetch_retry_maxtimeout=120000
 mkdir -p "$HOME" "$job/evidence"
 git clone --quiet --no-hardlinks --no-local "$source_root" "$job/source"
 cd "$job/source"
diff --git a/docs/CI_WOODPECKER.md b/docs/CI_WOODPECKER.md
index 82f35b96..a2081f13 100644
--- a/docs/CI_WOODPECKER.md
+++ b/docs/CI_WOODPECKER.md
@@ -49,6 +49,23 @@ credentials. The existing trusted controller independently observes every
 required leaf, configuration digest, worker identity and execution result.
 `ci/report.mjs` is an additional consistency check, not publication authority.
 
+Registry reads use npm's bounded transport retry policy: four retries, factor 2,
+10-second minimum delay and 120-second maximum delay (10/20/40/80 seconds between
+attempts). These settings cover idempotent registry reads on network failures or
+HTTP 5xx responses, as specified by [npm's fetch configuration](https://docs.npmjs.com/cli/v10/using-npm/config/#fetch-retries).
+They do not retry tests, lifecycle scripts or whole CI executions. Existing lane
+timeouts still bound total runtime; exhausted installation failures fail the lane.
+Caches remain isolated per job. Persistent caches and registry mirrors require a
+separate provisioning change.
+
+The trusted verifier rejects Woodpecker restarts with a nonzero `rerun_count`,
+even when all steps pass. After investigating a failed execution, use the
+installed controller's `zeo ci server request --runtime-root <root> --policy <id>
+--pull <number> --generation <attempt-name>` to request a fresh execution bound
+to the current head and base. Preserve the failed run's evidence. Do not use an
+empty commit or loosen the verifier to qualify a restart. The controller selects
+and binds source; the caller does not supply replacement source or policy bytes.
+
 A failed, cancelled, missing or skipped required leaf must remain unsuccessful.
 `ci/retain.mjs` emits render evidence and the release proof bundle into
 controller-retained logs without upload credentials. The normal artifact budget

```

## Probe result

```json
{
  "config": {
    "npm_config_fetch_retries": "4",
    "npm_config_fetch_retry_factor": "2",
    "npm_config_fetch_retry_mintimeout": "10000",
    "npm_config_fetch_retry_maxtimeout": "120000"
  },
  "results": [
    {
      "scenario": "default-reset",
      "configured": false,
      "exitCode": 1,
      "attempts": 3,
      "attemptSeconds": [
        0.15,
        10.16,
        70.16
      ],
      "durationSeconds": 70.17,
      "stdout": "{\n  \"error\": {\n    \"code\": \"ECONNRESET\",\n    \"summary\": \"request to http://127.0.0.1:59718/fetch-probe failed, reason: socket hang up\",\n    \"detail\": \"This is a problem related to network connectivity.\\nIn most cases you are behind a proxy or have bad network settings.\\n\\nIf you are behind a proxy, please make sure that the 'proxy' config is set properly.  See: 'npm help config'\"\n  }\n}\n",
      "stderr": "npm error code ECONNRESET\nnpm error errno ECONNRESET\nnpm error network request to http://127.0.0.1:59718/fetch-probe failed, reason: socket hang up\nnpm error network This is a problem related to network connectivity.\nnpm error network In most cases you are behind a proxy or have bad network settings.\nnpm error network\nnpm error network If you are behind a proxy, please make sure that the 'proxy' config is set properly.  See: 'npm help config'\nnpm error A complete log of this run can be found in: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/npm-fetch-probe-5gtg8hfm/cache/_logs/2026-09-21T03_31_02_719Z-debug-0.log\n"
    },
    {
      "scenario": "configured-reset",
      "configured": true,
      "exitCode": 0,
      "attempts": 4,
      "attemptSeconds": [
        0.15,
        10.15,
        30.15,
        70.16
      ],
      "durationSeconds": 70.19,
      "stdout": "\"1.0.0\"\n",
      "stderr": ""
    },
    {
      "scenario": "configured-denied",
      "configured": true,
      "exitCode": 1,
      "attempts": 1,
      "attemptSeconds": [
        0.14
      ],
      "durationSeconds": 0.15,
      "stdout": "{\n  \"error\": {\n    \"code\": \"E403\",\n    \"summary\": \"403 Forbidden - GET http://127.0.0.1:59720/fetch-probe - forbidden\",\n    \"detail\": \"In most cases, you or one of your dependencies are requesting a package version that is forbidden by your security policy, or on a server you do not have access to.\"\n  }\n}\n",
      "stderr": "npm error code E403\nnpm error 403 403 Forbidden - GET http://127.0.0.1:59720/fetch-probe - forbidden\nnpm error 403 In most cases, you or one of your dependencies are requesting a package version that is forbidden by your security policy, or on a server you do not have access to.\nnpm error A complete log of this run can be found in: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/npm-fetch-probe-riktwyrq/cache/_logs/2026-09-21T03_31_02_712Z-debug-0.log\n"
    },
    {
      "scenario": "configured-exhausted",
      "configured": true,
      "exitCode": 1,
      "attempts": 5,
      "attemptSeconds": [
        0.14,
        10.15,
        30.15,
        70.15,
        150.16
      ],
      "durationSeconds": 150.17,
      "stdout": "{\n  \"error\": {\n    \"code\": \"ECONNRESET\",\n    \"summary\": \"request to http://127.0.0.1:59721/fetch-probe failed, reason: socket hang up\",\n    \"detail\": \"This is a problem related to network connectivity.\\nIn most cases you are behind a proxy or have bad network settings.\\n\\nIf you are behind a proxy, please make sure that the 'proxy' config is set properly.  See: 'npm help config'\"\n  }\n}\n",
      "stderr": "npm error code ECONNRESET\nnpm error errno ECONNRESET\nnpm error network request to http://127.0.0.1:59721/fetch-probe failed, reason: socket hang up\nnpm error network This is a problem related to network connectivity.\nnpm error network In most cases you are behind a proxy or have bad network settings.\nnpm error network\nnpm error network If you are behind a proxy, please make sure that the 'proxy' config is set properly.  See: 'npm help config'\nnpm error A complete log of this run can be found in: /var/folders/4r/rgcwygr916g968vr2937yx8c0000gn/T/npm-fetch-probe-e1yuqf0g/cache/_logs/2026-09-21T03_31_02_716Z-debug-0.log\n"
    }
  ]
}
```

## Reproduction probe

```python
import http.server,threading,subprocess,os,tempfile,pathlib,json,time,concurrent.futures,re
source=pathlib.Path('/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/ci/run.sh').read_text()
config=dict(re.findall(r'(npm_config_fetch_\w+)=(\d+)',source));assert len(config)==4
out=pathlib.Path('/Users/rodbot/Documents/SA_Media/recon/overnight-20260921/ci-fetch/isolated-registry');out.mkdir(exist_ok=True)
def probe(name,mode,configured):
 attempts=[]
 class Handler(http.server.BaseHTTPRequestHandler):
  def log_message(self,*args):pass
  def do_GET(self):
   if self.path != "/fetch-probe":
    self.send_response(404);self.end_headers();return
   attempts.append(time.monotonic())
   if mode=='denied':
    self.send_response(403);self.end_headers();self.wfile.write(b'{"error":"forbidden"}');return
   if mode=='exhausted' or len(attempts)<=3:
    self.connection.shutdown(2);self.connection.close();return
   body=json.dumps({'name':'fetch-probe','dist-tags':{'latest':'1.0.0'},'versions':{'1.0.0':{'name':'fetch-probe','version':'1.0.0'}}}).encode()
   self.send_response(200);self.send_header('Content-Type','application/json');self.send_header('Content-Length',str(len(body)));self.end_headers();self.wfile.write(body)
 server=http.server.ThreadingHTTPServer(('127.0.0.1',0),Handler)
 thread=threading.Thread(target=server.serve_forever,daemon=True);thread.start()
 with tempfile.TemporaryDirectory(prefix='npm-fetch-probe-') as d:
  env={k:v for k,v in os.environ.items() if not k.lower().startswith('npm_config_')}
  env['PATH']='/Users/rodbot/.nvm/versions/node/v24.19.0/bin:'+env['PATH'];env['npm_config_update_notifier']='false';env['npm_config_cache']=d+'/cache';env['npm_config_userconfig']=d+'/npmrc';env['npm_config_globalconfig']=d+'/globalrc'
  if configured:env.update(config)
  start=time.monotonic();run=subprocess.run(['npm','view','fetch-probe','version','--json','--registry',f'http://127.0.0.1:{server.server_port}'],cwd=d,env=env,capture_output=True,text=True,timeout=240)
  result={'scenario':name,'configured':configured,'exitCode':run.returncode,'attempts':len(attempts),'attemptSeconds':[round(t-start,2) for t in attempts],'durationSeconds':round(time.monotonic()-start,2),'stdout':run.stdout,'stderr':run.stderr}
 server.shutdown();server.server_close()
 (out/(name+'.json')).write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result),flush=True);return result
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
 results=list(pool.map(lambda args:probe(*args),[('default-reset','reset',False),('configured-reset','reset',True),('configured-denied','denied',True),('configured-exhausted','exhausted',True)]))
assert results[0]['exitCode']!=0 and results[0]['attempts']==3
assert results[1]['exitCode']==0 and results[1]['attempts']==4
assert results[2]['exitCode']!=0 and results[2]['attempts']==1
assert results[3]['exitCode']!=0 and results[3]['attempts']==5
(out/'probe-summary.json').write_text(json.dumps({'config':config,'results':results},indent=2)+'\n')
print('All real npm transport assertions passed.',flush=True)

```
