// PROVES: The delivered ZIP opens without a server and exact source downloads work.
// PAID-FAILURE: Reference presence does not prove a portable browser download.
// proven-at: UNPROVEN until portable-qa.json exit zero.
import{mkdtemp,readFile,writeFile,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{createRequire}from'node:module';import{createHash}from'node:crypto';import{execFileSync}from'node:child_process';import assert from'node:assert/strict';
const[code,root]=process.argv.slice(2),{chromium}=createRequire(code+'/package.json')('playwright'),hash=b=>createHash('sha256').update(b).digest('hex'),temp=await mkdtemp(tmpdir()+'/ducktyper-authored-kit-qa-');
execFileSync('python3',['-c','import zipfile,sys\nwith zipfile.ZipFile(sys.argv[1]) as z:z.extractall(sys.argv[2])',root+'/ducktyper-authored-parts-kit-v2.zip',temp]);
const browser=await chromium.launch({headless:true});try{
 const ctx=await browser.newContext({viewport:{width:1280,height:1000},acceptDownloads:true});await ctx.route(/^https?:/,r=>r.abort());const page=await ctx.newPage(),errors=[];page.on('pageerror',e=>errors.push(e.message));await page.goto('file://'+temp+'/review.html');
 for(const id of ['profrod','mator','quackster']){await page.locator('[data-character="'+id+'"]').click();await page.locator('#pose').selectOption('2');assert.equal(await page.locator('#parts .tile').count(),16);await page.screenshot({path:root+'/portable-'+id+'.png'});}
 let next=page.waitForEvent('download');await page.locator('#parts a[download]').first().click();let dl=await next;assert.equal(hash(await readFile(await dl.path())),hash(await readFile(temp+'/quackster/parts/head.png')));
 next=page.waitForEvent('download');await page.locator('#clips a').first().click();dl=await next;assert.equal(hash(await readFile(await dl.path())),hash(await readFile(temp+'/videos/quackster-natural.mp4')));
 await page.locator('#play').click();await page.waitForFunction(()=>window.reviewState.time>.2);await page.locator('#play').click();await page.locator('#pose').selectOption('2');
 next=page.waitForEvent('download');await page.locator('#snapshot').click();dl=await next;const svg=await readFile(await dl.path(),'utf8');assert(svg.includes('data:image/png;base64,'));
 await page.setViewportSize({width:390,height:900});assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));assert.deepEqual(errors,[]);
 const comparison=[];for(const id of ['profrod','mator','quackster']){const path=root+'/videos/'+id+'-comparison.mp4';execFileSync('/opt/homebrew/bin/ffmpeg',['-v','error','-xerror','-i',path,'-f','null','-'],{stdio:'pipe'});const p=JSON.parse(execFileSync('/opt/homebrew/bin/ffprobe',['-v','error','-count_frames','-show_entries','stream=width,height,nb_read_frames','-of','json',path],{encoding:'utf8'}));assert.equal(Number(p.streams[0].nb_read_frames),192);comparison.push({id,...p.streams[0]});}
 const report={created:new Date().toISOString(),zipOpenedWithoutServer:true,externalNetworkBlocked:true,allCharactersRendered:true,pngDownloadExact:true,mp4DownloadExact:true,snapshotSelfContained:true,mobileFits:true,comparisonFrames:576,comparisons:comparison,pageErrors:errors};await writeFile(root+'/portable-qa.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(report));
}finally{await browser.close();await rm(temp,{recursive:true,force:true});}
