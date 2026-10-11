import assert from 'node:assert/strict';
import { registryKind, boundedProcess } from './registry-concurrency-probe-v1.mjs';
assert.equal(registryKind('http://127.0.0.1:7071/'), 'expected-loopback');
assert.equal(registryKind('https://registry.npmjs.org/'), 'public-npmjs');
for (const value of ['http://localhost:7071/', 'http://user:secret@127.0.0.1:7071/',
  'http://127.0.0.1:7071/?x=1', 'garbage']) assert.equal(registryKind(value), 'other');
const normal = await boundedProcess(process.execPath, ['-e', 'console.log("done")'],
  { deadlineMs: 2000, byteCap: 1024 });
assert.equal(normal.exit, 0); assert.equal(normal.stoppedAtBound, false);
const timeout = await boundedProcess(process.execPath, ['-e', 'setInterval(()=>{},1000)'],
  { deadlineMs: 150, byteCap: 1024 });
assert.equal(timeout.stoppedAtBound, true); assert.equal(timeout.signal, 'SIGTERM');
const overflow = await boundedProcess(process.execPath,
  ['-e', 'setInterval(()=>process.stdout.write("x".repeat(4096)),10)'],
  { deadlineMs: 2000, byteCap: 100 });
assert.equal(overflow.stoppedAtBound, true); assert.equal(overflow.logTruncated, true);
assert.equal(overflow.retainedBytes, 0);
console.log('PASS registry classification, normal exit, process-group deadline and log cap');
