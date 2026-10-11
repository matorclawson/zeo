// Diagnostic fixture only: no install, provider call or production acceptance.
import { readFileSync, writeFileSync, existsSync, mkdirSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { execFileSync, spawn } from 'node:child_process';

const expectedLock = '5da808d85c64ee8e5b596967803f321652639c2fc3b0c0d1f177122960f05146';
const report = { schema: 'pomar.registry-probe/v1', observedUtc: new Date().toISOString(),
  fixtureOnly: true, productionSourceQualified: false, node: process.version,
  uid: process.getuid(), gid: process.getgid(), requests: [] };
const config = name => execFileSync('npm', ['config', 'get', name],
  { encoding: 'utf8', timeout: 10000, maxBuffer: 65536, stdio: ['ignore', 'pipe', 'pipe'] }).trim();
let passed = false;
try {
  mkdirSync('/pomar/outputs', { recursive: true });
  const bytes = readFileSync('package-lock.json');
  report.lockSha256 = createHash('sha256').update(bytes).digest('hex');
  if (report.lockSha256 !== expectedLock) throw Error('lock mismatch');
  report.npm = execFileSync('npm', ['--version'], { encoding: 'utf8', timeout: 10000,
    maxBuffer: 65536, stdio: ['ignore', 'pipe', 'pipe'] }).trim();
  const registry = new URL(config('registry'));
  if (registry.username || registry.password || registry.protocol !== 'http:' ||
      registry.hostname !== '127.0.0.1' || registry.port !== '7071' || registry.pathname !== '/') {
    throw Error('inherited registry outside expected local relay');
  }
  report.registry = registry.origin + '/';
  const names = ['HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY', 'NO_PROXY', 'http_proxy',
    'https_proxy', 'all_proxy', 'no_proxy', 'npm_config_registry', 'NPM_CONFIG_REGISTRY',
    'NODE_EXTRA_CA_CERTS', 'SSL_CERT_FILE', 'SSL_CERT_DIR'];
  report.settingPresence = Object.fromEntries(names.map(name => [name, Boolean(process.env[name])]));
  const cafile = config('cafile');
  report.registryCa = { customFileConfigured: Boolean(cafile && cafile !== 'null'),
    customFileExists: Boolean(cafile && cafile !== 'null' && existsSync(cafile)),
    strictSsl: config('strict-ssl') === 'true', registryTransport: 'http loopback relay' };
  report.dns = { resolvConfPresent: existsSync('/etc/resolv.conf'), nameserverCount: 0 };
  if (report.dns.resolvConfPresent) {
    report.dns.nameserverCount = readFileSync('/etc/resolv.conf', 'utf8').split('\n')
      .filter(line => /^\s*nameserver\s+/.test(line)).length;
  }
  const lock = JSON.parse(bytes);
  for (const name of ['node_modules/is-number', 'node_modules/@babel/helper-validator-identifier']) {
    const entry = lock.packages[name];
    const original = new URL(entry.resolved);
    if (original.protocol !== 'https:' || original.hostname !== 'registry.npmjs.org' ||
        original.username || original.password || original.search || original.hash) throw Error('unexpected lock route');
    const row = { package: name, path: original.pathname, bytes: 0, integrityMatch: false };
    report.requests.push(row);
    const response = await fetch(new URL(original.pathname, registry), { redirect: 'error',
      signal: AbortSignal.timeout(15000) });
    row.status = response.status;
    if (response.status !== 200) throw Error('locked tarball HTTP refusal');
    const hash = createHash('sha512');
    for await (const chunk of response.body) {
      row.bytes += chunk.length;
      if (row.bytes > 1024 * 1024) throw Error('diagnostic body cap exceeded');
      hash.update(chunk);
    }
    row.integrityMatch = 'sha512-' + hash.digest('base64') === entry.integrity;
    if (!row.integrityMatch) throw Error('locked tarball integrity mismatch');
  }
  // Ping is a negative route control, never registry health or a new allowlist.
  const ping = await new Promise(resolve => {
    const child = spawn('npm', ['ping', '--fetch-timeout=10000', '--fetch-retries=0',
      '--loglevel=verbose', '--json'], { detached: true, stdio: ['ignore', 'pipe', 'pipe'] });
    let output = '', bytes = 0, stopped = false, finished = false, escalation;
    const signalGroup = signal => {
      if (!child.pid) return;
      try { process.kill(-child.pid, signal); } catch (error) {
        if (error.code !== 'ESRCH') report.pingSignalError = error.code;
      }
    };
    const stop = () => {
      if (stopped) return;
      stopped = true;
      signalGroup('SIGTERM');
      escalation = setTimeout(() => signalGroup('SIGKILL'), 5000);
    };
    const timer = setTimeout(stop, 60000);
    const collect = chunk => {
      bytes += chunk.length;
      if (bytes > 262144) stop();
      else output += chunk.toString();
    };
    child.stdout.on('data', collect);
    child.stderr.on('data', collect);
    const finish = (code, signal, error) => {
      if (finished) return;
      finished = true;
      clearTimeout(timer);
      clearTimeout(escalation);
      const status = /npm http fetch GET (\d{3}) http:\/\/127\.0\.0\.1:7071\/\-\/ping/.exec(output);
      // The fresh fixture/image contains no auth config; retain bounded verbose
      // output only in this owner-private diagnostic, never print full env.
      writeFileSync('/pomar/outputs/npm-ping.log', output);
      resolve({ exit: code, signal, errorCode: error?.code, deadlineExceeded: stopped,
        observedHttpStatus: status ? Number(status[1]) : null,
        expectedNonTarballRefusal: true, logBytes: Buffer.byteLength(output) });
    };
    child.once('error', error => finish(null, null, error));
    child.once('close', (code, signal) => finish(code, signal));
  });
  report.ping = ping;
  passed = report.requests.every(row => row.status === 200 && row.integrityMatch);
} catch (error) {
  report.error = { name: error.name, code: error.code ?? null, message: error.message.replace(/https?:\/\/\S+/g, '[url omitted]') };
} finally {
  report.verdict = passed ? 'PASS_LOCKED_TARBALL_TRANSPORT_ONLY' : 'FAILED_DIAGNOSTIC';
  mkdirSync('/pomar/outputs', { recursive: true });
  writeFileSync('/pomar/outputs/probe.json', JSON.stringify(report, null, 2) + '\n');
  console.log(JSON.stringify(report));
  process.exitCode = passed ? 0 : 1;
}
