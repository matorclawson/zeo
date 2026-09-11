// PROVES: Isolated native layers reveal foreign contour fragments before compositing or cardboard.
// PAID-FAILURE: Coarse polygons carried adjacent segment contours into moving pieces.
// proven-at: pending contour diagnosis
import{readFile,writeFile,mkdir}from'node:fs/promises';import{createRequire}from'node:module';import{pathToFileURL}from'node:url';
const[product,source,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp');await mkdir(out);
const{createNativeVectorPlayback}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href),kit=JSON.parse(await readFile(source+'/character.json','utf8'));
const rects={'torso':[270,400,720,460],'upper-r':[250,385,105,235],'upper-l':[910,385,105,235],'thigh-r':[350,740,205,190],'thigh-l':[700,740,205,190],'boot-r':[330,845,235,115],'boot-l':[690,845,235,115]};
for(const [id,viewBox]of Object.entries(rects)){const scene={schemaVersion:'ducktyper-native-vector-scene/1',experimentalArticulated:true,id:'inspect',width:1024,height:1024,viewBox,fps:24,durationInFrames:1,assets:kit.assets,frames:[{tag:'use',attrs:{href:'#asset-'+id},children:[]}],provenance:kit.provenance};const svg=(await createNativeVectorPlayback(scene)).sample(0).svg;await writeFile(out+'/'+id+'.svg',svg);await sharp(Buffer.from(svg)).flatten({background:'#f3d9db'}).resize({width:600,height:600,fit:'contain',background:'#e0dccc'}).png().toFile(out+'/'+id+'.png');}
const scene=JSON.parse(await readFile(source+'/smooth-scene.json','utf8')),playback=await createNativeVectorPlayback(scene);for(const frame of[63,101,123,129]){const svg=playback.sample(frame).svg;await sharp(Buffer.from(svg)).resize(1536,1536).png().toFile(out+'/frame-'+frame+'.png');}
