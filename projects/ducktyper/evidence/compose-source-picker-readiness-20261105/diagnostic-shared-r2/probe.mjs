import { promises as fs } from 'node:fs';
import path from 'node:path';
import { createRequire } from 'node:module';
import { pathToFileURL } from 'node:url';
import { createHash } from 'node:crypto';

const S = process.env.DIAG_SOURCE;
const D = process.env.DIAG_DIR;
const pkg = path.join(S, 'apps/studio-web');
const require = createRequire(path.join(S, 'package.json'));
const { chromium } = require('playwright');
const digest = (b) => createHash('sha256').update(b).digest('hex');
const harnessPath = path.join(pkg, 'scripts/compose-fixture-smoke.mjs');
const original = await fs.readFile(harnessPath, 'utf8');
if (digest(original) !== 'bca0cc31b0ceab87b3917428d4f8006f61a5821e7dbf83ae07648e0a5f8b863b') throw Error('HARNESS_PIN_MISMATCH');
function instrument(seed) {
let code = seed
  .replace('import { parse as parseYaml } from "yaml";', `import {createRequire} from 'node:module'; const require=createRequire(${JSON.stringify(path.join(S, 'package.json'))}); const {parse:parseYaml}=require('yaml');`)
  .replace('from "./compose-screenshot-diff-v2.mjs"', `from ${JSON.stringify(pathToFileURL(path.join(pkg, 'scripts/compose-screenshot-diff-v2.mjs')).href)}`)
  .replace('from "./compose-world-review.mjs"', `from ${JSON.stringify(pathToFileURL(path.join(pkg, 'scripts/compose-world-review.mjs')).href)}`)
  .replace('const here = path.dirname(fileURLToPath(import.meta.url));', `const here=${JSON.stringify(path.join(pkg, 'scripts'))};`)
  .replace('return await import("playwright");', `return require('playwright');`)
  .replace('  docs.readyOrigin = result.origin;', '  docs.readyOrigin = result.origin;\n  await globalThis.__catalogControl.beforeCatalogWait(page);')
  .replace('  trackDocuments(page);', '  trackDocuments(page);\n  await globalThis.__catalogControl.install(page);')
  .replace('      const reload = await reloadSinceReady(page);', '      globalThis.__catalogControl.release();\n      await globalThis.__catalogControl.flush();\n      const reload = await reloadSinceReady(page);');
const start = code.indexOf('async function checkSourceBackedReadOnly(');
const end = code.indexOf('async function checkPersistenceFlow(', start);
let section = code.slice(start, end);
section = section.replace('        await expectInspectorTabs(page);', '        await expectInspectorTabs(page);\n        await globalThis.__catalogControl.beforePicker(page);');
section = section.replace('        await page.getByRole("button", { name: "New moment" }).waitFor();', '        await globalThis.__catalogControl.afterPicker(page);\n        await page.getByRole("button", { name: "New moment" }).waitFor();');
code = code.slice(0, start) + section + code.slice(end);
code = code.slice(0, code.lastIndexOf('main().catch(')) + '\nexport {checkSourceBackedReadOnly};\n';
return code;
}
const proposed=await fs.readFile(path.join(D,'candidate-harness.mjs'),'utf8');
const baselineLib=path.join(D,'baseline-instrumented.mjs');
const candidateLib=path.join(D,'candidate-instrumented.mjs');
await fs.writeFile(baselineLib,instrument(original));
await fs.writeFile(candidateLib,instrument(proposed));
process.chdir(pkg);
const { loadRepoEnv } = await import(pathToFileURL(path.join(pkg, 'src/server/paths.ts')).href);
loadRepoEnv();
const { startStudioServer } = await import(pathToFileURL(path.join(pkg, 'src/server/server.ts')).href);

const sourcePath = path.join(S, 'content/episodes/900-fixture-captions-coverage.md');
const beforeSource = await fs.readFile(sourcePath);
let browser, server;
const results = [];
try {
  server = await startStudioServer({repoRoot:S, port:14203, host:'127.0.0.1'});
  browser = await chromium.launch({headless:true});
  for (const mode of ['baseline', 'candidate', 'unavailable']) {
    const {checkSourceBackedReadOnly}=await import(pathToFileURL(mode==='baseline'?baselineLib:candidateLib).href);
    let release, held = false;
    const barrier = new Promise((resolve) => {release=resolve;});
    const routes = [];
    const result = {mode, defaultTimeoutMs:60000, sourceEdits:0, applyRequests:0};
    globalThis.__catalogControl = {
      mode, release,
      flush: async () => {await Promise.allSettled(routes);},
      install: async (page) => {
        page.on('request', (r) => {if(r.url().endsWith('/api/compose/source/apply')) result.applyRequests++;});
        await page.route('**/api/catalog', (route) => {
          held = true;
          const task = (async () => {
            await barrier;
            if(mode === 'unavailable') await route.fulfill({status:503, contentType:'application/json', body:'{"error":"controlled catalog unavailable"}'});
            else await route.continue();
          })();
          routes.push(task);
          return task;
        });
      },
      beforeCatalogWait: async (page) => {
        if(mode==='baseline' || result.before) return;
        const scene=page.getByRole('combobox',{name:'Scene',exact:true});
        await scene.waitFor();
        result.before={catalogHeld:held,loading:await page.getByRole('status',{name:'Loading scene catalog'}).isVisible(),disabled:await scene.isDisabled(),options:await scene.locator('option').evaluateAll(xs=>xs.map(x=>x.value)),composeReady:await page.evaluate(()=>document.documentElement.dataset.composeReady)};
        if(!held || !result.before.loading || !result.before.disabled) throw Error('SHARED_CONTROL_NOT_ESTABLISHED');
        release();
      },
      beforePicker: async (page) => {
        const scene=page.getByRole('combobox',{name:'Scene',exact:true});
        await scene.waitFor();
        const state={catalogHeld:held,loading:await page.getByRole('status',{name:'Loading scene catalog'}).isVisible(),disabled:await scene.isDisabled(),options:await scene.locator('option').evaluateAll(xs=>xs.map(x=>x.value)),composeReady:await page.evaluate(()=>document.documentElement.dataset.composeReady)};
        if(mode==='baseline') {result.before=state;if(!held||!state.loading||!state.disabled)throw Error('BASELINE_CONTROL_NOT_ESTABLISHED');}
        else result.atOriginalAssertion=state;
      },
      afterPicker: async (page) => {
        const scene=page.getByRole('combobox',{name:'Scene',exact:true});
        result.after = {disabled:await scene.isDisabled(), value:await scene.inputValue(), options:await scene.locator('option').evaluateAll(xs=>xs.map(x=>x.value))};
      },
    };
    try {
      await checkSourceBackedReadOnly({browser,url:`http://127.0.0.1:${server.port}/compose/900-fixture-captions-coverage/captions-frame-01`});
      result.outcome='PASS';
    } catch (error) {
      result.outcome='FAIL'; result.error=error.message;
    } finally {
      release(); await globalThis.__catalogControl.flush();
      result.sourceUnchanged = beforeSource.equals(await fs.readFile(sourcePath));
      results.push(result); console.log(JSON.stringify(result));
    }
  }
} finally {
  await browser?.close(); await server?.stop();
  await fs.writeFile(path.join(D,'RESULT.json'),JSON.stringify({scope:'BOUNDED_CANONICAL_SOURCE_PICKER_DIAGNOSTIC_NOT_FULL',baseline:'ddda0ebcb711b42b49667d65f3acbb0693f665c5',harnessSha256:digest(original),candidateHarnessSha256:digest(proposed),sharedBoundary:true,results,sourceSha256:digest(beforeSource)},null,2)+'\n');
}
if(results.length!==3 || results[0].outcome!=='FAIL' || !results[0].error.includes('source-backed Scene picker must be enabled') || results[1].outcome!=='PASS' || results[2].outcome!=='FAIL' || !results[2].error.includes('source-backed Scene picker must be enabled') || results.some(r=>!r.sourceUnchanged || r.applyRequests!==0)) throw Error('DIAGNOSTIC_EXPECTATIONS_NOT_MET');
