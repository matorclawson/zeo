// PROVES: The review page plays synchronized comparisons, pauses other players, downloads exact source bytes and fits desktop/mobile screens; its archive works without network links.
// PAID-FAILURE: A source MP4 link in HTML is presence only until its download and portable archive member are verified.
// proven-at: rodriveracom/ducktyper@fbc2086f
import {createServer} from 'node:http';
import {createReadStream} from 'node:fs';
import {readFile,stat,writeFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import path from 'node:path';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
import assert from 'node:assert/strict';
const [code,root]=process.argv.slice(2);assert(root);
const {chromium}=createRequire(code+'/package.json')('playwright');
const hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const server=createServer(async(req,res)=>{try{
 const pathname=decodeURIComponent(new URL(req.url,'http://localhost').pathname),file=path.resolve(root,'.'+(pathname==='/'?'/review.html':pathname));
 assert(file.startsWith(root+'/'));const info=await stat(file);assert(info.isFile());
 const mime={'.html':'text/html','.mp4':'video/mp4','.png':'image/png','.zip':'application/zip'}[path.extname(file)]??'application/octet-stream';
 let start=0,end=info.size-1,status=200;
 if(req.headers.range){const match=/^bytes=(\d+)-(\d*)$/.exec(req.headers.range);assert(match);start=Number(match[1]);end=match[2]?Math.min(end,Number(match[2])):end;assert(start<=end);status=206;res.setHeader('Content-Range',`bytes ${start}-${end}/${info.size}`);}
 res.writeHead(status,{'Content-Type':mime,'Content-Length':end-start+1,'Accept-Ranges':'bytes'});createReadStream(file,{start,end}).pipe(res);
}catch{res.writeHead(404);res.end();}});
await new Promise(resolve=>server.listen(0,'127.0.0.1',resolve));
const browser=await chromium.launch({headless:true});
try{
 const context=await browser.newContext({viewport:{width:1440,height:1100},acceptDownloads:true}),page=await context.newPage(),errors=[];
 page.on('pageerror',error=>errors.push(error.message));
 await page.goto('http://127.0.0.1:'+server.address().port+'/review.html');
 assert.equal(await page.locator('video').count(),6);
 const links=await page.locator('a[download]').evaluateAll(nodes=>nodes.map(node=>({href:node.getAttribute('href'),download:node.getAttribute('download')})));
 assert.equal(links.length,19);for(const link of links)assert((await stat(path.resolve(root,link.href))).isFile());
 await page.locator('video').first().evaluate(async video=>{video.muted=true;await video.play();});
 await page.waitForFunction(()=>document.querySelector('video').currentTime>.3);
 await page.locator('video').first().evaluate(video=>video.pause());
 await page.screenshot({path:root+'/review-desktop.png'});
 await page.locator('summary').first().click();
 await page.locator('video').nth(1).evaluate(async video=>{video.muted=true;await video.play();});
 await page.locator('video').first().evaluate(async video=>{video.muted=true;await video.play();});
 assert(await page.locator('video').nth(1).evaluate(video=>video.paused));
 await page.locator('video').first().evaluate(video=>video.pause());
 const event=page.waitForEvent('download');await page.locator('a[download="mator-speech-natural.mp4"]').click();const download=await event;
 assert.equal(download.suggestedFilename(),'mator-speech-natural.mp4');const bytes=await readFile(await download.path());
 assert.equal(hash(bytes),hash(await readFile(root+'/browser-final-v1/mator-speech-natural/scene.mp4')));
 await page.setViewportSize({width:390,height:900});await page.goto('http://127.0.0.1:'+server.address().port+'/review.html');
 const fits=await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth);assert(fits);await page.screenshot({path:root+'/review-mobile.png'});assert.deepEqual(errors,[]);
 const python=`import sys,zipfile,json
from html.parser import HTMLParser
class Links(HTMLParser):
 def __init__(self):super().__init__();self.paths=[]
 def handle_starttag(self,tag,attrs):
  for k,v in attrs:
   if k in ('href','src','poster'):self.paths.append(v)
with zipfile.ZipFile(sys.argv[1]) as z:
 p=Links();p.feed(z.read('review.html').decode());assert all(v in z.namelist() for v in p.paths);assert not any('://' in v for v in p.paths)
 print(json.dumps({'portableReferences':len(p.paths),'allPresent':True,'networkReferences':0}))
`;
 const portable=JSON.parse(execFileSync('python3',['-c',python,root+'/ducktyper-motion-review-v1.zip'],{encoding:'utf8'}));
 const report={created:new Date().toISOString(),browser:await browser.version(),players:6,downloadLinks:links.length,videoPlaybackAdvanced:true,otherPlayerPaused:true,sourceDownloadExact:true,sourceDownloadBytes:bytes.length,sourceDownloadDigest:hash(bytes),mobileFits:fits,pageErrors:errors,portable};
 await writeFile(root+'/review-qa.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(report));
}finally{await browser.close();await new Promise(resolve=>server.close(resolve));}
