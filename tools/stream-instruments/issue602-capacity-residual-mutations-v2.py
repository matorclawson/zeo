#!/usr/bin/env python3
# PROVES: Named residual tests reject deliberate capacity, adoption and operating-count defects in an isolated source copy.
# PAID-FAILURE: Issue602 elder2 identified always-true, always-false, overflow and metric mutants that previously survived.
# proven-at: rodriveracom/zero-employee@0179baf0887b8c3aa1a9d6a67f7b6608dd39e369
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

runtime, output = map(lambda p: Path(p).resolve(), sys.argv[1:])
assert not subprocess.check_output(['git', '-C', str(runtime), 'status', '--porcelain'])
assert subprocess.check_output(['git', '-C', str(runtime), 'rev-parse', 'HEAD']).decode().strip() == '0179baf0887b8c3aa1a9d6a67f7b6608dd39e369'
mutants = []

def add(name, file, old, new, test):
    mutants.append((name, file, old, new, test))

controller = 'internal/lifecycle/capacity_controller.go'
recovery = 'internal/lifecycle/capacity_recovery.go'
forecast = 'internal/lifecycle/capacity.go'
for method, variable in [('Ingest', 'active'), ('ObserveProvider', 'policies'), ('InvalidateEndpoint', 'policies')]:
    text = (runtime / controller).read_text()
    start = text.index('func (c *CapacityController) ' + method + '(')
    end = text.index('\nfunc ', start + 1)
    original = text[start:end]
    needle = f'{variable}, _, err := c.scanPolicies()'
    assert original.count(needle) == 1
    add('strict-' + method, controller, original, original.replace(needle, f'{variable}, err := c.policies()'), 'TestHealthyCapacityTelemetrySurvivesCorruptSibling')
text = (runtime / recovery).read_text()
start = text.index('func (r *RotationController) preparedBatchMatches(')
end = text.index('\n// Use the same earliest', start)
original = text[start:end]
for value in ('true', 'false'):
    add('batch-always-' + value, recovery, original, 'func (r *RotationController) preparedBatchMatches(command LifecycleCommand) bool { return ' + value + ' }\n', 'TestCapacityBatchHandover')
add('adopt-twice', 'internal/lifecycle/rotation_continuity.go', 'status.Plan.PreparedHandoverCommandID == plan.PreparedHandoverCommandID {', 'status.Plan.PreparedHandoverCommandID == plan.PreparedHandoverCommandID && false {', 'TestCapacityPreparedHandoverCannotBeAdoptedTwiceAfterTerminalState')
add('drop-held-count', 'internal/service/operations.go', 'r.HeldOccurrences++', 'r.HeldOccurrences += 0', 'TestOperationsReportsHeldOccurrencesSeparatelyAcrossRestart')
add('drop-metric-epoch', recovery, 'fmt.Sprintf("%d-%s.json", p.Epoch, capacityDigest(', 'fmt.Sprintf("%s.json", capacityDigest(', 'TestExhaustionMetricUsesEpochWindowAndResetAndRecoversSample')
add('drop-sample-recovery', controller, 's.ObservedExhaustionAt = firstCapacityExhaustion(samples, p, s.Forecast.WindowID, *s.Forecast.ResetsAt)', 's.ObservedExhaustionAt = nil', 'TestExhaustionMetricUsesEpochWindowAndResetAndRecoversSample')
add('persist-newer-actual', controller, 'canonicalJSON(firstCapacityExhaustion(samples, p, w.ID, w.ResetsAt))', 'canonicalJSON(s.ObservedAt)', 'TestExhaustionMetricUsesEpochWindowAndResetAndRecoversSample')
add('drop-overflow-invalidation', 'internal/lifecycle/codex.go', 's.capacityOverflow.Store(true)', 's.capacityOverflow.Store(false)', 'TestCodexCapacityOverflowDoesNotBlockReaderAndInvalidatesPolicy')
original = '\t\t\tselect {\n\t\t\tcase s.capacityQueue <- capacityNotice{method, data, time.Now().UTC()}:\n\t\t\tdefault:\n\t\t\t\t// Lost telemetry, including a possible account change, cannot\n\t\t\t\t// leave the old policy trusted. The worker invalidates it.\n\t\t\t\ts.capacityOverflow.Store(true)\n\t\t\t}'
add('blocking-overflow-send', 'internal/lifecycle/codex.go', original, 's.capacityQueue <- capacityNotice{method, data, time.Now().UTC()}', 'TestCodexCapacityOverflowDoesNotBlockReaderAndInvalidatesPolicy')
for name, old, new in [
    ('policy', 'sample.PolicyID != p.PolicyID || ', ''),
    ('epoch', 'sample.Epoch != p.Epoch || ', ''),
    ('future', 'sample.ObservedAt.After(now) || ', ''),
    ('stale', 'now.Sub(sample.ObservedAt) > p.MaxAge {', 'false {'),
    ('window', 'window.ID == w.ID && ', ''),
    ('reset', 'window.ResetsAt.Equal(w.ResetsAt) && ', ''),
]:
    add('drop-high-water-' + name, forecast, old, new, 'TestCapacityHighWaterFiltersForeignAndStaleSamples')

with tempfile.TemporaryDirectory(prefix='zeo-residual-mutations-') as directory:
    root = Path(directory)
    for name in ('internal', 'contracts', 'protocol'):
        shutil.copytree(runtime / name, root / name)
    for name in ('go.mod', 'go.sum'):
        shutil.copy2(runtime / name, root / name)
    hashes = {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(root.rglob('*')) if p.is_file()}
    selected = '|'.join(sorted({m[4] for m in mutants}))
    baseline = subprocess.run(['go', 'test', '-count=1', '-timeout=60s', './internal/lifecycle', './internal/service', '-run', selected], cwd=root, capture_output=True, text=True, timeout=120)
    receipt = {'source_head': subprocess.check_output(['git', '-C', str(runtime), 'rev-parse', 'HEAD']).decode().strip(), 'input_hashes': hashes, 'baseline': {'exit_code': baseline.returncode, 'output': baseline.stdout + baseline.stderr}, 'mutants': []}
    assert baseline.returncode == 0, receipt['baseline']
    for name, file, old, new, test in mutants:
        path = root / file
        original = path.read_text()
        assert original.count(old) == 1, (name, original.count(old))
        try:
            path.write_text(original.replace(old, new))
            result = subprocess.run(['go', 'test', '-count=1', '-timeout=15s', './' + str(Path(file).parent), '-run', test], cwd=root, capture_output=True, text=True, timeout=90)
            log = result.stdout + result.stderr
            caught = result.returncode != 0 and '--- FAIL: ' + test in log and '[build failed]' not in log
            receipt['mutants'].append({'name': name, 'file': file, 'old': old, 'new': new, 'test': test, 'exit_code': result.returncode, 'rejected_by_test': caught, 'output': log})
            print(name, 'REJECTED' if caught else 'SURVIVED_OR_INVALID', flush=True)
            assert caught, log
        finally:
            path.write_text(original)
    assert all(hashlib.sha256((root / p).read_bytes()).hexdigest() == digest for p, digest in hashes.items())
with output.open('x') as file:
    json.dump(receipt, file, indent=2)
    file.write('\n')
print(json.dumps({'receipt': str(output), 'mutants_rejected': len(receipt['mutants'])}))
