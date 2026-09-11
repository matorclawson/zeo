import subprocess,json
files=['/tmp/bridge-receipt-review-v4.py', '/tmp/bridge-receipt-race-review-v5.py', '/tmp/bridge-transport-binding-review-v3.py']
results=[subprocess.run(["uv","run","python","-u",p],timeout=120).returncode for p in files]
print(json.dumps({"harness_exit_codes":results}))
raise SystemExit(any(results))
