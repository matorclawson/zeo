import { readFileSync, writeFileSync } from 'node:fs';
const [logPath, probePath, outputPath] = process.argv.slice(2);
if (!logPath || !probePath || !outputPath) throw Error('three exact paths required');
const log = readFileSync(logPath, 'utf8');
if (Buffer.byteLength(log) > 4 * 1024 * 1024) throw Error('proxy log cap');
const probe = JSON.parse(readFileSync(probePath, 'utf8'));
const warm = new Set(probe.b1.declaredWarmRoutes ?? []);
const result = { schema: 'pomar.proxy-completions/v1', completionOnly: true,
  b2StartedUtc: probe.b2.startedUtc ?? null, declaredWarmRoutes: [...warm].sort(),
  timeResolution: 'proxy UTC seconds; buckets cover the whole run, not inferred request starts',
  perUtcMinute: {}, completed: 0, unparsed: 0, cacheHits: 0, cacheFalseCompletions: 0 };
for (const line of log.split('\n').filter(Boolean)) {
  const m = /^(\S+) (GET|HEAD) "([^"?]+)" (\d{3}) (\d+) cache=(true|false)$/.exec(line);
  if (!m) { result.unparsed++; continue; }
  const minute = m[1].slice(0, 16) + 'Z';
  const row = result.perUtcMinute[minute] ??= { total: 0, declaredB1Route: 0,
    otherRoute: 0, cacheHit: 0, cacheFalseCompletion: 0, status: {} };
  row.total++; result.completed++;
  row[warm.has(m[3]) ? 'declaredB1Route' : 'otherRoute']++;
  row[m[6] === 'true' ? 'cacheHit' : 'cacheFalseCompletion']++;
  result[m[6] === 'true' ? 'cacheHits' : 'cacheFalseCompletions']++;
  row.status[m[4]] = (row.status[m[4]] ?? 0) + 1;
}
writeFileSync(outputPath, JSON.stringify(result, null, 2) + '\n');
console.log(JSON.stringify({ completed: result.completed, unparsed: result.unparsed,
  cacheHits: result.cacheHits, cacheFalseCompletions: result.cacheFalseCompletions }));
