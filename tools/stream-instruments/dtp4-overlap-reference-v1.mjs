// PROVES: The untouched canonical reference is shown alongside the resolved revision at equal total height.
// PAID-FAILURE: A collapsed reference panel concealed silhouette drift during the first parts review.
// proven-at: UNPROVEN until reference hash and browser comparison checks.
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import{resolve}from'./dtp4-authored-kit-player-v3.mjs';
const[code,root]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp'),views={},records=[];
for(const id of ['profrod','mator','quackster']){
 const kit=JSON.parse(await readFile(root+'/'+id+'/kit.json','utf8')),input=await readFile(root+'/'+id+'/reference.png');
 const{data,info}=await sharp(input).ensureAlpha().raw().toBuffer({resolveWithObject:true});let box=[info.width,info.height,0,0];
 for(let y=0;y<info.height;y++)for(let x=0;x<info.width;x++)if(data[(y*info.width+x)*4+3]>128){box[0]=Math.min(box[0],x);box[1]=Math.min(box[1],y);box[2]=Math.max(box[2],x);box[3]=Math.max(box[3],y);}
 let top=Infinity,bottom=-Infinity;for(const n of resolve(kit,0,'cutout').nodes){const d=n.drawing,a=(n.angle+d.imageAngle)*Math.PI/180;for(const x of [0,d.width])for(const y of [0,d.height]){const dx=(x-d.pivotPixels[0])*d.scale,dy=(y-d.pivotPixels[1])*d.scale,Y=n.position[1]+dx*Math.sin(a)+dy*Math.cos(a);top=Math.min(top,Y);bottom=Math.max(bottom,Y);}}
 const scale=(bottom-top)/(box[3]-box[1]),x=kit.rootPosition[0]-(box[0]+box[2])/2*scale,y=bottom-box[3]*scale;
 const svg='<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="1040" viewBox="-40 100 1100 1040" role="img" aria-label="Canonical '+id+' unchanged reference at matched total height"><rect x="-40" y="100" width="1100" height="1040" fill="#f3eee4"/><image href="data:image/png;base64,'+input.toString('base64')+'" x="'+x+'" y="'+y+'" width="'+info.width*scale+'" height="'+info.height*scale+'"/></svg>';
 views[id]=svg;records.push({id,sourceAlphaBounds:box,assemblyBoundsY:[top,bottom],uniformScale:scale,originalPixelsUnchanged:true,normalization:'Total visible height; original pose and perspective retained. This is a visual comparison, not an identity score.'});
 await writeFile(root+'/'+id+'/reference-view.svg',svg,{flag:'wx'});await sharp(Buffer.from(svg)).resize(550,520).png().toFile(root+'/'+id+'/reference-view.png');
 const label=await sharp(Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="50"><rect width="1100" height="50" fill="#f3eee4"/><g fill="#263734" font-family="Arial" font-size="23"><text x="24" y="34">Canonical original</text><text x="574" y="34">Revised overlap kit</text></g></svg>')).png().toBuffer();
 await sharp({create:{width:1100,height:570,channels:4,background:'#f3eee4'}}).composite([{input:label,top:0,left:0},{input:root+'/'+id+'/reference-view.png',top:50,left:0},{input:root+'/'+id+'/poses/0.png',top:50,left:550}]).png().toFile(root+'/'+id+'/reference-comparison.png');
}
await writeFile(root+'/reference-views.json',JSON.stringify(views)+'\n',{flag:'wx'});await writeFile(root+'/reference-comparison.json',JSON.stringify(records,null,2)+'\n',{flag:'wx'});

