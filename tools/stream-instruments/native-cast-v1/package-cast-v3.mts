// PROVES: Portable review bundles the real product resolver, pinned parts and production files.
// PAID-FAILURE: Missing downloadable source links made visual review hard to share.
// proven-at: pending native cast delivery gate
import{readFile,writeFile,mkdir,cp,stat}from'node:fs/promises';import{createRequire}from'node:module';import{createHash}from'node:crypto';import{sceneSVG}from'../dtp4-canonical-fit-player-v2.mjs';
const[product,root,source,out]=process.argv.slice(2),require=createRequire(product+'/package.json'),{build}=require('esbuild'),sharp=require('sharp');await mkdir(out);const kits={};
for(const c of['quackster','mator']){await cp(root+'/candidate-v2/'+c,out+'/'+c,{recursive:true,errorOnExist:true,force:false});kits[c]=JSON.parse(await readFile(out+'/'+c+'/character.json','utf8'));const k=JSON.parse(await readFile(source+'/'+c+'/kit.json','utf8'));k.assets={};for(const d of Object.values(k.drawings) as any[])k.assets[d.id]='data:image/png;base64,'+(await readFile(source+'/'+c+'/'+d.file)).toString('base64');await sharp(Buffer.from(sceneSVG(k,0,'cutout'))).resize(1024,1024,{fit:'contain',background:'#f3eee4'}).png().toFile(out+'/'+c+'-source.png');}
await writeFile(out+'/kits.js','window.CAST_KITS='+JSON.stringify(kits)+';', {flag:'wx'});
const script=(await readFile(new URL('./review-player-v2.ts',import.meta.url),'utf8')).replaceAll('PRODUCT/',product+'/');
await build({stdin:{contents:script,resolveDir:product,loader:'ts'},bundle:true,platform:'browser',format:'iife',target:'es2022',outfile:out+'/player.js'});
const html=(await readFile(new URL('./review-template-v1.html',import.meta.url),'utf8')).replace('<script type="module" src="player.js">','<script src="player.js">');await writeFile(out+'/index.html',html,{flag:'wx'});
await cp(root+'/candidate-v2/construction.json',out+'/construction.json');
const approved='/Users/rodbot/Documents/SA_Media/rigging/native-cardboard-layers-20260910-v1/review-v1';await cp(approved+'/profrod-smooth-8s.mp4',out+'/profrod-approved.mp4');
const evidence={operatorApproval:'2026-09-10 user says this looks so much better',reference:approved,sha256:{}};
for(const file of['profrod-smooth-8s.mp4','profrod-smooth-scene.json']){const b=await readFile(approved+'/'+file);evidence.sha256[file]=createHash('sha256').update(b).digest('hex');}
await writeFile(out+'/profrod-approved-baseline.json',JSON.stringify(evidence,null,2),{flag:'wx'});
console.log('Review prepared; production videos copy after render completion');
