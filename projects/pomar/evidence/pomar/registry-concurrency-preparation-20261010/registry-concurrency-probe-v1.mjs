// Unsigned development diagnostic only. Never a release or lifecycle proof.
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { execFileSync, spawn } from 'node:child_process';
import { pathToFileURL } from 'node:url';

export function registryKind(value) {
  try {
    const u = new URL(value);
    if (u.username || u.password || u.search || u.hash) return 'other';
    if (u.protocol === 'http:' && u.hostname === '127.0.0.1' && u.port === '7071' && u.pathname === '/') return 'expected-loopback';
    if (u.protocol === 'https:' && u.hostname === 'registry.npmjs.org' && !u.port && u.pathname === '/') return 'public-npmjs';
  } catch {}
  return 'other';
}

export async function boundedProcess(command, args, { deadlineMs, byteCap, logPath }) {
  return new Promise(resolve => {
    const child = spawn(command, args, { detached: true, stdio: ['ignore', 'pipe', 'pipe'] });
    let bytes = 0, output = '', stopped = false, finished = false, escalation;
    const signal = kind => {
      if (!child.pid) return;
      try { process.kill(-child.pid, kind); } catch (e) { if (e.code !== 'ESRCH') throw e; }
    };
    const stop = () => {
      if (stopped) return;
      stopped = true; signal('SIGTERM');
      escalation = setTimeout(() => signal('SIGKILL'), 5000);
    };
    const timer = setTimeout(stop, deadlineMs);
    const collect = chunk => {
      bytes += chunk.length;
      if (bytes > byteCap) stop(); else output += chunk.toString();
    };
    child.stdout.on('data', collect); child.stderr.on('data', collect);
    const finish = (exit, terminationSignal, error) => {
      if (finished) return;
      finished = true; clearTimeout(timer); clearTimeout(escalation);
      if (logPath) writeFileSync(logPath, output);
      resolve({ exit, signal: terminationSignal, errorCode: error?.code ?? null,
        stoppedAtBound: stopped, observedBytes: bytes, retainedBytes: Buffer.byteLength(output),
        logTruncated: bytes > byteCap });
    };
    child.once('error', error => finish(null, null, error));
    child.once('close', (exit, terminationSignal) => finish(exit, terminationSignal));
  });
}

export async function main() {
  const report = { schema: 'pomar.registry-concurrency-probe/v1', fixtureOnly: true,
    productionQualified: false, observedUtc: new Date().toISOString(), uid: process.getuid(),
    node: process.version, b1: { requests: [], completionsPerSecond: {} }, b2: { run: false } };
  mkdirSync('/pomar/outputs', { recursive: true });
  let passed = false;
  try {
    const lockBytes = readFileSync('package-lock.json');
    report.lockSha256 = createHash('sha256').update(lockBytes).digest('hex');
    if (report.lockSha256 !== '5da808d85c64ee8e5b596967803f321652639c2fc3b0c0d1f177122960f05146') throw Error('lock mismatch');
    const lock = JSON.parse(lockBytes);
    const config = name => execFileSync('npm', ['config', 'get', name], { encoding: 'utf8', timeout: 10000,
      maxBuffer: 65536, stdio: ['ignore', 'pipe', 'pipe'] }).trim();
    report.npm = execFileSync('npm', ['--version'], { encoding: 'utf8', timeout: 10000,
      maxBuffer: 65536, stdio: ['ignore', 'pipe', 'pipe'] }).trim();
    const registry = config('registry');
    const replace = config('replace-registry-host');
    report.npmConfig = { registry: registryKind(registry), replaceRegistryHost: ['npmjs', 'always', 'never'].includes(replace) ? replace : 'other' };
    for (const name of ['audit', 'offline', 'ignore-scripts', 'update-notifier']) {
      const v = config(name); report.npmConfig[name] = v === 'true' ? true : v === 'false' ? false : 'other';
    }
    if (report.npmConfig.registry !== 'expected-loopback') throw Error('effective registry refused');
    const selected = JSON.parse(readFileSync('selected-routes.json', 'utf8'));
    if (selected.length !== 32 || new Set(selected.map(r => r.resolved)).size !== 32) throw Error('selection mismatch');
    for (const row of selected) {
      const entry = lock.packages[row.package];
      if (!entry || entry.resolved !== row.resolved || entry.integrity !== row.integrity) throw Error('selection not locked');
      const u = new URL(row.resolved);
      if (u.protocol !== 'https:' || u.hostname !== 'registry.npmjs.org' || u.username || u.password || u.search || u.hash) throw Error('route refused');
    }
    const start = Date.now();
    await Promise.all(selected.map(async selectedRow => {
      const row = { package: selectedRow.package, path: new URL(selectedRow.resolved).pathname,
        startedUtc: new Date().toISOString(), startedMs: Date.now() - start, bytes: 0, integrityMatch: false };
      report.b1.requests.push(row);
      try {
        const response = await fetch(new URL(row.path, registry), { redirect: 'error', signal: AbortSignal.timeout(30000) });
        row.status = response.status;
        if (row.status !== 200) throw Error('locked route refused');
        const h = createHash('sha512');
        for await (const chunk of response.body) {
          row.bytes += chunk.length;
          if (row.bytes > 1024 * 1024) throw Error('tarball cap exceeded');
          h.update(chunk);
        }
        row.integrityMatch = 'sha512-' + h.digest('base64') === selectedRow.integrity;
        if (!row.integrityMatch) throw Error('integrity mismatch');
      } catch (error) {
        row.error = { name: error.name, code: error.code ?? null };
      } finally {
        row.finishedUtc = new Date().toISOString(); row.finishedMs = Date.now() - start;
        const second = Math.floor(row.finishedMs / 1000);
        report.b1.completionsPerSecond[second] = (report.b1.completionsPerSecond[second] ?? 0) + 1;
      }
    }));
    report.b1.pass = report.b1.requests.every(r => r.status === 200 && r.integrityMatch);
    report.b1.declaredWarmRoutes = report.b1.requests.filter(r => r.integrityMatch).map(r => r.path).sort();
    writeFileSync('/pomar/outputs/b1.json', JSON.stringify(report, null, 2) + '\n');
    if (!report.b1.pass) throw Error('B1 failed; B2 not run');
    // Cache is fresh for this guest but the host relay has the declared B1 routes.
    // No registry override, lifecycle script, auth seed, provider input or audit.
    const cache = '/tmp/pomar-npm-b2-cache'; mkdirSync(cache, { recursive: false });
    report.b2 = { run: true, startedUtc: new Date().toISOString(),
      relayWarmRoutes: report.b1.declaredWarmRoutes,
      args: ['ci', '--ignore-scripts', '--no-audit', '--no-fund', '--cache=' + cache,
        '--fetch-timeout=30000', '--fetch-retries=0', '--loglevel=verbose'] };
    report.b2.process = await boundedProcess('npm', report.b2.args, { deadlineMs: 600000,
      byteCap: 4 * 1024 * 1024, logPath: '/pomar/outputs/npm-ci.log' });
    report.b2.finishedUtc = new Date().toISOString();
    report.b2.pass = report.b2.process.exit === 0 && !report.b2.process.stoppedAtBound && !report.b2.process.logTruncated;
    passed = report.b2.pass;
  } catch (error) {
    report.error = { name: error.name, code: error.code ?? null,
      message: error.message.replace(/https?:\/\/\S+/g, '[url omitted]') };
  } finally {
    report.verdict = passed ? 'PASS_CONCURRENT_AND_NPM_INSTALL_ONLY' : 'FAILED_B_DIAGNOSTIC';
    writeFileSync('/pomar/outputs/probe.json', JSON.stringify(report, null, 2) + '\n');
    console.log(JSON.stringify({ verdict: report.verdict, b1Pass: report.b1.pass ?? false,
      b2Run: report.b2.run, b2Pass: report.b2.pass ?? false }));
    process.exitCode = passed ? 0 : 1;
  }
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) await main();
