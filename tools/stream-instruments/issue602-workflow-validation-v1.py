#!/usr/bin/env python3
# PROVES: Logs command exits with clean Git head/tree and optional executable digest before and after execution.
# PAID-FAILURE: Issue602 reviewers could not attribute full-gate and launchd logs from their bytes.
# proven-at: rodriveracom/zero-employee@ffa5379159171a134d5409417370093d363110cb
import argparse
import datetime
import hashlib
import json
from pathlib import Path
import subprocess
import sys

parser = argparse.ArgumentParser()
parser.add_argument('--runtime', required=True)
parser.add_argument('--log', required=True)
parser.add_argument('--binary')
parser.add_argument('command', nargs=argparse.REMAINDER)
a = parser.parse_args()
root = Path(a.runtime).resolve()
command = a.command[1:] if a.command and a.command[0] == '--' else a.command
assert command

def git(*args):
    return subprocess.check_output(['git', '-C', str(root), *args]).decode().strip()

assert git('status', '--porcelain') == ''
head, tree = git('rev-parse', 'HEAD'), git('rev-parse', 'HEAD^{tree}')
evidence = dict(source=head, tree=tree, dirty=False, command=command, started_at=datetime.datetime.now(datetime.timezone.utc).isoformat())
if a.binary:
    binary = Path(a.binary).resolve()
    evidence.update(binary=str(binary), binary_sha256=hashlib.sha256(binary.read_bytes()).hexdigest())
    evidence['build_metadata'] = subprocess.check_output(['go', 'version', '-m', str(binary)]).decode()
with Path(a.log).open('x') as log:
    log.write('VALIDATION_START=' + json.dumps(evidence, sort_keys=True) + '\n')
    log.flush()
    result = subprocess.run(command, cwd=root, stdout=log, stderr=subprocess.STDOUT)
    unchanged = git('rev-parse', 'HEAD') == head and git('status', '--porcelain') == ''
    binary_unchanged = not a.binary or hashlib.sha256(binary.read_bytes()).hexdigest() == evidence['binary_sha256']
    log.write('\nVALIDATION_END=' + json.dumps(dict(source=head, exit_code=result.returncode, source_unchanged=unchanged, binary_unchanged=binary_unchanged), sort_keys=True) + '\n')
assert unchanged and binary_unchanged
print(json.dumps(dict(log=a.log, source=head, exit_code=result.returncode)))
sys.exit(result.returncode)
