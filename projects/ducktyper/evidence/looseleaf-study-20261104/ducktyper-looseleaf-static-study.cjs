const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const ts=require('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/composition-publish-clean-20261101/node_modules/typescript');
const root='/Volumes/AIPEMedia1/code/rodriveracom/looseleaf',out='/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/looseleaf-study-20261104';
function files(dir){return fs.readdirSync(dir,{withFileTypes:true}).flatMap(d=>d.isDirectory()?files(path.join(dir,d.name)):[path.join(dir,d.name)]);}
const recipes=[],art=[];
for(const p of files(path.join(root,'src/lib/ink')).filter(p=>/\.tsx?$/.test(p))){
 const text=fs.readFileSync(p,'utf8'),sf=ts.createSourceFile(p,text,ts.ScriptTarget.Latest,true),rel=path.relative(root,p);
 function visit(n){
  if(ts.isCallExpression(n)&&ts.isIdentifier(n.expression)){
   const f=n.expression.text,a=n.arguments[0];
   if(f==='defineRecipe'&&a&&ts.isObjectLiteralExpression(a)){
    const id=a.properties.find(p=>ts.isPropertyAssignment(p)&&p.name.getText(sf)==='id');
    recipes.push({path:rel,line:sf.getLineAndCharacterOfPosition(n.getStart()).line+1,id:id&&ts.isPropertyAssignment(id)?(ts.isStringLiteral(id.initializer)?id.initializer.text:id.initializer.getText(sf)):null});
   }
   if(['defineDoodles','defineStickers','defineIcons','defineMascot'].includes(f)&&a&&ts.isObjectLiteralExpression(a)&&ts.isVariableDeclaration(n.parent)&&['nature','things','marks','statusPointers','spaceWeather','foodDrink','officeDesk','natureAnimals','facesCelebrate','badgesStamps','poses','arrows','status','layout','files','comms','devData','textNatureMisc','media','commerceTime'].includes(n.parent.name.getText(sf))){
    for(const v of a.properties){if(!v.name)continue;art.push({kind:f.replace('define',''),name:ts.isIdentifier(v.name)||ts.isStringLiteral(v.name)?v.name.text:v.name.getText(sf),path:rel,line:sf.getLineAndCharacterOfPosition(v.getStart()).line+1});}
   }
  }
  ts.forEachChild(n,visit);
 }visit(sf);
}
fs.writeFileSync(path.join(out,'recipe-definitions.json'),JSON.stringify(recipes,null,2)+'\n');fs.writeFileSync(path.join(out,'art-inventory.json'),JSON.stringify(art,null,2)+'\n');
console.log('recipes',recipes.length,'unique IDs',new Set(recipes.map(r=>r.id)).size);console.log('art',art.reduce((a,r)=>(a[r.kind]=(a[r.kind]||0)+1,a),{}));
for(const kind of ['Doodles','Stickers','Mascot'])console.log(kind+': '+art.filter(a=>a.kind===kind).map(a=>a.name).join(', '));
