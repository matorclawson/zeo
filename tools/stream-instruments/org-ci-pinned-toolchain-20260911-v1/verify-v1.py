# PROVES: Exact workflow rejects a damaged wheel before install and supplies the batch CLI for the complete gate.
# PAID-FAILURE: Released per-file CLI timed out after only 32 of 460 artifacts.
# proven-at: rodriveracom/org-zeroemployeeorg@42be26ffe87ad472435aa7dda6672ec19a56c142
from pathlib import Path
import os, subprocess, tempfile, textwrap
workflow = Path('.github/workflows/zeo.yml').read_text()
marker = '      - name: Install pinned zero-employee batch CLI\n'
assert workflow.count(marker) == 1
step = workflow.split(marker)[1].split('      - name: ZEO CLI smoke')[0]
install = textwrap.dedent(step.split('        run: |\n', 1)[1])
wheel = Path('.github/ci-toolchain/zero-employee-e786b8f-v1/zero_employee-0.12.0-py3-none-any.whl')
with tempfile.TemporaryDirectory(prefix='zeo-tampered-wheel-') as temp:
    scratch = Path(temp)
    damaged = scratch / wheel
    damaged.parent.mkdir(parents=True)
    payload = bytearray(wheel.read_bytes())
    payload[-1] ^= 1
    damaged.write_bytes(payload)
    bindir = scratch / 'bin'
    bindir.mkdir()
    sentinel = scratch / 'installer-called'
    stub = bindir / 'uv'
    stub.write_text('#!/bin/sh\ntouch "$MARKER"\nexit 99\n')
    stub.chmod(0o755)
    result = subprocess.run(['bash', '-c', install], cwd=scratch,
        env=dict(os.environ, PATH=str(bindir) + os.pathsep + os.environ['PATH'], MARKER=str(sentinel)),
        capture_output=True, text=True)
    assert result.returncode != 0 and not sentinel.exists(), result.stdout + result.stderr
    assert 'FAILED' in result.stdout + result.stderr
    print('PASS exact workflow rejects tampered wheel before installer', flush=True)
subprocess.run(['bash', '-c', install], check=True)
tools = Path(subprocess.check_output(['uv', 'tool', 'dir'], text=True).strip())
zeo = str(tools / 'zero-employee/bin/zeo')
assert '--commit-check PATH [PATH ...]' in subprocess.check_output([zeo, 'help', '--all'], text=True)
print('PASS actual pinned workflow install supplies canonical batch CLI', flush=True)
subprocess.run(['make', 'verify', 'ZEO=' + zeo], check=True)
subprocess.run(['python3', 'tools/corpus-verify/ci_changed_governance_v2.py', '--base',
    '0684d3a361f76fb873f5d0691968681ca8c56979', '--head',
    '42be26ffe87ad472435aa7dda6672ec19a56c142', '--zeo', zeo], check=True)
