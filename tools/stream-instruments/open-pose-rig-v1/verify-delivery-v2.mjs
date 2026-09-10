// PROVES: The final ZIP downloads through the actual page and the consumer hub reaches this rig and all three videos.
// PAID-FAILURE: Operator requested shareable source links; mere artifact existence did not deliver them.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,stat} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import {resolve,dirname} from 'node:path';
const [product,delivery,hub,reportFile]=process.argv.slice(2);
if(!reportFile)throw Error('Usage: verify-delivery-v1.mjs PRODUCT DELIVERY HUB NEW_REPORT');
const {chromium}=createRequire(product+'/package.json')('playwright');
const sha=b=>createHash('sha256').update(b).digest('hex');
const browser=await chromium.launch({headless:true});
try{
  const page=await browser.newPage({acceptDownloads:true,viewport:{width:1440,height:1000}});
  await page.goto(pathToFileURL(delivery+'/index.html').href);
  const pending=page.waitForEvent('download');
  await page.locator('a[href="profrod-shoulder-joins-v1.zip"]').click();
  const download=await pending;
  if(await download.failure())throw Error('ZIP download failed');
  const got=await readFile(await download.path()),original=await readFile(delivery+'/profrod-shoulder-joins-v1.zip');
  if(sha(got)!==sha(original))throw Error('Downloaded archive differs');
  await page.goto(pathToFileURL(hub).href);
  const links=await page.locator('a').evaluateAll(a=>a.map(e=>e.getAttribute('href')).filter(h=>h.includes('profrod-shoulder-joins-20260910-v1/candidate-v1')));
  if(links.length!==6)throw Error('Wrong hub link count');
  for(const h of links)await stat(resolve(dirname(hub),h));
  await page.locator('a[href="../profrod-shoulder-joins-20260910-v1/candidate-v1/index.html"]').click();
  await page.waitForFunction(()=>window.__review?.getTime()>0);
  const report={created:new Date().toISOString(),zipDownload:{bytes:got.length,sha256:sha(got),filename:download.suggestedFilename(),matches:true},hubLinks:links,hubNavigationToWorkingRig:true};
  await writeFile(reportFile,JSON.stringify(report,null,2)+'\n',{flag:'wx'});
  console.log(JSON.stringify(report));
}finally{await browser.close();}
