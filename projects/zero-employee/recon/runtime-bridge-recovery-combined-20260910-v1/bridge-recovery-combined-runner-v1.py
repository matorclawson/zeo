import subprocess,json
commands=[['uv', 'run', 'python', '-u', '/tmp/bridge-receipt-review-v4.py'], ['uv', 'run', 'python', '-u', '/tmp/bridge-receipt-race-review-v5.py'], ['uv', 'run', 'python', '-u', '/tmp/bridge-transport-binding-review-v3.py'], ['uv', 'run', 'python', '-u', '/tmp/attempt-recovery-review-v2.py'], ['uv', 'run', 'pytest', '-q', 'tests/test_relay.py::test_register_reconciles_within_window_before_refusing', 'tests/test_relay.py::test_register_reconciles_within_window_against_a_real_cross_process_retire']]
results=[]
for command in commands:
 try:
  result=subprocess.run(command,timeout=40);results.append(result.returncode)
 except subprocess.TimeoutExpired:
  print("REVIEW SUBPROCESS DEADLINE",command,flush=True);results.append(124)
print(json.dumps({"review_exit_codes":results}),flush=True)
raise SystemExit(any(results))
