// PROVES: Generated episode performances are ordinary CLI-consumable production IR, including lowered speech exposures and pinned inventories.
// PAID-FAILURE: A local review alone does not prove the agent-facing render command consumes the same data.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import{readFile,writeFile,mkdir}from'node:fs/promises';import{pathToFileURL}from'node:url';import{createRequire}from'node:module';import{spawnSync}from'node:child_process';import assert from'node:assert/strict';
const[code,source,out]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp');await mkdir(out);
const ep=await import(pathToFileURL(code+'/packages/episode-ir/src/index.ts').href),node=await import(pathToFileURL(code+'/packages/rigging/src/node/index.ts').href),json=async f=>JSON.parse(await readFile(f,'utf8'));const records=[];
for(const id of ['mator','profrod','quackster'])for(const mode of ['speech','idle']){
 const key=id+'-'+mode,folder=out+'/'+key;await mkdir(folder);await mkdir(folder+'/assets');const{input,timing}=await json(source+'/'+id+'/'+mode+'/moment.json'),report=await json(source+'/'+id+'/'+mode+'/report.json');
 const admitted=ep.admitArticulatedMoment(input,timing,{width:1024,height:1024,fps:12,experimentalArticulated:true});
 await writeFile(folder+'/production.json',JSON.stringify(admitted.production,null,2)+'\n',{flag:'wx'});
 const assets=[];for(const asset of input.rasterAssets){const bytes=Buffer.from(asset.dataUrl.split(',')[1],'base64');assert.equal(node.byteDigest(bytes),asset.digest);const file='assets/'+asset.assetRef+'.png';await writeFile(folder+'/'+file,bytes,{flag:'wx'});assets.push({assetRef:asset.assetRef,file,digest:asset.digest});}
 await writeFile(folder+'/assets.json',JSON.stringify({schemaVersion:'ducktyper-raster-inventory/1',assets},null,2)+'\n',{flag:'wx'});
 const run=(args)=>{const r=spawnSync(process.execPath,[code+'/packages/cli/bin/dt.mjs','rigging',...args,'--json'],{cwd:code,encoding:'utf8',maxBuffer:16*1024*1024});assert.equal(r.status,0,r.stderr+'\n'+r.stdout);return r.stdout;};
 const inspect=run(['inspect','--input='+folder+'/production.json']);await writeFile(folder+'/cli-inspect.json',inspect,{flag:'wx'});
 const frame=report.blinkStarts[0],render=run(['render','--input='+folder+'/production.json','--assets='+folder+'/assets.json','--tick='+frame*4000,'--output='+folder+'/cli-blink.svg']);await writeFile(folder+'/cli-render.json',render,{flag:'wx'});
 const actual=await sharp(Buffer.from(await readFile(folder+'/cli-blink.svg','utf8'))).png().toBuffer();assert.equal(node.byteDigest(actual),report.frameLedger[frame].digest,'CLI and episode playback render different pictures');
 records.push({key,frame,tick:frame*4000,inventoryAssets:assets.length,cliInspectExit:0,cliRenderExit:0,cliNativeDigest:node.byteDigest(actual),matchesEpisodePlayback:true,productionDigest:node.byteDigest(await readFile(folder+'/production.json'))});console.log(JSON.stringify(records.at(-1)));
}
await writeFile(out+'/report.json',JSON.stringify(records,null,2)+'\n',{flag:'wx'});
