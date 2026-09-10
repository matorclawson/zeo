// PROVES: The archive downloads through the actual offline review and the stable consumer hub reaches the running study.
// PAID-FAILURE: Source files on disk did not satisfy the operator's request for downloadable reviewer material.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,stat} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
import {dirname,resolve} from 'node:path';
const [product,delivery,hub,reportFile]=process.argv.slice(2);if(!reportFile)throw Error('Usage: verify-delivery-v1.mjs PRODUCT DELIVERY HUB NEW_REPORT');
const {chromium}=createRequire(product+'/package.json')('playwright'),sha=b=>createHash('sha256').update(b).digest('hex'),browser=await chromium.launch({headless:true});
try{const page=await browser.newPage({acceptDownloads:true});await page.goto(pathToFileURL(delivery+'/index.html').href);const pending=page.waitForEvent('download');await page.locator('a[href="profrod-shoulder-constructions-v1.zip"]').click();const download=await pending;if(await download.failure())throw Error('Download failed');const got=await readFile(await download.path()),original=await readFile(delivery+'/profrod-shoulder-constructions-v1.zip');if(sha(got)!==sha(original))throw Error('Archive mismatch');
await page.goto(pathToFileURL(hub).href);const prefix='../profrod-shoulder-transition-20260910-v1/candidate-v2/',links=await page.locator('a').evaluateAll((els,p)=>els.map(e=>e.getAttribute('href')).filter(h=>h.startsWith(p)),prefix);if(links.length!==6)throw Error('Wrong study link count');for(const link of links)await stat(resolve(dirname(hub),link));await page.locator('a[href="'+prefix+'index.html"]').click();await page.waitForFunction(()=>window.__study?.getTime()>0);const report={zipDownload:{bytes:got.length,sha256:sha(got),matches:true},hubLinks:links,hubReachesRunningStudy:true};await writeFile(reportFile,JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(report));}finally{await browser.close();}
