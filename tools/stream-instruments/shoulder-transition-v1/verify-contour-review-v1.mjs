// PROVES: Before/after and combined comparison use the intended renderers in an actual offline browser at desktop and mobile sizes.
// PAID-FAILURE: A comparison label cannot establish that the displayed construction or downloadable bytes differ.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,stat} from 'node:fs/promises';
import {createRequire} from 'node:module';import {pathToFileURL} from 'node:url';
import {sceneSVG} from './player-v12.mjs';import {sceneSVG as oldSVG} from './player-v8.mjs';
const [product,out]=process.argv.slice(2),require=createRequire(product+'/package.json'),{chromium}=require('playwright'),sharp=require('sharp'),kit=JSON.parse(await readFile(out+'/kit.json')),checks=[];
function check(name,passed,detail={}){checks.push({name,passed,detail});console.log((passed?'PASS ':'FAIL ')+name);}
const browser=await chromium.launch();try{const page=await browser.newPage({viewport:{width:1500,height:1100}}),errors=[];page.on('pageerror',e=>errors.push(e.message));await page.goto(pathToFileURL(out+'/contour-review.html').href);await page.waitForFunction(()=>window.__contours?.getTime()>0);check('Live animation advances',true);
for(const comparison of ['contours','collar'])for(const t of [1.958333,2,2.85,4.6,5.75,6.19])for(const panel of ['before','after']){
 await page.evaluate(({comparison,t,panel})=>{window.__contours.compare(comparison);window.__contours.setTime(t);Object.assign(document.querySelector('#'+panel+' svg').style,{position:'fixed',left:0,top:0,width:'1024px',height:'1024px',zIndex:999});},{comparison,t,panel});
 await page.evaluate(async panel=>{await Promise.all([...document.querySelectorAll('#'+panel+' image')].map(el=>new Promise((resolve,reject)=>{const i=new Image();i.onload=resolve;i.onerror=reject;i.src=el.getAttribute('href');})));await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)));},panel);
 const a=await sharp(await page.screenshot({clip:{x:0,y:0,width:1024,height:1024}})).ensureAlpha().raw().toBuffer(),svg=panel==='before'?oldSVG(kit,t,'paper','cap'):sceneSVG(kit,t,'paper','cap',{collar:comparison==='collar'}),b=await sharp(Buffer.from(svg)).ensureAlpha().raw().toBuffer();let error=0;for(let i=0;i<a.length;i++)error+=Math.abs(a[i]-b[i]);check(comparison+' '+panel+' '+t,error/a.length<1.5,{meanByteError:error/a.length});}
await page.evaluate(()=>{window.__contours.compare('contours');window.__contours.setTime(2.85);});await page.screenshot({path:out+'/contour-review-desktop-v1.png',fullPage:true});
await page.setViewportSize({width:390,height:844});await page.locator('#size').click();check('Actual mobile canvas is 240px',Math.abs((await page.locator('#after svg').boundingBox()).width-240)<.01);check('Mobile has no overflow',await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));await page.screenshot({path:out+'/contour-review-mobile-v1.png',fullPage:true});
const links=await page.locator('a').evaluateAll(es=>es.map(e=>e.getAttribute('href')));for(const href of links){if(href.endsWith('.zip')||['fill-verification-v3.json','format-audit-v1.json','contour-verification-v1.json','verification-v4.json'].includes(href))continue;await stat(out+'/'+href);}check('Review evidence and video links exist',true);check('No browser errors',errors.length===0,{errors});
}finally{await browser.close();}
const report={passed:checks.every(c=>c.passed),checks};await writeFile(out+'/contour-review-verification-v1.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});if(!report.passed)process.exitCode=1;
