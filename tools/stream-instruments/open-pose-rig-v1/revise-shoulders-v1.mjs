// PROVES: Only layer orders change from the operator reviewed rig; all artwork and motion anchors remain identical.
// PAID-FAILURE: The torso covered rounded shoulder caps and exposed mismatched vest contours during motion.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,mkdir,cp,copyFile} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import {createRequire} from 'node:module';
import {sceneSVG} from './player-v3.mjs';
const [product,baseline,out]=process.argv.slice(2);
if(!out)throw Error('Usage: revise-shoulders-v1.mjs PRODUCT BASELINE NEW_OUTPUT');
const bytes=await readFile(baseline+'/kit.json');
if(createHash('sha256').update(bytes).digest('hex')!=='043ccfae4b9726fea3334528689353e6da0184fc3816bc9106a3b3e33107e6c5')throw Error('Wrong baseline kit');
const kit=JSON.parse(bytes),orders={pelvis:0,'leg-r':1,'leg-l':2,torso:3,'hand-r':4,'hand-l':5,'sleeve-r':6,'sleeve-l':7,head:8};
if(kit.parts.length!==Object.keys(orders).length||kit.parts.some(p=>!(p.id in orders)))throw Error('Unexpected slots');
for(const p of kit.parts)p.order=orders[p.id];
await mkdir(out);
await cp(baseline+'/parts',out+'/parts',{recursive:true,errorOnExist:true});
await copyFile(baseline+'/reference.png',out+'/reference.png');
await writeFile(out+'/kit.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});
const sharp=createRequire(product+'/package.json')('sharp');
for(const pose of [0,1])await sharp(Buffer.from(sceneSVG(kit,0,'paper',{pose}))).png().toFile(out+'/pose-'+pose+'.png');
await sharp(Buffer.from(sceneSVG(kit,0,'paper',{pose:0,angles:{'sleeve-r':0,'sleeve-l':0}}))).png().toFile(out+'/construction.png');
console.log(JSON.stringify({out,change:'Sleeve caps paint in front of torso; hands remain behind cuffs',orders}));
